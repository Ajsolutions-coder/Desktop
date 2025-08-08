object DMFinanceiroTekSystem: TDMFinanceiroTekSystem
  OldCreateOrder = False
  Height = 573
  Width = 676
  object fdtrnsExportacaoTK: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 32
  end
  object fdqryLISTA_EXPORTACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select '
      '    tb_exportacao_tek_system.ets_empresa,'
      '    tb_exportacao_tek_system.ets_id,'
      '    tb_exportacao_tek_system.ets_tipo,'
      '    tb_exportacao_tek_system.ets_data_inicial,'
      '    tb_exportacao_tek_system.ets_data_final,'
      '    tb_exportacao_tek_system.ets_data_geracao,'
      '    tb_exportacao_tek_system.ets_usuario,'
      '    tb_exportacao_tek_system.ets_caminho,    '
      '    tb_exportacao_tek_system.ets_gerencial,    '
      '    tb_exportacao_tek_system.ets_situacao,'
      '    tb_exportacao_tek_system.ets_tipo_baixa,'
      '    tb_usuario.usu_nome'
      'from tb_exportacao_tek_system'
      
        '   left outer join tb_usuario on (tb_exportacao_tek_system.ets_u' +
        'suario = tb_usuario.usu_id)'
      'where'
      '  ('
      '     (tb_exportacao_tek_system.ets_empresa = :pets_empresa)'
      '   and'
      '     (tb_exportacao_tek_system.ets_arquivo = '#39'F'#39')'
      '  )'
      'Order by tb_exportacao_tek_system.ets_id desc')
    Left = 72
    Top = 112
    ParamData = <
      item
        Name = 'PETS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_EXPORTACAOETS_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'ETS_EMPRESA'
      Origin = 'ETS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_EXPORTACAOETS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ETS_ID'
      Origin = 'ETS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_EXPORTACAOETS_DATA_INICIAL: TDateField
      DisplayLabel = 'Data Inicial'
      FieldName = 'ETS_DATA_INICIAL'
      Origin = 'ETS_DATA_INICIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_EXPORTACAOETS_GERENCIAL: TStringField
      DisplayLabel = 'Gerencial'
      FieldName = 'ETS_GERENCIAL'
      Origin = 'ETS_GERENCIAL'
      Size = 1
    end
    object fdqryLISTA_EXPORTACAOETS_DATA_FINAL: TDateField
      DisplayLabel = 'Data Final'
      FieldName = 'ETS_DATA_FINAL'
      Origin = 'ETS_DATA_FINAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_EXPORTACAOETS_DATA_GERACAO: TSQLTimeStampField
      DisplayLabel = 'Dt. Gera'#231#227'o'
      FieldName = 'ETS_DATA_GERACAO'
      Origin = 'ETS_DATA_GERACAO'
    end
    object fdqryLISTA_EXPORTACAOETS_USUARIO: TIntegerField
      DisplayLabel = 'C'#243'd. Usu'#225'rio'
      FieldName = 'ETS_USUARIO'
      Origin = 'ETS_USUARIO'
    end
    object fdqryLISTA_EXPORTACAOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_EXPORTACAOETS_CAMINHO: TStringField
      DisplayLabel = 'Caminho do Arquivo'
      FieldName = 'ETS_CAMINHO'
      Origin = 'ETS_CAMINHO'
      Size = 255
    end
    object fdqryLISTA_EXPORTACAOETS_TIPO: TStringField
      DisplayLabel = 'Identifica'#231#227'o'
      FieldName = 'ETS_TIPO'
      Origin = 'ETS_TIPO'
      Size = 1
    end
    object fdqryLISTA_EXPORTACAOETS_SITUACAO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'ETS_SITUACAO'
      Origin = 'ETS_SITUACAO'
      Size = 1
    end
    object fdqryLISTA_EXPORTACAOETS_TIPO_BAIXA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo Baixa'
      FieldName = 'ETS_TIPO_BAIXA'
      Origin = 'ETS_TIPO_BAIXA'
      Size = 1
    end
  end
  object dsLISTA_EXPORTACAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_EXPORTACAO
    Left = 72
    Top = 160
  end
  object fdqryTB_EXPORTACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select '
      '    tb_exportacao_tek_system.ets_empresa,'
      '    tb_exportacao_tek_system.ets_id,'
      '    tb_exportacao_tek_system.ets_data_inicial,'
      '    tb_exportacao_tek_system.ets_data_final,'
      '    tb_exportacao_tek_system.ets_data_geracao,'
      '    tb_exportacao_tek_system.ets_usuario,'
      '    tb_exportacao_tek_system.ets_caminho,    '
      '    tb_exportacao_tek_system.ets_tipo,'
      '    tb_exportacao_tek_system.ets_arquivo,'
      '    tb_exportacao_tek_system.ets_gerencial,'
      '    tb_exportacao_tek_system.ets_banco,'
      '    tb_exportacao_tek_system.ets_situacao,'
      '    tb_exportacao_tek_system.ets_tipo_baixa'
      'from tb_exportacao_tek_system   '
      'where'
      '  ('
      '     (tb_exportacao_tek_system.ets_empresa = :pets_empresa)'
      '   and'
      '     (tb_exportacao_tek_system.ets_id = :pets_id)'
      '  )')
    Left = 224
    Top = 112
    ParamData = <
      item
        Name = 'PETS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PETS_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_EXPORTACAOETS_EMPRESA: TIntegerField
      FieldName = 'ETS_EMPRESA'
      Origin = 'ETS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_EXPORTACAOETS_ID: TIntegerField
      FieldName = 'ETS_ID'
      Origin = 'ETS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_EXPORTACAOETS_DATA_INICIAL: TDateField
      FieldName = 'ETS_DATA_INICIAL'
      Origin = 'ETS_DATA_INICIAL'
      Required = True
    end
    object fdqryTB_EXPORTACAOETS_DATA_FINAL: TDateField
      FieldName = 'ETS_DATA_FINAL'
      Origin = 'ETS_DATA_FINAL'
      Required = True
    end
    object fdqryTB_EXPORTACAOETS_DATA_GERACAO: TSQLTimeStampField
      FieldName = 'ETS_DATA_GERACAO'
      Origin = 'ETS_DATA_GERACAO'
    end
    object fdqryTB_EXPORTACAOETS_USUARIO: TIntegerField
      FieldName = 'ETS_USUARIO'
      Origin = 'ETS_USUARIO'
    end
    object fdqryTB_EXPORTACAOETS_CAMINHO: TStringField
      FieldName = 'ETS_CAMINHO'
      Origin = 'ETS_CAMINHO'
      Size = 255
    end
    object fdqryTB_EXPORTACAOETS_TIPO: TStringField
      FieldName = 'ETS_TIPO'
      Origin = 'ETS_TIPO'
      Size = 1
    end
    object fdqryTB_EXPORTACAOETS_ARQUIVO: TStringField
      FieldName = 'ETS_ARQUIVO'
      Origin = 'ETS_ARQUIVO'
      Size = 1
    end
    object fdqryTB_EXPORTACAOETS_GERENCIAL: TStringField
      FieldName = 'ETS_GERENCIAL'
      Origin = 'ETS_GERENCIAL'
      Size = 1
    end
    object fdqryTB_EXPORTACAOETS_BANCO: TIntegerField
      FieldName = 'ETS_BANCO'
      Origin = 'ETS_BANCO'
    end
    object fdqryTB_EXPORTACAOETS_SITUACAO: TStringField
      FieldName = 'ETS_SITUACAO'
      Origin = 'ETS_SITUACAO'
      Size = 1
    end
    object fdqryTB_EXPORTACAOETS_TIPO_BAIXA: TStringField
      FieldName = 'ETS_TIPO_BAIXA'
      Origin = 'ETS_TIPO_BAIXA'
      Size = 1
    end
  end
  object dsTB_EXPORTACAO: TDataSource
    DataSet = fdqryTB_EXPORTACAO
    Left = 224
    Top = 160
  end
  object fdqryTB_CONFIGURACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select '
      '    tb_exportacao_tek_system_config.etsc_empresa,'
      '    tb_exportacao_tek_system_config.etsc_conta_caixa,'
      '    tb_exportacao_tek_system_config.etsc_juros_rec,'
      '    tb_exportacao_tek_system_config.etsc_juros_rec_padrao,'
      '    tb_exportacao_tek_system_config.etsc_juros_pgto,'
      '    tb_exportacao_tek_system_config.etsc_juros_pgto_padrao,'
      '    tb_exportacao_tek_system_config.etsc_desc_rec,'
      '    tb_exportacao_tek_system_config.etsc_desc_rec_padrao,'
      '    tb_exportacao_tek_system_config.etsc_desc_concedidos,'
      '    tb_exportacao_tek_system_config.etsc_desc_concedidos_padrao,'
      '    tb_exportacao_tek_system_config.etsc_duplicatas_rec,'
      '    tb_exportacao_tek_system_config.etsc_duplicatas_rec_padrao,'
      '    tb_exportacao_tek_system_config.etsc_duplicatas_pgto,'
      '    tb_exportacao_tek_system_config.etsc_duplicatas_pgto_padrao,'
      '    tb_exportacao_tek_system_config.etsc_venda_vista,'
      '    tb_exportacao_tek_system_config.etsc_venda_vista_padrao,'
      '    tb_exportacao_tek_system_config.etsc_compra_vista,'
      '    tb_exportacao_tek_system_config.etsc_compra_vista_padrao,'
      '    tb_exportacao_tek_system_config.etsc_conta_descontadas,'
      
        '    tb_exportacao_tek_system_config.etsc_conta_descontadas_padra' +
        'o'
      'from tb_exportacao_tek_system_config'
      'where '
      '   ('
      
        '      (tb_exportacao_tek_system_config.etsc_empresa = :petsc_emp' +
        'resa)'
      '   )')
    Left = 360
    Top = 112
    ParamData = <
      item
        Name = 'PETSC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_CONFIGURACAOETSC_EMPRESA: TIntegerField
      FieldName = 'ETSC_EMPRESA'
      Origin = 'ETSC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONFIGURACAOETSC_CONTA_CAIXA: TStringField
      FieldName = 'ETSC_CONTA_CAIXA'
      Origin = 'ETSC_CONTA_CAIXA'
      Size = 60
    end
    object fdqryTB_CONFIGURACAOETSC_JUROS_REC: TStringField
      FieldName = 'ETSC_JUROS_REC'
      Origin = 'ETSC_JUROS_REC'
      Size = 60
    end
    object fdqryTB_CONFIGURACAOETSC_JUROS_REC_PADRAO: TIntegerField
      FieldName = 'ETSC_JUROS_REC_PADRAO'
      Origin = 'ETSC_JUROS_REC_PADRAO'
    end
    object fdqryTB_CONFIGURACAOETSC_JUROS_PGTO: TStringField
      FieldName = 'ETSC_JUROS_PGTO'
      Origin = 'ETSC_JUROS_PGTO'
      Size = 60
    end
    object fdqryTB_CONFIGURACAOETSC_JUROS_PGTO_PADRAO: TIntegerField
      FieldName = 'ETSC_JUROS_PGTO_PADRAO'
      Origin = 'ETSC_JUROS_PGTO_PADRAO'
    end
    object fdqryTB_CONFIGURACAOETSC_DESC_REC: TStringField
      FieldName = 'ETSC_DESC_REC'
      Origin = 'ETSC_DESC_REC'
      Size = 60
    end
    object fdqryTB_CONFIGURACAOETSC_DESC_REC_PADRAO: TIntegerField
      FieldName = 'ETSC_DESC_REC_PADRAO'
      Origin = 'ETSC_DESC_REC_PADRAO'
    end
    object fdqryTB_CONFIGURACAOETSC_DESC_CONCEDIDOS: TStringField
      FieldName = 'ETSC_DESC_CONCEDIDOS'
      Origin = 'ETSC_DESC_CONCEDIDOS'
      Size = 60
    end
    object fdqryTB_CONFIGURACAOETSC_DESC_CONCEDIDOS_PADRAO: TIntegerField
      FieldName = 'ETSC_DESC_CONCEDIDOS_PADRAO'
      Origin = 'ETSC_DESC_CONCEDIDOS_PADRAO'
    end
    object fdqryTB_CONFIGURACAOETSC_DUPLICATAS_REC: TStringField
      FieldName = 'ETSC_DUPLICATAS_REC'
      Origin = 'ETSC_DUPLICATAS_REC'
      Size = 60
    end
    object fdqryTB_CONFIGURACAOETSC_DUPLICATAS_REC_PADRAO: TIntegerField
      FieldName = 'ETSC_DUPLICATAS_REC_PADRAO'
      Origin = 'ETSC_DUPLICATAS_REC_PADRAO'
    end
    object fdqryTB_CONFIGURACAOETSC_DUPLICATAS_PGTO: TStringField
      FieldName = 'ETSC_DUPLICATAS_PGTO'
      Origin = 'ETSC_DUPLICATAS_PGTO'
      Size = 60
    end
    object fdqryTB_CONFIGURACAOETSC_DUPLICATAS_PGTO_PADRAO: TIntegerField
      FieldName = 'ETSC_DUPLICATAS_PGTO_PADRAO'
      Origin = 'ETSC_DUPLICATAS_PGTO_PADRAO'
    end
    object fdqryTB_CONFIGURACAOETSC_VENDA_VISTA: TStringField
      FieldName = 'ETSC_VENDA_VISTA'
      Origin = 'ETSC_VENDA_VISTA'
      Size = 60
    end
    object fdqryTB_CONFIGURACAOETSC_VENDA_VISTA_PADRAO: TIntegerField
      FieldName = 'ETSC_VENDA_VISTA_PADRAO'
      Origin = 'ETSC_VENDA_VISTA_PADRAO'
    end
    object fdqryTB_CONFIGURACAOETSC_COMPRA_VISTA: TStringField
      FieldName = 'ETSC_COMPRA_VISTA'
      Origin = 'ETSC_COMPRA_VISTA'
      Size = 60
    end
    object fdqryTB_CONFIGURACAOETSC_COMPRA_VISTA_PADRAO: TIntegerField
      FieldName = 'ETSC_COMPRA_VISTA_PADRAO'
      Origin = 'ETSC_COMPRA_VISTA_PADRAO'
    end
    object fdqryTB_CONFIGURACAOETSC_CONTA_DESCONTADAS: TStringField
      FieldName = 'ETSC_CONTA_DESCONTADAS'
      Origin = 'ETSC_CONTA_DESCONTADAS'
      Size = 60
    end
    object fdqryTB_CONFIGURACAOETSC_CONTA_DESCONTADAS_PADRAO: TIntegerField
      FieldName = 'ETSC_CONTA_DESCONTADAS_PADRAO'
      Origin = 'ETSC_CONTA_DESCONTADAS_PADRAO'
    end
  end
  object dsTB_CONFIGURACAO: TDataSource
    DataSet = fdqryTB_CONFIGURACAO
    Left = 360
    Top = 160
  end
  object fdqryLISTA_RECEBIMENTOS2: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select distinct'
      '     tb_recebimento_item.rit_especie_moeda,'
      '     tb_recebimento_item.rit_dt_acao,'
      '     tb_boleto_retorno.bolr_dt_processamento,'
      '     tb_boleto_retorno.bolr_id_recebimento,'
      
        '     coalesce(tb_boleto_retorno.bolr_valor_recebido, 0) as bolr_' +
        'valor_recebido,'
      
        '     coalesce(tb_boleto_retorno.bolr_valor_desconto, 0) as bolr_' +
        'valor_desconto,'
      
        '     coalesce(tb_boleto_retorno.bolr_valor_mora_juros, 0) as bol' +
        'r_valor_mora_juros,'
      '     coalesce(tb_recebimento_item.rit_valor, 0) as rit_valor,'
      '     tb_conta_bancaria.cbc_plano_contas,'
      '     tb_conta_bancaria.cbc_plano_contas_padrao,'
      '     tb_recebimento.rec_id,'
      '     tb_recebimento.rec_cliente,'
      '     tb_recebimento.rec_valor,'
      '     tb_recebimento.rec_documento,'
      '     tb_cliente.cli_rsocial_nome,'
      '     tb_cliente.cli_cnpj_cpf,'
      '     tb_nota_fiscal.nf_numero'
      'from tb_recebimento_item'
      
        '   left outer join tb_recebimento on (tb_recebimento_item.rit_re' +
        'cebimento = tb_recebimento.rec_id) and (tb_recebimento_item.rit_' +
        'empresa = tb_recebimento.rec_empresa)'
      
        '   left outer join tb_boleto on (tb_recebimento.rec_empresa = tb' +
        '_boleto.bol_empresa) and (tb_recebimento.rec_id = tb_boleto.bol_' +
        'recebimento)'
      
        '   left outer join tb_boleto_retorno on (tb_recebimento.rec_empr' +
        'esa = tb_boleto_retorno.bolr_empresa) and (tb_recebimento.rec_id' +
        ' = tb_boleto_retorno.bolr_id_recebimento)'
      
        '   left outer join tb_nota_fiscal on (tb_recebimento.rec_empresa' +
        ' = tb_nota_fiscal.nf_empresa) and (tb_recebimento.rec_id_origem ' +
        '= tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_boleto_conf on (tb_boleto.bol_empresa = tb' +
        '_boleto_conf.bolc_empresa) and (tb_boleto.bol_boleto_conf = tb_b' +
        'oleto_conf.bolc_id)'
      
        '   left outer join tb_conta_bancaria on (tb_boleto_conf.bolc_emp' +
        'resa = tb_conta_bancaria.cbc_empresa) and (tb_boleto_conf.bolc_c' +
        'onta_banco = tb_conta_bancaria.cbc_banco) and (tb_boleto_conf.bo' +
        'lc_conta_agencia = tb_conta_bancaria.cbc_banco_agencia) and (tb_' +
        'boleto_conf.bolc_conta_numero = tb_conta_bancaria.cbc_numero_con' +
        'ta)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      ' where'
      '       (tb_recebimento_item.rit_empresa = :rit_empresa)'
      '    and'
      '       (tb_recebimento_item.rit_acao = '#39'RC'#39')'
      '    and'
      '       (tb_recebimento_item.rit_especie_moeda in ('#39'TB'#39', '#39'BL'#39'))'
      '    and'
      
        '       (tb_boleto_retorno.bolr_dt_processamento between :data_in' +
        'icial and :data_final)'
      '    and'
      
        '       ((tb_recebimento.rec_status = '#39'BX'#39') or (tb_recebimento.re' +
        'c_status = '#39'PB'#39'))'
      '    and'
      '       (tb_recebimento.rec_tipo = '#39'DP'#39')'
      '    and'
      '       (tb_boleto.bol_boleto_conf = :bolr_config)'
      'order by tb_recebimento_item.rit_dt_acao'
      '')
    Left = 520
    Top = 112
    ParamData = <
      item
        Name = 'RIT_EMPRESA'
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
      end
      item
        Name = 'BOLR_CONFIG'
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEBIMENTOS2RIT_ESPECIE_MOEDA: TStringField
      FieldName = 'RIT_ESPECIE_MOEDA'
      Origin = 'RIT_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOS2RIT_DT_ACAO: TDateField
      FieldName = 'RIT_DT_ACAO'
      Origin = 'RIT_DT_ACAO'
    end
    object fdqryLISTA_RECEBIMENTOS2BOLR_DT_PROCESSAMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'BOLR_DT_PROCESSAMENTO'
      Origin = 'BOLR_DT_PROCESSAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTOS2BOLR_ID_RECEBIMENTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'BOLR_ID_RECEBIMENTO'
      Origin = 'BOLR_ID_RECEBIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTOS2BOLR_VALOR_RECEBIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'BOLR_VALOR_RECEBIDO'
      Origin = 'BOLR_VALOR_RECEBIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOS2BOLR_VALOR_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'BOLR_VALOR_DESCONTO'
      Origin = 'BOLR_VALOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOS2BOLR_VALOR_MORA_JUROS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'BOLR_VALOR_MORA_JUROS'
      Origin = 'BOLR_VALOR_MORA_JUROS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOS2RIT_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'RIT_VALOR'
      Origin = 'RIT_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOS2CBC_PLANO_CONTAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CBC_PLANO_CONTAS'
      Origin = 'CBC_PLANO_CONTAS'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqryLISTA_RECEBIMENTOS2CBC_PLANO_CONTAS_PADRAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CBC_PLANO_CONTAS_PADRAO'
      Origin = 'CBC_PLANO_CONTAS_PADRAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTOS2REC_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTOS2REC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTOS2REC_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOS2REC_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTOS2CLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEBIMENTOS2CLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_RECEBIMENTOS2NF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_RECEBIMENTOS: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTOS2
    Left = 72
    Top = 254
  end
  object fdqryLISTA_CONFIGURACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      'select '
      '    tb_exportacao_tek_system_config.etsc_empresa,'
      '    tb_exportacao_tek_system_config.etsc_conta_caixa,'
      '    tb_exportacao_tek_system_config.etsc_juros_rec,'
      '    tb_exportacao_tek_system_config.etsc_juros_rec_padrao,'
      '    tb_exportacao_tek_system_config.etsc_juros_pgto,'
      '    tb_exportacao_tek_system_config.etsc_juros_pgto_padrao,'
      '    tb_exportacao_tek_system_config.etsc_desc_rec,'
      '    tb_exportacao_tek_system_config.etsc_desc_rec_padrao,'
      '    tb_exportacao_tek_system_config.etsc_desc_concedidos,'
      '    tb_exportacao_tek_system_config.etsc_desc_concedidos_padrao,'
      '    tb_exportacao_tek_system_config.etsc_duplicatas_rec,'
      '    tb_exportacao_tek_system_config.etsc_duplicatas_rec_padrao,'
      '    tb_exportacao_tek_system_config.etsc_duplicatas_pgto,'
      '    tb_exportacao_tek_system_config.etsc_duplicatas_pgto_padrao,'
      '    tb_exportacao_tek_system_config.etsc_venda_vista,'
      '    tb_exportacao_tek_system_config.etsc_venda_vista_padrao,'
      '    tb_exportacao_tek_system_config.etsc_compra_vista,'
      '    tb_exportacao_tek_system_config.etsc_compra_vista_padrao,'
      '    tb_exportacao_tek_system_config.etsc_conta_descontadas,'
      'tb_exportacao_tek_system_config.etsc_conta_descontadas_padrao'
      'from tb_exportacao_tek_system_config'
      'where '
      '   ('
      
        '      (tb_exportacao_tek_system_config.etsc_empresa = :petsc_emp' +
        'resa)'
      '   )')
    Left = 224
    Top = 206
    ParamData = <
      item
        Name = 'PETSC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CONFIGURACAOETSC_EMPRESA: TIntegerField
      FieldName = 'ETSC_EMPRESA'
      Origin = 'ETSC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONFIGURACAOETSC_CONTA_CAIXA: TStringField
      FieldName = 'ETSC_CONTA_CAIXA'
      Origin = 'ETSC_CONTA_CAIXA'
      Size = 60
    end
    object fdqryLISTA_CONFIGURACAOETSC_JUROS_REC: TStringField
      FieldName = 'ETSC_JUROS_REC'
      Origin = 'ETSC_JUROS_REC'
      Size = 60
    end
    object fdqryLISTA_CONFIGURACAOETSC_JUROS_REC_PADRAO: TIntegerField
      FieldName = 'ETSC_JUROS_REC_PADRAO'
      Origin = 'ETSC_JUROS_REC_PADRAO'
    end
    object fdqryLISTA_CONFIGURACAOETSC_JUROS_PGTO: TStringField
      FieldName = 'ETSC_JUROS_PGTO'
      Origin = 'ETSC_JUROS_PGTO'
      Size = 60
    end
    object fdqryLISTA_CONFIGURACAOETSC_JUROS_PGTO_PADRAO: TIntegerField
      FieldName = 'ETSC_JUROS_PGTO_PADRAO'
      Origin = 'ETSC_JUROS_PGTO_PADRAO'
    end
    object fdqryLISTA_CONFIGURACAOETSC_DESC_REC: TStringField
      FieldName = 'ETSC_DESC_REC'
      Origin = 'ETSC_DESC_REC'
      Size = 60
    end
    object fdqryLISTA_CONFIGURACAOETSC_DESC_REC_PADRAO: TIntegerField
      FieldName = 'ETSC_DESC_REC_PADRAO'
      Origin = 'ETSC_DESC_REC_PADRAO'
    end
    object fdqryLISTA_CONFIGURACAOETSC_DESC_CONCEDIDOS: TStringField
      FieldName = 'ETSC_DESC_CONCEDIDOS'
      Origin = 'ETSC_DESC_CONCEDIDOS'
      Size = 60
    end
    object fdqryLISTA_CONFIGURACAOETSC_DESC_CONCEDIDOS_PADRAO: TIntegerField
      FieldName = 'ETSC_DESC_CONCEDIDOS_PADRAO'
      Origin = 'ETSC_DESC_CONCEDIDOS_PADRAO'
    end
    object fdqryLISTA_CONFIGURACAOETSC_DUPLICATAS_REC: TStringField
      FieldName = 'ETSC_DUPLICATAS_REC'
      Origin = 'ETSC_DUPLICATAS_REC'
      Size = 60
    end
    object fdqryLISTA_CONFIGURACAOETSC_DUPLICATAS_REC_PADRAO: TIntegerField
      FieldName = 'ETSC_DUPLICATAS_REC_PADRAO'
      Origin = 'ETSC_DUPLICATAS_REC_PADRAO'
    end
    object fdqryLISTA_CONFIGURACAOETSC_DUPLICATAS_PGTO: TStringField
      FieldName = 'ETSC_DUPLICATAS_PGTO'
      Origin = 'ETSC_DUPLICATAS_PGTO'
      Size = 60
    end
    object fdqryLISTA_CONFIGURACAOETSC_DUPLICATAS_PGTO_PADRAO: TIntegerField
      FieldName = 'ETSC_DUPLICATAS_PGTO_PADRAO'
      Origin = 'ETSC_DUPLICATAS_PGTO_PADRAO'
    end
    object fdqryLISTA_CONFIGURACAOETSC_VENDA_VISTA: TStringField
      FieldName = 'ETSC_VENDA_VISTA'
      Origin = 'ETSC_VENDA_VISTA'
      Size = 60
    end
    object fdqryLISTA_CONFIGURACAOETSC_VENDA_VISTA_PADRAO: TIntegerField
      FieldName = 'ETSC_VENDA_VISTA_PADRAO'
      Origin = 'ETSC_VENDA_VISTA_PADRAO'
    end
    object fdqryLISTA_CONFIGURACAOETSC_COMPRA_VISTA: TStringField
      FieldName = 'ETSC_COMPRA_VISTA'
      Origin = 'ETSC_COMPRA_VISTA'
      Size = 60
    end
    object fdqryLISTA_CONFIGURACAOETSC_COMPRA_VISTA_PADRAO: TIntegerField
      FieldName = 'ETSC_COMPRA_VISTA_PADRAO'
      Origin = 'ETSC_COMPRA_VISTA_PADRAO'
    end
    object fdqryLISTA_CONFIGURACAOETSC_CONTA_DESCONTADAS: TStringField
      FieldName = 'ETSC_CONTA_DESCONTADAS'
      Origin = 'ETSC_CONTA_DESCONTADAS'
      Size = 60
    end
    object fdqryLISTA_CONFIGURACAOETSC_CONTA_DESCONTADAS_PADRAO: TIntegerField
      FieldName = 'ETSC_CONTA_DESCONTADAS_PADRAO'
      Origin = 'ETSC_CONTA_DESCONTADAS_PADRAO'
    end
  end
  object dsLISTA_CONFIGURACAO: TDataSource
    DataSet = fdqryLISTA_CONFIGURACAO
    Left = 224
    Top = 254
  end
  object fdqryLISTA_RECEBIMENTOS: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select distinct  '
      
        '     substring(tb_boleto_retorno.bolr_nome_arquivo_retorno from ' +
        '1 for 2) as bolr_nome_arq_ret,'
      '     tb_boleto_retorno.bolr_dt_processamento,'
      '     tb_boleto_retorno.bolr_dt_baixa,'
      '     tb_boleto_retorno.bolr_status_boleto,'
      '     tb_recebimento.rec_boleto_antecipado,'
      
        '     coalesce(tb_boleto_retorno.bolr_valor_recebido, 0) as bolr_' +
        'valor_recebido,'
      
        '     coalesce(tb_boleto_retorno.bolr_valor_desconto, 0) as bolr_' +
        'valor_desconto,'
      
        '     coalesce(tb_boleto_retorno.bolr_valor_mora_juros, 0) as bol' +
        'r_valor_mora_juros,'
      '     tb_conta_bancaria.cbc_plano_contas,'
      '     tb_conta_bancaria.cbc_plano_contas_padrao,'
      '     tb_recebimento.rec_id,'
      '     tb_recebimento.rec_cliente,'
      '     tb_recebimento.rec_valor,'
      '     tb_recebimento.rec_documento,'
      '     tb_cliente.cli_rsocial_nome,'
      '     tb_cliente.cli_cnpj_cpf'
      'from tb_boleto_retorno'
      
        '    left outer join tb_boleto on (tb_boleto_retorno.bolr_empresa' +
        ' = tb_boleto.bol_empresa) and (tb_boleto_retorno.bolr_id_recebim' +
        'ento = tb_boleto.bol_recebimento) and (tb_boleto.bol_status <> '#39 +
        'C'#39')'
      
        '    left outer join tb_boleto_conf on (tb_boleto.bol_empresa = t' +
        'b_boleto_conf.bolc_empresa) and (tb_boleto.bol_boleto_conf = tb_' +
        'boleto_conf.bolc_id)'
      
        '    left outer join tb_recebimento on (tb_boleto.bol_empresa = t' +
        'b_recebimento.rec_empresa) and (tb_boleto.bol_recebimento = tb_r' +
        'ecebimento.rec_id) and (tb_recebimento.rec_status <> '#39'CN'#39')'
      
        '    left outer join tb_conta_bancaria on (tb_boleto_conf.bolc_em' +
        'presa = tb_conta_bancaria.cbc_empresa) and (tb_boleto_conf.bolc_' +
        'conta_banco = tb_conta_bancaria.cbc_banco) and (tb_boleto_conf.b' +
        'olc_conta_agencia = tb_conta_bancaria.cbc_banco_agencia) and (tb' +
        '_boleto_conf.bolc_conta_numero = tb_conta_bancaria.cbc_numero_co' +
        'nta)'
      
        '    left outer join tb_cliente on (tb_recebimento.rec_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_cli' +
        'ente.cli_id)'
      'where'
      '   ('
      '      (tb_boleto_retorno.bolr_empresa = :bolr_empresa)'
      '   and'
      
        '      (tb_boleto_retorno.bolr_dt_processamento between :data_ini' +
        'cial and :data_final)'
      '   and'
      '      (tb_boleto_retorno.bolr_status_boleto = '#39'BX'#39')'
      '   and'
      '      (tb_boleto.bol_boleto_conf = :bolr_config)'
      '   )'
      
        'Order by tb_boleto_conf.bolc_banco_nome, tb_boleto_conf.bolc_id,' +
        ' tb_boleto.bol_dt_vencimento desc')
    Left = 72
    Top = 206
    ParamData = <
      item
        Name = 'BOLR_EMPRESA'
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
        Name = 'BOLR_CONFIG'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEBIMENTOSBOLR_DT_PROCESSAMENTO: TDateField
      FieldName = 'BOLR_DT_PROCESSAMENTO'
      Origin = 'BOLR_DT_PROCESSAMENTO'
    end
    object fdqryLISTA_RECEBIMENTOSBOLR_VALOR_RECEBIDO: TBCDField
      FieldName = 'BOLR_VALOR_RECEBIDO'
      Origin = 'BOLR_VALOR_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOSBOLR_VALOR_DESCONTO: TBCDField
      FieldName = 'BOLR_VALOR_DESCONTO'
      Origin = 'BOLR_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOSBOLR_VALOR_MORA_JUROS: TBCDField
      FieldName = 'BOLR_VALOR_MORA_JUROS'
      Origin = 'BOLR_VALOR_MORA_JUROS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOSCBC_PLANO_CONTAS: TStringField
      FieldName = 'CBC_PLANO_CONTAS'
      Origin = 'CBC_PLANO_CONTAS'
      Size = 60
    end
    object fdqryLISTA_RECEBIMENTOSCBC_PLANO_CONTAS_PADRAO: TIntegerField
      FieldName = 'CBC_PLANO_CONTAS_PADRAO'
      Origin = 'CBC_PLANO_CONTAS_PADRAO'
    end
    object fdqryLISTA_RECEBIMENTOSREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
    end
    object fdqryLISTA_RECEBIMENTOSREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryLISTA_RECEBIMENTOSREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOSREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_RECEBIMENTOSCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_RECEBIMENTOSCLI_CNPJ_CPF: TStringField
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_RECEBIMENTOSBOLR_STATUS_BOLETO: TStringField
      FieldName = 'BOLR_STATUS_BOLETO'
      Origin = 'BOLR_STATUS_BOLETO'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOSREC_BOLETO_ANTECIPADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_BOLETO_ANTECIPADO'
      Origin = 'REC_BOLETO_ANTECIPADO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOSBOLR_DT_BAIXA: TDateField
      Alignment = taCenter
      FieldName = 'BOLR_DT_BAIXA'
      Origin = 'BOLR_DT_BAIXA'
    end
    object fdqryLISTA_RECEBIMENTOSBOLR_NOME_ARQ_RET: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BOLR_NOME_ARQ_RET'
      Origin = 'BOLR_NOME_ARQ_RET'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryLISTA_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportacaoTK
    SQL.Strings = (
      
        '  select distinct                                               ' +
        '                                                                ' +
        '   '
      ''
      
        '      case when (tb_pagamento_item.pit_especie_moeda = '#39'TB'#39') the' +
        'n tb_conta_bancaria.cbc_plano_contas'
      
        '           when (tb_pagamento_item.pit_especie_moeda = '#39'CH'#39') the' +
        'n tb_conta_deposito.cbc_plano_contas'
      
        '                                                             els' +
        'e tb_exportacao_tek_system_config.etsc_duplicatas_pgto'
      
        '      end as cbc_plano_contas,                                  ' +
        '                                                                ' +
        '   '
      ''
      '      tb_exportacao_tek_system_config.etsc_conta_caixa,'
      ''
      
        '      (tb_bordero_pagamento.bdp_dt_emissao) as bolr_dt_processam' +
        'ento,'
      
        '      (lpad(extract(day from tb_bordero_pagamento.bdp_dt_emissao' +
        '), 2, '#39'0'#39')) as bolr_dt_baixa,'
      ''
      
        '      case when (tb_pagamento_item.pit_especie_moeda = '#39'CH'#39') the' +
        'n tb_cheque_emitido.che_valor_cheque'
      
        '                                                             els' +
        'e tb_pagamento_item.pit_valor'
      
        '      end as bolr_valor_recebido,                               ' +
        '                                                                ' +
        '   '
      
        '                                                                ' +
        '                                                                ' +
        '   '
      '      case when (tb_bordero_pagamento.bdp_valor_pago_total -'
      
        '                 tb_bordero_pagamento.bdp_valor_total_pagar) < 0' +
        ' then ((tb_bordero_pagamento.bdp_valor_pago_total -'
      
        '                                                                ' +
        '      tb_bordero_pagamento.bdp_valor_total_pagar) /'
      
        '                                                                ' +
        '      tb_bordero_pagamento.bdp_quantidade_pagamento)'
      
        '                                                                ' +
        '     else 0                                                     ' +
        '   '
      
        '      end as bolr_valor_desconto,                               ' +
        '                                                                ' +
        '   '
      '      case when (tb_bordero_pagamento.bdp_valor_pago_total -'
      
        '                 tb_bordero_pagamento.bdp_valor_total_pagar) > 0' +
        ' then ((tb_bordero_pagamento.bdp_valor_pago_total -'
      
        '                                                                ' +
        '        tb_bordero_pagamento.bdp_valor_total_pagar) /'
      
        '                                                                ' +
        '        tb_bordero_pagamento.bdp_quantidade_pagamento)'
      
        '                                                                ' +
        '     else 0                                                     ' +
        '   '
      
        '      end as bolr_valor_mora_juros,                             ' +
        '                                                                ' +
        '   '
      
        '                                                                ' +
        '                                                                ' +
        '   '
      ''
      
        '      case when (tb_pagamento_item.pit_especie_moeda = '#39'TB'#39') the' +
        'n tb_conta_bancaria.cbc_plano_contas_padrao'
      
        '           when (tb_pagamento_item.pit_especie_moeda = '#39'CH'#39') the' +
        'n tb_conta_deposito.cbc_plano_contas_padrao'
      
        '                                                              el' +
        'se tb_exportacao_tek_system_config.etsc_duplicatas_pgto_padrao'
      '      end as cbc_plano_contas_padrao,'
      
        '                                                                ' +
        '                                 '
      '      tb_pagamento.pag_id,'
      '      tb_pagamento.pag_fornecedor,'
      
        '      case when (tb_pagamento_item.pit_especie_moeda = '#39'CH'#39') the' +
        'n tb_cheque_emitido.che_valor_cheque'
      
        '                                                             els' +
        'e tb_pagamento_item.pit_valor'
      
        '      end as rec_valor,                                         ' +
        '                                                                ' +
        '   '
      '      tb_pagamento.pag_documento,'
      '      tb_fornecedor.for_rsocial_nome,'
      '      tb_fornecedor.for_cnpj_cpf'
      '   from tb_bordero_pagamento_item'
      
        '     left outer join tb_pagamento on (tb_bordero_pagamento_item.' +
        'bpi_empresa = tb_pagamento.pag_empresa) and'
      
        '                                       (tb_bordero_pagamento_ite' +
        'm.bpi_pagamento = tb_pagamento.pag_id)'
      
        '                                                                ' +
        '                                                                ' +
        '   '
      
        '     left outer join tb_pagamento_item on (tb_pagamento_item.pit' +
        '_empresa = tb_bordero_pagamento_item.bpi_empresa) and'
      
        '                                            (tb_pagamento_item.p' +
        'it_pagamento = tb_bordero_pagamento_item.bpi_pagamento) and'
      
        '                                            (tb_pagamento_item.p' +
        'it_acao <> '#39'IN'#39')'
      
        '                                                                ' +
        '                                                                ' +
        '   '
      
        '     left outer join tb_bordero_pagamento on (tb_bordero_pagamen' +
        'to_item.bpi_empresa = tb_bordero_pagamento.bdp_empresa) and'
      
        '                                               (tb_bordero_pagam' +
        'ento_item.bpi_bordero_pagamento = tb_bordero_pagamento.bdp_id) a' +
        'nd'
      
        '                                               (tb_bordero_pagam' +
        'ento.bdp_status <> '#39'C'#39')'
      
        '                                                                ' +
        '                                                                ' +
        '   '
      
        '     left outer join tb_fornecedor on (tb_bordero_pagamento.bdp_' +
        'empresa = tb_fornecedor.for_empresa) and (tb_bordero_pagamento.b' +
        'dp_fornecedor = tb_fornecedor.for_id)'
      
        '     left outer join tb_exportacao_tek_system_config on (tb_expo' +
        'rtacao_tek_system_config.etsc_empresa = tb_bordero_pagamento.bdp' +
        '_empresa)'
      
        '                                                                ' +
        '                                                                ' +
        '   '
      
        '     left outer join tb_conta_bancaria_mov on (tb_conta_bancaria' +
        '_mov.cbcm_empresa = tb_bordero_pagamento.bdp_empresa) and'
      
        '                                              (tb_conta_bancaria' +
        '_mov.cbcm_id_origem = tb_bordero_pagamento.bdp_id) and'
      
        '                                              (tb_conta_bancaria' +
        '_mov.cbcm_origem = '#39'BD.PAG'#39')'
      
        '                                                                ' +
        '                                                                ' +
        '   '
      
        '     left outer join tb_conta_bancaria on (tb_conta_bancaria_mov' +
        '.cbcm_empresa = tb_conta_bancaria.cbc_empresa) and              ' +
        '   '
      
        '                                          (tb_conta_bancaria_mov' +
        '.cbcm_banco = tb_conta_bancaria.cbc_banco) and                  ' +
        '   '
      
        '                                          (tb_conta_bancaria_mov' +
        '.cbcm_banco_agencia = tb_conta_bancaria.cbc_banco_agencia) and  ' +
        '   '
      
        '                                          (tb_conta_bancaria_mov' +
        '.cbcm_numero_conta = tb_conta_bancaria.cbc_numero_conta)        ' +
        '   '
      
        '                                                                ' +
        '                                                                ' +
        '   '
      
        '     left outer join tb_cheque_emitido on (tb_cheque_emitido.che' +
        '_empresa = tb_bordero_pagamento.bdp_empresa) and'
      
        '                                           (tb_cheque_emitido.ch' +
        'e_id_origem = tb_bordero_pagamento.bdp_id) and'
      
        '                                           (tb_cheque_emitido.ch' +
        'e_origem = '#39'BD.PAG'#39')'
      ''
      
        '     left outer join tb_bordero_deposito_cheque on (tb_cheque_em' +
        'itido.che_empresa = tb_bordero_deposito_cheque.bddc_empresa) and'
      
        '                                                   (tb_cheque_em' +
        'itido.che_id = tb_bordero_deposito_cheque.bddc_cheque_recebido)'
      
        '                                                                ' +
        '                                                                ' +
        '   '
      
        '     left outer join tb_bordero_deposito on (tb_bordero_deposito' +
        '_cheque.bddc_empresa = tb_bordero_deposito.bdd_empresa) and     ' +
        '   '
      
        '                                            (tb_bordero_deposito' +
        '_cheque.bddc_bordero_deposito = tb_bordero_deposito.bdd_id)     ' +
        '   '
      
        '                                                                ' +
        '                                                                ' +
        '   '
      
        '     left outer join tb_conta_bancaria tb_conta_deposito on (tb_' +
        'bordero_deposito.bdd_empresa = tb_conta_deposito.cbc_empresa) an' +
        'd  '
      
        '                                                            (tb_' +
        'bordero_deposito.bdd_banco = tb_conta_deposito.cbc_banco) and   ' +
        '   '
      
        '                                                            (tb_' +
        'bordero_deposito.bdd_banco_agencia = tb_conta_deposito.cbc_banco' +
        '_agencia) and '
      
        '                                                            (tb_' +
        'bordero_deposito.bdd_conta = tb_conta_deposito.cbc_numero_conta)' +
        '   '
      
        '                                                                ' +
        '                                                                ' +
        '   '
      ''
      'where (tb_bordero_pagamento_item.bpi_empresa = 1)'
      
        '  and (tb_bordero_pagamento.bdp_dt_emissao between :data_inicial' +
        ' and :data_final)'
      '  and (tb_pagamento.pag_sistema = '#39'S'#39')'
      '  and (tb_bordero_pagamento.bdp_status <> '#39'C'#39')'
      'Order by bolr_dt_baixa')
    Left = 360
    Top = 206
    ParamData = <
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_PGTOCBC_PLANO_CONTAS: TStringField
      FieldName = 'CBC_PLANO_CONTAS'
      Origin = 'CBC_PLANO_CONTAS'
      Size = 60
    end
    object fdqryLISTA_PGTOETSC_CONTA_CAIXA: TStringField
      FieldName = 'ETSC_CONTA_CAIXA'
      Origin = 'ETSC_CONTA_CAIXA'
      Size = 60
    end
    object fdqryLISTA_PGTOBOLR_DT_PROCESSAMENTO: TDateField
      FieldName = 'BOLR_DT_PROCESSAMENTO'
      Origin = 'BOLR_DT_PROCESSAMENTO'
    end
    object fdqryLISTA_PGTOBOLR_DT_BAIXA: TStringField
      FieldName = 'BOLR_DT_BAIXA'
      Origin = 'BOLR_DT_BAIXA'
      Size = 2
    end
    object fdqryLISTA_PGTOBOLR_VALOR_RECEBIDO: TBCDField
      FieldName = 'BOLR_VALOR_RECEBIDO'
      Origin = 'BOLR_VALOR_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PGTOBOLR_VALOR_DESCONTO: TBCDField
      FieldName = 'BOLR_VALOR_DESCONTO'
      Origin = 'BOLR_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PGTOBOLR_VALOR_MORA_JUROS: TBCDField
      FieldName = 'BOLR_VALOR_MORA_JUROS'
      Origin = 'BOLR_VALOR_MORA_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PGTOCBC_PLANO_CONTAS_PADRAO: TIntegerField
      FieldName = 'CBC_PLANO_CONTAS_PADRAO'
      Origin = 'CBC_PLANO_CONTAS_PADRAO'
    end
    object fdqryLISTA_PGTOPAG_ID: TIntegerField
      FieldName = 'PAG_ID'
      Origin = 'PAG_ID'
    end
    object fdqryLISTA_PGTOPAG_FORNECEDOR: TIntegerField
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
    end
    object fdqryLISTA_PGTOREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PGTOPAG_DOCUMENTO: TStringField
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdqryLISTA_PGTOFOR_RSOCIAL_NOME: TStringField
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_PGTOFOR_CNPJ_CPF: TStringField
      FieldName = 'FOR_CNPJ_CPF'
      Origin = 'FOR_CNPJ_CPF'
      Size = 14
    end
  end
  object dsLISTA_PGTO: TDataSource
    DataSet = fdqryLISTA_PGTO
    Left = 360
    Top = 254
  end
end
