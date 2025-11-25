object DMRecepcaoPedido: TDMRecepcaoPedido
  OldCreateOrder = False
  Height = 542
  Width = 1247
  object fdtrnsRecepcaoPedido: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 40
  end
  object fdqryLISTA_RECEPCAO_PEDIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select '
      '    tb_recepcao_pedido.recp_selecionado,'
      '    tb_recepcao_pedido.recp_empresa,'
      '    tb_recepcao_pedido.recp_id,'
      '    tb_recepcao_pedido.recp_cliente,'
      '    tb_recepcao_pedido.recp_desconto,'
      '    tb_recepcao_pedido.recp_acrescimo,'
      '    tb_recepcao_pedido.recp_status,'
      '    tb_recepcao_pedido.recp_impresso,'
      '    tb_recepcao_pedido.recp_total_venda,'
      '    tb_recepcao_pedido.recp_sub_total,'
      '    tb_recepcao_pedido.recp_volume,'
      '    tb_recepcao_pedido.recp_dt_emissao,'
      '    tb_recepcao_pedido.recp_dt_entrega,'
      '    tb_recepcao_pedido.recp_dt_lancamento,'
      '    tb_recepcao_pedido.recp_dt_impressao,'
      '    tb_recepcao_pedido.recp_ajuste,'
      '    tb_recepcao_pedido.recp_vendedor,'
      '    tb_recepcao_pedido.recp_natureza_operacao,'
      '    tb_recepcao_pedido.recp_origem,'
      '    tb_cliente.cli_rsocial_nome,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_r' +
        'social_nome) as vdr_rsocial_nome,'
      '    tb_forma_pagto.fpg_descricao_resumida,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_recepcao_pedido.recp_forma_pagto,'
      '    tb_usuario.usu_nome usu_nome_impressao,'
      '    tb_usuario_desb.usu_nome as usu_nome_desbloqueio,'
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_pedido_venda.pev_id,'
      '    tb_cliente.cli_regiao,'
      '    tb_regiao.reg_descricao,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_celular,'
      '    tb_cliente.cli_fantasia_apelido'
      'from tb_recepcao_pedido'
      
        '   left outer join tb_pedido_venda on (tb_recepcao_pedido.recp_e' +
        'mpresa = tb_pedido_venda.pev_empresa) and (tb_recepcao_pedido.re' +
        'cp_vendedor = tb_pedido_venda.pev_vendedor) and (tb_recepcao_ped' +
        'ido.recp_id = tb_pedido_venda.pev_pedido_tablet)'
      
        '   left outer join tb_usuario on (tb_recepcao_pedido.recp_usuari' +
        'o_impressao = tb_usuario.usu_id)'
      
        '   left outer join tb_usuario tb_usuario_desb on (tb_recepcao_pe' +
        'dido.recp_usuario_desbloqueio = tb_usuario_desb.usu_id)'
      
        '   left outer join tb_cliente on (tb_recepcao_pedido.recp_empres' +
        'a = tb_cliente.cli_empresa) and (tb_recepcao_pedido.recp_cliente' +
        ' = tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)  '
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_recepcao_pedido.recp_empre' +
        'sa = tb_vendedor.vdr_empresa) and (tb_recepcao_pedido.recp_vende' +
        'dor = tb_vendedor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_recepcao_pedido.recp_em' +
        'presa = tb_forma_pagto.fpg_empresa) and (tb_recepcao_pedido.recp' +
        '_forma_pagto = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_recepcao_pedido.r' +
        'ecp_natureza_operacao = tb_natureza_operacao.nop_id) and (tb_rec' +
        'epcao_pedido.recp_empresa = tb_natureza_operacao.nop_empresa)'
      'where '
      '   ('
      '      (tb_recepcao_pedido.recp_empresa = :recp_empresa)'
      '     and '
      
        '      ((tb_recepcao_pedido.recp_status = '#39'A'#39') or (tb_recepcao_pe' +
        'dido.recp_status = '#39'B'#39') or (tb_recepcao_pedido.recp_status = '#39'S'#39 +
        '))'
      '   )'
      'order by tb_recepcao_pedido.recp_dt_lancamento desc')
    Left = 96
    Top = 91
    ParamData = <
      item
        Name = 'RECP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_RECEPCAO_PEDIDORECP_EMPRESA: TIntegerField
      FieldName = 'RECP_EMPRESA'
      Origin = 'RECP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'RECP_ID'
      Origin = 'RECP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'RECP_CLIENTE'
      Origin = 'RECP_CLIENTE'
    end
    object fdqryLISTA_RECEPCAO_PEDIDOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'RECP_DESCONTO'
      Origin = 'RECP_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'RECP_ACRESCIMO'
      Origin = 'RECP_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'RECP_STATUS'
      Origin = 'RECP_STATUS'
      Size = 1
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_TOTAL_VENDA: TBCDField
      DisplayLabel = 'Total Venda'
      FieldName = 'RECP_TOTAL_VENDA'
      Origin = 'RECP_TOTAL_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'RECP_SUB_TOTAL'
      Origin = 'RECP_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_VOLUME: TBCDField
      DisplayLabel = 'Volume'
      FieldName = 'RECP_VOLUME'
      Origin = 'RECP_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'RECP_DT_EMISSAO'
      Origin = 'RECP_DT_EMISSAO'
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hora Lan'#231'amento'
      FieldName = 'RECP_DT_LANCAMENTO'
      Origin = 'RECP_DT_LANCAMENTO'
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_AJUSTE: TBCDField
      FieldName = 'RECP_AJUSTE'
      Origin = 'RECP_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'RECP_VENDEDOR'
      Origin = 'RECP_VENDEDOR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdqryLISTA_RECEPCAO_PEDIDOVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_IMPRESSO: TStringField
      DisplayLabel = 'Impresso'
      FieldName = 'RECP_IMPRESSO'
      Origin = 'RECP_IMPRESSO'
      Size = 1
    end
    object fdqryLISTA_RECEPCAO_PEDIDOFPG_DESCRICAO_RESUMIDA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Pagto Desc Resumida'
      FieldName = 'FPG_DESCRICAO_RESUMIDA'
      Origin = 'FPG_DESCRICAO_RESUMIDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'RECP_FORMA_PAGTO'
      Origin = 'RECP_FORMA_PAGTO'
    end
    object fdqryLISTA_RECEPCAO_PEDIDOUSU_NOME_IMPRESSAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio '#218'lt. Impress'#227'o'
      FieldName = 'USU_NOME_IMPRESSAO'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_DT_IMPRESSAO: TSQLTimeStampField
      DisplayLabel = 'Data e hora impress'#227'o'
      FieldName = 'RECP_DT_IMPRESSAO'
      Origin = 'RECP_DT_IMPRESSAO'
    end
    object fdqryLISTA_RECEPCAO_PEDIDOUSU_NOME_DESBLOQUEIO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio Desbloqueou'
      FieldName = 'USU_NOME_DESBLOQUEIO'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Nat. Op'
      FieldName = 'RECP_NATUREZA_OPERACAO'
      Origin = 'RECP_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_RECEPCAO_PEDIDOFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Pagto'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_PEDIDONOP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Nat. Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'RECP_SELECIONADO'
      Origin = 'RECP_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_DT_ENTREGA: TDateField
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'RECP_DT_ENTREGA'
      Origin = 'RECP_DT_ENTREGA'
    end
    object fdqryLISTA_RECEPCAO_PEDIDOPEV_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pedido Venda'
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDOCLI_REGIAO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'CLI_REGIAO'
      Origin = 'CLI_REGIAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDOREG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Regi'#227'o'
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_PEDIDOCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_RECEPCAO_PEDIDOEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDOCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Telefone'
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDOCLI_CELULAR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Celular'
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDOCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fantasia / Apelido'
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_PEDIDORECP_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'RECP_ORIGEM'
      Origin = 'RECP_ORIGEM'
    end
  end
  object dsLISTA_RECEPCAO_PEDIDO: TDataSource
    DataSet = fdqryLISTA_RECEPCAO_PEDIDO
    Left = 96
    Top = 140
  end
  object fdqryTB_RECEPCAO_PEDIDO: TFDQuery
    OnCalcFields = fdqryTB_RECEPCAO_PEDIDOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select '
      '    tb_recepcao_pedido.recp_empresa,'
      '    tb_recepcao_pedido.recp_id,'
      '    tb_recepcao_pedido.recp_cliente,'
      '    tb_recepcao_pedido.recp_desconto,'
      '    tb_recepcao_pedido.recp_acrescimo,'
      '    tb_recepcao_pedido.recp_status,'
      '    tb_recepcao_pedido.recp_total_venda,'
      '    tb_recepcao_pedido.recp_sub_total,'
      '    tb_recepcao_pedido.recp_volume,'
      '    tb_recepcao_pedido.recp_dt_emissao,'
      '    tb_recepcao_pedido.recp_dt_entrega,'
      '    tb_recepcao_pedido.recp_dt_lancamento,'
      '    tb_recepcao_pedido.recp_ajuste,'
      '    tb_recepcao_pedido.recp_vendedor,'
      '    tb_recepcao_pedido.recp_impresso,'
      '    tb_recepcao_pedido.recp_forma_pagto,'
      '    tb_recepcao_pedido.recp_desconto_perc,'
      '    tb_recepcao_pedido.recp_venda_especial,'
      '    tb_recepcao_pedido.recp_observacao,'
      '    tb_recepcao_pedido.recp_mensagem_bloqueio,'
      '    tb_recepcao_pedido.recp_limite_total,'
      '    tb_recepcao_pedido.recp_limite_usado,'
      '    tb_recepcao_pedido.recp_limite_disponivel,'
      '    tb_recepcao_pedido.recp_usuario_desbloqueio,'
      '    tb_recepcao_pedido.recp_dt_desbloqueio,'
      '    tb_recepcao_pedido.recp_usuario_impressao,'
      '    tb_recepcao_pedido.recp_dt_impressao,'
      '    tb_recepcao_pedido.recp_natureza_operacao'
      'from tb_recepcao_pedido'
      
        '   left outer join tb_forma_pagto on (tb_recepcao_pedido.recp_em' +
        'presa = tb_forma_pagto.fpg_empresa) and (tb_recepcao_pedido.recp' +
        '_forma_pagto = tb_forma_pagto.fpg_id)'
      'where '
      '   ('
      '      (tb_recepcao_pedido.recp_empresa = :recp_empresa)'
      '   and '
      '      (tb_recepcao_pedido.recp_vendedor = :recp_vendedor)'
      '   and '
      '      (tb_recepcao_pedido.recp_id = :recp_id)'
      '   )')
    Left = 296
    Top = 91
    ParamData = <
      item
        Name = 'RECP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RECP_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'RECP_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_RECEPCAO_PEDIDORECP_EMPRESA: TIntegerField
      FieldName = 'RECP_EMPRESA'
      Origin = 'RECP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'RECP_ID'
      Origin = 'RECP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'RECP_CLIENTE'
      Origin = 'RECP_CLIENTE'
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'RECP_DESCONTO'
      Origin = 'RECP_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'RECP_ACRESCIMO'
      Origin = 'RECP_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'RECP_STATUS'
      Origin = 'RECP_STATUS'
      Size = 1
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_TOTAL_VENDA: TBCDField
      DisplayLabel = 'Total Venda'
      FieldName = 'RECP_TOTAL_VENDA'
      Origin = 'RECP_TOTAL_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'RECP_SUB_TOTAL'
      Origin = 'RECP_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_VOLUME: TBCDField
      DisplayLabel = 'Volume'
      FieldName = 'RECP_VOLUME'
      Origin = 'RECP_VOLUME'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'RECP_DT_EMISSAO'
      Origin = 'RECP_DT_EMISSAO'
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'RECP_DT_LANCAMENTO'
      Origin = 'RECP_DT_LANCAMENTO'
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'RECP_AJUSTE'
      Origin = 'RECP_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'RECP_VENDEDOR'
      Origin = 'RECP_VENDEDOR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_IMPRESSO: TStringField
      DisplayLabel = 'Impresso'
      FieldName = 'RECP_IMPRESSO'
      Origin = 'RECP_IMPRESSO'
      Size = 1
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'RECP_FORMA_PAGTO'
      Origin = 'RECP_FORMA_PAGTO'
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'RECP_OBSERVACAO'
      Origin = 'RECP_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_RECEPCAO_PEDIDOFC_SUB_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_SUB_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
    end
    object fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_VENDA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_VENDA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
    end
    object fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_DESCONTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
    end
    object fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_ACRESCIMO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_ACRESCIMO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_DESCONTO_PERC: TBCDField
      FieldName = 'RECP_DESCONTO_PERC'
      Origin = 'RECP_DESCONTO_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_VENDA_ESPECIAL: TIntegerField
      FieldName = 'RECP_VENDA_ESPECIAL'
      Origin = 'RECP_VENDA_ESPECIAL'
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_MENSAGEM_BLOQUEIO: TBlobField
      DisplayLabel = 'Mensagem Bloqueio'
      FieldName = 'RECP_MENSAGEM_BLOQUEIO'
      Origin = 'RECP_MENSAGEM_BLOQUEIO'
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_LIMITE_TOTAL: TBCDField
      DisplayLabel = 'Limite Total'
      FieldName = 'RECP_LIMITE_TOTAL'
      Origin = 'RECP_LIMITE_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_LIMITE_USADO: TBCDField
      DisplayLabel = 'Limite Usado'
      DisplayWidth = 19
      FieldName = 'RECP_LIMITE_USADO'
      Origin = 'RECP_LIMITE_USADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_LIMITE_DISPONIVEL: TBCDField
      DisplayLabel = 'Limite Dispon'#237'vel'
      FieldName = 'RECP_LIMITE_DISPONIVEL'
      Origin = 'RECP_LIMITE_DISPONIVEL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_USUARIO_DESBLOQUEIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio Desbloqueio'
      FieldName = 'RECP_USUARIO_DESBLOQUEIO'
      Origin = 'RECP_USUARIO_DESBLOQUEIO'
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_DT_DESBLOQUEIO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora do desbloqueio'
      FieldName = 'RECP_DT_DESBLOQUEIO'
      Origin = 'RECP_DT_DESBLOQUEIO'
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_USUARIO_IMPRESSAO: TIntegerField
      DisplayLabel = 'Usu'#225'rio Impress'#227'o'
      FieldName = 'RECP_USUARIO_IMPRESSAO'
      Origin = 'RECP_USUARIO_IMPRESSAO'
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_DT_IMPRESSAO: TSQLTimeStampField
      DisplayLabel = 'Data e hora da impress'#227'o'
      FieldName = 'RECP_DT_IMPRESSAO'
      Origin = 'RECP_DT_IMPRESSAO'
    end
    object fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_ATENDIDO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_ATENDIDO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'RECP_NATUREZA_OPERACAO'
      Origin = 'RECP_NATUREZA_OPERACAO'
    end
    object fdqryTB_RECEPCAO_PEDIDORECP_DT_ENTREGA: TDateField
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'RECP_DT_ENTREGA'
      Origin = 'RECP_DT_ENTREGA'
    end
    object fdqryTB_RECEPCAO_PEDIDOFC_TOTAL_CONFERIDO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_CONFERIDO'
    end
  end
  object dsTB_RECEPCAO_PEDIDO: TDataSource
    DataSet = fdqryTB_RECEPCAO_PEDIDO
    Left = 296
    Top = 140
  end
  object fdqryLISTA_RECEPCAO_PEDIDO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select distinct'
      '    tb_recepcao_pedido_item.repi_empresa,'
      '    tb_recepcao_pedido_item.repi_recepcao_pedido,'
      '    tb_recepcao_pedido_item.repi_sequencia,'
      '    tb_recepcao_pedido_item.repi_produto,'
      '    tb_recepcao_pedido_item.repi_quantidade,'
      '    tb_recepcao_pedido_item.repi_valor_unitario,'
      '    tb_recepcao_pedido_item.repi_valor_desconto,'
      '    tb_recepcao_pedido_item.repi_valor_acrescimo,'
      '    tb_recepcao_pedido_item.repi_sub_total,'
      '    tb_recepcao_pedido_item.repi_valor_total,'
      '    tb_recepcao_pedido_item.repi_vendedor,'
      '    tb_recepcao_pedido_item.repi_status,'
      '    tb_recepcao_pedido_item.repi_qtde_vendida,'
      '    tb_produto.prd_descricao,'
      '    tb_prod_marca.pmar_descricao'
      'from tb_recepcao_pedido_item'
      
        '   left outer join tb_produto on (tb_recepcao_pedido_item.repi_e' +
        'mpresa = tb_produto.prd_empresa) and (tb_recepcao_pedido_item.re' +
        'pi_produto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      'where '
      '   ('
      '      (tb_recepcao_pedido_item.repi_empresa = :repi_empresa)'
      '   and '
      '      (tb_recepcao_pedido_item.repi_vendedor = :repi_vendedor)'
      '   and '
      
        '      (tb_recepcao_pedido_item.repi_recepcao_pedido = :repi_rece' +
        'pcao_pedido)'
      '   )'
      'order by tb_recepcao_pedido_item.repi_sequencia')
    Left = 96
    Top = 191
    ParamData = <
      item
        Name = 'REPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REPI_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'REPI_RECEPCAO_PEDIDO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_EMPRESA: TIntegerField
      FieldName = 'REPI_EMPRESA'
      Origin = 'REPI_EMPRESA'
      Required = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VENDEDOR: TIntegerField
      FieldName = 'REPI_VENDEDOR'
      Origin = 'REPI_VENDEDOR'
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_RECEPCAO_PEDIDO: TIntegerField
      FieldName = 'REPI_RECEPCAO_PEDIDO'
      Origin = 'REPI_RECEPCAO_PEDIDO'
      Required = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'REPI_SEQUENCIA'
      Origin = 'REPI_SEQUENCIA'
      Required = True
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'REPI_PRODUTO'
      Origin = 'REPI_PRODUTO'
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o '
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REPI_STATUS'
      Origin = 'REPI_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'REPI_QUANTIDADE'
      Origin = 'REPI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'REPI_VALOR_UNITARIO'
      Origin = 'REPI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'REPI_VALOR_DESCONTO'
      Origin = 'REPI_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'REPI_VALOR_ACRESCIMO'
      Origin = 'REPI_VALOR_ACRESCIMO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'REPI_SUB_TOTAL'
      Origin = 'REPI_SUB_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'REPI_VALOR_TOTAL'
      Origin = 'REPI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_QTDE_VENDIDA: TBCDField
      DisplayLabel = 'Qtde Vendida'
      FieldName = 'REPI_QTDE_VENDIDA'
      Origin = 'REPI_QTDE_VENDIDA'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsLISTA_RECEPCAO_PEDIDO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_RECEPCAO_PEDIDO_ITEM
    Left = 96
    Top = 241
  end
  object fdqryTB_RECEPCAO_PEDIDO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select '
      '    tb_recepcao_pedido_item.repi_empresa,'
      '    tb_recepcao_pedido_item.repi_vendedor,'
      '    tb_recepcao_pedido_item.repi_recepcao_pedido,'
      '    tb_recepcao_pedido_item.repi_status,'
      '    tb_recepcao_pedido_item.repi_sequencia,'
      '    tb_recepcao_pedido_item.repi_produto,'
      '    tb_recepcao_pedido_item.repi_quantidade,'
      '    tb_recepcao_pedido_item.repi_qtde_vendida,'
      '    tb_recepcao_pedido_item.repi_valor_unitario,'
      '    tb_recepcao_pedido_item.repi_valor_desconto,'
      '    tb_recepcao_pedido_item.repi_valor_acrescimo,'
      '    tb_recepcao_pedido_item.repi_sub_total,'
      '    tb_recepcao_pedido_item.repi_valor_total'
      'from tb_recepcao_pedido_item'
      'where '
      '   ('
      '      (tb_recepcao_pedido_item.repi_empresa = :repi_empresa)'
      '   and '
      '      (tb_recepcao_pedido_item.repi_vendedor = :repi_vendedor)'
      '   and '
      
        '      (tb_recepcao_pedido_item.repi_recepcao_pedido = :repi_rece' +
        'pcao_pedido)'
      '   and '
      '      (tb_recepcao_pedido_item.repi_sequencia = :repi_sequencia)'
      ''
      '   )')
    Left = 296
    Top = 191
    ParamData = <
      item
        Name = 'REPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REPI_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'REPI_RECEPCAO_PEDIDO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'REPI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_EMPRESA: TIntegerField
      FieldName = 'REPI_EMPRESA'
      Origin = 'REPI_EMPRESA'
      Required = True
    end
    object fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VENDEDOR: TIntegerField
      FieldName = 'REPI_VENDEDOR'
      Origin = 'REPI_VENDEDOR'
    end
    object fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_RECEPCAO_PEDIDO: TIntegerField
      FieldName = 'REPI_RECEPCAO_PEDIDO'
      Origin = 'REPI_RECEPCAO_PEDIDO'
      Required = True
    end
    object fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequencia'
      FieldName = 'REPI_SEQUENCIA'
      Origin = 'REPI_SEQUENCIA'
      Required = True
    end
    object fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'REPI_PRODUTO'
      Origin = 'REPI_PRODUTO'
    end
    object fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'REPI_QUANTIDADE'
      Origin = 'REPI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'REPI_VALOR_DESCONTO'
      Origin = 'REPI_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'REPI_VALOR_ACRESCIMO'
      Origin = 'REPI_VALOR_ACRESCIMO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'REPI_SUB_TOTAL'
      Origin = 'REPI_SUB_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'REPI_VALOR_TOTAL'
      Origin = 'REPI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_STATUS: TStringField
      FieldName = 'REPI_STATUS'
      Origin = 'REPI_STATUS'
      Size = 2
    end
    object fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_QTDE_VENDIDA: TBCDField
      FieldName = 'REPI_QTDE_VENDIDA'
      Origin = 'REPI_QTDE_VENDIDA'
      Precision = 18
    end
    object fdqryTB_RECEPCAO_PEDIDO_ITEMREPI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'REPI_VALOR_UNITARIO'
      Origin = 'REPI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsTB_RECEPCAO_PEDIDO_ITEM: TDataSource
    DataSet = fdqryTB_RECEPCAO_PEDIDO_ITEM
    Left = 296
    Top = 241
  end
  object Print_A4: TRDprint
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
    OpcoesPreview.CaptionPreview = 'Impress'#227'o de Romaneio'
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
    CaptionSetup = 'Impress'#227'o de Romaneio'
    TitulodoRelatorio = 'Impress'#227'o de Romaneio'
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
      'DARUMA=BOBINA'
      'SIGTRON=BOBINA'
      'SWEDA=BOBINA'
      'BEMATECH=BOBINA')
    MostrarProgresso = True
    TamanhoQteLinhas = 33
    TamanhoQteColunas = 95
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S12cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = Print_A4NewPage
    Left = 296
    Top = 40
  end
  object fdqryPESQUISA_PEDIDO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select '
      '    tb_recepcao_pedido_item.repi_empresa,'
      '    tb_recepcao_pedido_item.repi_vendedor,'
      '    tb_recepcao_pedido_item.repi_recepcao_pedido,'
      '    tb_recepcao_pedido_item.repi_sequencia,'
      '    tb_recepcao_pedido_item.repi_produto,'
      '    tb_recepcao_pedido_item.repi_quantidade,'
      '    tb_recepcao_pedido_item.repi_qtde_vendida,'
      '    tb_recepcao_pedido_item.repi_status,'
      '    tb_recepcao_pedido_item.repi_valor_unitario,'
      '    tb_produto.prd_descricao,'
      '    tb_prod_codigo_barras.prdc_cod_barras'
      'from tb_recepcao_pedido_item'
      
        '   left outer join tb_produto on (tb_recepcao_pedido_item.repi_e' +
        'mpresa = tb_produto.prd_empresa) and (tb_recepcao_pedido_item.re' +
        'pi_produto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_codigo_barras on (tb_produto.prd_empr' +
        'esa = tb_prod_codigo_barras.prdc_empresa) and (tb_produto.prd_id' +
        ' = tb_prod_codigo_barras.prdc_produto)'
      'where '
      '   ('
      '      (tb_recepcao_pedido_item.repi_empresa = :repi_empresa)'
      '   and '
      '      (tb_recepcao_pedido_item.repi_vendedor = :repi_vendedor)'
      '   and '
      
        '      (tb_recepcao_pedido_item.repi_recepcao_pedido = :repi_rece' +
        'pcao_pedido)'
      '   and '
      '      (tb_recepcao_pedido_item.repi_status <> '#39'AT'#39')'
      '   )'
      'order by tb_recepcao_pedido_item.repi_sequencia')
    Left = 474
    Top = 140
    ParamData = <
      item
        Name = 'REPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REPI_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'REPI_RECEPCAO_PEDIDO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_PEDIDO_ITEMREPI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'REPI_EMPRESA'
      Origin = 'REPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_ITEMREPI_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'REPI_VENDEDOR'
      Origin = 'REPI_VENDEDOR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_ITEMREPI_RECEPCAO_PEDIDO: TIntegerField
      DisplayLabel = 'Pedido'
      FieldName = 'REPI_RECEPCAO_PEDIDO'
      Origin = 'REPI_RECEPCAO_PEDIDO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_ITEMREPI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequ'#234'ncia'
      FieldName = 'REPI_SEQUENCIA'
      Origin = 'REPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_ITEMREPI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'REPI_PRODUTO'
      Origin = 'REPI_PRODUTO'
    end
    object fdqryPESQUISA_PEDIDO_ITEMREPI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'REPI_QUANTIDADE'
      Origin = 'REPI_QUANTIDADE'
      Precision = 18
    end
    object fdqryPESQUISA_PEDIDO_ITEMREPI_QTDE_VENDIDA: TBCDField
      DisplayLabel = 'Quantidade Vendida'
      FieldName = 'REPI_QTDE_VENDIDA'
      Origin = 'REPI_QTDE_VENDIDA'
      Precision = 18
    end
    object fdqryPESQUISA_PEDIDO_ITEMREPI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REPI_STATUS'
      Origin = 'REPI_STATUS'
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_ITEMREPI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'REPI_VALOR_UNITARIO'
      Origin = 'REPI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryPESQUISA_PEDIDO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_PEDIDO_ITEMPRDC_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDC_COD_BARRAS'
      Origin = 'PRDC_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dtsPESQUISA_PEDIDO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PEDIDO_ITEM
    Left = 474
    Top = 190
  end
  object fdqryPESQUISA_PEDIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select '
      '    tb_recepcao_pedido.recp_empresa,'
      '    tb_recepcao_pedido.recp_id,'
      '    tb_recepcao_pedido.recp_cliente,'
      '    tb_recepcao_pedido.recp_desconto,'
      '    tb_recepcao_pedido.recp_acrescimo,'
      '    tb_recepcao_pedido.recp_status,'
      '    tb_recepcao_pedido.recp_impresso,'
      '    tb_recepcao_pedido.recp_total_venda,'
      '    tb_recepcao_pedido.recp_sub_total,'
      '    tb_recepcao_pedido.recp_volume,'
      '    tb_recepcao_pedido.recp_dt_emissao,'
      '    tb_recepcao_pedido.recp_dt_lancamento,'
      '    tb_recepcao_pedido.recp_ajuste,'
      '    tb_recepcao_pedido.recp_forma_pagto,'
      '    tb_recepcao_pedido.recp_vendedor,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_recepcao_pedido'
      
        '   left outer join tb_vendedor on (tb_recepcao_pedido.recp_vende' +
        'dor = tb_vendedor.vdr_id)'
      
        '   left outer join tb_cliente on (tb_recepcao_pedido.recp_client' +
        'e = tb_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_recepcao_pedido.recp_empresa = :recp_empresa)'
      '   and '
      '      (tb_recepcao_pedido.recp_vendedor = :recp_vendedor)'
      '   and '
      '      (tb_recepcao_pedido.recp_status = '#39'A'#39')'
      '   )')
    Left = 474
    Top = 91
    ParamData = <
      item
        Name = 'RECP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RECP_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_PEDIDORECP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'RECP_ID'
      Origin = 'RECP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_PEDIDOVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_PEDIDORECP_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total Venda'
      FieldName = 'RECP_SUB_TOTAL'
      Origin = 'RECP_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDORECP_DT_EMISSAO: TDateField
      DisplayLabel = 'Data de Emiss'#227'o'
      FieldName = 'RECP_DT_EMISSAO'
      Origin = 'RECP_DT_EMISSAO'
    end
    object fdqryPESQUISA_PEDIDORECP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data de Lan'#231'amento'
      FieldName = 'RECP_DT_LANCAMENTO'
      Origin = 'RECP_DT_LANCAMENTO'
    end
  end
  object dsPESQUISA_PEDIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PEDIDO
    Left = 474
    Top = 91
  end
  object fdqryImprime_Pedido_Mestre: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select '
      '    tb_recepcao_pedido.recp_empresa,'
      '    tb_recepcao_pedido.recp_id,'
      '    tb_recepcao_pedido.recp_cliente,'
      '    tb_recepcao_pedido.recp_desconto,'
      '    tb_recepcao_pedido.recp_acrescimo,'
      '    tb_recepcao_pedido.recp_status,'
      '    tb_recepcao_pedido.recp_impresso,'
      '    tb_recepcao_pedido.recp_total_venda,'
      '    tb_recepcao_pedido.recp_sub_total,'
      '    tb_recepcao_pedido.recp_volume,'
      '    tb_recepcao_pedido.recp_dt_emissao,'
      '    tb_recepcao_pedido.recp_dt_lancamento,'
      '    tb_recepcao_pedido.recp_observacao,'
      '    tb_recepcao_pedido.recp_ajuste,'
      '    tb_recepcao_pedido.recp_vendedor,'
      '    tb_cliente.cli_rsocial_nome,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_r' +
        'social_nome) as vdr_rsocial_nome,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_recepcao_pedido.recp_forma_pagto,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_cep,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_carga,'
      '    tb_pedido_venda.pev_tipo_frete,'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_ajuste,'
      '    tb_pedido_venda.pev_peso_bruto,'
      '    tb_pedido_venda.pev_qtde_itens,'
      '    tb_pedido_venda.pev_volume,    '
      '    tb_pedido_venda.pev_transportador,'
      '    tb_transportador.transp_rsocial_nome,'
      '    tb_usuario.usu_nome'
      'from tb_recepcao_pedido'
      
        '   left outer join tb_pedido_venda on (tb_recepcao_pedido.recp_e' +
        'mpresa = tb_pedido_venda.pev_empresa) and (tb_recepcao_pedido.re' +
        'cp_vendedor = tb_pedido_venda.pev_vendedor) and (tb_recepcao_ped' +
        'ido.recp_id = tb_pedido_venda.pev_pedido_tablet)'
      
        '   left outer join tb_cliente on (tb_recepcao_pedido.recp_empres' +
        'a = tb_cliente.cli_empresa) and (tb_recepcao_pedido.recp_cliente' +
        ' = tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_recepcao_pedido.recp_empre' +
        'sa = tb_vendedor.vdr_empresa) and (tb_recepcao_pedido.recp_vende' +
        'dor = tb_vendedor.vdr_id)'
      
        '   left outer join tb_transportador on (tb_pedido_venda.pev_empr' +
        'esa = tb_transportador.transp_empresa) and (tb_pedido_venda.pev_' +
        'transportador = tb_transportador.transp_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_recepcao_pedido.recp_for' +
        'ma_pagto = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_usuario on (tb_pedido_venda.pev_usuario = ' +
        'tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_recepcao_pedido.recp_empresa = :recp_empresa)'
      '   and '
      '      (tb_recepcao_pedido.recp_vendedor = :recp_vendedor)'
      '   and '
      '      (tb_recepcao_pedido.recp_id = :recp_id)'
      '   )')
    Left = 644
    Top = 40
    ParamData = <
      item
        Name = 'RECP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RECP_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'RECP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryImprime_Pedido_MestreRECP_EMPRESA: TIntegerField
      FieldName = 'RECP_EMPRESA'
      Origin = 'RECP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_MestreRECP_ID: TIntegerField
      FieldName = 'RECP_ID'
      Origin = 'RECP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_MestreRECP_CLIENTE: TIntegerField
      FieldName = 'RECP_CLIENTE'
      Origin = 'RECP_CLIENTE'
    end
    object fdqryImprime_Pedido_MestreRECP_DESCONTO: TBCDField
      FieldName = 'RECP_DESCONTO'
      Origin = 'RECP_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreRECP_ACRESCIMO: TBCDField
      FieldName = 'RECP_ACRESCIMO'
      Origin = 'RECP_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreRECP_STATUS: TStringField
      FieldName = 'RECP_STATUS'
      Origin = 'RECP_STATUS'
      Size = 2
    end
    object fdqryImprime_Pedido_MestreRECP_IMPRESSO: TStringField
      FieldName = 'RECP_IMPRESSO'
      Origin = 'RECP_IMPRESSO'
      Size = 1
    end
    object fdqryImprime_Pedido_MestreRECP_TOTAL_VENDA: TBCDField
      FieldName = 'RECP_TOTAL_VENDA'
      Origin = 'RECP_TOTAL_VENDA'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreRECP_SUB_TOTAL: TBCDField
      FieldName = 'RECP_SUB_TOTAL'
      Origin = 'RECP_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreRECP_VOLUME: TBCDField
      FieldName = 'RECP_VOLUME'
      Origin = 'RECP_VOLUME'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreRECP_DT_EMISSAO: TDateField
      FieldName = 'RECP_DT_EMISSAO'
      Origin = 'RECP_DT_EMISSAO'
    end
    object fdqryImprime_Pedido_MestreRECP_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'RECP_DT_LANCAMENTO'
      Origin = 'RECP_DT_LANCAMENTO'
    end
    object fdqryImprime_Pedido_MestreRECP_AJUSTE: TBCDField
      FieldName = 'RECP_AJUSTE'
      Origin = 'RECP_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreRECP_VENDEDOR: TIntegerField
      FieldName = 'RECP_VENDEDOR'
      Origin = 'RECP_VENDEDOR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_MestreCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreRECP_FORMA_PAGTO: TIntegerField
      FieldName = 'RECP_FORMA_PAGTO'
      Origin = 'RECP_FORMA_PAGTO'
    end
    object fdqryImprime_Pedido_MestreFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreCLI_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryImprime_Pedido_MestreCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryImprime_Pedido_MestreCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_MestreCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryImprime_Pedido_MestreEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryImprime_Pedido_MestreCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreRECP_OBSERVACAO: TStringField
      FieldName = 'RECP_OBSERVACAO'
      Origin = 'RECP_OBSERVACAO'
      Size = 2000
    end
    object fdqryImprime_Pedido_MestrePEV_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pedido'
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestrePEV_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestrePEV_CARGA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestrePEV_DT_FATURAMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestrePEV_TIPO_FRETE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_TIPO_FRETE'
      Origin = 'PEV_TIPO_FRETE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestrePEV_AJUSTE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_PESO_BRUTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_QTDE_ITENS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_QTDE_ITENS'
      Origin = 'PEV_QTDE_ITENS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestrePEV_VOLUME: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryImprime_Pedido_MestreTRANSP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_RSOCIAL_NOME'
      Origin = 'TRANSP_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object fdqryImprime_Pedido_MestrePEV_TRANSPORTADOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_TRANSPORTADOR'
      Origin = 'PEV_TRANSPORTADOR'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryImprime_Pedido_Detalhe: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select distinct'
      '    tb_recepcao_pedido_item.repi_empresa,'
      '    tb_recepcao_pedido_item.repi_vendedor,'
      '    tb_recepcao_pedido_item.repi_recepcao_pedido,'
      '    tb_recepcao_pedido_item.repi_sequencia,'
      '    tb_recepcao_pedido_item.repi_produto,'
      '    tb_recepcao_pedido_item.repi_un_venda,'
      '    tb_recepcao_pedido_item.repi_quantidade,'
      '    tb_recepcao_pedido_item.repi_valor_unitario,'
      '    tb_recepcao_pedido_item.repi_valor_desconto,'
      '    tb_recepcao_pedido_item.repi_valor_acrescimo,'
      '    tb_recepcao_pedido_item.repi_sub_total,'
      '    tb_recepcao_pedido_item.repi_valor_total,'
      '    tb_produto.prd_descricao,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_marca.pmar_descricao'
      'from tb_recepcao_pedido_item'
      
        '   left outer join tb_produto on (tb_recepcao_pedido_item.repi_p' +
        'roduto = tb_produto.prd_id) and (tb_recepcao_pedido_item.repi_em' +
        'presa = tb_produto.prd_empresa)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.p' +
        'mar_empresa)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_marca = tb_p' +
        'rod_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.p' +
        'gru_empresa)'
      'where '
      '   ('
      '      (tb_recepcao_pedido_item.repi_empresa = :repi_empresa)'
      '   and '
      '      (tb_recepcao_pedido_item.repi_vendedor = :repi_vendedor)'
      '   and '
      
        '      (tb_recepcao_pedido_item.repi_recepcao_pedido = :repi_rece' +
        'pcao_pedido)'
      '   )')
    Left = 644
    Top = 91
    ParamData = <
      item
        Name = 'REPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REPI_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'REPI_RECEPCAO_PEDIDO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryImprime_Pedido_DetalheREPI_EMPRESA: TIntegerField
      FieldName = 'REPI_EMPRESA'
      Origin = 'REPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_DetalheREPI_VENDEDOR: TIntegerField
      FieldName = 'REPI_VENDEDOR'
      Origin = 'REPI_VENDEDOR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_DetalheREPI_RECEPCAO_PEDIDO: TIntegerField
      FieldName = 'REPI_RECEPCAO_PEDIDO'
      Origin = 'REPI_RECEPCAO_PEDIDO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_DetalheREPI_SEQUENCIA: TIntegerField
      FieldName = 'REPI_SEQUENCIA'
      Origin = 'REPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_DetalheREPI_PRODUTO: TIntegerField
      FieldName = 'REPI_PRODUTO'
      Origin = 'REPI_PRODUTO'
    end
    object fdqryImprime_Pedido_DetalheREPI_QUANTIDADE: TBCDField
      FieldName = 'REPI_QUANTIDADE'
      Origin = 'REPI_QUANTIDADE'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalheREPI_VALOR_UNITARIO: TBCDField
      FieldName = 'REPI_VALOR_UNITARIO'
      Origin = 'REPI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalheREPI_VALOR_DESCONTO: TBCDField
      FieldName = 'REPI_VALOR_DESCONTO'
      Origin = 'REPI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalheREPI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'REPI_VALOR_ACRESCIMO'
      Origin = 'REPI_VALOR_ACRESCIMO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalheREPI_SUB_TOTAL: TBCDField
      FieldName = 'REPI_SUB_TOTAL'
      Origin = 'REPI_SUB_TOTAL'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalheREPI_VALOR_TOTAL: TBCDField
      FieldName = 'REPI_VALOR_TOTAL'
      Origin = 'REPI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_DetalhePMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_DetalheREPI_UN_VENDA: TStringField
      FieldName = 'REPI_UN_VENDA'
      Origin = 'REPI_UN_VENDA'
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqrySEL_RECEPCAO_PEDIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select '
      '    tb_recepcao_pedido.recp_selecionado,'
      '    tb_recepcao_pedido.recp_empresa,'
      '    tb_recepcao_pedido.recp_id,'
      '    tb_recepcao_pedido.recp_cliente,'
      '    tb_recepcao_pedido.recp_desconto,'
      '    tb_recepcao_pedido.recp_acrescimo,'
      '    tb_recepcao_pedido.recp_status,'
      '    tb_recepcao_pedido.recp_impresso,'
      '    tb_recepcao_pedido.recp_total_venda,'
      '    tb_recepcao_pedido.recp_sub_total,'
      '    tb_recepcao_pedido.recp_volume,'
      '    tb_recepcao_pedido.recp_dt_emissao,'
      '    tb_recepcao_pedido.recp_dt_entrega,'
      '    tb_recepcao_pedido.recp_dt_lancamento,'
      '    tb_recepcao_pedido.recp_dt_impressao,'
      '    tb_recepcao_pedido.recp_ajuste,'
      '    tb_recepcao_pedido.recp_vendedor,'
      '    tb_recepcao_pedido.recp_natureza_operacao,'
      '    tb_cliente.cli_rsocial_nome,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_r' +
        'social_nome) as vdr_rsocial_nome,'
      '    tb_forma_pagto.fpg_descricao_resumida,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_recepcao_pedido.recp_forma_pagto,'
      '    tb_usuario.usu_nome usu_nome_impressao,'
      '    tb_usuario_desb.usu_nome as usu_nome_desbloqueio,'
      '    tb_natureza_operacao.nop_descricao'
      'from tb_recepcao_pedido'
      
        '   left outer join tb_usuario on (tb_recepcao_pedido.recp_usuari' +
        'o_impressao = tb_usuario.usu_id)'
      
        '   left outer join tb_usuario tb_usuario_desb on (tb_recepcao_pe' +
        'dido.recp_usuario_desbloqueio = tb_usuario_desb.usu_id)'
      
        '   left outer join tb_cliente on (tb_recepcao_pedido.recp_empres' +
        'a = tb_cliente.cli_empresa) and (tb_recepcao_pedido.recp_cliente' +
        ' = tb_cliente.cli_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_recepcao_pedido.recp_empre' +
        'sa = tb_vendedor.vdr_empresa) and (tb_recepcao_pedido.recp_vende' +
        'dor = tb_vendedor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_recepcao_pedido.recp_em' +
        'presa = tb_forma_pagto.fpg_empresa) and (tb_recepcao_pedido.recp' +
        '_forma_pagto = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_recepcao_pedido.r' +
        'ecp_natureza_operacao = tb_natureza_operacao.nop_id) and (tb_rec' +
        'epcao_pedido.recp_empresa = tb_natureza_operacao.nop_empresa)'
      'where '
      '   ('
      '      (tb_recepcao_pedido.recp_empresa = :recp_empresa)'
      '     and '
      
        '      (tb_recepcao_pedido.recp_status = '#39'A'#39') or (tb_recepcao_ped' +
        'ido.recp_status = '#39'B'#39') '
      '   )'
      'order by tb_recepcao_pedido.recp_dt_lancamento desc')
    Left = 644
    Top = 190
    ParamData = <
      item
        Name = 'RECP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqrySEL_RECEPCAO_PEDIDORECP_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'RECP_SELECIONADO'
      Origin = 'RECP_SELECIONADO'
      Size = 1
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'RECP_ID'
      Origin = 'RECP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'RECP_CLIENTE'
      Origin = 'RECP_CLIENTE'
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'RECP_DESCONTO'
      Origin = 'RECP_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'RECP_ACRESCIMO'
      Origin = 'RECP_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'RECP_STATUS'
      Origin = 'RECP_STATUS'
      Size = 2
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_IMPRESSO: TStringField
      FieldName = 'RECP_IMPRESSO'
      Origin = 'RECP_IMPRESSO'
      Size = 1
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_TOTAL_VENDA: TBCDField
      DisplayLabel = 'Total Venda'
      FieldName = 'RECP_TOTAL_VENDA'
      Origin = 'RECP_TOTAL_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_SUB_TOTAL: TBCDField
      FieldName = 'RECP_SUB_TOTAL'
      Origin = 'RECP_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_VOLUME: TBCDField
      FieldName = 'RECP_VOLUME'
      Origin = 'RECP_VOLUME'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'RECP_DT_EMISSAO'
      Origin = 'RECP_DT_EMISSAO'
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'RECP_DT_LANCAMENTO'
      Origin = 'RECP_DT_LANCAMENTO'
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_DT_IMPRESSAO: TSQLTimeStampField
      FieldName = 'RECP_DT_IMPRESSAO'
      Origin = 'RECP_DT_IMPRESSAO'
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_AJUSTE: TBCDField
      FieldName = 'RECP_AJUSTE'
      Origin = 'RECP_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'RECP_VENDEDOR'
      Origin = 'RECP_VENDEDOR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'RECP_NATUREZA_OPERACAO'
      Origin = 'RECP_NATUREZA_OPERACAO'
    end
    object fdqrySEL_RECEPCAO_PEDIDOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_RECEPCAO_PEDIDOVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_RECEPCAO_PEDIDOFPG_DESCRICAO_RESUMIDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_DESCRICAO_RESUMIDA'
      Origin = 'FPG_DESCRICAO_RESUMIDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_RECEPCAO_PEDIDOFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Forma Pagto'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'RECP_FORMA_PAGTO'
      Origin = 'RECP_FORMA_PAGTO'
    end
    object fdqrySEL_RECEPCAO_PEDIDOUSU_NOME_IMPRESSAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio Impress'#227'o'
      FieldName = 'USU_NOME_IMPRESSAO'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySEL_RECEPCAO_PEDIDOUSU_NOME_DESBLOQUEIO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio Desbloqueio'
      FieldName = 'USU_NOME_DESBLOQUEIO'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySEL_RECEPCAO_PEDIDONOP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_RECEPCAO_PEDIDORECP_DT_ENTREGA: TDateField
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'RECP_DT_ENTREGA'
      Origin = 'RECP_DT_ENTREGA'
    end
  end
  object dsSEL_RECEPCAO_PEDIDO: TDataSource
    DataSet = fdqrySEL_RECEPCAO_PEDIDO
    Left = 644
    Top = 238
  end
  object fdqryPEDIDO_VENDA_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select *'
      'from tb_pedido_venda_config'
      'where '
      '   ('
      '      (tb_pedido_venda_config.pvc_empresa = :pvc_empresa)'
      '   )')
    Left = 809
    Top = 40
    ParamData = <
      item
        Name = 'PVC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPEDIDO_VENDA_CONFIGPVC_EMPRESA: TIntegerField
      FieldName = 'PVC_EMPRESA'
      Origin = 'PVC_EMPRESA'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ID: TIntegerField
      FieldName = 'PVC_ID'
      Origin = 'PVC_ID'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_PERCENTUAL_AJUSTE: TBCDField
      FieldName = 'PVC_PERCENTUAL_AJUSTE'
      Origin = 'PVC_PERCENTUAL_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_FRETE: TStringField
      FieldName = 'PVC_TIPO_FRETE'
      Origin = 'PVC_TIPO_FRETE'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ENVIA_DESCONTO_NOTA: TStringField
      FieldName = 'PVC_ENVIA_DESCONTO_NOTA'
      Origin = 'PVC_ENVIA_DESCONTO_NOTA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_DESTACA_TRANSPORTADOR_NF: TStringField
      FieldName = 'PVC_DESTACA_TRANSPORTADOR_NF'
      Origin = 'PVC_DESTACA_TRANSPORTADOR_NF'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_VALOR_ITEM: TStringField
      FieldName = 'PVC_ALTERA_VALOR_ITEM'
      Origin = 'PVC_ALTERA_VALOR_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ALTERA_DESCRICAO_ITEM: TStringField
      FieldName = 'PVC_ALTERA_DESCRICAO_ITEM'
      Origin = 'PVC_ALTERA_DESCRICAO_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_DESCONTO_ITEM: TStringField
      FieldName = 'PVC_TIPO_DESCONTO_ITEM'
      Origin = 'PVC_TIPO_DESCONTO_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_ACRESCIMO_ITEM: TStringField
      FieldName = 'PVC_TIPO_ACRESCIMO_ITEM'
      Origin = 'PVC_TIPO_ACRESCIMO_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_IMPORTAR_ITENS: TStringField
      DisplayLabel = 'Importar Itens'
      FieldName = 'PVC_IMPORTAR_ITENS'
      Origin = 'PVC_IMPORTAR_ITENS'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ENTREGAR_PARCIAL: TStringField
      DisplayLabel = 'Entregar Parcial'
      FieldName = 'PVC_ENTREGAR_PARCIAL'
      Origin = 'PVC_ENTREGAR_PARCIAL'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_GERAR_OP: TStringField
      DisplayLabel = 'Gerar Ordem Produ'#231#227'o'
      FieldName = 'PVC_GERAR_OP'
      Origin = 'PVC_GERAR_OP'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_FINANCEIRO: TStringField
      DisplayLabel = 'Bloquear Financeiro'
      FieldName = 'PVC_BLOQUEAR_FINANCEIRO'
      Origin = 'PVC_BLOQUEAR_FINANCEIRO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BLOQUEAR_ESTOQUE: TStringField
      DisplayLabel = 'Bloquear Estoque'
      FieldName = 'PVC_BLOQUEAR_ESTOQUE'
      Origin = 'PVC_BLOQUEAR_ESTOQUE'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_MODELO_ETIQUETA: TStringField
      FieldName = 'PVC_MODELO_ETIQUETA'
      Origin = 'PVC_MODELO_ETIQUETA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_IMPRESSAO: TStringField
      FieldName = 'PVC_TIPO_IMPRESSAO'
      Origin = 'PVC_TIPO_IMPRESSAO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ARQUIVO_IMPRESSAO: TStringField
      FieldName = 'PVC_ARQUIVO_IMPRESSAO'
      Origin = 'PVC_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ORDEM_ITENS_IMP: TStringField
      FieldName = 'PVC_ORDEM_ITENS_IMP'
      Origin = 'PVC_ORDEM_ITENS_IMP'
      Size = 10
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_RECALCULAR_FORMA_PAGTO: TStringField
      FieldName = 'PVC_RECALCULAR_FORMA_PAGTO'
      Origin = 'PVC_RECALCULAR_FORMA_PAGTO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_OCULTAR_EMPRESA: TStringField
      FieldName = 'PVC_OCULTAR_EMPRESA'
      Origin = 'PVC_OCULTAR_EMPRESA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_NUMERACAO: TStringField
      FieldName = 'PVC_NUMERACAO'
      Origin = 'PVC_NUMERACAO'
      Size = 60
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_MARCA: TStringField
      FieldName = 'PVC_MARCA'
      Origin = 'PVC_MARCA'
      Size = 60
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ESPECIE: TStringField
      FieldName = 'PVC_ESPECIE'
      Origin = 'PVC_ESPECIE'
      Size = 60
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_STATUS: TStringField
      FieldName = 'PVC_STATUS'
      Origin = 'PVC_STATUS'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_SERIE_NFCE: TStringField
      FieldName = 'PVC_SERIE_NFCE'
      Origin = 'PVC_SERIE_NFCE'
      Size = 10
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_CONSUMIDOR_FINAL: TIntegerField
      FieldName = 'PVC_CONSUMIDOR_FINAL'
      Origin = 'PVC_CONSUMIDOR_FINAL'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_MOSTRAR_IMPRESSAO: TStringField
      FieldName = 'PVC_MOSTRAR_IMPRESSAO'
      Origin = 'PVC_MOSTRAR_IMPRESSAO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_COPIAS: TIntegerField
      FieldName = 'PVC_COPIAS'
      Origin = 'PVC_COPIAS'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TIPO_FOLHA: TStringField
      FieldName = 'PVC_TIPO_FOLHA'
      Origin = 'PVC_TIPO_FOLHA'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ESTOQUE_NEGATIVO: TStringField
      FieldName = 'PVC_ESTOQUE_NEGATIVO'
      Origin = 'PVC_ESTOQUE_NEGATIVO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_INCLUIR_TABELA_SEM_ITEM: TStringField
      FieldName = 'PVC_INCLUIR_TABELA_SEM_ITEM'
      Origin = 'PVC_INCLUIR_TABELA_SEM_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_ALTERAR_TABELA_NO_ITEM: TStringField
      FieldName = 'PVC_ALTERAR_TABELA_NO_ITEM'
      Origin = 'PVC_ALTERAR_TABELA_NO_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_VENDA_MENOR_CUSTO: TStringField
      FieldName = 'PVC_VENDA_MENOR_CUSTO'
      Origin = 'PVC_VENDA_MENOR_CUSTO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_VALIDAR_FINANCA_GRAVAR: TStringField
      FieldName = 'PVC_VALIDAR_FINANCA_GRAVAR'
      Origin = 'PVC_VALIDAR_FINANCA_GRAVAR'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_BOTAO_IMPRESSAO_OS: TStringField
      FieldName = 'PVC_BOTAO_IMPRESSAO_OS'
      Origin = 'PVC_BOTAO_IMPRESSAO_OS'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_VERSAO_TABLET: TStringField
      FieldName = 'PVC_VERSAO_TABLET'
      Origin = 'PVC_VERSAO_TABLET'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_DESCONTO_PROMOCAO: TStringField
      FieldName = 'PVC_DESCONTO_PROMOCAO'
      Origin = 'PVC_DESCONTO_PROMOCAO'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_TEMPO_ATUALIZACAO: TIntegerField
      FieldName = 'PVC_TEMPO_ATUALIZACAO'
      Origin = 'PVC_TEMPO_ATUALIZACAO'
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_DESCONTO_CAPA_ITEM: TStringField
      FieldName = 'PVC_DESCONTO_CAPA_ITEM'
      Origin = 'PVC_DESCONTO_CAPA_ITEM'
      Size = 1
    end
    object fdqryPEDIDO_VENDA_CONFIGPVC_OPCAO_DESCONTO_ITEM: TStringField
      FieldName = 'PVC_OPCAO_DESCONTO_ITEM'
      Origin = 'PVC_OPCAO_DESCONTO_ITEM'
      Size = 1
    end
  end
  object dsPEDIDO_VENDA_CONFIG: TDataSource
    DataSet = fdqryPEDIDO_VENDA_CONFIG
    Left = 809
    Top = 91
  end
  object fdqryImprime_Pedido_Financeiro: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_emissao, '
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
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'VENDA'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :id_origem)'
      '   and '
      '      (tb_recebimento.rec_sistema = '#39'S'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 644
    Top = 140
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryImprime_Pedido_FinanceiroREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_FinanceiroREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_FinanceiroREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryImprime_Pedido_FinanceiroREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryImprime_Pedido_FinanceiroREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryImprime_Pedido_FinanceiroREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryImprime_Pedido_FinanceiroREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryImprime_Pedido_FinanceiroVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_FinanceiroVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_FinanceiroREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_FinanceiroREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryImprime_Pedido_FinanceiroREC_VALOR_DESCONTO: TBCDField
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_FinanceiroREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
  end
  object fdqryPESQUISA_LOCALIZACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select '
      '    tb_local_pedido.loc_empresa,'
      '    tb_local_pedido.loc_vendedor,'
      '    tb_local_pedido.loc_pedido,'
      '    tb_local_pedido.loc_data_hora,'
      '    tb_local_pedido.loc_endereco,'
      '    tb_local_pedido.loc_numero,'
      '    tb_local_pedido.loc_bairro,'
      '    tb_local_pedido.loc_cidade,'
      '    tb_local_pedido.loc_cep,'
      '    tb_local_pedido.loc_longitude,'
      '    tb_local_pedido.loc_latitude'
      'from tb_local_pedido'
      'where '
      '   ('
      '      (tb_local_pedido.loc_empresa = :loc_empresa)'
      '   and '
      '      (tb_local_pedido.loc_pedido = :loc_pedido)'
      '   and '
      '      (tb_local_pedido.loc_vendedor = :loc_vendedor)'
      '   )')
    Left = 809
    Top = 140
    ParamData = <
      item
        Name = 'LOC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOC_PEDIDO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'LOC_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_LOCALIZACAOLOC_EMPRESA: TIntegerField
      FieldName = 'LOC_EMPRESA'
      Origin = 'LOC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_LOCALIZACAOLOC_VENDEDOR: TIntegerField
      FieldName = 'LOC_VENDEDOR'
      Origin = 'LOC_VENDEDOR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_LOCALIZACAOLOC_PEDIDO: TIntegerField
      FieldName = 'LOC_PEDIDO'
      Origin = 'LOC_PEDIDO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_LOCALIZACAOLOC_DATA_HORA: TSQLTimeStampField
      FieldName = 'LOC_DATA_HORA'
      Origin = 'LOC_DATA_HORA'
    end
    object fdqryPESQUISA_LOCALIZACAOLOC_ENDERECO: TStringField
      FieldName = 'LOC_ENDERECO'
      Origin = 'LOC_ENDERECO'
      Size = 100
    end
    object fdqryPESQUISA_LOCALIZACAOLOC_NUMERO: TStringField
      FieldName = 'LOC_NUMERO'
      Origin = 'LOC_NUMERO'
      Size = 10
    end
    object fdqryPESQUISA_LOCALIZACAOLOC_BAIRRO: TStringField
      FieldName = 'LOC_BAIRRO'
      Origin = 'LOC_BAIRRO'
      Size = 50
    end
    object fdqryPESQUISA_LOCALIZACAOLOC_CIDADE: TStringField
      FieldName = 'LOC_CIDADE'
      Origin = 'LOC_CIDADE'
      Size = 100
    end
    object fdqryPESQUISA_LOCALIZACAOLOC_CEP: TStringField
      FieldName = 'LOC_CEP'
      Origin = 'LOC_CEP'
      Size = 10
    end
    object fdqryPESQUISA_LOCALIZACAOLOC_LONGITUDE: TStringField
      FieldName = 'LOC_LONGITUDE'
      Origin = 'LOC_LONGITUDE'
    end
    object fdqryPESQUISA_LOCALIZACAOLOC_LATITUDE: TStringField
      FieldName = 'LOC_LATITUDE'
      Origin = 'LOC_LATITUDE'
    end
  end
  object dsPESQUISA_LOCALIZACAO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_LOCALIZACAO
    Left = 809
    Top = 190
  end
  object frxrprtREL_GEOLOCALIZACAO_PEDIDO: TfrxReport
    Version = '5.3.16'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 42685.677880486110000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 1008
    Top = 140
    Datasets = <
      item
        DataSet = frxdbdtstREL_GEOLOCALIZACAO_PEDIDO
        DataSetName = 'frxDBDatasetREL_GEO_PEDIDO'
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
    object RelOS: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 48.252000240000000000
        Top = 226.771800000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_GEOLOCALIZACAO_PEDIDO
        DataSetName = 'frxDBDatasetREL_GEO_PEDIDO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 48.252000240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          ParentFont = False
        end
        object frxDBClienteCLI_ID: TfrxMemoView
          Left = 74.952380950000000000
          Top = 1.889763780000010000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_GEOLOCALIZACAO_PEDIDO
          DataSetName = 'frxDBDatasetREL_GEO_PEDIDO'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_GEO_PEDIDO."PEV_ID"]')
          ParentFont = False
        end
        object mmoDetalheVendedor: TfrxMemoView
          Left = 257.695114280000000000
          Top = 1.889763780000010000
          Width = 381.559988100000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_GEOLOCALIZACAO_PEDIDO
          DataSetName = 'frxDBDatasetREL_GEO_PEDIDO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_GEO_PEDIDO."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object frxDBClienteCLI_FANTASIA_APELIDO: TfrxMemoView
          Left = 125.605924260000000000
          Top = 1.889763780000010000
          Width = 63.914657140000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_GEOLOCALIZACAO_PEDIDO
          DataSetName = 'frxDBDatasetREL_GEO_PEDIDO'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_GEO_PEDIDO."PEV_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 192.238095240000000000
          Top = 1.889763780000010000
          Width = 63.914657140000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_GEOLOCALIZACAO_PEDIDO
          DataSetName = 'frxDBDatasetREL_GEO_PEDIDO'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_GEO_PEDIDO."PEV_DT_FATURAMENTO"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 0.952380950000000000
          Top = 2.000000000000000000
          Width = 71.811030940000000000
          Height = 15.118110240000000000
          DataField = 'PEV_STATUS'
          DataSet = frxdbdtstREL_GEOLOCALIZACAO_PEDIDO
          DataSetName = 'frxDBDatasetREL_GEO_PEDIDO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_GEO_PEDIDO."PEV_STATUS"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 650.079160000000000000
          Top = 2.000000000000000000
          Width = 94.150897140000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_GEOLOCALIZACAO_PEDIDO
          DataSetName = 'frxDBDatasetREL_GEO_PEDIDO'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_GEO_PEDIDO."PEV_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Align = baBottom
          Left = 4.000000000000000000
          Top = 29.354362440000000000
          Width = 98.095238100000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Enviado de: ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 106.047310000000000000
          Top = 32.133889999999980000
          Width = 646.127088100000000000
          Height = 15.118110240000000000
          DataField = 'LOC_ENDERECO'
          DataSet = frxdbdtstREL_GEOLOCALIZACAO_PEDIDO
          DataSetName = 'frxDBDatasetREL_GEO_PEDIDO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_GEO_PEDIDO."LOC_ENDERECO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 3.779530000000000000
          Top = 15.677179999999990000
          Width = 98.095238100000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Endere'#231'o do Cliente: ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 105.826840000000000000
          Top = 17.677179999999990000
          Width = 646.127088100000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstREL_GEOLOCALIZACAO_PEDIDO
          DataSetName = 'frxDBDatasetREL_GEO_PEDIDO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_GEO_PEDIDO."CLI_ENDERECO"] - [frxDBDatasetREL_G' +
              'EO_PEDIDO."CLI_NUMERO"] , [frxDBDatasetREL_GEO_PEDIDO."CLI_BAIRR' +
              'O"] - [frxDBDatasetREL_GEO_PEDIDO."CID_NOME"] - [frxDBDatasetREL' +
              '_GEO_PEDIDO."EST_SIGLA"] - [frxDBDatasetREL_GEO_PEDIDO."CLI_CEP"' +
              ']')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end
            item
            end>
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897632910000000000
        Top = 377.953000000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Align = baClient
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
          Left = 680.315400000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 30.236205830000000000
        Top = 173.858380000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBDatasetREL_GEO_PEDIDO."PRELQUEBRA">'
        object mmoQuebraCliente: TfrxMemoView
          Left = 0.952380950000000000
          Width = 752.126470000000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBDatasetREL_GEO_PEDIDO."PRELTITQUEBRA"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 336.378170000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          Align = baClient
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
          Left = 695.590600950000000000
          Top = 1.889763780000010000
          Width = 60.135127140000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_GEO_PEDIDO."PEV_VALOR_TOTAL">,MasterData1)' +
              ']')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 552.333333330000000000
          Top = 1.889763780000010000
          Width = 105.489487140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 96.000000000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          Align = baBottom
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
          Left = 0.952380950000000000
          Top = 1.079777140000001000
          Width = 393.071120000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Localiza'#231#227'o Geogr'#225'fica de Pedidos de Venda')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          Left = 0.952380950000000000
          Top = 31.316017140000000000
          Width = 393.071120000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordBreak = True
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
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
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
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
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 398.299939040000000000
          Top = 1.079777140000001000
          Width = 359.055350000000000000
          Height = 75.590600000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Align = baBottom
          Left = 74.952380950000000000
          Top = 77.102362200000000000
          Width = 49.133850940000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Align = baBottom
          Left = 257.695114280000000000
          Top = 77.102362200000000000
          Width = 381.559988100000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Raz'#227'o Social')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Align = baBottom
          Left = 125.605924260000000000
          Top = 77.102362200000000000
          Width = 63.914657140000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Align = baBottom
          Left = 192.238095240000000000
          Top = 77.102362200000000000
          Width = 63.914657140000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Faturado')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Align = baBottom
          Left = 0.952380950000000000
          Top = 77.102362200000000000
          Width = 71.811030940000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Align = baBottom
          Left = 650.079160000000000000
          Top = 77.102362200000000000
          Width = 94.150897140000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Valor')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxdbdtstREL_GEOLOCALIZACAO_PEDIDO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_GEO_PEDIDO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEV_ID=PEV_ID'
      'PEV_CLIENTE=PEV_CLIENTE'
      'PEV_VALOR_TOTAL=PEV_VALOR_TOTAL'
      'PEV_DT_EMISSAO=PEV_DT_EMISSAO'
      'PEV_DT_FATURAMENTO=PEV_DT_FATURAMENTO'
      'PEV_STATUS=PEV_STATUS'
      'LOC_DATA_HORA=LOC_DATA_HORA'
      'LOC_VENDEDOR=LOC_VENDEDOR'
      'LOC_ENDERECO=LOC_ENDERECO'
      'LOC_LONGITUDE=LOC_LONGITUDE'
      'LOC_LATITUDE=LOC_LATITUDE'
      'VDR_RSOCIAL_NOME=VDR_RSOCIAL_NOME'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_COMPLEMENTO=CLI_COMPLEMENTO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_CEP=CLI_CEP'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CLI_FAX=CLI_FAX'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA'
      'PRELTITQUEBRA=PRELTITQUEBRA'
      'PRELQUEBRA=PRELQUEBRA'
      'PRELLISTAQUEBRA=PRELLISTAQUEBRA')
    DataSet = fdqryREL_GEOLOCALIZACAO_PEDIDO
    BCDToCurrency = False
    Left = 1008
    Top = 91
  end
  object fdqryREL_GEOLOCALIZACAO_PEDIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    case tb_pedido_venda.pev_status when '#39'A'#39' then '#39'ABERTO'#39
      '                                    when '#39'F'#39' then '#39'FATURADO'#39
      '                                    when '#39'C'#39' then '#39'CANCELADO'#39
      '    end as pev_status,'
      '    tb_local_pedido.loc_data_hora,'
      '    tb_local_pedido.loc_vendedor,'
      '    tb_local_pedido.loc_endereco,'
      '    tb_local_pedido.loc_longitude,'
      '    tb_local_pedido.loc_latitude,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_fax,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      
        '    case :pQuebra when '#39'V'#39' then '#39'Vendedor: '#39' || tb_local_pedido.' +
        'loc_vendedor || '#39' - '#39' || tb_vendedor.vdr_rsocial_nome'
      
        '                           else '#39'Cliente: '#39' || tb_pedido_venda.p' +
        'ev_cliente || '#39' - '#39' || tb_cliente.cli_rsocial_nome'
      
        '    end as pRelTitQuebra,                                       ' +
        '                                                            '
      '    case :pQuebra when '#39'V'#39' then tb_vendedor.vdr_rsocial_nome'
      
        '                           else tb_cliente.cli_rsocial_nome     ' +
        '                                                            '
      
        '    end as pRelQuebra,                                          ' +
        '                                                            '
      
        '    case :pQuebra when '#39'V'#39' then tb_pedido_venda.pev_cliente || '#39 +
        ' - '#39' || tb_cliente.cli_rsocial_nome'
      
        '                           else tb_local_pedido.loc_vendedor || ' +
        #39' - '#39' || tb_vendedor.vdr_rsocial_nome'
      '    end as pRelListaQuebra'
      'from tb_pedido_venda'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_estado.est_id = tb_cidade.ci' +
        'd_estado)'
      
        '   left outer join tb_local_pedido on (tb_pedido_venda.pev_recep' +
        'cao_pedido = tb_local_pedido.loc_pedido)'
      
        '   left outer join tb_vendedor on (tb_local_pedido.loc_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_local_pedido.loc_vendedor = tb' +
        '_vendedor.vdr_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   )')
    Left = 1008
    Top = 40
    ParamData = <
      item
        Name = 'PQUEBRA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_GEOLOCALIZACAO_PEDIDOPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOPEV_DT_EMISSAO: TDateField
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOPEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOPEV_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOLOC_DATA_HORA: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'LOC_DATA_HORA'
      Origin = 'LOC_DATA_HORA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOLOC_VENDEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'LOC_VENDEDOR'
      Origin = 'LOC_VENDEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOLOC_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'LOC_ENDERECO'
      Origin = 'LOC_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOLOC_LONGITUDE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'LOC_LONGITUDE'
      Origin = 'LOC_LONGITUDE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOLOC_LATITUDE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'LOC_LATITUDE'
      Origin = 'LOC_LATITUDE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOCLI_FAX: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FAX'
      Origin = 'CLI_FAX'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOPRELTITQUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRELTITQUEBRA'
      Origin = 'PRELTITQUEBRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 124
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOPRELQUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRELQUEBRA'
      Origin = 'PRELQUEBRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_GEOLOCALIZACAO_PEDIDOPRELLISTAQUEBRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRELLISTAQUEBRA'
      Origin = 'PRELLISTAQUEBRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 114
    end
  end
  object fdqryLISTA_PEDIDO_CONFERIDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select '
      '    tb_recepcao_pedido_item.repi_empresa,'
      '    tb_recepcao_pedido_item.repi_recepcao_pedido,'
      '    tb_recepcao_pedido_item.repi_sequencia,'
      '    tb_recepcao_pedido_item.repi_produto,'
      '    tb_recepcao_pedido_item.repi_quantidade,'
      '    tb_recepcao_pedido_item.repi_valor_unitario,'
      '    tb_recepcao_pedido_item.repi_valor_desconto,'
      '    tb_recepcao_pedido_item.repi_valor_acrescimo,'
      '    tb_recepcao_pedido_item.repi_sub_total,'
      '    tb_recepcao_pedido_item.repi_valor_total,'
      '    tb_recepcao_pedido_item.repi_vendedor,'
      '    tb_recepcao_pedido_item.repi_status,'
      '    tb_recepcao_pedido_item.repi_qtde_vendida,'
      '    tb_produto.prd_descricao,'
      '    tb_prod_marca.pmar_descricao'
      'from tb_recepcao_pedido_item'
      
        '   left outer join tb_produto on (tb_recepcao_pedido_item.repi_e' +
        'mpresa = tb_produto.prd_empresa) and (tb_recepcao_pedido_item.re' +
        'pi_produto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      'where '
      '   ('
      '      (tb_recepcao_pedido_item.repi_empresa = :repi_empresa)'
      '   and '
      '      (tb_recepcao_pedido_item.repi_vendedor = :repi_vendedor)'
      '   and '
      
        '      (tb_recepcao_pedido_item.repi_recepcao_pedido = :repi_rece' +
        'pcao_pedido)'
      '   and'
      '      (tb_recepcao_pedido_item.repi_qtde_vendida > 0)'
      '   )'
      
        'order by tb_produto.prd_descricao, tb_recepcao_pedido_item.repi_' +
        'sequencia')
    Left = 96
    Top = 289
    ParamData = <
      item
        Name = 'REPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REPI_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'REPI_RECEPCAO_PEDIDO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PEDIDO_CONFERIDAREPI_EMPRESA: TIntegerField
      FieldName = 'REPI_EMPRESA'
      Origin = 'REPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_CONFERIDAREPI_RECEPCAO_PEDIDO: TIntegerField
      FieldName = 'REPI_RECEPCAO_PEDIDO'
      Origin = 'REPI_RECEPCAO_PEDIDO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_CONFERIDAREPI_SEQUENCIA: TIntegerField
      FieldName = 'REPI_SEQUENCIA'
      Origin = 'REPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_CONFERIDAREPI_PRODUTO: TIntegerField
      FieldName = 'REPI_PRODUTO'
      Origin = 'REPI_PRODUTO'
    end
    object fdqryLISTA_PEDIDO_CONFERIDAREPI_QUANTIDADE: TBCDField
      FieldName = 'REPI_QUANTIDADE'
      Origin = 'REPI_QUANTIDADE'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_CONFERIDAREPI_VALOR_UNITARIO: TBCDField
      FieldName = 'REPI_VALOR_UNITARIO'
      Origin = 'REPI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_CONFERIDAREPI_VALOR_DESCONTO: TBCDField
      FieldName = 'REPI_VALOR_DESCONTO'
      Origin = 'REPI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_CONFERIDAREPI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'REPI_VALOR_ACRESCIMO'
      Origin = 'REPI_VALOR_ACRESCIMO'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_CONFERIDAREPI_SUB_TOTAL: TBCDField
      FieldName = 'REPI_SUB_TOTAL'
      Origin = 'REPI_SUB_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_CONFERIDAREPI_VALOR_TOTAL: TBCDField
      FieldName = 'REPI_VALOR_TOTAL'
      Origin = 'REPI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_CONFERIDAREPI_VENDEDOR: TIntegerField
      FieldName = 'REPI_VENDEDOR'
      Origin = 'REPI_VENDEDOR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_CONFERIDAREPI_STATUS: TStringField
      FieldName = 'REPI_STATUS'
      Origin = 'REPI_STATUS'
      Size = 2
    end
    object fdqryLISTA_PEDIDO_CONFERIDAREPI_QTDE_VENDIDA: TBCDField
      FieldName = 'REPI_QTDE_VENDIDA'
      Origin = 'REPI_QTDE_VENDIDA'
      Precision = 18
    end
    object fdqryLISTA_PEDIDO_CONFERIDAPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_CONFERIDAPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
  end
  object dsLISTA_PEDIDO_CONFERIDA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PEDIDO_CONFERIDA
    Left = 96
    Top = 339
  end
  object fdqryLISTA_RECEPCAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select '
      '    tb_recepcao_pedido_item.repi_empresa,'
      '    tb_recepcao_pedido_item.repi_recepcao_pedido,'
      '    tb_recepcao_pedido_item.repi_sequencia,'
      '    tb_recepcao_pedido_item.repi_produto,'
      '    tb_recepcao_pedido_item.repi_quantidade,'
      '    tb_recepcao_pedido_item.repi_valor_unitario,'
      '    tb_recepcao_pedido_item.repi_valor_desconto,'
      '    tb_recepcao_pedido_item.repi_valor_acrescimo,'
      '    tb_recepcao_pedido_item.repi_sub_total,'
      '    tb_recepcao_pedido_item.repi_valor_total,'
      '    tb_recepcao_pedido_item.repi_vendedor,'
      '    tb_recepcao_pedido_item.repi_status,'
      '    tb_recepcao_pedido_item.repi_qtde_vendida,'
      '    tb_produto.prd_descricao,'
      '    tb_prod_marca.pmar_descricao'
      'from tb_recepcao_pedido_item'
      
        '   left outer join tb_produto on (tb_recepcao_pedido_item.repi_e' +
        'mpresa = tb_produto.prd_empresa) and (tb_recepcao_pedido_item.re' +
        'pi_produto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      'where '
      '   ('
      '      (tb_recepcao_pedido_item.repi_empresa = :repi_empresa)'
      '   and '
      '      (tb_recepcao_pedido_item.repi_vendedor = :repi_vendedor)'
      '   and '
      
        '      (tb_recepcao_pedido_item.repi_recepcao_pedido = :repi_rece' +
        'pcao_pedido)'
      '   and '
      '      (tb_recepcao_pedido_item.repi_status <> '#39'AT'#39')'
      '   )'
      
        'order by tb_produto.prd_descricao, tb_recepcao_pedido_item.repi_' +
        'sequencia')
    Left = 296
    Top = 289
    ParamData = <
      item
        Name = 'REPI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REPI_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'REPI_RECEPCAO_PEDIDO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEPCAO_ITEMREPI_EMPRESA: TIntegerField
      FieldName = 'REPI_EMPRESA'
      Origin = 'REPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEPCAO_ITEMREPI_VENDEDOR: TIntegerField
      FieldName = 'REPI_VENDEDOR'
      Origin = 'REPI_VENDEDOR'
    end
    object fdqryLISTA_RECEPCAO_ITEMREPI_RECEPCAO_PEDIDO: TIntegerField
      FieldName = 'REPI_RECEPCAO_PEDIDO'
      Origin = 'REPI_RECEPCAO_PEDIDO'
      Required = True
    end
    object fdqryLISTA_RECEPCAO_ITEMREPI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'REPI_SEQUENCIA'
      Origin = 'REPI_SEQUENCIA'
      Required = True
    end
    object fdqryLISTA_RECEPCAO_ITEMREPI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'REPI_PRODUTO'
      Origin = 'REPI_PRODUTO'
    end
    object fdqryLISTA_RECEPCAO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o '
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_ITEMPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEPCAO_ITEMREPI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REPI_STATUS'
      Origin = 'REPI_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEPCAO_ITEMREPI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'REPI_QUANTIDADE'
      Origin = 'REPI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_RECEPCAO_ITEMREPI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'REPI_VALOR_UNITARIO'
      Origin = 'REPI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_RECEPCAO_ITEMREPI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'REPI_VALOR_DESCONTO'
      Origin = 'REPI_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_RECEPCAO_ITEMREPI_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'REPI_VALOR_ACRESCIMO'
      Origin = 'REPI_VALOR_ACRESCIMO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_RECEPCAO_ITEMREPI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'REPI_SUB_TOTAL'
      Origin = 'REPI_SUB_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_RECEPCAO_ITEMREPI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'REPI_VALOR_TOTAL'
      Origin = 'REPI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_RECEPCAO_ITEMREPI_QTDE_VENDIDA: TBCDField
      DisplayLabel = 'Qtde Vendida'
      FieldName = 'REPI_QTDE_VENDIDA'
      Origin = 'REPI_QTDE_VENDIDA'
      Precision = 18
    end
  end
  object dsLISTA_RECEPCAO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_RECEPCAO_ITEM
    Left = 296
    Top = 339
  end
  object fdqryLISTA_CONFERENCIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select '
      '    tb_recepcao_pedido.recp_selecionado,'
      '    tb_recepcao_pedido.recp_empresa,'
      '    tb_recepcao_pedido.recp_id,'
      '    tb_recepcao_pedido.recp_cliente,'
      '    tb_recepcao_pedido.recp_desconto,'
      '    tb_recepcao_pedido.recp_acrescimo,'
      '    tb_recepcao_pedido.recp_status,'
      '    tb_recepcao_pedido.recp_impresso,'
      '    tb_recepcao_pedido.recp_total_venda,'
      '    tb_recepcao_pedido.recp_sub_total,'
      '    tb_recepcao_pedido.recp_volume,'
      '    tb_recepcao_pedido.recp_dt_emissao,'
      '    tb_recepcao_pedido.recp_dt_entrega,'
      '    tb_recepcao_pedido.recp_dt_lancamento,'
      '    tb_recepcao_pedido.recp_dt_impressao,'
      '    tb_recepcao_pedido.recp_ajuste,'
      '    tb_recepcao_pedido.recp_vendedor,'
      '    tb_recepcao_pedido.recp_natureza_operacao,'
      '    tb_cliente.cli_rsocial_nome,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_r' +
        'social_nome) as vdr_rsocial_nome,'
      '    tb_forma_pagto.fpg_descricao_resumida,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_recepcao_pedido.recp_forma_pagto,'
      '    tb_usuario.usu_nome usu_nome_impressao,'
      '    tb_usuario_desb.usu_nome as usu_nome_desbloqueio,'
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_pedido_venda.pev_id,'
      '    tb_cliente.cli_regiao,'
      '    tb_regiao.reg_descricao,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_celular,'
      '    tb_cliente.cli_fantasia_apelido'
      'from tb_recepcao_pedido'
      
        '   left outer join tb_pedido_venda on (tb_recepcao_pedido.recp_e' +
        'mpresa = tb_pedido_venda.pev_empresa) and (tb_recepcao_pedido.re' +
        'cp_vendedor = tb_pedido_venda.pev_vendedor) and (tb_recepcao_ped' +
        'ido.recp_id = tb_pedido_venda.pev_pedido_tablet)'
      
        '   left outer join tb_usuario on (tb_recepcao_pedido.recp_usuari' +
        'o_impressao = tb_usuario.usu_id)'
      
        '   left outer join tb_usuario tb_usuario_desb on (tb_recepcao_pe' +
        'dido.recp_usuario_desbloqueio = tb_usuario_desb.usu_id)'
      
        '   left outer join tb_cliente on (tb_recepcao_pedido.recp_empres' +
        'a = tb_cliente.cli_empresa) and (tb_recepcao_pedido.recp_cliente' +
        ' = tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)  '
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_recepcao_pedido.recp_empre' +
        'sa = tb_vendedor.vdr_empresa) and (tb_recepcao_pedido.recp_vende' +
        'dor = tb_vendedor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_recepcao_pedido.recp_em' +
        'presa = tb_forma_pagto.fpg_empresa) and (tb_recepcao_pedido.recp' +
        '_forma_pagto = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_recepcao_pedido.r' +
        'ecp_natureza_operacao = tb_natureza_operacao.nop_id) and (tb_rec' +
        'epcao_pedido.recp_empresa = tb_natureza_operacao.nop_empresa)'
      'where '
      '   ('
      '      (tb_recepcao_pedido.recp_empresa = :recp_empresa)'
      '     and '
      
        '      ((tb_recepcao_pedido.recp_status = '#39'A'#39') or (tb_recepcao_pe' +
        'dido.recp_status = '#39'B'#39') or (tb_recepcao_pedido.recp_status = '#39'S'#39 +
        '))'
      '   )'
      'order by tb_recepcao_pedido.recp_dt_lancamento desc')
    Left = 474
    Top = 241
    ParamData = <
      item
        Name = 'RECP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CONFERENCIARECP_EMPRESA: TIntegerField
      FieldName = 'RECP_EMPRESA'
      Origin = 'RECP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONFERENCIARECP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'RECP_ID'
      Origin = 'RECP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONFERENCIARECP_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'RECP_CLIENTE'
      Origin = 'RECP_CLIENTE'
    end
    object fdqryLISTA_CONFERENCIARECP_EMPRESACLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CONFERENCIARECP_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'RECP_DESCONTO'
      Origin = 'RECP_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONFERENCIARECP_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'RECP_ACRESCIMO'
      Origin = 'RECP_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONFERENCIARECP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'RECP_STATUS'
      Origin = 'RECP_STATUS'
      Size = 1
    end
    object fdqryLISTA_CONFERENCIARECP_TOTAL_VENDA: TBCDField
      DisplayLabel = 'Total Venda'
      FieldName = 'RECP_TOTAL_VENDA'
      Origin = 'RECP_TOTAL_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONFERENCIARECP_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'RECP_SUB_TOTAL'
      Origin = 'RECP_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONFERENCIARECP_VOLUME: TBCDField
      DisplayLabel = 'Volume'
      FieldName = 'RECP_VOLUME'
      Origin = 'RECP_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONFERENCIARECP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'RECP_DT_EMISSAO'
      Origin = 'RECP_DT_EMISSAO'
    end
    object fdqryLISTA_CONFERENCIARECP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hora Lan'#231'amento'
      FieldName = 'RECP_DT_LANCAMENTO'
      Origin = 'RECP_DT_LANCAMENTO'
    end
    object fdqryLISTA_CONFERENCIARECP_AJUSTE: TBCDField
      FieldName = 'RECP_AJUSTE'
      Origin = 'RECP_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONFERENCIARECP_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'RECP_VENDEDOR'
      Origin = 'RECP_VENDEDOR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdqryLISTA_CONFERENCIAVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CONFERENCIARECP_IMPRESSO: TStringField
      DisplayLabel = 'Impresso'
      FieldName = 'RECP_IMPRESSO'
      Origin = 'RECP_IMPRESSO'
      Size = 1
    end
    object fdqryLISTA_CONFERENCIAFPG_DESCRICAO_RESUMIDA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Pagto Desc Resumida'
      FieldName = 'FPG_DESCRICAO_RESUMIDA'
      Origin = 'FPG_DESCRICAO_RESUMIDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CONFERENCIARECP_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'RECP_FORMA_PAGTO'
      Origin = 'RECP_FORMA_PAGTO'
    end
    object fdqryLISTA_CONFERENCIAUSU_NOME_IMPRESSAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio '#218'lt. Impress'#227'o'
      FieldName = 'USU_NOME_IMPRESSAO'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CONFERENCIARECP_DT_IMPRESSAO: TSQLTimeStampField
      DisplayLabel = 'Data e hora impress'#227'o'
      FieldName = 'RECP_DT_IMPRESSAO'
      Origin = 'RECP_DT_IMPRESSAO'
    end
    object fdqryLISTA_CONFERENCIAUSU_NOME_DESBLOQUEIO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio Desbloqueou'
      FieldName = 'USU_NOME_DESBLOQUEIO'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CONFERENCIARECP_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Nat. Op'
      FieldName = 'RECP_NATUREZA_OPERACAO'
      Origin = 'RECP_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_CONFERENCIAFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Pagto'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CONFERENCIANOP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Nat. Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CONFERENCIARECP_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'RECP_SELECIONADO'
      Origin = 'RECP_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_CONFERENCIARECP_DT_ENTREGA: TDateField
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'RECP_DT_ENTREGA'
      Origin = 'RECP_DT_ENTREGA'
    end
    object fdqryLISTA_CONFERENCIAPEV_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pedido Venda'
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONFERENCIACLI_REGIAO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'CLI_REGIAO'
      Origin = 'CLI_REGIAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONFERENCIAREG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Regi'#227'o'
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CONFERENCIACID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CONFERENCIAEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_CONFERENCIACLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Telefone'
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONFERENCIACLI_CELULAR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Celular'
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONFERENCIACLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Fantasia / Apelido'
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_CONFERENCIA: TDataSource
    DataSet = fdqryLISTA_CONFERENCIA
    Left = 474
    Top = 289
  end
  object fdqryReajuste_Desconto: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'SELECT'
      '    tb_recepcao_pedido.recp_id,'
      '    tb_recepcao_pedido.recp_vendedor,'
      '    tb_recepcao_pedido.recp_forma_pagto,'
      '    tb_recepcao_pedido.recp_cliente,'
      '    tb_recepcao_pedido.recp_total_venda,'
      '    tb_recepcao_pedido.recp_desconto,'
      '    tb_recepcao_pedido.recp_acrescimo,'
      '    ROUND('
      '        ('
      '            SELECT '
      '                SUM('
      '                    ('
      
        '                        (tb_recepcao_pedido_item.repi_quantidade' +
        ' * tb_recepcao_pedido_item.repi_valor_unitario) +'
      
        '                        (tb_recepcao_pedido_item.repi_quantidade' +
        ' * tb_recepcao_pedido_item.repi_valor_acrescimo)'
      '                    ) -'
      
        '                    (tb_recepcao_pedido_item.repi_quantidade * t' +
        'b_recepcao_pedido_item.repi_valor_desconto)'
      '                )'
      '            FROM '
      '                tb_recepcao_pedido_item'
      '            WHERE'
      
        '                tb_recepcao_pedido_item.repi_empresa = tb_recepc' +
        'ao_pedido.recp_empresa'
      
        '                AND tb_recepcao_pedido_item.repi_recepcao_pedido' +
        ' = tb_recepcao_pedido.recp_id'
      
        '                AND tb_recepcao_pedido_item.repi_vendedor = tb_r' +
        'ecepcao_pedido.recp_vendedor'
      '        ),'
      '        2'
      '    ) AS valor_calculado'
      'FROM '
      '    tb_recepcao_pedido '
      'WHERE '
      '    tb_recepcao_pedido.recp_empresa = :recp_empresa'
      '    AND tb_recepcao_pedido.recp_status IN ('#39'A'#39', '#39'P'#39')'
      
        '    -- Remova o coment'#225'rio abaixo se quiser ativar a compara'#231#227'o ' +
        'de valores'
      '    -- AND tb_recepcao_pedido.recp_total_venda <> ROUND('
      '    --    ('
      '    --        SELECT '
      '    --            SUM('
      '    --                ('
      
        '    --                    (tb_recepcao_pedido_item.repi_quantida' +
        'de * tb_recepcao_pedido_item.repi_valor_unitario) +'
      
        '    --                    (tb_recepcao_pedido_item.repi_quantida' +
        'de * tb_recepcao_pedido_item.repi_valor_acrescimo)'
      '    --                ) -'
      
        '    --                (tb_recepcao_pedido_item.repi_quantidade *' +
        ' tb_recepcao_pedido_item.repi_valor_desconto)'
      '    --            )'
      '    --        FROM '
      '    --            tb_recepcao_pedido_item'
      '    --        WHERE'
      
        '    --            tb_recepcao_pedido_item.repi_empresa = tb_rece' +
        'pcao_pedido.recp_empresa'
      
        '    --            AND tb_recepcao_pedido_item.repi_recepcao_pedi' +
        'do = tb_recepcao_pedido.recp_id'
      
        '    --            AND tb_recepcao_pedido_item.repi_vendedor = tb' +
        '_recepcao_pedido.recp_vendedor'
      '    --    ),'
      '    --    2'
      '    -- )')
    Left = 1004
    Top = 200
    ParamData = <
      item
        Name = 'RECP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryReajuste_DescontoRECP_ID: TIntegerField
      FieldName = 'RECP_ID'
      Origin = 'RECP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryReajuste_DescontoRECP_VENDEDOR: TIntegerField
      FieldName = 'RECP_VENDEDOR'
      Origin = 'RECP_VENDEDOR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryReajuste_DescontoRECP_TOTAL_VENDA: TBCDField
      FieldName = 'RECP_TOTAL_VENDA'
      Origin = 'RECP_TOTAL_VENDA'
      Precision = 18
      Size = 2
    end
    object fdqryReajuste_DescontoRECP_DESCONTO: TBCDField
      FieldName = 'RECP_DESCONTO'
      Origin = 'RECP_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryReajuste_DescontoRECP_ACRESCIMO: TBCDField
      FieldName = 'RECP_ACRESCIMO'
      Origin = 'RECP_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryReajuste_DescontoRECP_FORMA_PAGTO: TIntegerField
      FieldName = 'RECP_FORMA_PAGTO'
      Origin = 'RECP_FORMA_PAGTO'
    end
    object fdqryReajuste_DescontoRECP_CLIENTE: TIntegerField
      FieldName = 'RECP_CLIENTE'
      Origin = 'RECP_CLIENTE'
    end
  end
  object fdqryPED_REC_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRecepcaoPedido
    SQL.Strings = (
      'select *'
      'from tb_recepcao_pedido_conf'
      'where '
      '   ('
      '      (tb_recepcao_pedido_conf.rpc_empresa = :rpc_empresa)'
      '   )')
    Left = 644
    Top = 289
    ParamData = <
      item
        Name = 'RPC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPED_REC_CONFIGRPC_EMPRESA: TIntegerField
      FieldName = 'RPC_EMPRESA'
      Origin = 'RPC_EMPRESA'
    end
    object fdqryPED_REC_CONFIGRPC_OUTRA_EMPRESA: TStringField
      FieldName = 'RPC_OUTRA_EMPRESA'
      Origin = 'RPC_OUTRA_EMPRESA'
      Size = 1
    end
    object fdqryPED_REC_CONFIGRPC_EMPRESA_PADRAO: TIntegerField
      FieldName = 'RPC_EMPRESA_PADRAO'
      Origin = 'RPC_EMPRESA_PADRAO'
    end
  end
  object dsPED_REC_CONFIG: TDataSource
    DataSet = fdqryPED_REC_CONFIG
    Left = 644
    Top = 339
  end
end
