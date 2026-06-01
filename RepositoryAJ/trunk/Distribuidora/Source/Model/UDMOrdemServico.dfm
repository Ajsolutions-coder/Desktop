object DMOrdemServico: TDMOrdemServico
  Height = 521
  Width = 1123
  object fdtrnsOrdemServico: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 83
    Top = 32
  end
  object fdqryLISTA_ORDEM_SERVICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select '
      '    tb_ordem_servico.os_empresa,'
      '    tb_ordem_servico.os_id,'
      '    tb_ordem_servico.os_status,'
      '    tb_ordem_servico.os_cliente,'
      '    tb_ordem_servico.os_tecnico,'
      '    tb_ordem_servico.os_dt_emissao,'
      '    tb_ordem_servico.os_dt_faturamento,'
      '    tb_ordem_servico.os_dt_lancamento,'
      '    tb_ordem_servico.os_dt_prevista,'
      '    tb_ordem_servico.os_hr_prevista,'
      '    tb_ordem_servico.os_dt_entrega,'
      '    tb_ordem_servico.os_hr_entrega,'
      '    tb_ordem_servico.os_usuario,'
      '    tb_ordem_servico.os_valor_total,'
      '    tb_ordem_servico.os_valor_desconto,'
      '    tb_ordem_servico.os_valor_acrescimo,'
      '    tb_ordem_servico.os_valor_comissao,    '
      '    tb_ordem_servico.os_tempo_previsto,'
      '    tb_ordem_servico.os_tempo_gasto,'
      
        '    case when tb_cliente.cli_tipo_pessoa = '#39'C'#39' then tb_ordem_ser' +
        'vico.os_rsocial_nome'
      
        '                                               else tb_cliente.c' +
        'li_rsocial_nome'
      '    end as cli_rsocial_nome,'
      '    tb_tecnico.tec_nome,'
      '    tb_ordem_servico.os_valor_prod_serv,'
      '    tb_ordem_servico.os_forma_pagto,'
      '    tb_ordem_servico.os_valor_recebido_dinheiro,'
      '    tb_ordem_servico.os_valor_recebido_cartao,'
      '    tb_ordem_servico.os_valor_recebido_cheque,'
      '    tb_ordem_servico.os_valor_total_recebido,'
      '    tb_ordem_servico.os_valor_total_receber,'
      '    tb_ordem_servico.os_observacao,'
      '    tb_ordem_servico.os_valor_servico,'
      '    tb_ordem_servico.os_valor_prod,'
      '    tb_ordem_servico.os_pedido_venda,'
      '    tb_ordem_servico.os_tabela_preco,'
      '    tb_ordem_servico.os_vendedor,'
      '    tb_ordem_servico.os_gera_financeiro,'
      '    tb_ordem_servico.os_comissao_tecnico,'
      '    tb_ordem_servico.os_comissao_vendedor,'
      '    tb_ordem_servico.os_tipo_servico,'
      '    tb_ordem_servico.os_limite_credito,'
      '    tb_ordem_servico.os_limite_disponivel,'
      '    tb_ordem_servico.os_limite_utilizado,'
      '    tb_ordem_servico.os_valor_recebido_credito,'
      '    tb_ordem_servico.os_caixa,'
      '    tb_tipo_servico.tps_descricao,'
      '    tb_ordem_servico.os_rsocial_nome,'
      '    tb_ordem_servico.os_fantasia_apelido,'
      '    tb_ordem_servico.os_endereco,'
      '    tb_ordem_servico.os_numero,'
      '    tb_ordem_servico.os_bairro,'
      '    tb_ordem_servico.os_cidade,'
      '    tb_ordem_servico.os_cnpj_cpf,'
      '    tb_ordem_servico.os_ie_rg,'
      '    tb_ordem_servico.os_telefone,'
      '    tb_ordem_servico.os_uf,'
      '    tb_ordem_servico.os_cep,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_tabela_preco.tbp_descricao,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla'
      'from tb_ordem_servico'
      
        '   left outer join tb_tecnico on (tb_ordem_servico.os_empresa = ' +
        'tb_tecnico.tec_empresa) and (tb_ordem_servico.os_tecnico = tb_te' +
        'cnico.tec_id)'
      
        '   left outer join tb_cliente on (tb_ordem_servico.os_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_ordem_servico.os_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_tipo_servico on (tb_ordem_servico.os_empre' +
        'sa = tb_tipo_servico.tps_empresa) and (tb_ordem_servico.os_tipo_' +
        'servico = tb_tipo_servico.tps_id)'
      
        '   left outer join tb_vendedor on (tb_ordem_servico.os_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_ordem_servico.os_vendedor = tb' +
        '_vendedor.vdr_id)'
      
        '   left outer join tb_tabela_preco on (tb_ordem_servico.os_empre' +
        'sa = tb_tabela_preco.tbp_empresa) and (tb_ordem_servico.os_tabel' +
        'a_preco = tb_tabela_preco.tbp_id)'
      
        '   left outer join tb_forma_pagto on (tb_ordem_servico.os_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_ordem_servico.os_forma_p' +
        'agto = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_ordem_servico.os_empresa = :os_empresa)'
      '   and '
      '      (tb_ordem_servico.os_dt_emissao = :os_dt_emissao)'
      '   )'
      'order by tb_ordem_servico.os_id desc')
    Left = 83
    Top = 104
    ParamData = <
      item
        Name = 'OS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OS_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_ORDEM_SERVICOOS_EMPRESA: TIntegerField
      FieldName = 'OS_EMPRESA'
      Origin = 'OS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_SERVICOOS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'OS_ID'
      Origin = 'OS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_SERVICOOS_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'OS_STATUS'
      Origin = 'OS_STATUS'
      Size = 1
    end
    object fdqryLISTA_ORDEM_SERVICOOS_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'OS_CLIENTE'
      Origin = 'OS_CLIENTE'
    end
    object fdqryLISTA_ORDEM_SERVICOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_SERVICOOS_TECNICO: TIntegerField
      DisplayLabel = 'T'#233'cnico'
      FieldName = 'OS_TECNICO'
      Origin = 'OS_TECNICO'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt.Emiss'#227'o'
      FieldName = 'OS_DT_EMISSAO'
      Origin = 'OS_DT_EMISSAO'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'OS_DT_LANCAMENTO'
      Origin = 'OS_DT_LANCAMENTO'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_DT_PREVISTA: TDateField
      DisplayLabel = 'Dt.Prevista'
      FieldName = 'OS_DT_PREVISTA'
      Origin = 'OS_DT_PREVISTA'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_HR_PREVISTA: TTimeField
      DisplayLabel = 'Hora Prevista'
      FieldName = 'OS_HR_PREVISTA'
      Origin = 'OS_HR_PREVISTA'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_DT_ENTREGA: TDateField
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'OS_DT_ENTREGA'
      Origin = 'OS_DT_ENTREGA'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_HR_ENTREGA: TTimeField
      DisplayLabel = 'Hora Entrega'
      FieldName = 'OS_HR_ENTREGA'
      Origin = 'OS_HR_ENTREGA'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'OS_USUARIO'
      Origin = 'OS_USUARIO'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'OS_VALOR_TOTAL'
      Origin = 'OS_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'OS_VALOR_DESCONTO'
      Origin = 'OS_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'OS_VALOR_ACRESCIMO'
      Origin = 'OS_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_TEMPO_PREVISTO: TIntegerField
      DisplayLabel = 'Tempo Previsto'
      FieldName = 'OS_TEMPO_PREVISTO'
      Origin = 'OS_TEMPO_PREVISTO'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_TEMPO_GASTO: TIntegerField
      DisplayLabel = 'Tempo Gasto'
      FieldName = 'OS_TEMPO_GASTO'
      Origin = 'OS_TEMPO_GASTO'
    end
    object fdqryLISTA_ORDEM_SERVICOTEC_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome'
      FieldName = 'TEC_NOME'
      Origin = 'TEC_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_SERVICOOS_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'OS_VALOR_COMISSAO'
      Origin = 'OS_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_VALOR_PROD_SERV: TBCDField
      DisplayLabel = 'Valor Prod/Serv'
      FieldName = 'OS_VALOR_PROD_SERV'
      Origin = 'OS_VALOR_PROD_SERV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'OS_FORMA_PAGTO'
      Origin = 'OS_FORMA_PAGTO'
    end
    object fdqryLISTA_ORDEM_SERVICOFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Forma Pagto'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_SERVICOOS_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Recebido Dinheiro'
      FieldName = 'OS_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'OS_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Recebido Cart'#227'o'
      FieldName = 'OS_VALOR_RECEBIDO_CARTAO'
      Origin = 'OS_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_VALOR_RECEBIDO_CHEQUE: TBCDField
      DisplayLabel = 'Recebido Cheque'
      FieldName = 'OS_VALOR_RECEBIDO_CHEQUE'
      Origin = 'OS_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Total Recebido'
      FieldName = 'OS_VALOR_TOTAL_RECEBIDO'
      Origin = 'OS_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_VALOR_TOTAL_RECEBER: TBCDField
      DisplayLabel = 'Total '#224' Receber'
      FieldName = 'OS_VALOR_TOTAL_RECEBER'
      Origin = 'OS_VALOR_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_OBSERVACAO: TBlobField
      FieldName = 'OS_OBSERVACAO'
      Origin = 'OS_OBSERVACAO'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_VALOR_SERVICO: TBCDField
      DisplayLabel = 'Valor Servi'#231'o'
      FieldName = 'OS_VALOR_SERVICO'
      Origin = 'OS_VALOR_SERVICO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_VALOR_PROD: TBCDField
      DisplayLabel = 'Valor Produto'
      FieldName = 'OS_VALOR_PROD'
      Origin = 'OS_VALOR_PROD'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_TABELA_PRECO: TIntegerField
      DisplayLabel = 'Tabela Pre'#231'o'
      FieldName = 'OS_TABELA_PRECO'
      Origin = 'OS_TABELA_PRECO'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'OS_VENDEDOR'
      Origin = 'OS_VENDEDOR'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_GERA_FINANCEIRO: TStringField
      DisplayLabel = 'Gera Financeiro'
      FieldName = 'OS_GERA_FINANCEIRO'
      Origin = 'OS_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryLISTA_ORDEM_SERVICOOS_COMISSAO_TECNICO: TBCDField
      DisplayLabel = 'Comiss'#227'o Tec(%)'
      FieldName = 'OS_COMISSAO_TECNICO'
      Origin = 'OS_COMISSAO_TECNICO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_COMISSAO_VENDEDOR: TBCDField
      DisplayLabel = 'Comiss'#227'o Vend(%)'
      FieldName = 'OS_COMISSAO_VENDEDOR'
      Origin = 'OS_COMISSAO_VENDEDOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_TIPO_SERVICO: TIntegerField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'OS_TIPO_SERVICO'
      Origin = 'OS_TIPO_SERVICO'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_LIMITE_CREDITO: TBCDField
      FieldName = 'OS_LIMITE_CREDITO'
      Origin = 'OS_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_LIMITE_DISPONIVEL: TBCDField
      FieldName = 'OS_LIMITE_DISPONIVEL'
      Origin = 'OS_LIMITE_DISPONIVEL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_LIMITE_UTILIZADO: TBCDField
      FieldName = 'OS_LIMITE_UTILIZADO'
      Origin = 'OS_LIMITE_UTILIZADO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_VALOR_RECEBIDO_CREDITO: TBCDField
      FieldName = 'OS_VALOR_RECEBIDO_CREDITO'
      Origin = 'OS_VALOR_RECEBIDO_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'OS_CAIXA'
      Origin = 'OS_CAIXA'
    end
    object fdqryLISTA_ORDEM_SERVICOTPS_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Tipo Servi'#231'o'
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_SERVICOVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_SERVICOTBP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Tablea Pre'#231'o'
      FieldName = 'TBP_DESCRICAO'
      Origin = 'TBP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_SERVICOOS_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Pedido Venda'
      FieldName = 'OS_PEDIDO_VENDA'
      Origin = 'OS_PEDIDO_VENDA'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_DT_FATURAMENTO: TDateField
      DisplayLabel = 'Dt. Faturamento'
      FieldName = 'OS_DT_FATURAMENTO'
      Origin = 'OS_DT_FATURAMENTO'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_RSOCIAL_NOME: TStringField
      FieldName = 'OS_RSOCIAL_NOME'
      Origin = 'OS_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_ORDEM_SERVICOOS_FANTASIA_APELIDO: TStringField
      FieldName = 'OS_FANTASIA_APELIDO'
      Origin = 'OS_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryLISTA_ORDEM_SERVICOOS_ENDERECO: TStringField
      FieldName = 'OS_ENDERECO'
      Origin = 'OS_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_ORDEM_SERVICOOS_NUMERO: TStringField
      FieldName = 'OS_NUMERO'
      Origin = 'OS_NUMERO'
      Size = 10
    end
    object fdqryLISTA_ORDEM_SERVICOOS_BAIRRO: TStringField
      FieldName = 'OS_BAIRRO'
      Origin = 'OS_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_ORDEM_SERVICOOS_CIDADE: TStringField
      FieldName = 'OS_CIDADE'
      Origin = 'OS_CIDADE'
      Size = 30
    end
    object fdqryLISTA_ORDEM_SERVICOOS_CNPJ_CPF: TStringField
      FieldName = 'OS_CNPJ_CPF'
      Origin = 'OS_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_ORDEM_SERVICOOS_IE_RG: TStringField
      FieldName = 'OS_IE_RG'
      Origin = 'OS_IE_RG'
      Size = 18
    end
    object fdqryLISTA_ORDEM_SERVICOOS_TELEFONE: TStringField
      FieldName = 'OS_TELEFONE'
      Origin = 'OS_TELEFONE'
    end
    object fdqryLISTA_ORDEM_SERVICOOS_UF: TStringField
      FieldName = 'OS_UF'
      Origin = 'OS_UF'
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICOOS_CEP: TStringField
      FieldName = 'OS_CEP'
      Origin = 'OS_CEP'
      Size = 10
    end
    object fdqryLISTA_ORDEM_SERVICOCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_ORDEM_SERVICOEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object fdqryTB_ORDEM_SERVICO: TFDQuery
    OnCalcFields = fdqryTB_ORDEM_SERVICOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select '
      '    tb_ordem_servico.os_empresa,'
      '    tb_ordem_servico.os_id,'
      '    tb_ordem_servico.os_status,'
      '    tb_ordem_servico.os_cliente,'
      '    tb_ordem_servico.os_tecnico,'
      '    tb_ordem_servico.os_dt_emissao,'
      '    tb_ordem_servico.os_dt_faturamento,'
      '    tb_ordem_servico.os_dt_lancamento,'
      '    tb_ordem_servico.os_dt_prevista,'
      '    tb_ordem_servico.os_hr_prevista,'
      '    tb_ordem_servico.os_dt_entrega,'
      '    tb_ordem_servico.os_hr_entrega,'
      '    tb_ordem_servico.os_usuario,'
      '    tb_ordem_servico.os_valor_total,'
      '    tb_ordem_servico.os_valor_desconto,'
      '    tb_ordem_servico.os_valor_acrescimo,'
      '    tb_ordem_servico.os_tempo_previsto,'
      '    tb_ordem_servico.os_tempo_gasto,'
      '    tb_ordem_servico.os_valor_prod_serv,'
      '    tb_ordem_servico.os_forma_pagto,'
      '    tb_ordem_servico.os_valor_recebido_dinheiro,'
      '    tb_ordem_servico.os_valor_recebido_cartao,'
      '    tb_ordem_servico.os_valor_recebido_cheque,'
      '    tb_ordem_servico.os_valor_recebido_credito,'
      '    tb_ordem_servico.os_caixa,'
      '    tb_ordem_servico.os_valor_total_recebido,'
      '    tb_ordem_servico.os_valor_total_receber,'
      '    tb_ordem_servico.os_valor_comissao,'
      '    tb_ordem_servico.os_valor_comissao_vend,'
      '    tb_ordem_servico.os_limite_credito,'
      '    tb_ordem_servico.os_limite_disponivel,'
      '    tb_ordem_servico.os_limite_utilizado,'
      '    tb_ordem_servico.os_observacao,'
      '    tb_ordem_servico.os_valor_servico,'
      '    tb_ordem_servico.os_valor_prod,'
      '    tb_ordem_servico.os_pedido_venda,'
      '    tb_ordem_servico.os_tabela_preco,'
      '    tb_ordem_servico.os_vendedor,'
      '    tb_ordem_servico.os_gera_financeiro,'
      '    tb_ordem_servico.os_comissao_tecnico,'
      '    tb_ordem_servico.os_comissao_vendedor,'
      '    tb_ordem_servico.os_tipo_servico,'
      '    tb_ordem_servico.os_iss_perc,'
      '    tb_ordem_servico.os_iss_valor,'
      '    tb_ordem_servico.os_rsocial_nome,'
      '    tb_ordem_servico.os_fantasia_apelido,'
      '    tb_ordem_servico.os_endereco,'
      '    tb_ordem_servico.os_numero,'
      '    tb_ordem_servico.os_bairro,'
      '    tb_ordem_servico.os_cidade,'
      '    tb_ordem_servico.os_cnpj_cpf,'
      '    tb_ordem_servico.os_ie_rg,'
      '    tb_ordem_servico.os_telefone,'
      '    tb_ordem_servico.os_uf,'
      '    tb_ordem_servico.os_cep'
      'from tb_ordem_servico'
      'where '
      '   ('
      '      (tb_ordem_servico.os_empresa = :os_empresa)'
      '   and '
      '      (tb_ordem_servico.os_id = :os_id)'
      '   )')
    Left = 288
    Top = 104
    ParamData = <
      item
        Name = 'OS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OS_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ORDEM_SERVICOOS_EMPRESA: TIntegerField
      FieldName = 'OS_EMPRESA'
      Origin = 'OS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_SERVICOOS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'OS_ID'
      Origin = 'OS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_SERVICOOS_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'OS_STATUS'
      Origin = 'OS_STATUS'
      Size = 1
    end
    object fdqryTB_ORDEM_SERVICOOS_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'OS_CLIENTE'
      Origin = 'OS_CLIENTE'
    end
    object fdqryTB_ORDEM_SERVICOOS_TECNICO: TIntegerField
      DisplayLabel = 'T'#233'cnico'
      FieldName = 'OS_TECNICO'
      Origin = 'OS_TECNICO'
    end
    object fdqryTB_ORDEM_SERVICOOS_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'OS_DT_EMISSAO'
      Origin = 'OS_DT_EMISSAO'
    end
    object fdqryTB_ORDEM_SERVICOOS_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Lan'#231'amento'
      FieldName = 'OS_DT_LANCAMENTO'
      Origin = 'OS_DT_LANCAMENTO'
    end
    object fdqryTB_ORDEM_SERVICOOS_DT_PREVISTA: TDateField
      DisplayLabel = 'Data Prevista'
      FieldName = 'OS_DT_PREVISTA'
      Origin = 'OS_DT_PREVISTA'
    end
    object fdqryTB_ORDEM_SERVICOOS_HR_PREVISTA: TTimeField
      DisplayLabel = 'Hora Prevista'
      FieldName = 'OS_HR_PREVISTA'
      Origin = 'OS_HR_PREVISTA'
    end
    object fdqryTB_ORDEM_SERVICOOS_DT_ENTREGA: TDateField
      DisplayLabel = 'Data Entrega'
      FieldName = 'OS_DT_ENTREGA'
      Origin = 'OS_DT_ENTREGA'
    end
    object fdqryTB_ORDEM_SERVICOOS_HR_ENTREGA: TTimeField
      DisplayLabel = 'Hora Entrega'
      FieldName = 'OS_HR_ENTREGA'
      Origin = 'OS_HR_ENTREGA'
    end
    object fdqryTB_ORDEM_SERVICOOS_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'OS_USUARIO'
      Origin = 'OS_USUARIO'
    end
    object fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor total'
      FieldName = 'OS_VALOR_TOTAL'
      Origin = 'OS_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'OS_VALOR_DESCONTO'
      Origin = 'OS_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'OS_VALOR_ACRESCIMO'
      Origin = 'OS_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_TEMPO_PREVISTO: TIntegerField
      DisplayLabel = 'Tempo Previsto'
      FieldName = 'OS_TEMPO_PREVISTO'
      Origin = 'OS_TEMPO_PREVISTO'
    end
    object fdqryTB_ORDEM_SERVICOOS_TEMPO_GASTO: TIntegerField
      DisplayLabel = 'Tempo Gasto'
      FieldName = 'OS_TEMPO_GASTO'
      Origin = 'OS_TEMPO_GASTO'
    end
    object fdqryTB_ORDEM_SERVICOOS_VALOR_PROD_SERV: TBCDField
      DisplayLabel = 'Valor Prod / Serv'
      FieldName = 'OS_VALOR_PROD_SERV'
      Origin = 'OS_VALOR_PROD_SERV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOFC_TOTAL_PROD_SERV: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_PROD_SERV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_ORDEM_SERVICOFC_TOTAL_DESC: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_DESC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_ORDEM_SERVICOFC_TOTAL_ACREC: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_ACREC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_ORDEM_SERVICOFC_TOTAL_OS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_OS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_ORDEM_SERVICOFC_VALOR_COMISSAO_TEC: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_COMISSAO_TEC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_ORDEM_SERVICOFC_TOTAL_FINANCEIRO: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_FINANCEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_ORDEM_SERVICOOS_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'Forma Pagamento'
      FieldName = 'OS_FORMA_PAGTO'
      Origin = 'OS_FORMA_PAGTO'
    end
    object fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Recebido em Dinheiro'
      FieldName = 'OS_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'OS_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Valor Recebido no Cart'#227'o'
      FieldName = 'OS_VALOR_RECEBIDO_CARTAO'
      Origin = 'OS_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL_RECEBER: TBCDField
      DisplayLabel = 'Total '#224' Receber'
      FieldName = 'OS_VALOR_TOTAL_RECEBER'
      Origin = 'OS_VALOR_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Total Recebido'
      FieldName = 'OS_VALOR_TOTAL_RECEBIDO'
      Origin = 'OS_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOFC_VALOR_TOTAL_RECEBIDO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_ORDEM_SERVICOFC_VALOR_RECEBIDO_CHEQUE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_ORDEM_SERVICOFC_TOTAL_RECEBER: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_ORDEM_SERVICOFC_VALOR_RECEBER_APRAZO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_CHEQUE: TBCDField
      DisplayLabel = 'Total Recebido em Cheque'
      FieldName = 'OS_VALOR_RECEBIDO_CHEQUE'
      Origin = 'OS_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'OS_VALOR_COMISSAO'
      Origin = 'OS_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOFC_TOTAL_PROD: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_PROD'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_ORDEM_SERVICOFC_TOTAL_SERV: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_SERV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_ORDEM_SERVICOOS_OBSERVACAO: TBlobField
      FieldName = 'OS_OBSERVACAO'
      Origin = 'OS_OBSERVACAO'
    end
    object fdqryTB_ORDEM_SERVICOOS_VALOR_SERVICO: TBCDField
      DisplayLabel = 'Valor Servi'#231'o'
      FieldName = 'OS_VALOR_SERVICO'
      Origin = 'OS_VALOR_SERVICO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_VALOR_PROD: TBCDField
      DisplayLabel = 'Valor Produtos'
      FieldName = 'OS_VALOR_PROD'
      Origin = 'OS_VALOR_PROD'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Pedido Venda'
      FieldName = 'OS_PEDIDO_VENDA'
      Origin = 'OS_PEDIDO_VENDA'
    end
    object fdqryTB_ORDEM_SERVICOOS_TABELA_PRECO: TIntegerField
      DisplayLabel = 'Tabela de Pre'#231'o'
      FieldName = 'OS_TABELA_PRECO'
      Origin = 'OS_TABELA_PRECO'
    end
    object fdqryTB_ORDEM_SERVICOOS_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'OS_VENDEDOR'
      Origin = 'OS_VENDEDOR'
    end
    object fdqryTB_ORDEM_SERVICOOS_GERA_FINANCEIRO: TStringField
      DisplayLabel = 'Gera Financeiro'
      FieldName = 'OS_GERA_FINANCEIRO'
      Origin = 'OS_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryTB_ORDEM_SERVICOOS_COMISSAO_TECNICO: TBCDField
      DisplayLabel = 'Comiss'#227'o T'#233'cnico (%)'
      FieldName = 'OS_COMISSAO_TECNICO'
      Origin = 'OS_COMISSAO_TECNICO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_COMISSAO_VENDEDOR: TBCDField
      DisplayLabel = 'Comiss'#227'o Vendedor (%)'
      FieldName = 'OS_COMISSAO_VENDEDOR'
      Origin = 'OS_COMISSAO_VENDEDOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_TIPO_SERVICO: TIntegerField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'OS_TIPO_SERVICO'
      Origin = 'OS_TIPO_SERVICO'
    end
    object fdqryTB_ORDEM_SERVICOOS_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'OS_LIMITE_CREDITO'
      Origin = 'OS_LIMITE_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_LIMITE_DISPONIVEL: TBCDField
      DisplayLabel = 'Limite Dispon'#237'vel'
      DisplayWidth = 19
      FieldName = 'OS_LIMITE_DISPONIVEL'
      Origin = 'OS_LIMITE_DISPONIVEL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_LIMITE_UTILIZADO: TBCDField
      DisplayLabel = 'Limite Utilizado'
      FieldName = 'OS_LIMITE_UTILIZADO'
      Origin = 'OS_LIMITE_UTILIZADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_VALOR_RECEBIDO_CREDITO: TBCDField
      DisplayLabel = 'Valor Recebido Cr'#233'dito'
      FieldName = 'OS_VALOR_RECEBIDO_CREDITO'
      Origin = 'OS_VALOR_RECEBIDO_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'OS_CAIXA'
      Origin = 'OS_CAIXA'
    end
    object fdqryTB_ORDEM_SERVICOOS_DT_FATURAMENTO: TDateField
      DisplayLabel = 'Dt. Faturamento'
      FieldName = 'OS_DT_FATURAMENTO'
      Origin = 'OS_DT_FATURAMENTO'
    end
    object fdqryTB_ORDEM_SERVICOFC_VALOR_COMISSAO_VEND: TCurrencyField
      DisplayLabel = 'Vlr Comiss'#227'o Vend.'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_COMISSAO_VEND'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_ORDEM_SERVICOOS_VALOR_COMISSAO_VEND: TBCDField
      FieldName = 'OS_VALOR_COMISSAO_VEND'
      Origin = 'OS_VALOR_COMISSAO_VEND'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOFC_VALOR_ISS: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ISS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_ORDEM_SERVICOOS_ISS_PERC: TBCDField
      FieldName = 'OS_ISS_PERC'
      Origin = 'OS_ISS_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_ISS_VALOR: TBCDField
      FieldName = 'OS_ISS_VALOR'
      Origin = 'OS_ISS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_RSOCIAL_NOME: TStringField
      FieldName = 'OS_RSOCIAL_NOME'
      Origin = 'OS_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryTB_ORDEM_SERVICOOS_FANTASIA_APELIDO: TStringField
      FieldName = 'OS_FANTASIA_APELIDO'
      Origin = 'OS_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryTB_ORDEM_SERVICOOS_ENDERECO: TStringField
      FieldName = 'OS_ENDERECO'
      Origin = 'OS_ENDERECO'
      Size = 100
    end
    object fdqryTB_ORDEM_SERVICOOS_NUMERO: TStringField
      FieldName = 'OS_NUMERO'
      Origin = 'OS_NUMERO'
      Size = 10
    end
    object fdqryTB_ORDEM_SERVICOOS_BAIRRO: TStringField
      FieldName = 'OS_BAIRRO'
      Origin = 'OS_BAIRRO'
      Size = 50
    end
    object fdqryTB_ORDEM_SERVICOOS_CIDADE: TStringField
      FieldName = 'OS_CIDADE'
      Origin = 'OS_CIDADE'
      Size = 30
    end
    object fdqryTB_ORDEM_SERVICOOS_CNPJ_CPF: TStringField
      FieldName = 'OS_CNPJ_CPF'
      Origin = 'OS_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_ORDEM_SERVICOOS_IE_RG: TStringField
      FieldName = 'OS_IE_RG'
      Origin = 'OS_IE_RG'
      Size = 18
    end
    object fdqryTB_ORDEM_SERVICOOS_TELEFONE: TStringField
      FieldName = 'OS_TELEFONE'
      Origin = 'OS_TELEFONE'
    end
    object fdqryTB_ORDEM_SERVICOOS_UF: TStringField
      FieldName = 'OS_UF'
      Origin = 'OS_UF'
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICOOS_CEP: TStringField
      FieldName = 'OS_CEP'
      Origin = 'OS_CEP'
      Size = 10
    end
  end
  object dsLISTA_ORDEM_SERVICO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORDEM_SERVICO
    Left = 83
    Top = 153
  end
  object dsTB_ORDEM_SERVICO: TDataSource
    DataSet = fdqryTB_ORDEM_SERVICO
    Left = 288
    Top = 153
  end
  object fdqryLISTA_ORDEM_SERVICO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select '
      '    tb_ordem_servico_item.osi_empresa,'
      '    tb_ordem_servico_item.osi_ordem_servico,'
      '    tb_ordem_servico_item.osi_sequencia,'
      '    tb_ordem_servico_item.osi_produto,'
      '    tb_ordem_servico_item.osi_produto_pai,'
      '    tb_ordem_servico_item.osi_descricao,'
      '    tb_ordem_servico_item.osi_quantidade,'
      '    tb_ordem_servico_item.osi_unidade,'
      '    tb_ordem_servico_item.osi_valor_unitario,'
      '    tb_ordem_servico_item.osi_valor_desconto,'
      '    tb_ordem_servico_item.osi_valor_acrescimo,'
      '    tb_ordem_servico_item.osi_valor_total,'
      '    tb_ordem_servico_item.osi_valor_sub_total,'
      '    tb_ordem_servico_item.osi_tipo_produto,'
      '    tb_ordem_servico_item.osi_observacao,'
      '    tb_ordem_servico_item.osi_comissao_perc,'
      '    tb_ordem_servico_item.osi_comissao_valor,'
      '    tb_ordem_servico_item.osi_comissao_vend,'
      '    tb_ordem_servico_item.osi_comissao_valor_vend,'
      '    tb_ordem_servico_item.osi_tecnico,'
      '    tb_ordem_servico_item.osi_vendedor,'
      '    tb_ordem_servico_item.osi_tipo_servico,'
      '    tb_ordem_servico_item.osi_peca_cliente,'
      '    tb_ordem_servico_item.osi_setor_mov,'
      '    tb_ordem_servico_item.osi_selecionado,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_cod_barras,'
      '    tb_produto.prd_local,'
      '    tb_peca_cliente.pca_descricao,'
      '    tb_peca_cliente.pca_numero_serie,'
      '    tb_tipo_servico.tps_descricao,'
      '    tb_tecnico.tec_nome,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      
        '    coalesce(tb_ordem_servico_item.osi_medidas_setor, '#39#39') as osi' +
        '_medidas_setor,'
      
        '    (tb_tipo_movimento.tipm_descricao || '#39' '#39' || coalesce(tb_orde' +
        'm_servico_item.osi_medidas_setor, '#39#39')) as tipm_descricao'
      'from tb_ordem_servico_item'
      
        '   left outer join tb_produto on (tb_ordem_servico_item.osi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_ordem_servico_item.osi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_peca_cliente on (tb_ordem_servico_item.osi' +
        '_empresa = tb_peca_cliente.pca_empresa) and (tb_ordem_servico_it' +
        'em.osi_peca_cliente = tb_peca_cliente.pca_id)'
      
        '   left outer join tb_tipo_servico on (tb_ordem_servico_item.osi' +
        '_empresa = tb_tipo_servico.tps_empresa) and (tb_ordem_servico_it' +
        'em.osi_tipo_servico = tb_tipo_servico.tps_id)'
      
        '   left outer join tb_tecnico on (tb_ordem_servico_item.osi_empr' +
        'esa = tb_tecnico.tec_empresa) and (tb_ordem_servico_item.osi_tec' +
        'nico = tb_tecnico.tec_id)'
      
        '   left outer join tb_vendedor on (tb_ordem_servico_item.osi_emp' +
        'resa = tb_vendedor.vdr_empresa) and (tb_ordem_servico_item.osi_t' +
        'ecnico = tb_vendedor.vdr_id)'
      
        '   left outer join tb_tipo_movimento on (tb_ordem_servico_item.o' +
        'si_empresa = tb_tipo_movimento.tipm_empresa) and (tb_ordem_servi' +
        'co_item.osi_setor_mov = tb_tipo_movimento.tipm_id)'
      'where '
      '   ('
      '      (tb_ordem_servico_item.osi_empresa = :osi_empresa)'
      '   and '
      
        '      (tb_ordem_servico_item.osi_ordem_servico = :osi_ordem_serv' +
        'ico)'
      '   )'
      'order by tb_ordem_servico_item.osi_sequencia')
    Left = 83
    Top = 202
    ParamData = <
      item
        Name = 'OSI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OSI_ORDEM_SERVICO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_EMPRESA: TIntegerField
      FieldName = 'OSI_EMPRESA'
      Origin = 'OSI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_ORDEM_SERVICO: TIntegerField
      FieldName = 'OSI_ORDEM_SERVICO'
      Origin = 'OSI_ORDEM_SERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'OSI_SEQUENCIA'
      Origin = 'OSI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'd. Prod/Serv'
      FieldName = 'OSI_PRODUTO'
      Origin = 'OSI_PRODUTO'
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Item O.S.'
      FieldName = 'OSI_DESCRICAO'
      Origin = 'OSI_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'OSI_QUANTIDADE'
      Origin = 'OSI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'OSI_UNIDADE'
      Origin = 'OSI_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Vlr.Unit'#225'rio'
      FieldName = 'OSI_VALOR_UNITARIO'
      Origin = 'OSI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Vlr.Desconto'
      FieldName = 'OSI_VALOR_DESCONTO'
      Origin = 'OSI_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Vlr.Acr'#233'scimo'
      FieldName = 'OSI_VALOR_ACRESCIMO'
      Origin = 'OSI_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'OSI_VALOR_TOTAL'
      Origin = 'OSI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_VALOR_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'OSI_VALOR_SUB_TOTAL'
      Origin = 'OSI_VALOR_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'OSI_TIPO_PRODUTO'
      Origin = 'OSI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_COMISSAO_PERC: TBCDField
      DisplayLabel = 'Comiss'#227'o (%)'
      FieldName = 'OSI_COMISSAO_PERC'
      Origin = 'OSI_COMISSAO_PERC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_COMISSAO_VALOR: TBCDField
      DisplayLabel = 'Comiss'#227'o T'#233'c.'
      FieldName = 'OSI_COMISSAO_VALOR'
      Origin = 'OSI_COMISSAO_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto/Servi'#231'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMPRD_LOCAL: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Local'
      FieldName = 'PRD_LOCAL'
      Origin = 'PRD_LOCAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_OBSERVACAO: TMemoField
      FieldName = 'OSI_OBSERVACAO'
      Origin = 'OSI_OBSERVACAO'
      BlobType = ftMemo
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_PRODUTO_PAI: TIntegerField
      DisplayLabel = 'Produto Pai'
      FieldName = 'OSI_PRODUTO_PAI'
      Origin = 'OSI_PRODUTO_PAI'
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_TECNICO: TIntegerField
      DisplayLabel = 'T'#233'cnico'
      FieldName = 'OSI_TECNICO'
      Origin = 'OSI_TECNICO'
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_TIPO_SERVICO: TIntegerField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'OSI_TIPO_SERVICO'
      Origin = 'OSI_TIPO_SERVICO'
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_PECA_CLIENTE: TIntegerField
      DisplayLabel = 'Pe'#231'a'
      FieldName = 'OSI_PECA_CLIENTE'
      Origin = 'OSI_PECA_CLIENTE'
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMPCA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Pe'#231'a'
      FieldName = 'PCA_DESCRICAO'
      Origin = 'PCA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMPCA_NUMERO_SERIE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nr S'#233'rie Pe'#231'a'
      FieldName = 'PCA_NUMERO_SERIE'
      Origin = 'PCA_NUMERO_SERIE'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMTPS_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Tipo Servi'#231'o'
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMTEC_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome T'#233'cnico'
      FieldName = 'TEC_NOME'
      Origin = 'TEC_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_COMISSAO_VALOR_VEND: TBCDField
      DisplayLabel = 'Comiss'#227'o Vend.'
      FieldName = 'OSI_COMISSAO_VALOR_VEND'
      Origin = 'OSI_COMISSAO_VALOR_VEND'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_COMISSAO_VEND: TBCDField
      DisplayLabel = 'Comiss'#227'o (%)'
      FieldName = 'OSI_COMISSAO_VEND'
      Origin = 'OSI_COMISSAO_VEND'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'OSI_VENDEDOR'
      Origin = 'OSI_VENDEDOR'
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_SETOR_MOV: TIntegerField
      FieldName = 'OSI_SETOR_MOV'
      Origin = 'OSI_SETOR_MOV'
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMTIPM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Setor Descri'#231#227'o'
      FieldName = 'TIPM_DESCRICAO'
      Origin = 'TIPM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_SELECIONADO: TStringField
      FieldName = 'OSI_SELECIONADO'
      Origin = 'OSI_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_ORDEM_SERVICO_ITEMOSI_MEDIDAS_SETOR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'OSI_MEDIDAS_SETOR'
      Origin = 'OSI_MEDIDAS_SETOR'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_ORDEM_SERVICO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORDEM_SERVICO_ITEM
    Left = 83
    Top = 250
  end
  object dsTB_ORDEM_SERVICO_ITEM: TDataSource
    DataSet = fdqryTB_ORDEM_SERVICO_ITEM
    Left = 288
    Top = 250
  end
  object fdqryTB_ORDEM_SERVICO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select '
      '    tb_ordem_servico_item.osi_empresa,'
      '    tb_ordem_servico_item.osi_ordem_servico,'
      '    tb_ordem_servico_item.osi_sequencia,'
      '    tb_ordem_servico_item.osi_produto,'
      '    tb_ordem_servico_item.osi_produto_pai,'
      '    tb_ordem_servico_item.osi_descricao,'
      '    tb_ordem_servico_item.osi_quantidade,'
      '    tb_ordem_servico_item.osi_unidade,'
      '    tb_ordem_servico_item.osi_valor_unitario,'
      '    tb_ordem_servico_item.osi_valor_desconto,'
      '    tb_ordem_servico_item.osi_valor_acrescimo,'
      '    tb_ordem_servico_item.osi_valor_total,'
      '    tb_ordem_servico_item.osi_valor_sub_total,'
      '    tb_ordem_servico_item.osi_tipo_produto,'
      '    tb_ordem_servico_item.osi_observacao,'
      '    tb_ordem_servico_item.osi_comissao_perc,'
      '    tb_ordem_servico_item.osi_comissao_valor,'
      '    tb_ordem_servico_item.osi_calcula_comissao,'
      '    tb_ordem_servico_item.osi_tecnico,'
      '    tb_ordem_servico_item.osi_vendedor,'
      '    tb_ordem_servico_item.osi_comissao_vend,'
      '    tb_ordem_servico_item.osi_comissao_valor_vend,'
      '    tb_ordem_servico_item.osi_tipo_servico,'
      '    tb_ordem_servico_item.osi_peca_cliente,'
      '    tb_ordem_servico_item.osi_setor_mov,'
      '    tb_ordem_servico_item.osi_selecionado,'
      '    tb_ordem_servico_item.osi_medidas_setor'
      'from tb_ordem_servico_item'
      'where '
      '   ('
      '      (tb_ordem_servico_item.osi_empresa = :osi_empresa)'
      '   and '
      
        '      (tb_ordem_servico_item.osi_ordem_servico = :osi_ordem_serv' +
        'ico)'
      '   and '
      '      (tb_ordem_servico_item.osi_sequencia = :osi_sequencia)'
      '   )')
    Left = 288
    Top = 202
    ParamData = <
      item
        Name = 'OSI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OSI_ORDEM_SERVICO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OSI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_EMPRESA: TIntegerField
      FieldName = 'OSI_EMPRESA'
      Origin = 'OSI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_ORDEM_SERVICO: TIntegerField
      DisplayLabel = 'Ordem Servi'#231'o'
      FieldName = 'OSI_ORDEM_SERVICO'
      Origin = 'OSI_ORDEM_SERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequ'#234'ncia'
      FieldName = 'OSI_SEQUENCIA'
      Origin = 'OSI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'OSI_PRODUTO'
      Origin = 'OSI_PRODUTO'
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Item'
      FieldName = 'OSI_DESCRICAO'
      Origin = 'OSI_DESCRICAO'
      Size = 100
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'OSI_QUANTIDADE'
      Origin = 'OSI_QUANTIDADE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 6
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'OSI_UNIDADE'
      Origin = 'OSI_UNIDADE'
      Size = 3
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'OSI_VALOR_UNITARIO'
      Origin = 'OSI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'OSI_VALOR_DESCONTO'
      Origin = 'OSI_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'OSI_VALOR_ACRESCIMO'
      Origin = 'OSI_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'OSI_VALOR_TOTAL'
      Origin = 'OSI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_VALOR_SUB_TOTAL: TBCDField
      DisplayLabel = 'Valor Sub Total'
      FieldName = 'OSI_VALOR_SUB_TOTAL'
      Origin = 'OSI_VALOR_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'OSI_TIPO_PRODUTO'
      Origin = 'OSI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OSI_OBSERVACAO'
      Origin = 'OSI_OBSERVACAO'
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_PERC: TBCDField
      DisplayLabel = 'Comiss'#227'o (%)'
      FieldName = 'OSI_COMISSAO_PERC'
      Origin = 'OSI_COMISSAO_PERC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_VALOR: TBCDField
      DisplayLabel = 'Valor da Comiss'#227'o'
      FieldName = 'OSI_COMISSAO_VALOR'
      Origin = 'OSI_COMISSAO_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_PRODUTO_PAI: TIntegerField
      DisplayLabel = 'Produto Pai'
      FieldName = 'OSI_PRODUTO_PAI'
      Origin = 'OSI_PRODUTO_PAI'
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_TECNICO: TIntegerField
      DisplayLabel = 'Tecnico'
      FieldName = 'OSI_TECNICO'
      Origin = 'OSI_TECNICO'
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_TIPO_SERVICO: TIntegerField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'OSI_TIPO_SERVICO'
      Origin = 'OSI_TIPO_SERVICO'
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_PECA_CLIENTE: TIntegerField
      DisplayLabel = 'Pe'#231'a'
      FieldName = 'OSI_PECA_CLIENTE'
      Origin = 'OSI_PECA_CLIENTE'
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_CALCULA_COMISSAO: TStringField
      DisplayLabel = 'Calcula Comiss'#227'o'
      FieldName = 'OSI_CALCULA_COMISSAO'
      Origin = 'OSI_CALCULA_COMISSAO'
      Size = 1
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'OSI_VENDEDOR'
      Origin = 'OSI_VENDEDOR'
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_VEND: TBCDField
      DisplayLabel = 'Comiss'#227'o Vendedor(%)'
      FieldName = 'OSI_COMISSAO_VEND'
      Origin = 'OSI_COMISSAO_VEND'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_COMISSAO_VALOR_VEND: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o Vendedor'
      FieldName = 'OSI_COMISSAO_VALOR_VEND'
      Origin = 'OSI_COMISSAO_VALOR_VEND'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_SETOR_MOV: TIntegerField
      FieldName = 'OSI_SETOR_MOV'
      Origin = 'OSI_SETOR_MOV'
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_SELECIONADO: TStringField
      FieldName = 'OSI_SELECIONADO'
      Origin = 'OSI_SELECIONADO'
      Size = 1
    end
    object fdqryTB_ORDEM_SERVICO_ITEMOSI_MEDIDAS_SETOR: TStringField
      FieldName = 'OSI_MEDIDAS_SETOR'
      Origin = 'OSI_MEDIDAS_SETOR'
    end
  end
  object fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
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
      '      (tb_cheque_recebido.chr_origem = '#39'O.S'#39')'
      '   and '
      '      (tb_cheque_recebido.chr_id_origem = :ordem_servico)'
      '   )'
      'order by tb_cheque_recebido.chr_id')
    Left = 288
    Top = 351
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORDEM_SERVICO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ID: TIntegerField
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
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
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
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
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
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
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDOEMT_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMT_RSOCIAL_NOME'
      Origin = 'EMT_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_dt_vencimento,   '
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_valor,    '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'O.S'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :ordem_servico)'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 83
    Top = 301
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORDEM_SERVICO'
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
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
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
  end
  object dsLISTA_CHEQUE_RECEBIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_RECEBIDO
    Left = 288
    Top = 301
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 83
    Top = 351
  end
  object fdqryTB_ORDEM_SERVICO_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select *'
      'from tb_ordem_servico_conf'
      'where '
      '   ('
      '      (tb_ordem_servico_conf.osc_empresa = :osc_empresa)'
      '   )')
    Left = 460
    Top = 104
    ParamData = <
      item
        Name = 'OSC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_ORDEM_SERVICO_CONFOSC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'OSC_EMPRESA'
      Origin = 'OSC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORDEM_SERVICO_CONFOSC_MOV_ESTOQUE: TStringField
      DisplayLabel = 'Movimentar Estoque'
      FieldName = 'OSC_MOV_ESTOQUE'
      Origin = 'OSC_MOV_ESTOQUE'
      Size = 1
    end
    object fdqryTB_ORDEM_SERVICO_CONFOSC_GERAR_FINANCEIRO: TStringField
      DisplayLabel = 'Gerar Financeiro'
      FieldName = 'OSC_GERAR_FINANCEIRO'
      Origin = 'OSC_GERAR_FINANCEIRO'
      Size = 1
    end
    object fdqryTB_ORDEM_SERVICO_CONFOSC_GERAR_PEDIDO_VENDA: TStringField
      DisplayLabel = 'Gerar Pedido Venda'
      FieldName = 'OSC_GERAR_PEDIDO_VENDA'
      Origin = 'OSC_GERAR_PEDIDO_VENDA'
      Size = 1
    end
    object fdqryTB_ORDEM_SERVICO_CONFOSC_ESTOQUE_PROD_ACABADO: TStringField
      DisplayLabel = 'Estoque Produto Acabado'
      FieldName = 'OSC_ESTOQUE_PROD_ACABADO'
      Origin = 'OSC_ESTOQUE_PROD_ACABADO'
      Size = 1
    end
    object fdqryTB_ORDEM_SERVICO_CONFOSC_ESTOQUE_PROD_COMPOSICAO: TStringField
      DisplayLabel = 'Estoque Produto Composi'#231#227'o'
      FieldName = 'OSC_ESTOQUE_PROD_COMPOSICAO'
      Origin = 'OSC_ESTOQUE_PROD_COMPOSICAO'
      Size = 1
    end
    object fdqryTB_ORDEM_SERVICO_CONFOSC_ESTOQUE_PROD_NORMAL: TStringField
      DisplayLabel = 'Estoque Produto Normal'
      FieldName = 'OSC_ESTOQUE_PROD_NORMAL'
      Origin = 'OSC_ESTOQUE_PROD_NORMAL'
      Size = 1
    end
    object fdqryTB_ORDEM_SERVICO_CONFOSC_TIPO_IMPRESSAO: TStringField
      DisplayLabel = 'Tipo Impress'#227'o'
      FieldName = 'OSC_TIPO_IMPRESSAO'
      Origin = 'OSC_TIPO_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_ORDEM_SERVICO_CONFOSC_ARQUIVO_IMPRESSAO: TStringField
      DisplayLabel = 'Arquivo Impress'#227'o'
      FieldName = 'OSC_ARQUIVO_IMPRESSAO'
      Origin = 'OSC_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object fdqryTB_ORDEM_SERVICO_CONFOSC_FATURAR_INDIVIDUAL: TStringField
      DisplayLabel = 'Faturar Individual'
      FieldName = 'OSC_FATURAR_INDIVIDUAL'
      Origin = 'OSC_FATURAR_INDIVIDUAL'
      Size = 1
    end
    object fdqryTB_ORDEM_SERVICO_CONFOSC_FATURAR_POR_SETOR: TStringField
      FieldName = 'OSC_FATURAR_POR_SETOR'
      Origin = 'OSC_FATURAR_POR_SETOR'
      Size = 1
    end
    object fdqryTB_ORDEM_SERVICO_CONFOSC_DIAS1: TIntegerField
      Alignment = taCenter
      FieldName = 'OSC_DIAS1'
      Origin = 'OSC_DIAS1'
    end
    object fdqryTB_ORDEM_SERVICO_CONFOSC_DIAS2: TIntegerField
      Alignment = taCenter
      FieldName = 'OSC_DIAS2'
      Origin = 'OSC_DIAS2'
    end
    object fdqryTB_ORDEM_SERVICO_CONFOSC_DIAS3: TIntegerField
      Alignment = taCenter
      FieldName = 'OSC_DIAS3'
      Origin = 'OSC_DIAS3'
    end
    object fdqryTB_ORDEM_SERVICO_CONFOSC_ARQUIVO_IMP_BALANCA: TStringField
      FieldName = 'OSC_ARQUIVO_IMP_BALANCA'
      Origin = 'OSC_ARQUIVO_IMP_BALANCA'
      Size = 255
    end
  end
  object dsTB_ORDEM_SERVICO_CONF: TDataSource
    DataSet = fdqryTB_ORDEM_SERVICO_CONF
    Left = 460
    Top = 153
  end
  object fdqryIMPRIMIR_OS_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select '
      '    tb_ordem_servico_item.osi_empresa,'
      '    tb_ordem_servico_item.osi_ordem_servico,'
      '    tb_ordem_servico_item.osi_sequencia,'
      '    tb_ordem_servico_item.osi_produto,'
      '    tb_ordem_servico_item.osi_produto_pai,'
      '    tb_ordem_servico_item.osi_descricao,'
      '    tb_ordem_servico_item.osi_quantidade,'
      '    tb_ordem_servico_item.osi_unidade,'
      '    tb_ordem_servico_item.osi_valor_unitario,'
      '    tb_ordem_servico_item.osi_valor_desconto,'
      '    tb_ordem_servico_item.osi_valor_acrescimo,'
      '    tb_ordem_servico_item.osi_valor_total,'
      '    tb_ordem_servico_item.osi_valor_sub_total,'
      '    tb_ordem_servico_item.osi_tipo_produto,'
      '    tb_ordem_servico_item.osi_observacao,'
      '    tb_ordem_servico_item.osi_comissao_perc,'
      '    tb_ordem_servico_item.osi_comissao_valor,'
      '    tb_ordem_servico_item.osi_comissao_vend,'
      '    tb_ordem_servico_item.osi_comissao_valor_vend,'
      '    tb_ordem_servico_item.osi_tecnico,'
      '    tb_ordem_servico_item.osi_vendedor,'
      '    tb_ordem_servico_item.osi_tipo_servico,'
      '    tb_ordem_servico_item.osi_peca_cliente,'
      '    tb_ordem_servico_item.osi_medidas_setor,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_cod_barras,'
      '    tb_produto.prd_local,'
      '    tb_peca_cliente.pca_descricao,'
      '    tb_peca_cliente.pca_numero_serie,'
      '    tb_peca_cliente.pca_dt_primeira_oc,'
      
        '    coalesce(tb_peca_cliente.pca_qte_ocorrencias, 0) as pca_qte_' +
        'ocorrencias,'
      
        '    coalesce(tb_peca_cliente.pca_numero_max, 0) as pca_numero_ma' +
        'x,'
      '    tb_tipo_servico.tps_descricao,'
      '    tb_tecnico.tec_nome,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_tipo_movimento.tipm_descricao,'
      
        '    (tb_tipo_movimento.tipm_descricao || '#39' '#39' || coalesce(tb_orde' +
        'm_servico_item.osi_medidas_setor, '#39#39')) as osi_setor_com_medida,'
      '    (select'
      
        '        sum(tb_total_setor.osi_valor_total) as osi_valor_sub_tot' +
        'al'
      '     from tb_ordem_servico_item tb_total_setor'
      
        '        left outer join tb_ordem_servico on (tb_total_setor.osi_' +
        'empresa = tb_ordem_servico.os_empresa) and (tb_total_setor.osi_o' +
        'rdem_servico = tb_ordem_servico.os_id)'
      '     where'
      
        '         (tb_total_setor.osi_empresa = tb_ordem_servico_item.osi' +
        '_empresa)'
      '       and'
      
        '         (tb_total_setor.osi_ordem_servico = tb_ordem_servico_it' +
        'em.osi_ordem_servico)'
      '       and'
      
        '         (tb_total_setor.osi_setor_mov = tb_ordem_servico_item.o' +
        'si_setor_mov)'
      '       and'
      
        '         (coalesce(tb_total_setor.osi_medidas_setor, '#39#39') = coale' +
        'sce(tb_ordem_servico_item.osi_medidas_setor, '#39#39'))'
      '    ) as oss_total_setor'
      'from tb_ordem_servico_item'
      
        '   left outer join tb_produto on (tb_ordem_servico_item.osi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_ordem_servico_item.osi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_peca_cliente on (tb_ordem_servico_item.osi' +
        '_empresa = tb_peca_cliente.pca_empresa) and (tb_ordem_servico_it' +
        'em.osi_peca_cliente = tb_peca_cliente.pca_id)'
      
        '   left outer join tb_tipo_servico on (tb_ordem_servico_item.osi' +
        '_empresa = tb_tipo_servico.tps_empresa) and (tb_ordem_servico_it' +
        'em.osi_tipo_servico = tb_tipo_servico.tps_id)'
      
        '   left outer join tb_tecnico on (tb_ordem_servico_item.osi_empr' +
        'esa = tb_tecnico.tec_empresa) and (tb_ordem_servico_item.osi_tec' +
        'nico = tb_tecnico.tec_id)'
      
        '   left outer join tb_vendedor on (tb_ordem_servico_item.osi_emp' +
        'resa = tb_vendedor.vdr_empresa) and (tb_ordem_servico_item.osi_t' +
        'ecnico = tb_vendedor.vdr_id)'
      
        '   left outer join tb_tipo_movimento on (tb_ordem_servico_item.o' +
        'si_empresa = tb_tipo_movimento.tipm_empresa) and (tb_ordem_servi' +
        'co_item.osi_setor_mov = tb_tipo_movimento.tipm_id)'
      'where '
      '   ('
      '      (tb_ordem_servico_item.osi_empresa = :osi_empresa)'
      '   and '
      
        '      (tb_ordem_servico_item.osi_ordem_servico = :osi_ordem_serv' +
        'ico)'
      '   and'
      
        '      (coalesce(tb_ordem_servico_item.osi_selecionado, '#39'S'#39') = co' +
        'alesce(:osi_selecionado, '#39'S'#39'))'
      '   )'
      
        'order by (tb_tipo_movimento.tipm_descricao || '#39' '#39' || coalesce(tb' +
        '_ordem_servico_item.osi_medidas_setor, '#39#39')), tb_ordem_servico_it' +
        'em.osi_sequencia')
    Left = 460
    Top = 250
    ParamData = <
      item
        Name = 'OSI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OSI_ORDEM_SERVICO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OSI_SELECIONADO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end>
    object fdqryIMPRIMIR_OS_ITEMOSI_EMPRESA: TIntegerField
      FieldName = 'OSI_EMPRESA'
      Origin = 'OSI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_ORDEM_SERVICO: TIntegerField
      FieldName = 'OSI_ORDEM_SERVICO'
      Origin = 'OSI_ORDEM_SERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_SEQUENCIA: TIntegerField
      FieldName = 'OSI_SEQUENCIA'
      Origin = 'OSI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_PRODUTO: TIntegerField
      FieldName = 'OSI_PRODUTO'
      Origin = 'OSI_PRODUTO'
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_PRODUTO_PAI: TIntegerField
      FieldName = 'OSI_PRODUTO_PAI'
      Origin = 'OSI_PRODUTO_PAI'
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_DESCRICAO: TStringField
      FieldName = 'OSI_DESCRICAO'
      Origin = 'OSI_DESCRICAO'
      Size = 100
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_QUANTIDADE: TFMTBCDField
      FieldName = 'OSI_QUANTIDADE'
      Origin = 'OSI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_UNIDADE: TStringField
      FieldName = 'OSI_UNIDADE'
      Origin = 'OSI_UNIDADE'
      Size = 3
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_VALOR_UNITARIO: TBCDField
      FieldName = 'OSI_VALOR_UNITARIO'
      Origin = 'OSI_VALOR_UNITARIO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_VALOR_DESCONTO: TBCDField
      FieldName = 'OSI_VALOR_DESCONTO'
      Origin = 'OSI_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'OSI_VALOR_ACRESCIMO'
      Origin = 'OSI_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_VALOR_TOTAL: TBCDField
      FieldName = 'OSI_VALOR_TOTAL'
      Origin = 'OSI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_VALOR_SUB_TOTAL: TBCDField
      FieldName = 'OSI_VALOR_SUB_TOTAL'
      Origin = 'OSI_VALOR_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_TIPO_PRODUTO: TStringField
      FieldName = 'OSI_TIPO_PRODUTO'
      Origin = 'OSI_TIPO_PRODUTO'
      Size = 1
    end
    object mfldIMPRIMIR_OS_ITEMOSI_OBSERVACAO: TMemoField
      FieldName = 'OSI_OBSERVACAO'
      Origin = 'OSI_OBSERVACAO'
      BlobType = ftMemo
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_COMISSAO_PERC: TBCDField
      FieldName = 'OSI_COMISSAO_PERC'
      Origin = 'OSI_COMISSAO_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_COMISSAO_VALOR: TBCDField
      FieldName = 'OSI_COMISSAO_VALOR'
      Origin = 'OSI_COMISSAO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_COMISSAO_VEND: TBCDField
      FieldName = 'OSI_COMISSAO_VEND'
      Origin = 'OSI_COMISSAO_VEND'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_COMISSAO_VALOR_VEND: TBCDField
      FieldName = 'OSI_COMISSAO_VALOR_VEND'
      Origin = 'OSI_COMISSAO_VALOR_VEND'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_TECNICO: TIntegerField
      FieldName = 'OSI_TECNICO'
      Origin = 'OSI_TECNICO'
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_VENDEDOR: TIntegerField
      FieldName = 'OSI_VENDEDOR'
      Origin = 'OSI_VENDEDOR'
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_TIPO_SERVICO: TIntegerField
      FieldName = 'OSI_TIPO_SERVICO'
      Origin = 'OSI_TIPO_SERVICO'
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_PECA_CLIENTE: TIntegerField
      FieldName = 'OSI_PECA_CLIENTE'
      Origin = 'OSI_PECA_CLIENTE'
    end
    object fdqryIMPRIMIR_OS_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_OS_ITEMPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_OS_ITEMPRD_LOCAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LOCAL'
      Origin = 'PRD_LOCAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryIMPRIMIR_OS_ITEMPCA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PCA_DESCRICAO'
      Origin = 'PCA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_OS_ITEMPCA_NUMERO_SERIE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PCA_NUMERO_SERIE'
      Origin = 'PCA_NUMERO_SERIE'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryIMPRIMIR_OS_ITEMTPS_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_OS_ITEMTEC_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TEC_NOME'
      Origin = 'TEC_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_OS_ITEMVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_OS_ITEMPCA_DT_PRIMEIRA_OC: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PCA_DT_PRIMEIRA_OC'
      Origin = 'PCA_DT_PRIMEIRA_OC'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_OS_ITEMPCA_QTE_OCORRENCIAS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PCA_QTE_OCORRENCIAS'
      Origin = 'PCA_QTE_OCORRENCIAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_OS_ITEMPCA_NUMERO_MAX: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PCA_NUMERO_MAX'
      Origin = 'PCA_NUMERO_MAX'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_OS_ITEMTIPM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TIPM_DESCRICAO'
      Origin = 'TIPM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryIMPRIMIR_OS_ITEMOSS_TOTAL_SETOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'OSS_TOTAL_SETOR'
      Origin = 'OSS_TOTAL_SETOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_MEDIDAS_SETOR: TStringField
      FieldName = 'OSI_MEDIDAS_SETOR'
      Origin = 'OSI_MEDIDAS_SETOR'
    end
    object fdqryIMPRIMIR_OS_ITEMOSI_SETOR_COM_MEDIDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'OSI_SETOR_COM_MEDIDA'
      Origin = 'OSI_SETOR_COM_MEDIDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 275
    end
  end
  object fdqryIMPRIMIR_OS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select '
      '    tb_ordem_servico.os_empresa,'
      '    case tb_ordem_servico.os_status when '#39'A'#39' then '#39'ABERTO'#39
      '                                    when '#39'O'#39' then '#39'OR'#199'AMENTO'#39
      '                                    when '#39'E'#39' then '#39'ENTREGUE'#39
      '                                    when '#39'F'#39' then '#39'FATURADO'#39
      '                                    when '#39'C'#39' then '#39'CANCELADO'#39' '
      '    end as os_status,  '
      '    tb_ordem_servico.os_id,'
      '    tb_ordem_servico.os_cliente,'
      '    tb_ordem_servico.os_tecnico,'
      '    tb_ordem_servico.os_dt_emissao,'
      '    tb_ordem_servico.os_dt_faturamento,'
      '    tb_ordem_servico.os_dt_lancamento,'
      '    tb_ordem_servico.os_dt_prevista,'
      '    tb_ordem_servico.os_hr_prevista,'
      '    tb_ordem_servico.os_dt_entrega,'
      '    tb_ordem_servico.os_hr_entrega,'
      '    tb_ordem_servico.os_usuario,'
      '    tb_ordem_servico.os_valor_total,'
      '    tb_ordem_servico.os_valor_desconto,'
      '    tb_ordem_servico.os_valor_acrescimo,'
      '    tb_ordem_servico.os_valor_comissao,    '
      '    tb_ordem_servico.os_iss_valor,'
      '    tb_ordem_servico.os_tempo_previsto,'
      '    tb_ordem_servico.os_tempo_gasto,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cep,'
      '    tb_cidade.cid_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_contato,'
      '    tb_cliente.cli_porcentagem_mensalidade,'
      '    tb_cliente.cli_valor_mensalidade,'
      '    tb_tecnico.tec_nome,   '
      '    tb_ordem_servico.os_valor_prod_serv,'
      '    tb_ordem_servico.os_forma_pagto,'
      '    tb_ordem_servico.os_valor_recebido_dinheiro,'
      '    tb_ordem_servico.os_valor_recebido_cartao,'
      '    tb_ordem_servico.os_valor_recebido_cheque,'
      '    tb_ordem_servico.os_valor_total_recebido,'
      '    tb_ordem_servico.os_valor_total_receber,'
      '    tb_ordem_servico.os_observacao,'
      '    tb_ordem_servico.os_valor_servico,'
      '    tb_ordem_servico.os_valor_prod,'
      '    tb_ordem_servico.os_pedido_venda,'
      '    tb_ordem_servico.os_tabela_preco,'
      '    tb_ordem_servico.os_vendedor,'
      '    tb_ordem_servico.os_gera_financeiro,'
      '    tb_ordem_servico.os_comissao_tecnico,'
      '    tb_ordem_servico.os_comissao_vendedor,'
      '    tb_ordem_servico.os_tipo_servico,'
      '    tb_ordem_servico.os_limite_credito,'
      '    tb_ordem_servico.os_limite_disponivel,'
      '    tb_ordem_servico.os_limite_utilizado,'
      '    tb_ordem_servico.os_valor_recebido_credito,'
      '    tb_ordem_servico.os_caixa,'
      
        '    case tb_ordem_servico.os_gera_financeiro when '#39'S'#39' then '#39'GERA' +
        'R'#39
      
        '                                             when '#39'M'#39' then '#39'MENS' +
        'ALISTA'#39
      
        '                                             when '#39'N'#39' then '#39'BONI' +
        'FICA'#199#195'O'#39
      '    end as os_gerar_financeiro,        '
      '    tb_tipo_servico.tps_descricao,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_tabela_preco.tbp_descricao,'
      '    tb_forma_pagto.fpg_descricao,'
      '    (select first 1 tb_usuario.usu_nome'
      '    from tb_auditoria'
      
        '       left outer join tb_usuario on (tb_auditoria.aud_usuario =' +
        ' tb_usuario.usu_id)'
      '    where'
      '       ('
      '          (tb_auditoria.aud_empresa = :os_empresa)'
      '       and'
      '          (tb_auditoria.aud_tabela = '#39'TB_ORDEM_SERVICO'#39')'
      '       and'
      '          (tb_auditoria.aud_id_registro = :os_id)'
      '       )'
      
        '    order by tb_auditoria.aud_dt_lancamento desc) as aud_usuario' +
        ','
      '    (select first 1 tb_auditoria.aud_dt_acao'
      '    from tb_auditoria'
      '    where'
      '       ('
      '          (tb_auditoria.aud_empresa = :os_empresa)'
      '       and'
      '          (tb_auditoria.aud_tabela = '#39'TB_ORDEM_SERVICO'#39')'
      '       and'
      '          (tb_auditoria.aud_id_registro = :os_id)'
      '       )'
      
        '    order by tb_auditoria.aud_dt_lancamento desc) as dt_ultima_a' +
        'lteracao,'
      '    tb_ordem_servico.os_rsocial_nome,'
      '    tb_ordem_servico.os_fantasia_apelido,'
      '    tb_ordem_servico.os_endereco,'
      '    tb_ordem_servico.os_numero,'
      '    tb_ordem_servico.os_bairro,'
      '    tb_ordem_servico.os_cidade,'
      '    tb_ordem_servico.os_cnpj_cpf,'
      '    tb_ordem_servico.os_ie_rg,'
      '    tb_ordem_servico.os_telefone,'
      '    tb_ordem_servico.os_uf,'
      '    tb_ordem_servico.os_cep'
      'from tb_ordem_servico'
      
        '   left outer join tb_tecnico on (tb_ordem_servico.os_empresa = ' +
        'tb_tecnico.tec_empresa) and (tb_ordem_servico.os_tecnico = tb_te' +
        'cnico.tec_id)'
      
        '   left outer join tb_cliente on (tb_ordem_servico.os_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_ordem_servico.os_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_tipo_servico on (tb_ordem_servico.os_empre' +
        'sa = tb_tipo_servico.tps_empresa) and (tb_ordem_servico.os_tipo_' +
        'servico = tb_tipo_servico.tps_id)'
      
        '   left outer join tb_vendedor on (tb_ordem_servico.os_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_ordem_servico.os_vendedor = tb' +
        '_vendedor.vdr_id)'
      
        '   left outer join tb_tabela_preco on (tb_ordem_servico.os_empre' +
        'sa = tb_tabela_preco.tbp_empresa) and (tb_ordem_servico.os_tabel' +
        'a_preco = tb_tabela_preco.tbp_id)'
      
        '   left outer join tb_forma_pagto on (tb_ordem_servico.os_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_ordem_servico.os_forma_p' +
        'agto = tb_forma_pagto.fpg_id)'
      'where'
      '   ('
      '      (tb_ordem_servico.os_empresa = :os_empresa)'
      '    and'
      '      (tb_ordem_servico.os_id = :os_id)'
      '    )'
      ''
      '')
    Left = 460
    Top = 202
    ParamData = <
      item
        Name = 'OS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OS_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_OSOS_EMPRESA: TIntegerField
      FieldName = 'OS_EMPRESA'
      Origin = 'OS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_OSOS_ID: TIntegerField
      FieldName = 'OS_ID'
      Origin = 'OS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_OSOS_CLIENTE: TIntegerField
      FieldName = 'OS_CLIENTE'
      Origin = 'OS_CLIENTE'
    end
    object fdqryIMPRIMIR_OSOS_TECNICO: TIntegerField
      FieldName = 'OS_TECNICO'
      Origin = 'OS_TECNICO'
    end
    object fdqryIMPRIMIR_OSOS_DT_EMISSAO: TDateField
      FieldName = 'OS_DT_EMISSAO'
      Origin = 'OS_DT_EMISSAO'
    end
    object fdqryIMPRIMIR_OSOS_DT_FATURAMENTO: TDateField
      FieldName = 'OS_DT_FATURAMENTO'
      Origin = 'OS_DT_FATURAMENTO'
    end
    object fdqryIMPRIMIR_OSOS_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'OS_DT_LANCAMENTO'
      Origin = 'OS_DT_LANCAMENTO'
    end
    object fdqryIMPRIMIR_OSOS_DT_PREVISTA: TDateField
      FieldName = 'OS_DT_PREVISTA'
      Origin = 'OS_DT_PREVISTA'
    end
    object fdqryIMPRIMIR_OSOS_HR_PREVISTA: TTimeField
      FieldName = 'OS_HR_PREVISTA'
      Origin = 'OS_HR_PREVISTA'
    end
    object fdqryIMPRIMIR_OSOS_DT_ENTREGA: TDateField
      FieldName = 'OS_DT_ENTREGA'
      Origin = 'OS_DT_ENTREGA'
    end
    object fdqryIMPRIMIR_OSOS_HR_ENTREGA: TTimeField
      FieldName = 'OS_HR_ENTREGA'
      Origin = 'OS_HR_ENTREGA'
    end
    object fdqryIMPRIMIR_OSOS_USUARIO: TIntegerField
      FieldName = 'OS_USUARIO'
      Origin = 'OS_USUARIO'
    end
    object fdqryIMPRIMIR_OSOS_VALOR_TOTAL: TBCDField
      FieldName = 'OS_VALOR_TOTAL'
      Origin = 'OS_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_VALOR_DESCONTO: TBCDField
      FieldName = 'OS_VALOR_DESCONTO'
      Origin = 'OS_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_VALOR_ACRESCIMO: TBCDField
      FieldName = 'OS_VALOR_ACRESCIMO'
      Origin = 'OS_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_VALOR_COMISSAO: TBCDField
      FieldName = 'OS_VALOR_COMISSAO'
      Origin = 'OS_VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_TEMPO_PREVISTO: TIntegerField
      FieldName = 'OS_TEMPO_PREVISTO'
      Origin = 'OS_TEMPO_PREVISTO'
    end
    object fdqryIMPRIMIR_OSOS_TEMPO_GASTO: TIntegerField
      FieldName = 'OS_TEMPO_GASTO'
      Origin = 'OS_TEMPO_GASTO'
    end
    object fdqryIMPRIMIR_OSCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_OSCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_OSCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMPRIMIR_OSCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryIMPRIMIR_OSCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMPRIMIR_OSCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMPRIMIR_OSTEC_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TEC_NOME'
      Origin = 'TEC_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_OSOS_VALOR_PROD_SERV: TBCDField
      FieldName = 'OS_VALOR_PROD_SERV'
      Origin = 'OS_VALOR_PROD_SERV'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_FORMA_PAGTO: TIntegerField
      FieldName = 'OS_FORMA_PAGTO'
      Origin = 'OS_FORMA_PAGTO'
    end
    object fdqryIMPRIMIR_OSOS_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'OS_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'OS_VALOR_RECEBIDO_DINHEIRO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_VALOR_RECEBIDO_CARTAO: TBCDField
      FieldName = 'OS_VALOR_RECEBIDO_CARTAO'
      Origin = 'OS_VALOR_RECEBIDO_CARTAO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_VALOR_RECEBIDO_CHEQUE: TBCDField
      FieldName = 'OS_VALOR_RECEBIDO_CHEQUE'
      Origin = 'OS_VALOR_RECEBIDO_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'OS_VALOR_TOTAL_RECEBIDO'
      Origin = 'OS_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_VALOR_TOTAL_RECEBER: TBCDField
      FieldName = 'OS_VALOR_TOTAL_RECEBER'
      Origin = 'OS_VALOR_TOTAL_RECEBER'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_OBSERVACAO: TBlobField
      FieldName = 'OS_OBSERVACAO'
      Origin = 'OS_OBSERVACAO'
    end
    object fdqryIMPRIMIR_OSOS_VALOR_SERVICO: TBCDField
      FieldName = 'OS_VALOR_SERVICO'
      Origin = 'OS_VALOR_SERVICO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_VALOR_PROD: TBCDField
      FieldName = 'OS_VALOR_PROD'
      Origin = 'OS_VALOR_PROD'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_PEDIDO_VENDA: TIntegerField
      FieldName = 'OS_PEDIDO_VENDA'
      Origin = 'OS_PEDIDO_VENDA'
    end
    object fdqryIMPRIMIR_OSOS_TABELA_PRECO: TIntegerField
      FieldName = 'OS_TABELA_PRECO'
      Origin = 'OS_TABELA_PRECO'
    end
    object fdqryIMPRIMIR_OSOS_VENDEDOR: TIntegerField
      FieldName = 'OS_VENDEDOR'
      Origin = 'OS_VENDEDOR'
    end
    object fdqryIMPRIMIR_OSOS_GERA_FINANCEIRO: TStringField
      FieldName = 'OS_GERA_FINANCEIRO'
      Origin = 'OS_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqryIMPRIMIR_OSOS_COMISSAO_TECNICO: TBCDField
      FieldName = 'OS_COMISSAO_TECNICO'
      Origin = 'OS_COMISSAO_TECNICO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_COMISSAO_VENDEDOR: TBCDField
      FieldName = 'OS_COMISSAO_VENDEDOR'
      Origin = 'OS_COMISSAO_VENDEDOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_TIPO_SERVICO: TIntegerField
      FieldName = 'OS_TIPO_SERVICO'
      Origin = 'OS_TIPO_SERVICO'
    end
    object fdqryIMPRIMIR_OSOS_LIMITE_CREDITO: TBCDField
      FieldName = 'OS_LIMITE_CREDITO'
      Origin = 'OS_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_LIMITE_DISPONIVEL: TBCDField
      FieldName = 'OS_LIMITE_DISPONIVEL'
      Origin = 'OS_LIMITE_DISPONIVEL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_LIMITE_UTILIZADO: TBCDField
      FieldName = 'OS_LIMITE_UTILIZADO'
      Origin = 'OS_LIMITE_UTILIZADO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_VALOR_RECEBIDO_CREDITO: TBCDField
      FieldName = 'OS_VALOR_RECEBIDO_CREDITO'
      Origin = 'OS_VALOR_RECEBIDO_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_CAIXA: TIntegerField
      FieldName = 'OS_CAIXA'
      Origin = 'OS_CAIXA'
    end
    object fdqryIMPRIMIR_OSTPS_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_OSVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_OSTBP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TBP_DESCRICAO'
      Origin = 'TBP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_OSFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_OSCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_OSCLI_CONTATO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CONTATO'
      Origin = 'CLI_CONTATO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryIMPRIMIR_OSOS_ISS_VALOR: TBCDField
      FieldName = 'OS_ISS_VALOR'
      Origin = 'OS_ISS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSCLI_PORCENTAGEM_MENSALIDADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_PORCENTAGEM_MENSALIDADE'
      Origin = 'CLI_PORCENTAGEM_MENSALIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSCLI_VALOR_MENSALIDADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_VALOR_MENSALIDADE'
      Origin = 'CLI_VALOR_MENSALIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_OSAUD_USUARIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'AUD_USUARIO'
      Origin = 'AUD_USUARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMPRIMIR_OSDT_ULTIMA_ALTERACAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'DT_ULTIMA_ALTERACAO'
      Origin = 'DT_ULTIMA_ALTERACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_OSCLI_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryIMPRIMIR_OSCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_OSCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryIMPRIMIR_OSCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryIMPRIMIR_OSOS_GERAR_FINANCEIRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'OS_GERAR_FINANCEIRO'
      Origin = 'OS_GERAR_FINANCEIRO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 11
    end
    object fdqryIMPRIMIR_OSOS_RSOCIAL_NOME: TStringField
      FieldName = 'OS_RSOCIAL_NOME'
      Origin = 'OS_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryIMPRIMIR_OSOS_FANTASIA_APELIDO: TStringField
      FieldName = 'OS_FANTASIA_APELIDO'
      Origin = 'OS_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryIMPRIMIR_OSOS_ENDERECO: TStringField
      FieldName = 'OS_ENDERECO'
      Origin = 'OS_ENDERECO'
      Size = 100
    end
    object fdqryIMPRIMIR_OSOS_NUMERO: TStringField
      FieldName = 'OS_NUMERO'
      Origin = 'OS_NUMERO'
      Size = 10
    end
    object fdqryIMPRIMIR_OSOS_BAIRRO: TStringField
      FieldName = 'OS_BAIRRO'
      Origin = 'OS_BAIRRO'
      Size = 50
    end
    object fdqryIMPRIMIR_OSOS_CIDADE: TStringField
      FieldName = 'OS_CIDADE'
      Origin = 'OS_CIDADE'
      Size = 30
    end
    object fdqryIMPRIMIR_OSOS_CNPJ_CPF: TStringField
      FieldName = 'OS_CNPJ_CPF'
      Origin = 'OS_CNPJ_CPF'
      Size = 14
    end
    object fdqryIMPRIMIR_OSOS_IE_RG: TStringField
      FieldName = 'OS_IE_RG'
      Origin = 'OS_IE_RG'
      Size = 18
    end
    object fdqryIMPRIMIR_OSOS_TELEFONE: TStringField
      FieldName = 'OS_TELEFONE'
      Origin = 'OS_TELEFONE'
    end
    object fdqryIMPRIMIR_OSOS_UF: TStringField
      FieldName = 'OS_UF'
      Origin = 'OS_UF'
      Size = 2
    end
    object fdqryIMPRIMIR_OSOS_CEP: TStringField
      FieldName = 'OS_CEP'
      Origin = 'OS_CEP'
      Size = 10
    end
    object fdqryIMPRIMIR_OSOS_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'OS_STATUS'
      Origin = 'OS_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
  end
  object frxdbdtstIMPRIMIR_OS_ITEM: TfrxDBDataset
    UserName = 'frxDBDatasetIMPRIMIR_OS_ITEM'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OSI_EMPRESA=OSI_EMPRESA'
      'OSI_ORDEM_SERVICO=OSI_ORDEM_SERVICO'
      'OSI_SEQUENCIA=OSI_SEQUENCIA'
      'OSI_PRODUTO=OSI_PRODUTO'
      'OSI_PRODUTO_PAI=OSI_PRODUTO_PAI'
      'OSI_DESCRICAO=OSI_DESCRICAO'
      'OSI_QUANTIDADE=OSI_QUANTIDADE'
      'OSI_UNIDADE=OSI_UNIDADE'
      'OSI_VALOR_UNITARIO=OSI_VALOR_UNITARIO'
      'OSI_VALOR_DESCONTO=OSI_VALOR_DESCONTO'
      'OSI_VALOR_ACRESCIMO=OSI_VALOR_ACRESCIMO'
      'OSI_VALOR_TOTAL=OSI_VALOR_TOTAL'
      'OSI_VALOR_SUB_TOTAL=OSI_VALOR_SUB_TOTAL'
      'OSI_TIPO_PRODUTO=OSI_TIPO_PRODUTO'
      'OSI_OBSERVACAO=OSI_OBSERVACAO'
      'OSI_COMISSAO_PERC=OSI_COMISSAO_PERC'
      'OSI_COMISSAO_VALOR=OSI_COMISSAO_VALOR'
      'OSI_COMISSAO_VEND=OSI_COMISSAO_VEND'
      'OSI_COMISSAO_VALOR_VEND=OSI_COMISSAO_VALOR_VEND'
      'OSI_TECNICO=OSI_TECNICO'
      'OSI_VENDEDOR=OSI_VENDEDOR'
      'OSI_TIPO_SERVICO=OSI_TIPO_SERVICO'
      'OSI_PECA_CLIENTE=OSI_PECA_CLIENTE'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PRD_COD_BARRAS=PRD_COD_BARRAS'
      'PRD_LOCAL=PRD_LOCAL'
      'PCA_DESCRICAO=PCA_DESCRICAO'
      'PCA_NUMERO_SERIE=PCA_NUMERO_SERIE'
      'TPS_DESCRICAO=TPS_DESCRICAO'
      'TEC_NOME=TEC_NOME'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'PCA_DT_PRIMEIRA_OC=PCA_DT_PRIMEIRA_OC'
      'PCA_QTE_OCORRENCIAS=PCA_QTE_OCORRENCIAS'
      'PCA_NUMERO_MAX=PCA_NUMERO_MAX'
      'TIPM_DESCRICAO=TIPM_DESCRICAO'
      'OSS_TOTAL_SETOR=OSS_TOTAL_SETOR'
      'OSI_MEDIDAS_SETOR=OSI_MEDIDAS_SETOR'
      'OSI_SETOR_COM_MEDIDA=OSI_SETOR_COM_MEDIDA')
    DataSet = fdqryIMPRIMIR_OS_ITEM
    BCDToCurrency = False
    DataSetOptions = []
    Left = 460
    Top = 351
  end
  object frxdbdtstIMPRIMIR_OS: TfrxDBDataset
    UserName = 'frxDBDatasetIMPRIMIR_OS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OS_EMPRESA=OS_EMPRESA'
      'OS_ID=OS_ID'
      'OS_CLIENTE=OS_CLIENTE'
      'OS_TECNICO=OS_TECNICO'
      'OS_DT_EMISSAO=OS_DT_EMISSAO'
      'OS_DT_FATURAMENTO=OS_DT_FATURAMENTO'
      'OS_DT_LANCAMENTO=OS_DT_LANCAMENTO'
      'OS_DT_PREVISTA=OS_DT_PREVISTA'
      'OS_HR_PREVISTA=OS_HR_PREVISTA'
      'OS_DT_ENTREGA=OS_DT_ENTREGA'
      'OS_HR_ENTREGA=OS_HR_ENTREGA'
      'OS_USUARIO=OS_USUARIO'
      'OS_VALOR_TOTAL=OS_VALOR_TOTAL'
      'OS_VALOR_DESCONTO=OS_VALOR_DESCONTO'
      'OS_VALOR_ACRESCIMO=OS_VALOR_ACRESCIMO'
      'OS_VALOR_COMISSAO=OS_VALOR_COMISSAO'
      'OS_TEMPO_PREVISTO=OS_TEMPO_PREVISTO'
      'OS_TEMPO_GASTO=OS_TEMPO_GASTO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_CEP=CLI_CEP'
      'CID_NOME=CID_NOME'
      'TEC_NOME=TEC_NOME'
      'OS_VALOR_PROD_SERV=OS_VALOR_PROD_SERV'
      'OS_FORMA_PAGTO=OS_FORMA_PAGTO'
      'OS_VALOR_RECEBIDO_DINHEIRO=OS_VALOR_RECEBIDO_DINHEIRO'
      'OS_VALOR_RECEBIDO_CARTAO=OS_VALOR_RECEBIDO_CARTAO'
      'OS_VALOR_RECEBIDO_CHEQUE=OS_VALOR_RECEBIDO_CHEQUE'
      'OS_VALOR_TOTAL_RECEBIDO=OS_VALOR_TOTAL_RECEBIDO'
      'OS_VALOR_TOTAL_RECEBER=OS_VALOR_TOTAL_RECEBER'
      'OS_OBSERVACAO=OS_OBSERVACAO'
      'OS_VALOR_SERVICO=OS_VALOR_SERVICO'
      'OS_VALOR_PROD=OS_VALOR_PROD'
      'OS_PEDIDO_VENDA=OS_PEDIDO_VENDA'
      'OS_TABELA_PRECO=OS_TABELA_PRECO'
      'OS_VENDEDOR=OS_VENDEDOR'
      'OS_GERA_FINANCEIRO=OS_GERA_FINANCEIRO'
      'OS_COMISSAO_TECNICO=OS_COMISSAO_TECNICO'
      'OS_COMISSAO_VENDEDOR=OS_COMISSAO_VENDEDOR'
      'OS_TIPO_SERVICO=OS_TIPO_SERVICO'
      'OS_LIMITE_CREDITO=OS_LIMITE_CREDITO'
      'OS_LIMITE_DISPONIVEL=OS_LIMITE_DISPONIVEL'
      'OS_LIMITE_UTILIZADO=OS_LIMITE_UTILIZADO'
      'OS_VALOR_RECEBIDO_CREDITO=OS_VALOR_RECEBIDO_CREDITO'
      'OS_CAIXA=OS_CAIXA'
      'TPS_DESCRICAO=TPS_DESCRICAO'
      'VDR_RSOCIAL_NOME=VDR_RSOCIAL_NOME'
      'TBP_DESCRICAO=TBP_DESCRICAO'
      'FPG_DESCRICAO=FPG_DESCRICAO'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CLI_CONTATO=CLI_CONTATO'
      'OS_ISS_VALOR=OS_ISS_VALOR'
      'CLI_PORCENTAGEM_MENSALIDADE=CLI_PORCENTAGEM_MENSALIDADE'
      'CLI_VALOR_MENSALIDADE=CLI_VALOR_MENSALIDADE'
      'AUD_USUARIO=AUD_USUARIO'
      'DT_ULTIMA_ALTERACAO=DT_ULTIMA_ALTERACAO'
      'CLI_TIPO_PESSOA=CLI_TIPO_PESSOA'
      'CLI_FANTASIA_APELIDO=CLI_FANTASIA_APELIDO'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'CLI_IE_RG=CLI_IE_RG'
      'OS_GERAR_FINANCEIRO=OS_GERAR_FINANCEIRO'
      'OS_RSOCIAL_NOME=OS_RSOCIAL_NOME'
      'OS_FANTASIA_APELIDO=OS_FANTASIA_APELIDO'
      'OS_ENDERECO=OS_ENDERECO'
      'OS_NUMERO=OS_NUMERO'
      'OS_BAIRRO=OS_BAIRRO'
      'OS_CIDADE=OS_CIDADE'
      'OS_CNPJ_CPF=OS_CNPJ_CPF'
      'OS_IE_RG=OS_IE_RG'
      'OS_TELEFONE=OS_TELEFONE'
      'OS_UF=OS_UF'
      'OS_CEP=OS_CEP'
      'OS_STATUS=OS_STATUS')
    DataSet = fdqryIMPRIMIR_OS
    BCDToCurrency = False
    DataSetOptions = []
    Left = 460
    Top = 301
  end
  object frxrprtIMPRIMIR_OS: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45133.675167395800000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      
        '  vTotal: currency;                                             ' +
        '      '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if <frxDBDatasetIMPRIMIR_OS."OS_GERAR_FINANCEIRO"> <> '#39'GERAR'#39' ' +
        'THEN'
      '  begin                      '
      
        '    if ((<frxDBDatasetIMPRIMIR_OS."CLI_PORCENTAGEM_MENSALIDADE">' +
        ' > 0) or '
      
        '       (<frxDBDatasetIMPRIMIR_OS."CLI_VALOR_MENSALIDADE"> > 0)) ' +
        'then'
      '    begin'
      '      mmUnitario.Text   := '#39'0,00'#39';'
      '      mmTotal.Text      := '#39'0,00'#39';'
      '      mmSubtotal.Text   := '#39'0,00'#39';'
      '      mmDesconto.Text   := '#39'0,00'#39';'
      '      //mmISS.Text        := '#39'0,00'#39';'
      '      mmTotalGeral.Text := '#39'0,00'#39';'
      '    end              '
      '  end;  '
      ''
      '  if (<vTipoRelatorio> <> '#39'S'#39') then           '
      
        '    vTotal := vTotal + <frxDBDatasetIMPRIMIR_OS_ITEM."OSI_VALOR_' +
        'TOTAL">;                      '
      'end;'
      ''
      'procedure PageHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  '
      '  if (<frxDBDatasetIMPRIMIR_OS."CLI_TIPO_PESSOA"> = '#39'C'#39') Then'
      '  begin              '
      
        '    mmCliente.Text := <frxDBDatasetIMPRIMIR_OS."OS_RSOCIAL_NOME"' +
        '>;'
      
        '    mmEndereco.Text := <frxDBDatasetIMPRIMIR_OS."OS_ENDERECO"> +' +
        ' '#39', '#39' + <frxDBDatasetIMPRIMIR_OS."OS_NUMERO">;     '
      '    mmCidade.Text   := <frxDBDatasetIMPRIMIR_OS."OS_CIDADE">;  '
      '    mmCNPJ.Text     := <frxDBDatasetIMPRIMIR_OS."OS_CNPJ_CPF">;'
      '    mmTelefone.Text := <frxDBDatasetIMPRIMIR_OS."OS_TELEFONE">;'
      '    mmBairro.Text   := <frxDBDatasetIMPRIMIR_OS."OS_BAIRRO">;'
      '    mmCEP.Text      := <frxDBDatasetIMPRIMIR_OS."OS_CEP">;'
      
        '    mmVendedor.Text := Copy(<frxDBDatasetIMPRIMIR_OS."VDR_RSOCIA' +
        'L_NOME">, 1, 14);'
      '    mmInscricao.Text := <frxDBDatasetIMPRIMIR_OS."OS_IE_RG">;  '
      '  end                '
      '  else'
      '  begin              '
      
        '    mmCliente.Text := <frxDBDatasetIMPRIMIR_OS."CLI_RSOCIAL_NOME' +
        '">;'
      '  '
      
        '    mmEndereco.Text := <frxDBDatasetIMPRIMIR_OS."CLI_ENDERECO"> ' +
        '+ '#39'N'#186'.'#39' + <frxDBDatasetIMPRIMIR_OS."CLI_NUMERO">;'
      '    mmCidade.Text   := <frxDBDatasetIMPRIMIR_OS."CID_NOME">;'
      '    mmCNPJ.Text     := <frxDBDatasetIMPRIMIR_OS."CLI_CNPJ_CPF">;'
      '    mmTelefone.Text := <frxDBDatasetIMPRIMIR_OS."CLI_TELEFONE">;'
      '    mmBairro.Text   := <frxDBDatasetIMPRIMIR_OS."CLI_BAIRRO">;'
      '    mmCEP.Text      := <frxDBDatasetIMPRIMIR_OS."CLI_CEP">;'
      
        '    mmVendedor.Text := Copy(<frxDBDatasetIMPRIMIR_OS."VDR_RSOCIA' +
        'L_NOME">, 1, 14);'
      
        '    mmInscricao.Text := <frxDBDatasetIMPRIMIR_OS."CLI_CNPJ_CPF">' +
        ';                                                    '
      '  end;'
      ''
      '  if (<vTipoRelatorio> = '#39'S'#39') then'
      '  begin'
      '    mmTotSetor.Visible := True;                   '
      '    Header1.Visible := False;                   '
      '    MasterData1.Visible := False;'
      '    GroupFooter1.Visible := False;'
      '    mmTotalGeral.Clear;'
      '    mmDesconto.Clear;'
      '    mmSubtotal.Clear;        '
      '  end'
      '  else'
      '  begin'
      '    mmTotSetor.Visible := False;                 '
      '    Header1.Visible := True;                 '
      '    MasterData1.Visible := True;'
      '    GroupFooter1.Visible := True;'
      '    mmTitSubtotal.Visible := True;  '
      '    mmSubtotal.Visible := True;  '
      '    mmTitDesconto.Visible := True;  '
      '    mmDesconto.Visible := True;          '
      '  end;'
      ''
      '  mmFormaPgto.Visible := False;'
      '    '
      '  if <frxDBDatasetIMPRIMIR_OS."OS_FORMA_PAGTO"> > 0 then'
      '    mmFormaPgto.Visible := True;'
      'end;'
      ''
      'procedure GroupHeader1OnAfterPrint(Sender: TfrxComponent);'
      'begin'
      '   if (<vTipoRelatorio> = '#39'S'#39') then           '
      
        '    vTotal := vTotal + <frxDBDatasetIMPRIMIR_OS_ITEM."OSS_TOTAL_' +
        'SETOR">'
      'end;'
      ''
      'procedure Footer2OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if (<vTipoRelatorio> = '#39'S'#39') then'
      '  begin              '
      '    mmSubtotal.Text := FormatFloat('#39'###,##0.00'#39', vTotal);'
      
        '    mmDesconto.Text := FormatFloat('#39'###,##0.00'#39', <frxDBDatasetIM' +
        'PRIMIR_OS."OS_VALOR_DESCONTO">);'
      '  end;              '
      ''
      
        '  mmTotalGeral.Text := FormatFloat('#39'###,##0.00'#39', vTotal - <frxDB' +
        'DatasetIMPRIMIR_OS."OS_VALOR_DESCONTO">);'
      'end;'
      ''
      'begin'
      '  vTotal := 0;                '
      'end.')
    Left = 460
    Top = 404
    Datasets = <
      item
        DataSet = frxdbdtstIMPRIMIR_OS
        DataSetName = 'frxDBDatasetIMPRIMIR_OS'
      end
      item
        DataSet = frxdbdtstIMPRIMIR_OS_ITEM
        DataSetName = 'frxDBDatasetIMPRIMIR_OS_ITEM'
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
        Name = 'vMensalista'
        Value = Null
      end
      item
        Name = 'vTipoRelatorio'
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
    object ImpressaoOS_Casa_Nova: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Duplex = dmSimplex
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 154.299310240000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo1: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 61.000000000000000000
          Width = 755.906000000000000000
          Height = 0.102350000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object mmCliente: TfrxMemoView
          AllowVectorExport = True
          Left = 68.000000000000000000
          Top = 82.826844880000000000
          Width = 347.086580000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmEndereco: TfrxMemoView
          AllowVectorExport = True
          Left = 68.000000000000000000
          Top = 99.779220950000000000
          Width = 347.086580000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object mmCidade: TfrxMemoView
          AllowVectorExport = True
          Left = 68.000000000000000000
          Top = 116.731601910000000000
          Width = 349.842610000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 82.102350000000000000
          Width = 755.906000000000000000
          Height = 0.102350000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 653.677590080000000000
          Top = 31.086580000000000000
          Width = 104.118120000000000000
          Height = 22.677165350000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS."OS_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmTelefone: TfrxMemoView
          AllowVectorExport = True
          Left = 622.535560000000000000
          Top = 82.826844880000000000
          Width = 130.574830000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
          VAlign = vaCenter
        end
        object mmBairro: TfrxMemoView
          AllowVectorExport = True
          Left = 622.535560000000000000
          Top = 99.779220950000000000
          Width = 130.574830000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
          VAlign = vaCenter
        end
        object mmCEP: TfrxMemoView
          AllowVectorExport = True
          Left = 622.535560000000000000
          Top = 116.731601910000000000
          Width = 130.574830000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 560.252294370000000000
          Top = 31.086580000000000000
          Width = 90.708658980000000000
          Height = 22.677170240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Emiss'#227'o:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 273.693105000000000000
          Top = 27.677180000000000000
          Width = 204.094620000000000000
          Height = 27.071472040000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'TEL: (32)3301-7900')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Top = 62.472480000000000000
          Width = 241.889920000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'CASA NOVA CORTINAS')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 458.220780000000000000
          Top = 62.472480000000000000
          Width = 64.252010000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'EMAIL :')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 521.016080000000000000
          Top = 62.472480000000000000
          Width = 234.330860000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'casanovacortinasuba@gmail.com')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Top = 82.826844880000000000
          Width = 68.031488740000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Top = 99.779220950000000000
          Width = 68.031488740000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Top = 116.731601910000000000
          Width = 68.031488740000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 134.064935240000000000
          Width = 68.031488740000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cnpj/Cpf:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 551.386519050000000000
          Top = 134.064935240000000000
          Width = 71.811070000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vendedor:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 551.386519050000000000
          Top = 82.826844880000000000
          Width = 71.811070000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 551.386519050000000000
          Top = 99.779220950000000000
          Width = 71.811070000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 551.386519050000000000
          Top = 116.731601910000000000
          Width = 71.811070000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cep:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 225.850959050000000000
          Top = 134.064935240000000000
          Width = 37.795300000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Doc.:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 560.252294370000000000
          Top = 5.850339999999999000
          Width = 90.708658980000000000
          Height = 22.677170240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Ordem:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Picture1: TfrxPictureView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Top = 2.000000000000000000
          Width = 202.833950000000000000
          Height = 53.873840000000000000
          Frame.Typ = []
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 653.677590080000000000
          Top = 5.850339999999999000
          Width = 104.118120000000000000
          Height = 22.677165350000000000
          DisplayFormat.DecimalSeparator = '0'
          DisplayFormat.FormatStr = '000000000'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS."OS_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmVendedor: TfrxMemoView
          AllowVectorExport = True
          Left = 622.535560000000000000
          Top = 134.064935240000000000
          Width = 130.574830000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
          VAlign = vaCenter
        end
        object mmCNPJ: TfrxMemoView
          AllowVectorExport = True
          Left = 68.000000000000000000
          Top = 134.064935240000000000
          Width = 149.472480000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
          VAlign = vaCenter
        end
        object mmInscricao: TfrxMemoView
          AllowVectorExport = True
          Left = 264.220470000000000000
          Top = 134.064935240000000000
          Width = 130.574830000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 262.126185630000000000
          Top = 1.850339999999999000
          Width = 238.110338740000000000
          Height = 26.456700240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'ORDEM DE SERVI'#199'OS')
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
        Height = 16.275510000000000000
        Top = 325.039580000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstIMPRIMIR_OS_ITEM
        DataSetName = 'frxDBDatasetIMPRIMIR_OS_ITEM'
        RowCount = 0
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 0.212429999999983500
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = '0'
          DisplayFormat.FormatStr = '000'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS_ITEM."OSI_SEQUENCIA"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 113.779530000000000000
          Top = 0.212429999999983500
          Width = 359.055118110000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS_ITEM."OSI_DESCRICAO"]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 474.779530000000000000
          Top = 0.212429999999983500
          Width = 117.165430000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS_ITEM."TPS_DESCRICAO"]')
          ParentFont = False
        end
        object mmQtde: TfrxMemoView
          AllowVectorExport = True
          Left = 593.582708900000000000
          Top = 0.212429999999983500
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS_ITEM."OSI_QUANTIDADE"]')
          ParentFont = False
        end
        object mmUnitario: TfrxMemoView
          AllowVectorExport = True
          Left = 640.779530000000000000
          Top = 0.212429999999983500
          Width = 47.244094490000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS_ITEM."OSI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object mmTotal: TfrxMemoView
          AllowVectorExport = True
          Left = 689.779530000000000000
          Top = 0.212429999999983500
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS_ITEM."OSI_VALOR_SUB_TOTAL"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 43.913420000000000000
          Top = 0.212429999999983500
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          DataField = 'OSI_PRODUTO'
          DataSet = frxdbdtstIMPRIMIR_OS_ITEM
          DataSetName = 'frxDBDatasetIMPRIMIR_OS_ITEM'
          DisplayFormat.DecimalSeparator = '0'
          DisplayFormat.FormatStr = '000'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS_ITEM."OSI_PRODUTO"]')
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
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Height = 22.677180000000000000
        ParentFont = False
        Top = 279.685220000000000000
        Width = 755.906000000000000000
        OnAfterPrint = 'GroupHeader1OnAfterPrint'
        Condition = 'frxDBDatasetIMPRIMIR_OS_ITEM."OSI_SETOR_COM_MEDIDA"'
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 12648158
          Memo.UTF8W = (
            'SETOR: [frxDBDatasetIMPRIMIR_OS_ITEM."OSI_SETOR_COM_MEDIDA"]')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object mmTotSetor: TfrxMemoView
          AllowVectorExport = True
          Left = 604.622450000000000000
          Width = 151.181200000000000000
          Height = 22.677180000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS_ITEM."OSS_TOTAL_SETOR"]')
          ParentFont = False
          VAlign = vaCenter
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
        Top = 362.834880000000000000
        Width = 755.906000000000000000
        object Memo19: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 577.220470000000000000
          Top = 3.779530000000022000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftTop]
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 659.661410000000000000
          Top = 3.779530000000022000
          Width = 95.622047244094500000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetIMPRIMIR_OS_ITEM."OSI_VALOR_SUB_TOTAL">,Master' +
              'Data1,1)]')
          ParentFont = False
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
        Height = 127.748024170000000000
        Top = 408.189240000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Footer2OnBeforePrint'
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 344.968460000000000000
          Top = 93.590600000000000000
          Width = 408.283550000000000000
          Height = 30.236240000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Data: _____/_____/__________     __________________________'
            
              '                                                                ' +
              '           Assinatura')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Top = 25.677365510000020000
          Width = 737.008350000000000000
          Height = 64.252010000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Obs.: [frxDBDatasetIMPRIMIR_OS."OS_OBSERVACAO"]')
          ParentFont = False
          WordBreak = True
        end
        object mmTitSubtotal: TfrxMemoView
          AllowVectorExport = True
          Top = 2.000000000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'SubTotal:')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTitDesconto: TfrxMemoView
          AllowVectorExport = True
          Left = 304.669140000000000000
          Top = 2.000000000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Desconto:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 577.220470000000000000
          Top = 2.000000000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmSubtotal: TfrxMemoView
          AllowVectorExport = True
          Left = 60.188620000000000000
          Top = 2.000000000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetIMPRIMIR_OS_ITEM."OSI_VALOR_TOTAL">,MasterData' +
              '1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDesconto: TfrxMemoView
          AllowVectorExport = True
          Left = 372.684910000000000000
          Top = 2.000000000000000000
          Width = 124.000000000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS."OS_VALOR_DESCONTO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTotalGeral: TfrxMemoView
          AllowVectorExport = True
          Left = 659.661410000000000000
          Top = 2.000000000000000000
          Width = 95.622047240000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetIMPRIMIR_OS_ITEM."OSI_VALOR_TOTAL">,MasterData' +
              '1)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Top = 21.937230000000000000
          Width = 755.906000000000000000
          Height = 0.102350000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object mmFormaPgto: TfrxMemoView
          AllowVectorExport = True
          Top = 93.590600000000000000
          Width = 340.157700000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Forma de Pagamento: [frxDBDatasetIMPRIMIR_OS."FPG_DESCRICAO"]')
          ParentFont = False
          WordBreak = True
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 234.330860000000000000
        Width = 755.906000000000000000
        object Memo36: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 1.779529999999994000
          Width = 41.574830000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Seq.')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 113.779530000000000000
          Top = 1.779529999999994000
          Width = 336.377938110000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 474.779530000000000000
          Top = 1.779529999999994000
          Width = 117.165430000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Observa'#231#227'o')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 593.582708900000000000
          Top = 1.779529999999994000
          Width = 45.354360000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 640.779530000000000000
          Top = 1.779529999999994000
          Width = 47.244094490000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Unit.')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 689.779530000000000000
          Top = 1.779529999999994000
          Width = 64.252010000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 43.913420000000000000
          Top = 1.779529999999994000
          Width = 68.031540000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
      end
    end
  end
  object fdqryREL_OS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select                                 '
      '  tb_ordem_servico.os_empresa,         '
      '  case tb_ordem_servico.os_status when '#39'A'#39' then '#39'ABERTO'#39
      '                                  when '#39'O'#39' then '#39'OR'#199'AMENTO'#39
      '                                  when '#39'E'#39' then '#39'ENTREGUE'#39
      '                                  when '#39'F'#39' then '#39'FATURADO'#39
      '                                  when '#39'C'#39' then '#39'CANCELADO'#39' '
      '  end as os_status,        '
      '  tb_ordem_servico.os_id,              '
      '  tb_ordem_servico.os_cliente,         '
      '  tb_ordem_servico.os_tecnico,         '
      '  tb_ordem_servico.os_dt_emissao,      '
      '  tb_ordem_servico.os_dt_faturamento,  '
      '  tb_ordem_servico.os_valor_total,     '
      '  tb_ordem_servico.os_valor_comissao,  '
      '  tb_cliente.cli_rsocial_nome,         '
      '  tb_cliente.cli_valor_mensalidade,    '
      '  tb_tecnico.tec_nome,                 '
      '  tb_ordem_servico.os_vendedor,        '
      '  tb_tipo_servico.tps_descricao,       '
      '  tb_vendedor.vdr_rsocial_nome,        '
      '  (select'
      '       count(*)'
      '   from tb_ordem_servico_item'
      '   where'
      '      ('
      '         (tb_ordem_servico_item.osi_empresa = :os_empresa)'
      '       and'
      
        '         (tb_ordem_servico_item.osi_ordem_servico = tb_ordem_ser' +
        'vico.os_id)'
      '      )'
      '  ) as os_qtde_pecas,'
      
        '  case :pQuebra when '#39'V'#39' then '#39'Vendedor: '#39' || tb_ordem_servico.o' +
        's_vendedor || '#39' - '#39' || tb_vendedor.vdr_rsocial_nome'
      
        '                         else '#39'Cliente: '#39' || tb_ordem_servico.os' +
        '_cliente || '#39' - '#39' || tb_cliente.cli_rsocial_nome'
      '  end as pRelTitQuebra,'
      '  case :pQuebra when '#39'V'#39' then tb_vendedor.vdr_rsocial_nome'
      '                         else tb_cliente.cli_rsocial_nome'
      '  end as pRelQuebra,'
      
        '  case :pQuebra when '#39'V'#39' then tb_ordem_servico.os_cliente || '#39' -' +
        ' '#39' || tb_cliente.cli_rsocial_nome'
      
        '                         else tb_ordem_servico.os_vendedor || '#39' ' +
        '- '#39' || tb_vendedor.vdr_rsocial_nome'
      '  end as pRelListaQuebra'
      'from tb_ordem_servico'
      
        '   left outer join tb_tecnico on (tb_ordem_servico.os_empresa = ' +
        'tb_tecnico.tec_empresa) and (tb_ordem_servico.os_tecnico = tb_te' +
        'cnico.tec_id)'
      
        '   left outer join tb_cliente on (tb_ordem_servico.os_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_ordem_servico.os_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_tipo_servico on (tb_ordem_servico.os_empre' +
        'sa = tb_tipo_servico.tps_empresa) and (tb_ordem_servico.os_tipo_' +
        'servico = tb_tipo_servico.tps_id)'
      
        '   left outer join tb_vendedor on (tb_ordem_servico.os_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_ordem_servico.os_vendedor = tb' +
        '_vendedor.vdr_id)'
      'where '
      '   ('
      '      (tb_ordem_servico.os_empresa = :os_empresa)'
      '    and'
      
        '      (tb_ordem_servico.os_dt_emissao between :DataInicial and :' +
        'DataFinal)'
      '   )'
      'order by pRelQuebra, tb_cliente.cli_rsocial_nome'
      '')
    Left = 632
    Top = 104
    ParamData = <
      item
        Name = 'OS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PQUEBRA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end
      item
        Name = 'DATAINICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATAFINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREL_OSOS_EMPRESA: TIntegerField
      FieldName = 'OS_EMPRESA'
      Origin = 'OS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_OSOS_ID: TIntegerField
      FieldName = 'OS_ID'
      Origin = 'OS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_OSOS_CLIENTE: TIntegerField
      FieldName = 'OS_CLIENTE'
      Origin = 'OS_CLIENTE'
    end
    object fdqryREL_OSOS_TECNICO: TIntegerField
      FieldName = 'OS_TECNICO'
      Origin = 'OS_TECNICO'
    end
    object fdqryREL_OSOS_DT_EMISSAO: TDateField
      FieldName = 'OS_DT_EMISSAO'
      Origin = 'OS_DT_EMISSAO'
    end
    object fdqryREL_OSOS_DT_FATURAMENTO: TDateField
      FieldName = 'OS_DT_FATURAMENTO'
      Origin = 'OS_DT_FATURAMENTO'
    end
    object fdqryREL_OSOS_VALOR_TOTAL: TBCDField
      FieldName = 'OS_VALOR_TOTAL'
      Origin = 'OS_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_OSOS_VALOR_COMISSAO: TBCDField
      FieldName = 'OS_VALOR_COMISSAO'
      Origin = 'OS_VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_OSCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_OSTEC_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TEC_NOME'
      Origin = 'TEC_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_OSOS_VENDEDOR: TIntegerField
      FieldName = 'OS_VENDEDOR'
      Origin = 'OS_VENDEDOR'
    end
    object fdqryREL_OSTPS_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_OSVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_OSOS_QTDE_PECAS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'OS_QTDE_PECAS'
      Origin = 'OS_QTDE_PECAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_OSCLI_VALOR_MENSALIDADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_VALOR_MENSALIDADE'
      Origin = 'CLI_VALOR_MENSALIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_OSOS_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'OS_STATUS'
      Origin = 'OS_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryREL_OSPRELTITQUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRELTITQUEBRA'
      Origin = 'PRELTITQUEBRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 124
    end
    object fdqryREL_OSPRELQUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRELQUEBRA'
      Origin = 'PRELQUEBRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_OSPRELLISTAQUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRELLISTAQUEBRA'
      Origin = 'PRELLISTAQUEBRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 114
    end
  end
  object frxdbdtstREL_OS: TfrxDBDataset
    UserName = 'frxDBDatasetREL_OS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OS_EMPRESA=OS_EMPRESA'
      'OS_ID=OS_ID'
      'OS_CLIENTE=OS_CLIENTE'
      'OS_TECNICO=OS_TECNICO'
      'OS_DT_EMISSAO=OS_DT_EMISSAO'
      'OS_DT_FATURAMENTO=OS_DT_FATURAMENTO'
      'OS_VALOR_TOTAL=OS_VALOR_TOTAL'
      'OS_VALOR_COMISSAO=OS_VALOR_COMISSAO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'TEC_NOME=TEC_NOME'
      'OS_VENDEDOR=OS_VENDEDOR'
      'TPS_DESCRICAO=TPS_DESCRICAO'
      'VDR_RSOCIAL_NOME=VDR_RSOCIAL_NOME'
      'OS_QTDE_PECAS=OS_QTDE_PECAS'
      'CLI_VALOR_MENSALIDADE=CLI_VALOR_MENSALIDADE'
      'OS_STATUS=OS_STATUS'
      'PRELTITQUEBRA=PRELTITQUEBRA'
      'PRELQUEBRA=PRELQUEBRA'
      'PRELLISTAQUEBRA=PRELLISTAQUEBRA')
    DataSet = fdqryREL_OS
    BCDToCurrency = False
    DataSetOptions = []
    Left = 632
    Top = 153
  end
  object frxREL_OS: TfrxReport
    Version = '2023.1'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 42669.398540798610000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      '     '
      '  if (<frxDBDatasetREL_OS."CLI_VALOR_MENSALIDADE"> > 0) then'
      
        '    mmoTotalPagar.memo.Text := '#39'R$ '#39' + FormatFloat('#39'0.00'#39', <frxD' +
        'BDatasetREL_OS."CLI_VALOR_MENSALIDADE">)  '
      '  else'
      '    mmoTotalPagar.memo.Text := memo16.memo.Text;  '
      
        '    //mmoTotalPagar.memo.Text := '#39'R$ '#39' + FormatFloat('#39'0.00'#39', SUM' +
        '(<frxDBDatasetREL_OS."OS_VALOR_TOTAL">,MasterData1,0));'
      '    '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 632
    Top = 202
    Datasets = <
      item
        DataSet = frxdbdtstREL_OS
        DataSetName = 'frxDBDatasetREL_OS'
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
        Name = 'vVendedor'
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
    object RelOS: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 226.771800000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_OS
        DataSetName = 'frxDBDatasetREL_OS'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object frxDBClienteCLI_ID: TfrxMemoView
          AllowVectorExport = True
          Left = 74.952380950000000000
          Top = 1.889763780000010000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          DataField = 'OS_ID'
          DataSet = frxdbdtstREL_OS
          DataSetName = 'frxDBDatasetREL_OS'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_OS."OS_ID"]')
          ParentFont = False
        end
        object mmoDetalheVendedor: TfrxMemoView
          AllowVectorExport = True
          Left = 257.695114280000000000
          Top = 1.889763780000000000
          Width = 290.851268100000000000
          Height = 15.118110240000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_OS."PRELLISTAQUEBRA"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object frxDBClienteCLI_FANTASIA_APELIDO: TfrxMemoView
          AllowVectorExport = True
          Left = 125.605924260000000000
          Top = 1.889763780000010000
          Width = 63.914657140000000000
          Height = 15.118110240000000000
          DataField = 'OS_DT_EMISSAO'
          DataSet = frxdbdtstREL_OS
          DataSetName = 'frxDBDatasetREL_OS'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_OS."OS_DT_EMISSAO"]')
          ParentFont = False
        end
        object frxDBClienteCLI_LIMITE_CREDITO: TfrxMemoView
          AllowVectorExport = True
          Left = 695.590600950000000000
          Top = 1.889763780000010000
          Width = 60.135127140000000000
          Height = 15.118110240000000000
          DataField = 'OS_VALOR_TOTAL'
          DataSet = frxdbdtstREL_OS
          DataSetName = 'frxDBDatasetREL_OS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_OS."OS_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 192.238095240000000000
          Top = 1.889763780000010000
          Width = 63.914657140000000000
          Height = 15.118110240000000000
          DataField = 'OS_DT_FATURAMENTO'
          DataSet = frxdbdtstREL_OS
          DataSetName = 'frxDBDatasetREL_OS'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_OS."OS_DT_FATURAMENTO"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 552.333333330000000000
          Top = 1.889763780000010000
          Width = 105.489487140000000000
          Height = 15.118110240000000000
          DataField = 'TPS_DESCRICAO'
          DataSet = frxdbdtstREL_OS
          DataSetName = 'frxDBDatasetREL_OS'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_OS."TPS_DESCRICAO"]')
          ParentFont = False
        end
        object mmPecas: TfrxMemoView
          AllowVectorExport = True
          Left = 659.527559060000000000
          Top = 1.889763780000010000
          Width = 33.678417140000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_OS
          DataSetName = 'frxDBDatasetREL_OS'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_OS."OS_QTDE_PECAS"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 2.000000000000000000
          Width = 71.811030940000000000
          Height = 15.118110240000000000
          DataField = 'OS_STATUS'
          DataSet = frxdbdtstREL_OS
          DataSetName = 'frxDBDatasetREL_OS'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_OS."OS_STATUS"]')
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
        Height = 18.897632910000000000
        Top = 411.968770000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897632910000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.889763780000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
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
        Height = 30.236205830000000000
        Top = 173.858380000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBDatasetREL_OS."PRELQUEBRA">'
        object mmoQuebraCliente: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          DataSet = DMCliente.frxdbdtstREL_POSITIVACAO
          DataSetName = 'frxDBPOSITIVACAO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBDatasetREL_OS."PRELTITQUEBRA"]')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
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
        Height = 39.685036930000000000
        Top = 268.346630000000000000
        Width = 755.906000000000000000
        object Memo22: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 39.685036930000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 695.590600950000000000
          Top = 1.889763780000010000
          Width = 60.135127140000000000
          Height = 15.118110240000000000
          DataSet = DMCliente.frxdbdtstREL_POSITIVACAO
          DataSetName = 'frxDBPOSITIVACAO'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetREL_OS."OS_VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 552.333333330000000000
          Top = 1.889763780000010000
          Width = 105.489487140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 659.527559060000000000
          Top = 1.889763780000010000
          Width = 33.678417140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetREL_OS."OS_QTDE_PECAS">,MasterData1)]')
          ParentFont = False
        end
        object mmoTotalPagar: TfrxMemoView
          AllowVectorExport = True
          Left = 695.590600950000000000
          Top = 21.456710000000000000
          Width = 60.135127140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 552.333333330000000000
          Top = 21.456710000000000000
          Width = 105.489487140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total a Pagar:')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 659.527559060000000000
          Top = 21.456710000000000000
          Width = 33.678417140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetREL_OS."OS_QTDE_PECAS">,MasterData1)]')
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
        Height = 18.897637800000000000
        Top = 370.393940000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 695.590600950000000000
          Top = 1.889763780000010000
          Width = 60.135127140000000000
          Height = 15.118110240000000000
          DataSet = DMCliente.frxdbdtstREL_POSITIVACAO
          DataSetName = 'frxDBPOSITIVACAO'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetREL_OS."OS_VALOR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 552.333333330000000000
          Top = 1.889763780000010000
          Width = 105.489487140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 659.527559060000000000
          Top = 1.889763780000010000
          Width = 33.678417140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetREL_OS."OS_QTDE_PECAS">,MasterData1)]')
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
        Height = 96.000000000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 77.102350000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 1.079777140000000000
          Width = 393.071120000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Listagem de OS')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 31.316017140000000000
          Width = 393.071120000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordBreak = True
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 60.331787140000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 152.913110950000000000
          Top = 60.331831080000000000
          Width = 124.724490000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 398.299939040000000000
          Top = 1.079777140000000000
          Width = 359.055350000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 74.952380950000000000
          Top = 77.102362200000000000
          Width = 49.133850940000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 257.695114280000000000
          Top = 77.102362200000000000
          Width = 290.851268100000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 125.605924260000000000
          Top = 77.102362200000000000
          Width = 63.914657140000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 695.590600950000000000
          Top = 77.102362200000000000
          Width = 60.135127140000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor OS')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 192.238095240000000000
          Top = 77.102362200000000000
          Width = 63.914657140000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Faturado')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 659.527559060000000000
          Top = 77.102362204724400000
          Width = 33.678417140000000000
          Height = 18.897637795275600000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Pe'#231'as')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 552.333333330000000000
          Top = 77.102362204724400000
          Width = 105.489487140000000000
          Height = 18.897637795275600000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 77.102362200000000000
          Width = 71.811030940000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqrySEL_OS_FATURAR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select '
      '    tb_ordem_servico.os_empresa,'
      '    tb_ordem_servico.os_id,'
      '    tb_ordem_servico.os_status,'
      '    tb_ordem_servico.os_selecionado,'
      '    tb_ordem_servico.os_cliente,'
      '    tb_ordem_servico.os_dt_emissao,'
      '    tb_ordem_servico.os_dt_lancamento,'
      '    tb_ordem_servico.os_valor_total,'
      '    tb_ordem_servico.os_forma_pagto,'
      '    tb_ordem_servico.os_valor_recebido_dinheiro,'
      '    tb_ordem_servico.os_valor_recebido_cartao,'
      '    tb_ordem_servico.os_valor_recebido_cheque,'
      '    tb_ordem_servico.os_valor_total_recebido,'
      '    tb_ordem_servico.os_valor_total_receber,'
      '    tb_ordem_servico.os_valor_comissao,'
      '    tb_ordem_servico.os_valor_servico,'
      '    tb_ordem_servico.os_valor_prod,'
      '    tb_ordem_servico.os_dt_faturamento,'
      '    tb_ordem_servico.os_valor_recebido_credito,'
      '    tb_ordem_servico.os_gera_financeiro,'
      '    tb_ordem_servico.os_comissao_tecnico,'
      '    tb_ordem_servico.os_comissao_vendedor,'
      '    tb_ordem_servico.os_caixa,'
      '    tb_ordem_servico.os_valor_comissao_vend,'
      '    tb_ordem_servico.os_dt_entrega,'
      '    tb_ordem_servico.os_vendedor,'
      '    tb_ordem_servico.os_mensagem_faturamento,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_vendedor.vdr_rsocial_nome'
      'from tb_ordem_servico'
      
        '   left outer join tb_cliente on (tb_ordem_servico.os_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_ordem_servico.os_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_forma_pagto on (tb_ordem_servico.os_forma_' +
        'pagto = tb_forma_pagto.fpg_id) and (tb_ordem_servico.os_empresa ' +
        '= tb_forma_pagto.fpg_empresa)'
      
        '   left outer join tb_vendedor on (tb_ordem_servico.os_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_ordem_servico.os_vendedor = tb' +
        '_vendedor.vdr_id)'
      'where '
      '   ('
      '      (tb_ordem_servico.os_empresa = :os_empresa)'
      '   and '
      '      (tb_ordem_servico.os_cliente = :os_cliente)'
      '   and '
      '      (tb_ordem_servico.os_status = '#39'E'#39')'
      '   and '
      
        '      (tb_ordem_servico.os_dt_emissao between :data_inicial and ' +
        ':data_final)'
      '   )')
    Left = 632
    Top = 250
    ParamData = <
      item
        Name = 'OS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OS_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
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
    object fdqrySEL_OS_FATURAROS_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'OS_EMPRESA'
      Origin = 'OS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_OS_FATURAROS_ID: TIntegerField
      DisplayLabel = 'C'#243'd. O.S'
      FieldName = 'OS_ID'
      Origin = 'OS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_OS_FATURAROS_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'OS_STATUS'
      Origin = 'OS_STATUS'
      Size = 1
    end
    object fdqrySEL_OS_FATURAROS_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'OS_SELECIONADO'
      Origin = 'OS_SELECIONADO'
      Size = 1
    end
    object fdqrySEL_OS_FATURAROS_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'OS_CLIENTE'
      Origin = 'OS_CLIENTE'
    end
    object fdqrySEL_OS_FATURARCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_OS_FATURARCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Apelido Cliente'
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_OS_FATURAROS_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'OS_DT_EMISSAO'
      Origin = 'OS_DT_EMISSAO'
    end
    object fdqrySEL_OS_FATURAROS_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'OS_DT_LANCAMENTO'
      Origin = 'OS_DT_LANCAMENTO'
    end
    object fdqrySEL_OS_FATURAROS_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'OS_VALOR_TOTAL'
      Origin = 'OS_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_OS_FATURAROS_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'C'#243'd. Fpgt'
      FieldName = 'OS_FORMA_PAGTO'
      Origin = 'OS_FORMA_PAGTO'
    end
    object fdqrySEL_OS_FATURARFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma de Pagamento'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_OS_FATURAROS_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Recebido em Dinheiro'
      FieldName = 'OS_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'OS_VALOR_RECEBIDO_DINHEIRO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_OS_FATURAROS_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Valor Recebido em Cart'#227'o'
      FieldName = 'OS_VALOR_RECEBIDO_CARTAO'
      Origin = 'OS_VALOR_RECEBIDO_CARTAO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_OS_FATURAROS_VALOR_RECEBIDO_CHEQUE: TBCDField
      DisplayLabel = 'Valor Recebido em Cheque'
      FieldName = 'OS_VALOR_RECEBIDO_CHEQUE'
      Origin = 'OS_VALOR_RECEBIDO_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_OS_FATURAROS_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Total Recebido'
      FieldName = 'OS_VALOR_TOTAL_RECEBIDO'
      Origin = 'OS_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_OS_FATURAROS_VALOR_TOTAL_RECEBER: TBCDField
      DisplayLabel = 'Valor Total a Receber'
      FieldName = 'OS_VALOR_TOTAL_RECEBER'
      Origin = 'OS_VALOR_TOTAL_RECEBER'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_OS_FATURAROS_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor de Comiss'#227'o'
      FieldName = 'OS_VALOR_COMISSAO'
      Origin = 'OS_VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_OS_FATURAROS_VALOR_SERVICO: TBCDField
      DisplayLabel = 'Valor de Servi'#231'os'
      FieldName = 'OS_VALOR_SERVICO'
      Origin = 'OS_VALOR_SERVICO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_OS_FATURAROS_VALOR_PROD: TBCDField
      DisplayLabel = 'Valor de Produtos'
      FieldName = 'OS_VALOR_PROD'
      Origin = 'OS_VALOR_PROD'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_OS_FATURAROS_DT_FATURAMENTO: TDateField
      DisplayLabel = 'Data de Faturamento'
      FieldName = 'OS_DT_FATURAMENTO'
      Origin = 'OS_DT_FATURAMENTO'
    end
    object fdqrySEL_OS_FATURAROS_VALOR_RECEBIDO_CREDITO: TBCDField
      DisplayLabel = 'Valor Recebido Cr'#233'ditos'
      FieldName = 'OS_VALOR_RECEBIDO_CREDITO'
      Origin = 'OS_VALOR_RECEBIDO_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_OS_FATURAROS_GERA_FINANCEIRO: TStringField
      DisplayLabel = 'Gerar Financeiro'
      FieldName = 'OS_GERA_FINANCEIRO'
      Origin = 'OS_GERA_FINANCEIRO'
      Size = 1
    end
    object fdqrySEL_OS_FATURAROS_COMISSAO_TECNICO: TBCDField
      DisplayLabel = 'Comiss'#227'o T'#233'cnico'
      FieldName = 'OS_COMISSAO_TECNICO'
      Origin = 'OS_COMISSAO_TECNICO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_OS_FATURAROS_COMISSAO_VENDEDOR: TBCDField
      DisplayLabel = 'Comiss'#227'o Vendedor'
      FieldName = 'OS_COMISSAO_VENDEDOR'
      Origin = 'OS_COMISSAO_VENDEDOR'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_OS_FATURAROS_CAIXA: TIntegerField
      DisplayLabel = 'C'#243'd. Caixa'
      FieldName = 'OS_CAIXA'
      Origin = 'OS_CAIXA'
    end
    object fdqrySEL_OS_FATURAROS_VALOR_COMISSAO_VEND: TBCDField
      DisplayLabel = 'Valor de Comiss'#227'o Vendedor'
      FieldName = 'OS_VALOR_COMISSAO_VEND'
      Origin = 'OS_VALOR_COMISSAO_VEND'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_OS_FATURAROS_DT_ENTREGA: TDateField
      DisplayLabel = 'Data de Entrega'
      FieldName = 'OS_DT_ENTREGA'
      Origin = 'OS_DT_ENTREGA'
    end
    object fdqrySEL_OS_FATURAROS_VENDEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Vendedor'
      FieldName = 'OS_VENDEDOR'
      Origin = 'OS_VENDEDOR'
    end
    object fdqrySEL_OS_FATURARVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_OS_FATURAROS_MENSAGEM_FATURAMENTO: TStringField
      DisplayLabel = 'Mensagem de Faturamento'
      FieldName = 'OS_MENSAGEM_FATURAMENTO'
      Origin = 'OS_MENSAGEM_FATURAMENTO'
      Size = 100
    end
  end
  object dsSEL_OS_FATURAR: TDataSource
    DataSet = fdqrySEL_OS_FATURAR
    Left = 632
    Top = 301
  end
  object fdqryVALORES_FATURAR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select '
      '    tb_ordem_servico.os_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_ordem_servico.os_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido,    '
      
        '    coalesce(SUM(tb_ordem_servico.os_valor_total), 0) as total_c' +
        'liente,'
      
        '    coalesce(SUM(tb_ordem_servico.os_valor_comissao_vend), 0) as' +
        ' total_comissao'
      'from tb_ordem_servico'
      
        '   left outer join tb_cliente on (tb_ordem_servico.os_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_ordem_servico.os_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_vendedor on (tb_ordem_servico.os_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_ordem_servico.os_vendedor = tb' +
        '_vendedor.vdr_id)'
      'where '
      '   ('
      '      (tb_ordem_servico.os_empresa = :os_empresa)'
      '    and'
      '      (tb_ordem_servico.os_selecionado = '#39'S'#39')'
      '    and'
      '      (tb_ordem_servico.os_status = '#39'E'#39')'
      '    and'
      '      (tb_ordem_servico.os_gera_financeiro = '#39'S'#39')'
      '   )'
      
        '   group by tb_ordem_servico.os_cliente, tb_cliente.cli_rsocial_' +
        'nome, tb_ordem_servico.os_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido ')
    Left = 632
    Top = 351
    ParamData = <
      item
        Name = 'OS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryVALORES_FATURAROS_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'OS_CLIENTE'
      Origin = 'OS_CLIENTE'
    end
    object fdqryVALORES_FATURARCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryVALORES_FATURAROS_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'OS_VENDEDOR'
      Origin = 'OS_VENDEDOR'
    end
    object fdqryVALORES_FATURARVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryVALORES_FATURARTOTAL_CLIENTE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Cliente'
      FieldName = 'TOTAL_CLIENTE'
      Origin = 'TOTAL_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryVALORES_FATURARTOTAL_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'TOTAL_COMISSAO'
      Origin = 'TOTAL_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsVALORES_FATURAR: TDataSource
    AutoEdit = False
    DataSet = fdqryVALORES_FATURAR
    Left = 632
    Top = 404
  end
  object fdqryREL_OS_DETALHADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select '
      '    tb_ordem_servico_item.osi_ordem_servico,'
      '    tb_ordem_servico_item.osi_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_tipo_produto,'
      '    tb_ordem_servico.os_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_ordem_servico.os_dt_faturamento,'
      '    sum(tb_ordem_servico_item.osi_quantidade) as osi_quantidade,'
      
        '    sum(tb_ordem_servico_item.osi_valor_total) as osi_valor_tota' +
        'l'
      'from tb_ordem_servico_item'
      
        '   left outer join tb_ordem_servico on (tb_ordem_servico_item.os' +
        'i_empresa = tb_ordem_servico.os_empresa) and (tb_ordem_servico_i' +
        'tem.osi_ordem_servico = tb_ordem_servico.os_id)'
      
        '   left outer join tb_produto on (tb_ordem_servico_item.osi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_ordem_servico_item.osi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_tecnico on (tb_ordem_servico_item.osi_empr' +
        'esa = tb_tecnico.tec_empresa) and (tb_ordem_servico_item.osi_tec' +
        'nico = tb_tecnico.tec_id)'
      
        '   left outer join tb_vendedor on (tb_ordem_servico_item.osi_emp' +
        'resa = tb_vendedor.vdr_empresa) and (tb_ordem_servico_item.osi_t' +
        'ecnico = tb_vendedor.vdr_id)'
      
        '   left outer join tb_cliente on (tb_ordem_servico.os_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_ordem_servico.os_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      'where '
      '   ('
      '      (tb_ordem_servico_item.osi_empresa = :osi_empresa)'
      '   and '
      '      (tb_produto.prd_tipo_produto = '#39'S'#39')'
      ''
      '   )'
      'group by tb_ordem_servico_item.osi_produto,'
      '         tb_ordem_servico_item.osi_ordem_servico,'
      '         tb_produto.prd_descricao,'
      '         tb_produto.prd_tipo_produto,'
      '         tb_ordem_servico.os_cliente,'
      '         tb_cliente.cli_rsocial_nome,'
      '         tb_ordem_servico.os_dt_faturamento'
      ''
      'order by tb_produto.prd_descricao, tb_cliente.cli_rsocial_nome'
      ''
      ''
      '')
    Left = 912
    Top = 104
    ParamData = <
      item
        Name = 'OSI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_OS_DETALHADOOSI_ORDEM_SERVICO: TIntegerField
      FieldName = 'OSI_ORDEM_SERVICO'
      Origin = 'OSI_ORDEM_SERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_OS_DETALHADOOSI_PRODUTO: TIntegerField
      FieldName = 'OSI_PRODUTO'
      Origin = 'OSI_PRODUTO'
    end
    object fdqryREL_OS_DETALHADOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryREL_OS_DETALHADOPRD_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryREL_OS_DETALHADOOS_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'OS_CLIENTE'
      Origin = 'OS_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_OS_DETALHADOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_OS_DETALHADOOS_DT_FATURAMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'OS_DT_FATURAMENTO'
      Origin = 'OS_DT_FATURAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_OS_DETALHADOOSI_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'OSI_QUANTIDADE'
      Origin = 'OSI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryREL_OS_DETALHADOOSI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'OSI_VALOR_TOTAL'
      Origin = 'OSI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxdbREL_OS_DETALHADO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_OS_DETALHADO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OSI_ORDEM_SERVICO=OSI_ORDEM_SERVICO'
      'OSI_PRODUTO=OSI_PRODUTO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PRD_TIPO_PRODUTO=PRD_TIPO_PRODUTO'
      'OS_CLIENTE=OS_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'OS_DT_FATURAMENTO=OS_DT_FATURAMENTO'
      'OSI_QUANTIDADE=OSI_QUANTIDADE'
      'OSI_VALOR_TOTAL=OSI_VALOR_TOTAL')
    DataSet = fdqryREL_OS_DETALHADO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 912
    Top = 153
  end
  object frxREL_OS_DETALHADO: TfrxReport
    Version = '2023.1'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 43183.456631851850000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '    mmoLinha.Color := $00EBEBEB'
      '  else'
      '    mmoLinha.Color := clWhite;'
      'end;'
      '        '
      'begin'
      ''
      'end.')
    Left = 912
    Top = 202
    Datasets = <
      item
        DataSet = frxdbREL_OS_DETALHADO
        DataSetName = 'frxDBDatasetREL_OS_DETALHADO'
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
        Name = 'vVendedor'
        Value = Null
      end
      item
        Name = 'vQuebra'
        Value = Null
      end
      item
        Name = 'vListaItens'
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
    object RelOSDetalhado: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 215.433210000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_OS_DETALHADO
        DataSetName = 'frxDBDatasetREL_OS_DETALHADO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object frxDBClienteCLI_ID: TfrxMemoView
          AllowVectorExport = True
          Left = 72.763411890000000000
          Top = 1.889763780000010000
          Width = 71.811030940000000000
          Height = 15.118110240000000000
          DataField = 'OSI_QUANTIDADE'
          DataSet = frxdbREL_OS_DETALHADO
          DataSetName = 'frxDBDatasetREL_OS_DETALHADO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_OS_DETALHADO."OSI_QUANTIDADE"]')
          ParentFont = False
        end
        object mmoDetalheVendedor: TfrxMemoView
          AllowVectorExport = True
          Left = 288.196504710000000000
          Top = 1.889763780000010000
          Width = 458.472418980000000000
          Height = 15.118110240000000000
          DataSet = DMCliente.frxdbdtstCliente
          DataSetName = 'frxDBCliente'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_OS_DETALHADO."OS_CLIENTE">] - [<frxDBDatasetRE' +
              'L_OS_DETALHADO."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object frxDBClienteCLI_FANTASIA_APELIDO: TfrxMemoView
          AllowVectorExport = True
          Left = 144.574442830000000000
          Top = 1.889763780000010000
          Width = 71.811030940000000000
          Height = 15.118110240000000000
          DataField = 'OSI_VALOR_TOTAL'
          DataSet = frxdbREL_OS_DETALHADO
          DataSetName = 'frxDBDatasetREL_OS_DETALHADO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_OS_DETALHADO."OSI_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 216.385473770000000000
          Top = 1.889763780000010000
          Width = 71.811030940000000000
          Height = 15.118110240000000000
          DataField = 'OS_DT_FATURAMENTO'
          DataSet = frxdbREL_OS_DETALHADO
          DataSetName = 'frxDBDatasetREL_OS_DETALHADO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_OS_DETALHADO."OS_DT_FATURAMENTO"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 2.000000000000000000
          Width = 71.811030940000000000
          Height = 15.118110240000000000
          DataField = 'OSI_ORDEM_SERVICO'
          DataSet = frxdbREL_OS_DETALHADO
          DataSetName = 'frxDBDatasetREL_OS_DETALHADO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_OS_DETALHADO."OSI_ORDEM_SERVICO"]')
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
        Height = 18.897632910000000000
        Top = 385.512060000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897632910000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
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
        Height = 18.897637795275600000
        Top = 173.858380000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBDatasetREL_OS_DETALHADO."PRD_DESCRICAO">'
        object mmoQuebraCliente: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637795275600000
          DataSet = DMCliente.frxdbdtstREL_POSITIVACAO
          DataSetName = 'frxDBPOSITIVACAO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Fill.BackColor = clWindow
          Memo.UTF8W = (
            
              'Descri'#231#227'o do Produto: [frxDBDatasetREL_OS_DETALHADO."OSI_PRODUTO' +
              '"] - [frxDBDatasetREL_OS_DETALHADO."PRD_DESCRICAO"]')
          ParentFont = False
          Formats = <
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
        Top = 257.008040000000000000
        Width = 755.906000000000000000
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 755.906000000000000000
          Height = 19.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 144.574442830000000000
          Top = 3.653369999999996000
          Width = 71.811030940000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_OS
          DataSetName = 'frxDBDatasetREL_OS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_OS_DETALHADO."OSI_VALOR_TOTAL">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 3.653369999999996000
          Width = 71.811030940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 72.763411890000000000
          Top = 3.653369999999996000
          Width = 71.811030940000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_OS
          DataSetName = 'frxDBDatasetREL_OS'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_OS_DETALHADO."OSI_QUANTIDADE">,MasterData1' +
              ')]')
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
        Height = 22.677165350000000000
        Top = 340.157700000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Top = 1.133858270000019000
          Width = 755.906000000000000000
          Height = 20.031496060000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 144.574442830000000000
          Top = 4.283239999999978000
          Width = 71.811030940000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_OS
          DataSetName = 'frxDBDatasetREL_OS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_OS_DETALHADO."OSI_VALOR_TOTAL">,MasterData' +
              '1)]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 4.283239999999978000
          Width = 71.811030940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 72.763411890000000000
          Top = 4.283239999999978000
          Width = 71.811030940000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_OS
          DataSetName = 'frxDBDatasetREL_OS'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_OS_DETALHADO."OSI_QUANTIDADE">,MasterData1' +
              ')]')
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
        Height = 96.000000000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 77.102350000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 1.079777140000001000
          Width = 393.071120000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Listagem de OS Detalhada')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 31.316017140000000000
          Width = 393.071120000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordBreak = True
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 60.331787140000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 152.913110950000000000
          Top = 60.331831080000000000
          Width = 124.724490000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 396.850650000000000000
          Top = 1.079777140000001000
          Width = 359.055350000000000000
          Height = 71.811070000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 72.424821890000000000
          Top = 77.102362200000000000
          Width = 71.811030940000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmoNome: TfrxMemoView
          AllowVectorExport = True
          Left = 287.857914710000000000
          Top = 77.102362200000000000
          Width = 364.488188980000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 144.235852830000000000
          Top = 77.102362200000000000
          Width = 71.811030940000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 216.046883770000000000
          Top = 77.102362200000000000
          Width = 71.811030940000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Faturado')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Top = 77.102362200000000000
          Width = 71.811030940000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'N'#186' OS')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryREL_OS_ITENS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select '
      '    tb_ordem_servico_item.osi_empresa,'
      '    tb_ordem_servico_item.osi_ordem_servico,'
      '    tb_ordem_servico_item.osi_sequencia,'
      '    tb_ordem_servico_item.osi_produto,'
      '    tb_ordem_servico_item.osi_descricao,'
      '    tb_ordem_servico_item.osi_quantidade,'
      '    tb_ordem_servico_item.osi_unidade,'
      '    tb_ordem_servico_item.osi_valor_unitario,'
      '    tb_ordem_servico_item.osi_valor_desconto,'
      '    tb_ordem_servico_item.osi_valor_acrescimo,'
      '    tb_ordem_servico_item.osi_valor_total,'
      '    tb_ordem_servico_item.osi_valor_sub_total,'
      '    tb_ordem_servico_item.osi_tipo_produto,'
      '    tb_ordem_servico_item.osi_observacao,'
      '    tb_ordem_servico_item.osi_tecnico,'
      '    tb_ordem_servico_item.osi_vendedor,'
      '    tb_ordem_servico_item.osi_tipo_servico,'
      '    tb_ordem_servico_item.osi_peca_cliente,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_cod_barras,'
      '    tb_produto.prd_local,'
      '    tb_peca_cliente.pca_descricao,'
      '    tb_peca_cliente.pca_numero_serie,'
      '    tb_tipo_servico.tps_descricao,'
      '    tb_tecnico.tec_nome,'
      '    tb_vendedor.vdr_fantasia_apelido'
      'from tb_ordem_servico_item'
      
        '   left outer join tb_ordem_servico on (tb_ordem_servico_item.os' +
        'i_empresa = tb_ordem_servico.os_empresa) and (tb_ordem_servico_i' +
        'tem.osi_ordem_servico = tb_ordem_servico.os_id)'
      
        '   left outer join tb_produto on (tb_ordem_servico_item.osi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_ordem_servico_item.osi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_peca_cliente on (tb_ordem_servico_item.osi' +
        '_empresa = tb_peca_cliente.pca_empresa) and (tb_ordem_servico_it' +
        'em.osi_peca_cliente = tb_peca_cliente.pca_id)'
      
        '   left outer join tb_tipo_servico on (tb_ordem_servico_item.osi' +
        '_empresa = tb_tipo_servico.tps_empresa) and (tb_ordem_servico_it' +
        'em.osi_tipo_servico = tb_tipo_servico.tps_id)'
      
        '   left outer join tb_tecnico on (tb_ordem_servico_item.osi_empr' +
        'esa = tb_tecnico.tec_empresa) and (tb_ordem_servico_item.osi_tec' +
        'nico = tb_tecnico.tec_id)'
      
        '   left outer join tb_vendedor on (tb_ordem_servico_item.osi_emp' +
        'resa = tb_vendedor.vdr_empresa) and (tb_ordem_servico_item.osi_t' +
        'ecnico = tb_vendedor.vdr_id)'
      
        '   left outer join tb_cliente on (tb_ordem_servico.os_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_ordem_servico.os_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      'where '
      '   ('
      '      (tb_ordem_servico_item.osi_empresa = :osi_empresa)'
      '   and '
      
        '      (tb_ordem_servico_item.osi_ordem_servico = :osi_ordem_serv' +
        'ico)'
      '   )'
      'order by tb_ordem_servico_item.osi_sequencia')
    Left = 775
    Top = 104
    ParamData = <
      item
        Name = 'OSI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OSI_ORDEM_SERVICO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_OS_ITENSOSI_EMPRESA: TIntegerField
      FieldName = 'OSI_EMPRESA'
      Origin = 'OSI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_OS_ITENSOSI_ORDEM_SERVICO: TIntegerField
      FieldName = 'OSI_ORDEM_SERVICO'
      Origin = 'OSI_ORDEM_SERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_OS_ITENSOSI_SEQUENCIA: TIntegerField
      FieldName = 'OSI_SEQUENCIA'
      Origin = 'OSI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_OS_ITENSOSI_PRODUTO: TIntegerField
      FieldName = 'OSI_PRODUTO'
      Origin = 'OSI_PRODUTO'
    end
    object fdqryREL_OS_ITENSOSI_DESCRICAO: TStringField
      FieldName = 'OSI_DESCRICAO'
      Origin = 'OSI_DESCRICAO'
      Size = 100
    end
    object fdqryREL_OS_ITENSOSI_QUANTIDADE: TFMTBCDField
      FieldName = 'OSI_QUANTIDADE'
      Origin = 'OSI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryREL_OS_ITENSOSI_UNIDADE: TStringField
      DisplayWidth = 4
      FieldName = 'OSI_UNIDADE'
      Origin = 'OSI_UNIDADE'
      Size = 4
    end
    object fdqryREL_OS_ITENSOSI_VALOR_UNITARIO: TBCDField
      FieldName = 'OSI_VALOR_UNITARIO'
      Origin = 'OSI_VALOR_UNITARIO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_OS_ITENSOSI_VALOR_DESCONTO: TBCDField
      FieldName = 'OSI_VALOR_DESCONTO'
      Origin = 'OSI_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_OS_ITENSOSI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'OSI_VALOR_ACRESCIMO'
      Origin = 'OSI_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_OS_ITENSOSI_VALOR_TOTAL: TBCDField
      FieldName = 'OSI_VALOR_TOTAL'
      Origin = 'OSI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_OS_ITENSOSI_VALOR_SUB_TOTAL: TBCDField
      FieldName = 'OSI_VALOR_SUB_TOTAL'
      Origin = 'OSI_VALOR_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_OS_ITENSOSI_TIPO_PRODUTO: TStringField
      FieldName = 'OSI_TIPO_PRODUTO'
      Origin = 'OSI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryREL_OS_ITENSOSI_OBSERVACAO: TMemoField
      FieldName = 'OSI_OBSERVACAO'
      Origin = 'OSI_OBSERVACAO'
      BlobType = ftMemo
    end
    object fdqryREL_OS_ITENSOSI_TECNICO: TIntegerField
      FieldName = 'OSI_TECNICO'
      Origin = 'OSI_TECNICO'
    end
    object fdqryREL_OS_ITENSOSI_VENDEDOR: TIntegerField
      FieldName = 'OSI_VENDEDOR'
      Origin = 'OSI_VENDEDOR'
    end
    object fdqryREL_OS_ITENSOSI_TIPO_SERVICO: TIntegerField
      FieldName = 'OSI_TIPO_SERVICO'
      Origin = 'OSI_TIPO_SERVICO'
    end
    object fdqryREL_OS_ITENSOSI_PECA_CLIENTE: TIntegerField
      FieldName = 'OSI_PECA_CLIENTE'
      Origin = 'OSI_PECA_CLIENTE'
    end
    object fdqryREL_OS_ITENSPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_OS_ITENSPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_OS_ITENSPRD_LOCAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LOCAL'
      Origin = 'PRD_LOCAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryREL_OS_ITENSPCA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PCA_DESCRICAO'
      Origin = 'PCA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_OS_ITENSPCA_NUMERO_SERIE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PCA_NUMERO_SERIE'
      Origin = 'PCA_NUMERO_SERIE'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryREL_OS_ITENSTPS_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_OS_ITENSTEC_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TEC_NOME'
      Origin = 'TEC_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_OS_ITENSVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object frxdbdtstREL_OS_ITENS: TfrxDBDataset
    UserName = 'frxDBDatasetREL_OS_ITENS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OSI_EMPRESA=OSI_EMPRESA'
      'OSI_ORDEM_SERVICO=OSI_ORDEM_SERVICO'
      'OSI_SEQUENCIA=OSI_SEQUENCIA'
      'OSI_PRODUTO=OSI_PRODUTO'
      'OSI_DESCRICAO=OSI_DESCRICAO'
      'OSI_QUANTIDADE=OSI_QUANTIDADE'
      'OSI_UNIDADE=OSI_UNIDADE'
      'OSI_VALOR_UNITARIO=OSI_VALOR_UNITARIO'
      'OSI_VALOR_DESCONTO=OSI_VALOR_DESCONTO'
      'OSI_VALOR_ACRESCIMO=OSI_VALOR_ACRESCIMO'
      'OSI_VALOR_TOTAL=OSI_VALOR_TOTAL'
      'OSI_VALOR_SUB_TOTAL=OSI_VALOR_SUB_TOTAL'
      'OSI_TIPO_PRODUTO=OSI_TIPO_PRODUTO'
      'OSI_OBSERVACAO=OSI_OBSERVACAO'
      'OSI_TECNICO=OSI_TECNICO'
      'OSI_VENDEDOR=OSI_VENDEDOR'
      'OSI_TIPO_SERVICO=OSI_TIPO_SERVICO'
      'OSI_PECA_CLIENTE=OSI_PECA_CLIENTE'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PRD_COD_BARRAS=PRD_COD_BARRAS'
      'PRD_LOCAL=PRD_LOCAL'
      'PCA_DESCRICAO=PCA_DESCRICAO'
      'PCA_NUMERO_SERIE=PCA_NUMERO_SERIE'
      'TPS_DESCRICAO=TPS_DESCRICAO'
      'TEC_NOME=TEC_NOME'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO')
    DataSet = fdqryREL_OS_ITENS
    BCDToCurrency = False
    DataSetOptions = []
    Left = 775
    Top = 153
  end
  object fdqryIMPRIMIR_OS_RCBTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_lancamento,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_valor'
      'from tb_recebimento'
      'where'
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'O.S'#39')'
      '   and'
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   )'
      ''
      'order by tb_recebimento.rec_dt_vencimento')
    Left = 775
    Top = 202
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
    object fdqryIMPRIMIR_OS_RCBTOREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_OS_RCBTOREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryIMPRIMIR_OS_RCBTOREC_TIPO: TStringField
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
    object fdqryIMPRIMIR_OS_RCBTOREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryIMPRIMIR_OS_RCBTOREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryIMPRIMIR_OS_RCBTOREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryIMPRIMIR_OS_RCBTOREC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'REC_DT_LANCAMENTO'
      Origin = 'REC_DT_LANCAMENTO'
    end
    object fdqryIMPRIMIR_OS_RCBTOREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryIMPRIMIR_OS_RCBTOREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstIMPRIMIR_OS_RCBTO: TfrxDBDataset
    UserName = 'frxDBDatasetIMPRIMIR_OS_RCBTO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'REC_ID=REC_ID'
      'REC_ORIGEM=REC_ORIGEM'
      'REC_TIPO=REC_TIPO'
      'REC_STATUS=REC_STATUS'
      'REC_DOCUMENTO=REC_DOCUMENTO'
      'REC_CLIENTE=REC_CLIENTE'
      'REC_DT_LANCAMENTO=REC_DT_LANCAMENTO'
      'REC_DT_VENCIMENTO=REC_DT_VENCIMENTO'
      'REC_VALOR=REC_VALOR')
    DataSet = fdqryIMPRIMIR_OS_RCBTO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 775
    Top = 250
  end
  object fdqryLISTA_PRE_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select'
      '    tb_orcamento.orc_status,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_orcamento.orc_valor_total'
      'from tb_ordem_servico_orc'
      
        '  left outer join tb_orcamento on (tb_ordem_servico_orc.oso_empr' +
        'esa = tb_orcamento.orc_empresa) and (tb_ordem_servico_orc.oso_or' +
        'camento = tb_orcamento.orc_id)'
      
        '  left outer join tb_vendedor on (tb_orcamento.orc_empresa = tb_' +
        'vendedor.vdr_empresa) and (tb_orcamento.orc_vendedor = tb_vended' +
        'or.vdr_id)'
      'where                                            '
      '    (tb_ordem_servico_orc.oso_empresa = :oso_empresa)'
      '  and                                            '
      '    (tb_ordem_servico_orc.oso_ordem = :oso_ordem)'
      'order by tb_orcamento.orc_dt_emissao,'
      '         tb_orcamento.orc_id'
      ''
      ''
      '')
    Left = 775
    Top = 301
    ParamData = <
      item
        Name = 'OSO_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OSO_ORDEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRE_VENDAORC_STATUS: TStringField
      Alignment = taCenter
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object fdqryLISTA_PRE_VENDAORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
    end
    object fdqryLISTA_PRE_VENDAORC_DT_EMISSAO: TDateField
      Alignment = taCenter
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryLISTA_PRE_VENDAORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryLISTA_PRE_VENDAVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryLISTA_PRE_VENDAORC_VALOR_TOTAL: TBCDField
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_PRE_VENDA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRE_VENDA
    Left = 775
    Top = 351
  end
  object fdqryLISTA_SETOR_FAT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrdemServico
    SQL.Strings = (
      'select'
      '    tb_ordem_servico_setor.oss_empresa,'
      '    tb_ordem_servico_setor.oss_ordem_servico,'
      '    tb_ordem_servico_setor.oss_setor,'
      '    tb_ordem_servico_setor.oss_selecionado,'
      '    tb_tipo_movimento.tipm_descricao,'
      '    (select'
      
        '        sum(tb_ordem_servico_item.osi_valor_sub_total) as osi_va' +
        'lor_sub_total'
      '     from tb_ordem_servico_item'
      
        '        left outer join tb_ordem_servico on (tb_ordem_servico_it' +
        'em.osi_empresa = tb_ordem_servico.os_empresa) and (tb_ordem_serv' +
        'ico_item.osi_ordem_servico = tb_ordem_servico.os_id)'
      '     where'
      
        '         (tb_ordem_servico_item.osi_empresa = tb_ordem_servico_s' +
        'etor.oss_empresa)'
      '       and'
      
        '         (tb_ordem_servico_item.osi_ordem_servico = tb_ordem_ser' +
        'vico_setor.oss_ordem_servico)'
      '       and'
      
        '         (tb_ordem_servico_item.osi_setor_mov = tb_ordem_servico' +
        '_setor.oss_setor)'
      '    ) as oss_total_setor'
      'from tb_ordem_servico_setor'
      
        '   left outer join tb_tipo_movimento on (tb_ordem_servico_setor.' +
        'oss_empresa = tb_tipo_movimento.tipm_empresa) and (tb_ordem_serv' +
        'ico_setor.oss_setor = tb_tipo_movimento.tipm_id)'
      'where'
      '   (tb_ordem_servico_setor.oss_empresa = :oss_empresa)'
      ' and'
      
        '   (tb_ordem_servico_setor.oss_ordem_servico = :oss_ordem_servic' +
        'o)'
      'order by tb_tipo_movimento.tipm_descricao'
      ''
      '')
    Left = 83
    Top = 404
    ParamData = <
      item
        Name = 'OSS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OSS_ORDEM_SERVICO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_SETOR_FATOSS_EMPRESA: TIntegerField
      FieldName = 'OSS_EMPRESA'
      Origin = 'OSS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SETOR_FATOSS_ORDEM_SERVICO: TIntegerField
      FieldName = 'OSS_ORDEM_SERVICO'
      Origin = 'OSS_ORDEM_SERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SETOR_FATOSS_SETOR: TIntegerField
      FieldName = 'OSS_SETOR'
      Origin = 'OSS_SETOR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SETOR_FATOSS_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'OSS_SELECIONADO'
      Origin = 'OSS_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_SETOR_FATTIPM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o do Setor'
      FieldName = 'TIPM_DESCRICAO'
      Origin = 'TIPM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 40
    end
    object fdqryLISTA_SETOR_FATOSS_TOTAL_SETOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'OSS_TOTAL_SETOR'
      Origin = 'OSS_TOTAL_SETOR'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_SETOR_FAT: TDataSource
    DataSet = fdqryLISTA_SETOR_FAT
    Left = 83
    Top = 453
  end
end
