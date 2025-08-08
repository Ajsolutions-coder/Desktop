object DMPedidoVendaImpressao: TDMPedidoVendaImpressao
  Height = 480
  Width = 640
  object fdqryImprime_Pedido_Mestre: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMPedidoVenda.fdtrnsPedidoVenda
    SQL.Strings = (
      'select'
      '    tb_pedido_venda.*,'
      '    tb_transportador.*,'
      '    tb_recepcao_pedido.recp_id,'
      '    tb_cliente.*,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_r' +
        'social_nome) as vdr_rsocial_nome,                               ' +
        '             '
      '    tb_forma_pagto.*,'
      '    tb_usuario.usu_nome,'
      '    end_cobranca.*,'
      '    end_cobranca_cid.cid_nome as end_nome_cid_cobranca,'
      '    end_cobranca_est.est_sigla as end_est_sigla_cobranca,'
      '    end_entrega.*,'
      '    end_entrega_cid.cid_nome as end_nome_cid_entrega,'
      '    end_entrega_est.est_sigla as end_est_sigla_entrega,'
      '    tb_colaborador.col_apelido,'
      
        '    (select                                                     ' +
        '                                                                ' +
        '             '
      
        '       sum ((select coalesce(valor_aberto, 0) from sp_recebiment' +
        'o_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, curr' +
        'ent_date))) as VALOR_ABERTO  '
      
        '     from tb_recebimento                                        ' +
        '                                                                ' +
        '                             '
      
        '     where                                                      ' +
        '                                                                ' +
        '                             '
      
        '        (                                                       ' +
        '                                                                ' +
        '                             '
      '           (tb_recebimento.rec_empresa = :pev_empresa)'
      
        '        and                                                     ' +
        '                                                                ' +
        '                             '
      
        '           (tb_recebimento.rec_cliente = tb_pedido_venda.pev_cli' +
        'ente)                                                           ' +
        '                             '
      
        '        and                                                     ' +
        '                                                                ' +
        '                             '
      
        '           (tb_recebimento.rec_aberto = '#39'S'#39')                    ' +
        '                                                                ' +
        '                           '
      
        '        and                                                     ' +
        '                                                                ' +
        '                             '
      
        '           (tb_recebimento.rec_tipo <> '#39'CR'#39')                    ' +
        '                                                                ' +
        '                           '
      
        '        )                                                       ' +
        '                                                                ' +
        '                             '
      '    ) as pev_valor_aberto,'
      
        '    (select                                                     ' +
        '                                                                ' +
        '             '
      
        '       sum ((select coalesce(valor_aberto, 0) from sp_recebiment' +
        'o_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, curr' +
        'ent_date))) as VALOR_ABERTO  '
      
        '     from tb_recebimento                                        ' +
        '                                                                ' +
        '                             '
      
        '     where                                                      ' +
        '                                                                ' +
        '                             '
      
        '        (                                                       ' +
        '                                                                ' +
        '                             '
      '           (tb_recebimento.rec_empresa = :pev_empresa)'
      
        '        and                                                     ' +
        '                                                                ' +
        '                             '
      
        '           (tb_recebimento.rec_cliente = tb_pedido_venda.pev_cli' +
        'ente)                                                           ' +
        '                             '
      
        '        and                                                     ' +
        '                                                                ' +
        '                             '
      
        '           (tb_recebimento.rec_aberto = '#39'S'#39')                    ' +
        '                                                                ' +
        '                           '
      
        '        and                                                     ' +
        '                                                                ' +
        '                             '
      '           (tb_recebimento.rec_tipo = '#39'CR'#39')'
      
        '        )                                                       ' +
        '                                                                ' +
        '                             '
      '    ) as pev_valor_credito,'
      '    tb_tabela_preco.tbp_descricao,'
      '    tb_representada.*'
      
        'from tb_pedido_venda                                            ' +
        '                                                                ' +
        '                             '
      
        '   left outer join tb_recepcao_pedido on (tb_pedido_venda.pev_em' +
        'presa = tb_recepcao_pedido.recp_empresa) and (tb_pedido_venda.pe' +
        'v_pedido_tablet = tb_recepcao_pedido.recp_id and (tb_pedido_vend' +
        'a.pev_vendedor = tb_recepcao_pedido.recp_vendedor))  '
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)                                   '
      
        '   left outer join tb_representada on (tb_pedido_venda.pev_empre' +
        'sa = tb_representada.rep_empresa) and (tb_pedido_venda.pev_repre' +
        'sentada = tb_representada.rep_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)                                                      ' +
        '                                                '
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)                                                       ' +
        '                                                '
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)                               '
      
        '   left outer join tb_transportador on (tb_pedido_venda.pev_empr' +
        'esa = tb_transportador.transp_empresa) and (tb_pedido_venda.pev_' +
        'transportador = tb_transportador.transp_id)     '
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)               '
      
        '   left outer join tb_usuario on (tb_pedido_venda.pev_usuario = ' +
        'tb_usuario.usu_id)                                              ' +
        '                                                '
      ''
      
        '   left outer join tb_endereco end_entrega on (tb_cliente.cli_en' +
        'dereco_entrega = end_entrega.end_id)'
      
        '   left outer join tb_cidade end_entrega_cid on (end_entrega.end' +
        '_cidade = end_entrega_cid.cid_id)'
      
        '   left outer join tb_estado end_entrega_est on (end_entrega_cid' +
        '.cid_estado = end_entrega_est.est_id)'
      ''
      
        '   left outer join tb_endereco end_cobranca on (tb_cliente.cli_e' +
        'ndereco_cobranca = end_cobranca.end_id)'
      
        '   left outer join tb_cidade end_cobranca_cid on (end_cobranca.e' +
        'nd_cidade = end_cobranca_cid.cid_id)'
      
        '   left outer join tb_estado end_cobranca_est on (end_cobranca_c' +
        'id.cid_estado = end_cobranca_est.est_id)'
      ''
      
        '   left outer join tb_colaborador on (tb_pedido_venda.pev_empres' +
        'a = tb_colaborador.col_empresa) and (tb_pedido_venda.pev_separad' +
        'or = tb_colaborador.col_id)'
      
        '   left outer join tb_tabela_preco on (tb_pedido_venda.pev_empre' +
        'sa = tb_tabela_preco.tbp_empresa) and (tb_pedido_venda.pev_tabel' +
        'a_preco = tb_tabela_preco.tbp_id)'
      'where '
      '   (tb_pedido_venda.pev_empresa = :pev_empresa)'
      ' and'
      '   (tb_pedido_venda.pev_id = :pev_id)')
    Left = 88
    Top = 50
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEV_ID'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryImprime_Pedido_MestrePEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_MestrePEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_MestrePEV_DT_EMISSAO: TDateField
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryImprime_Pedido_MestrePEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryImprime_Pedido_MestrePEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryImprime_Pedido_MestrePEV_OBSERVACAO: TStringField
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqryImprime_Pedido_MestrePEV_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
    end
    object fdqryImprime_Pedido_MestrePEV_USUARIO: TIntegerField
      FieldName = 'PEV_USUARIO'
      Origin = 'PEV_USUARIO'
    end
    object fdqryImprime_Pedido_MestrePEV_SUB_TOTAL: TBCDField
      FieldName = 'PEV_SUB_TOTAL'
      Origin = 'PEV_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_DESCONTO: TBCDField
      FieldName = 'PEV_VALOR_DESCONTO'
      Origin = 'PEV_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEV_VALOR_ACRESCIMO'
      Origin = 'PEV_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_STATUS: TStringField
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestrePEV_FORMA_PAGAMENTO: TIntegerField
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryImprime_Pedido_MestrePEV_QTDE_ITENS: TIntegerField
      FieldName = 'PEV_QTDE_ITENS'
      Origin = 'PEV_QTDE_ITENS'
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_COMISSAO: TBCDField
      FieldName = 'PEV_VALOR_COMISSAO'
      Origin = 'PEV_VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_COD_PED_CLIENTE: TStringField
      FieldName = 'PEV_COD_PED_CLIENTE'
      Origin = 'PEV_COD_PED_CLIENTE'
    end
    object fdqryImprime_Pedido_MestrePEV_COD_PED_VENDEDOR: TStringField
      FieldName = 'PEV_COD_PED_VENDEDOR'
      Origin = 'PEV_COD_PED_VENDEDOR'
    end
    object fdqryImprime_Pedido_MestrePEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryImprime_Pedido_MestrePEV_DT_ENTREGA: TDateField
      FieldName = 'PEV_DT_ENTREGA'
      Origin = 'PEV_DT_ENTREGA'
    end
    object fdqryImprime_Pedido_MestrePEV_AJUSTE: TBCDField
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_COMISSAO: TBCDField
      FieldName = 'PEV_COMISSAO'
      Origin = 'PEV_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_TIPO_FRETE: TIntegerField
      FieldName = 'PEV_TIPO_FRETE'
      Origin = 'PEV_TIPO_FRETE'
    end
    object fdqryImprime_Pedido_MestrePEV_TRANSPORTADOR: TIntegerField
      FieldName = 'PEV_TRANSPORTADOR'
      Origin = 'PEV_TRANSPORTADOR'
    end
    object fdqryImprime_Pedido_MestrePEV_MENSAGEM_ALERTA: TBlobField
      FieldName = 'PEV_MENSAGEM_ALERTA'
      Origin = 'PEV_MENSAGEM_ALERTA'
    end
    object fdqryImprime_Pedido_MestrePEV_LIMITE_CREDITO: TBCDField
      FieldName = 'PEV_LIMITE_CREDITO'
      Origin = 'PEV_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_LIMITE_DISPONIVEL: TBCDField
      FieldName = 'PEV_LIMITE_DISPONIVEL'
      Origin = 'PEV_LIMITE_DISPONIVEL'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_LIMITE_UTILIZADO: TBCDField
      FieldName = 'PEV_LIMITE_UTILIZADO'
      Origin = 'PEV_LIMITE_UTILIZADO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_DT_SAIDA: TDateField
      FieldName = 'PEV_DT_SAIDA'
      Origin = 'PEV_DT_SAIDA'
    end
    object fdqryImprime_Pedido_MestrePEV_VOLUME: TIntegerField
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
    end
    object fdqryImprime_Pedido_MestrePEV_TOTAL_NOTA: TBCDField
      FieldName = 'PEV_TOTAL_NOTA'
      Origin = 'PEV_TOTAL_NOTA'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_NOTA_FISCAL: TIntegerField
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
    end
    object fdqryImprime_Pedido_MestrePEV_RECEPCAO_PEDIDO: TIntegerField
      FieldName = 'PEV_RECEPCAO_PEDIDO'
      Origin = 'PEV_RECEPCAO_PEDIDO'
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_RECEBER_AVISTA: TBCDField
      FieldName = 'PEV_VALOR_RECEBER_AVISTA'
      Origin = 'PEV_VALOR_RECEBER_AVISTA'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_RECEBER_APRAZO: TBCDField
      FieldName = 'PEV_VALOR_RECEBER_APRAZO'
      Origin = 'PEV_VALOR_RECEBER_APRAZO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_RECEBIDO_CARTAO: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_CARTAO'
      Origin = 'PEV_VALOR_RECEBIDO_CARTAO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_RECEBIDO_CHEQUE: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Origin = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_RECEBIDO_CREDITO: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_CREDITO'
      Origin = 'PEV_VALOR_RECEBIDO_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'PEV_VALOR_TOTAL_RECEBIDO'
      Origin = 'PEV_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'PEV_NATUREZA_OPERACAO'
      Origin = 'PEV_NATUREZA_OPERACAO'
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_IMPOSTO: TBCDField
      FieldName = 'PEV_VALOR_IMPOSTO'
      Origin = 'PEV_VALOR_IMPOSTO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_TABELA_PRECO: TIntegerField
      FieldName = 'PEV_TABELA_PRECO'
      Origin = 'PEV_TABELA_PRECO'
    end
    object fdqryImprime_Pedido_MestrePEV_PESO_LIQUIDO: TBCDField
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_PESO_BRUTO: TBCDField
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_METRAGEM_CUBICA: TBCDField
      FieldName = 'PEV_METRAGEM_CUBICA'
      Origin = 'PEV_METRAGEM_CUBICA'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_ACRESC_DESC_NF: TStringField
      FieldName = 'PEV_ACRESC_DESC_NF'
      Origin = 'PEV_ACRESC_DESC_NF'
      Size = 1
    end
    object fdqryImprime_Pedido_MestrePEV_TIPO_DESCONTO: TStringField
      FieldName = 'PEV_TIPO_DESCONTO'
      Origin = 'PEV_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryImprime_Pedido_MestrePEV_DESCONTO: TBCDField
      FieldName = 'PEV_DESCONTO'
      Origin = 'PEV_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_DESC_RAT: TBCDField
      FieldName = 'PEV_VALOR_DESC_RAT'
      Origin = 'PEV_VALOR_DESC_RAT'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_CONFERENTE: TIntegerField
      FieldName = 'PEV_CONFERENTE'
      Origin = 'PEV_CONFERENTE'
    end
    object fdqryImprime_Pedido_MestrePEV_EMBALADOR: TIntegerField
      FieldName = 'PEV_EMBALADOR'
      Origin = 'PEV_EMBALADOR'
    end
    object fdqryImprime_Pedido_MestrePEV_PEDIDO_TABLET: TIntegerField
      FieldName = 'PEV_PEDIDO_TABLET'
      Origin = 'PEV_PEDIDO_TABLET'
    end
    object fdqryImprime_Pedido_MestrePEV_CARGA: TIntegerField
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
    object fdqryImprime_Pedido_MestrePEV_PLACA: TStringField
      FieldName = 'PEV_PLACA'
      Origin = 'PEV_PLACA'
      Size = 8
    end
    object fdqryImprime_Pedido_MestrePEV_PLACA_UF: TStringField
      FieldName = 'PEV_PLACA_UF'
      Origin = 'PEV_PLACA_UF'
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_DESTACAR_TRANSP: TStringField
      FieldName = 'PEV_DESTACAR_TRANSP'
      Origin = 'PEV_DESTACAR_TRANSP'
      Size = 1
    end
    object fdqryImprime_Pedido_MestrePEV_CARGA_ORDEM: TIntegerField
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
    end
    object fdqryImprime_Pedido_MestrePEV_SELECIONADO: TStringField
      FieldName = 'PEV_SELECIONADO'
      Origin = 'PEV_SELECIONADO'
      Size = 1
    end
    object fdqryImprime_Pedido_MestrePEV_SEL_IMPRESSAO: TStringField
      FieldName = 'PEV_SEL_IMPRESSAO'
      Origin = 'PEV_SEL_IMPRESSAO'
      Size = 1
    end
    object fdqryImprime_Pedido_MestrePEV_CAIXA: TIntegerField
      FieldName = 'PEV_CAIXA'
      Origin = 'PEV_CAIXA'
    end
    object fdqryImprime_Pedido_MestrePEV_ORDEM_SERVICO: TIntegerField
      FieldName = 'PEV_ORDEM_SERVICO'
      Origin = 'PEV_ORDEM_SERVICO'
    end
    object fdqryImprime_Pedido_MestrePEV_USUARIO_LIBERACAO: TIntegerField
      FieldName = 'PEV_USUARIO_LIBERACAO'
      Origin = 'PEV_USUARIO_LIBERACAO'
    end
    object fdqryImprime_Pedido_MestrePEV_DT_LIBERACAO: TSQLTimeStampField
      FieldName = 'PEV_DT_LIBERACAO'
      Origin = 'PEV_DT_LIBERACAO'
    end
    object fdqryImprime_Pedido_MestrePEV_SENHA_LIBERACAO: TIntegerField
      FieldName = 'PEV_SENHA_LIBERACAO'
      Origin = 'PEV_SENHA_LIBERACAO'
    end
    object fdqryImprime_Pedido_MestrePEV_DT_CANCELAMENTO: TDateField
      FieldName = 'PEV_DT_CANCELAMENTO'
      Origin = 'PEV_DT_CANCELAMENTO'
    end
    object fdqryImprime_Pedido_MestrePEV_DESP_ACESSORIA: TBCDField
      FieldName = 'PEV_DESP_ACESSORIA'
      Origin = 'PEV_DESP_ACESSORIA'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_TIPO_ACRESCIMO: TStringField
      FieldName = 'PEV_TIPO_ACRESCIMO'
      Origin = 'PEV_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryImprime_Pedido_MestrePEV_ACRESCIMO: TBCDField
      FieldName = 'PEV_ACRESCIMO'
      Origin = 'PEV_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_CUSTO_MEDIO: TBCDField
      FieldName = 'PEV_VALOR_CUSTO_MEDIO'
      Origin = 'PEV_VALOR_CUSTO_MEDIO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_SALDO_FLEX: TBCDField
      FieldName = 'PEV_SALDO_FLEX'
      Origin = 'PEV_SALDO_FLEX'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_PRECO_VENDA_CUSTO: TStringField
      FieldName = 'PEV_PRECO_VENDA_CUSTO'
      Origin = 'PEV_PRECO_VENDA_CUSTO'
      Size = 1
    end
    object fdqryImprime_Pedido_MestrePEV_RNTRC: TStringField
      FieldName = 'PEV_RNTRC'
      Origin = 'PEV_RNTRC'
    end
    object fdqryImprime_Pedido_MestrePEV_CALCULO_DOLLAR_NET: TStringField
      FieldName = 'PEV_CALCULO_DOLLAR_NET'
      Origin = 'PEV_CALCULO_DOLLAR_NET'
      Size = 1
    end
    object fdqryImprime_Pedido_MestrePEV_OBS_NOTA: TStringField
      FieldName = 'PEV_OBS_NOTA'
      Origin = 'PEV_OBS_NOTA'
      Size = 2000
    end
    object fdqryImprime_Pedido_MestrePEV_ALTERAR_VOLUME: TStringField
      FieldName = 'PEV_ALTERAR_VOLUME'
      Origin = 'PEV_ALTERAR_VOLUME'
      Size = 1
    end
    object fdqryImprime_Pedido_MestrePEV_ENDERECO_ENTREGA: TIntegerField
      FieldName = 'PEV_ENDERECO_ENTREGA'
      Origin = 'PEV_ENDERECO_ENTREGA'
    end
    object fdqryImprime_Pedido_MestrePEV_ENDERECO_COBRANCA: TIntegerField
      FieldName = 'PEV_ENDERECO_COBRANCA'
      Origin = 'PEV_ENDERECO_COBRANCA'
    end
    object fdqryImprime_Pedido_MestrePEV_ORIGEM: TStringField
      FieldName = 'PEV_ORIGEM'
      Origin = 'PEV_ORIGEM'
    end
    object fdqryImprime_Pedido_MestrePEV_ID_ORIGEM: TIntegerField
      FieldName = 'PEV_ID_ORIGEM'
      Origin = 'PEV_ID_ORIGEM'
    end
    object fdqryImprime_Pedido_MestrePEV_DESPESAS_FRETE: TBCDField
      FieldName = 'PEV_DESPESAS_FRETE'
      Origin = 'PEV_DESPESAS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_DESP_FRETE: TBCDField
      FieldName = 'PEV_VALOR_DESP_FRETE'
      Origin = 'PEV_VALOR_DESP_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_SUPERVISOR: TIntegerField
      FieldName = 'PEV_SUPERVISOR'
      Origin = 'PEV_SUPERVISOR'
    end
    object fdqryImprime_Pedido_MestrePEV_CLASSIFICACAO: TIntegerField
      FieldName = 'PEV_CLASSIFICACAO'
      Origin = 'PEV_CLASSIFICACAO'
    end
    object fdqryImprime_Pedido_MestrePEV_TOTAL_GERAL: TBCDField
      FieldName = 'PEV_TOTAL_GERAL'
      Origin = 'PEV_TOTAL_GERAL'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_IPI: TBCDField
      FieldName = 'PEV_VALOR_IPI'
      Origin = 'PEV_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_ST: TBCDField
      FieldName = 'PEV_VALOR_ST'
      Origin = 'PEV_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_PEDIDOS_CLIENTE: TStringField
      FieldName = 'PEV_PEDIDOS_CLIENTE'
      Origin = 'PEV_PEDIDOS_CLIENTE'
      Size = 200
    end
    object fdqryImprime_Pedido_MestrePEV_PEDIDOS_VENDEDOR: TStringField
      FieldName = 'PEV_PEDIDOS_VENDEDOR'
      Origin = 'PEV_PEDIDOS_VENDEDOR'
      Size = 200
    end
    object fdqryImprime_Pedido_MestrePEV_PEDIDO_UNIFICADO: TIntegerField
      FieldName = 'PEV_PEDIDO_UNIFICADO'
      Origin = 'PEV_PEDIDO_UNIFICADO'
    end
    object fdqryImprime_Pedido_MestrePEV_NUMERACAO: TStringField
      FieldName = 'PEV_NUMERACAO'
      Origin = 'PEV_NUMERACAO'
      Size = 60
    end
    object fdqryImprime_Pedido_MestrePEV_MARCA: TStringField
      FieldName = 'PEV_MARCA'
      Origin = 'PEV_MARCA'
      Size = 60
    end
    object fdqryImprime_Pedido_MestrePEV_ESPECIE: TStringField
      FieldName = 'PEV_ESPECIE'
      Origin = 'PEV_ESPECIE'
      Size = 60
    end
    object fdqryImprime_Pedido_MestrePEV_REDESPACHO: TIntegerField
      FieldName = 'PEV_REDESPACHO'
      Origin = 'PEV_REDESPACHO'
    end
    object fdqryImprime_Pedido_MestrePEV_TIPO_FRETE_RED: TIntegerField
      FieldName = 'PEV_TIPO_FRETE_RED'
      Origin = 'PEV_TIPO_FRETE_RED'
    end
    object fdqryImprime_Pedido_MestrePEV_DIAS_DESCARGA: TIntegerField
      FieldName = 'PEV_DIAS_DESCARGA'
      Origin = 'PEV_DIAS_DESCARGA'
    end
    object fdqryImprime_Pedido_MestrePEV_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEV_COMISSAO_SUPERVISOR'
      Origin = 'PEV_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      Origin = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_IMPORTADO: TStringField
      FieldName = 'PEV_IMPORTADO'
      Origin = 'PEV_IMPORTADO'
      Size = 1
    end
    object fdqryImprime_Pedido_MestrePEV_SEPARADOR: TIntegerField
      FieldName = 'PEV_SEPARADOR'
      Origin = 'PEV_SEPARADOR'
    end
    object fdqryImprime_Pedido_MestrePEV_RELATO_CLIENTE: TStringField
      FieldName = 'PEV_RELATO_CLIENTE'
      Origin = 'PEV_RELATO_CLIENTE'
      Size = 500
    end
    object fdqryImprime_Pedido_MestrePEV_RELATO_TECNICO: TStringField
      FieldName = 'PEV_RELATO_TECNICO'
      Origin = 'PEV_RELATO_TECNICO'
      Size = 500
    end
    object fdqryImprime_Pedido_MestrePEV_RSOCIAL_NOME: TStringField
      FieldName = 'PEV_RSOCIAL_NOME'
      Origin = 'PEV_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryImprime_Pedido_MestrePEV_FANTASIA_APELIDO: TStringField
      FieldName = 'PEV_FANTASIA_APELIDO'
      Origin = 'PEV_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryImprime_Pedido_MestrePEV_ENDERECO: TStringField
      FieldName = 'PEV_ENDERECO'
      Origin = 'PEV_ENDERECO'
      Size = 100
    end
    object fdqryImprime_Pedido_MestrePEV_NUMERO: TStringField
      FieldName = 'PEV_NUMERO'
      Origin = 'PEV_NUMERO'
      Size = 10
    end
    object fdqryImprime_Pedido_MestrePEV_BAIRRO: TStringField
      FieldName = 'PEV_BAIRRO'
      Origin = 'PEV_BAIRRO'
      Size = 50
    end
    object fdqryImprime_Pedido_MestrePEV_CIDADE: TStringField
      FieldName = 'PEV_CIDADE'
      Origin = 'PEV_CIDADE'
      Size = 30
    end
    object fdqryImprime_Pedido_MestrePEV_CNPJ_CPF: TStringField
      FieldName = 'PEV_CNPJ_CPF'
      Origin = 'PEV_CNPJ_CPF'
      Size = 14
    end
    object fdqryImprime_Pedido_MestrePEV_IE_RG: TStringField
      FieldName = 'PEV_IE_RG'
      Origin = 'PEV_IE_RG'
      Size = 18
    end
    object fdqryImprime_Pedido_MestrePEV_TELEFONE: TStringField
      FieldName = 'PEV_TELEFONE'
      Origin = 'PEV_TELEFONE'
    end
    object fdqryImprime_Pedido_MestrePEV_UF: TStringField
      FieldName = 'PEV_UF'
      Origin = 'PEV_UF'
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_CEP: TStringField
      FieldName = 'PEV_CEP'
      Origin = 'PEV_CEP'
      Size = 10
    end
    object fdqryImprime_Pedido_MestrePEV_DESCONTO_FORMA_PAG: TBCDField
      FieldName = 'PEV_DESCONTO_FORMA_PAG'
      Origin = 'PEV_DESCONTO_FORMA_PAG'
      Precision = 18
    end
    object fdqryImprime_Pedido_MestrePEV_ACRESCIMO_FORMA_PAG: TBCDField
      FieldName = 'PEV_ACRESCIMO_FORMA_PAG'
      Origin = 'PEV_ACRESCIMO_FORMA_PAG'
      Precision = 18
    end
    object fdqryImprime_Pedido_MestrePEV_INTERMEDIADOR: TIntegerField
      FieldName = 'PEV_INTERMEDIADOR'
      Origin = 'PEV_INTERMEDIADOR'
    end
    object fdqryImprime_Pedido_MestrePEV_SETOR_MOV: TIntegerField
      FieldName = 'PEV_SETOR_MOV'
      Origin = 'PEV_SETOR_MOV'
    end
    object fdqryImprime_Pedido_MestrePEV_DT_EMBALAGEM: TDateField
      FieldName = 'PEV_DT_EMBALAGEM'
      Origin = 'PEV_DT_EMBALAGEM'
    end
    object fdqryImprime_Pedido_MestrePEV_GERADO_NF: TStringField
      FieldName = 'PEV_GERADO_NF'
      Origin = 'PEV_GERADO_NF'
      Size = 1
    end
    object fdqryImprime_Pedido_MestrePEV_COD_TECNICO: TIntegerField
      FieldName = 'PEV_COD_TECNICO'
      Origin = 'PEV_COD_TECNICO'
    end
    object fdqryImprime_Pedido_MestrePEV_COMISSAO_TECNICO: TBCDField
      FieldName = 'PEV_COMISSAO_TECNICO'
      Origin = 'PEV_COMISSAO_TECNICO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_IRRF: TBCDField
      FieldName = 'PEV_VALOR_IRRF'
      Origin = 'PEV_VALOR_IRRF'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_CONSIGNADO: TStringField
      FieldName = 'PEV_CONSIGNADO'
      Origin = 'PEV_CONSIGNADO'
      Size = 1
    end
    object fdqryImprime_Pedido_MestrePEV_SEPARADOR_DEPOSITO: TIntegerField
      FieldName = 'PEV_SEPARADOR_DEPOSITO'
      Origin = 'PEV_SEPARADOR_DEPOSITO'
    end
    object fdqryImprime_Pedido_MestrePEV_REPRESENTADA: TIntegerField
      FieldName = 'PEV_REPRESENTADA'
      Origin = 'PEV_REPRESENTADA'
    end
    object fdqryImprime_Pedido_MestrePEV_COD_PED_REPRES: TStringField
      FieldName = 'PEV_COD_PED_REPRES'
      Origin = 'PEV_COD_PED_REPRES'
      Size = 200
    end
    object fdqryImprime_Pedido_MestrePEV_TIPO_COMISSAO: TStringField
      FieldName = 'PEV_TIPO_COMISSAO'
      Origin = 'PEV_TIPO_COMISSAO'
      Size = 1
    end
    object fdqryImprime_Pedido_MestreTRANSP_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_EMPRESA'
      Origin = 'TRANSP_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreTRANSP_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_ID'
      Origin = 'TRANSP_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreTRANSP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_RSOCIAL_NOME'
      Origin = 'TRANSP_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object fdqryImprime_Pedido_MestreTRANSP_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_FANTASIA'
      Origin = 'TRANSP_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object fdqryImprime_Pedido_MestreTRANSP_CPF_CNPJ: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_CPF_CNPJ'
      Origin = 'TRANSP_CPF_CNPJ'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryImprime_Pedido_MestreTRANSP_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_IE_RG'
      Origin = 'TRANSP_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryImprime_Pedido_MestreTRANSP_DT_CADASTRO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_DT_CADASTRO'
      Origin = 'TRANSP_DT_CADASTRO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreTRANSP_EMAIL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_EMAIL'
      Origin = 'TRANSP_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_MestreTRANSP_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_ENDERECO'
      Origin = 'TRANSP_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryImprime_Pedido_MestreTRANSP_FAX: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_FAX'
      Origin = 'TRANSP_FAX'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreTRANSP_CIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_CIDADE'
      Origin = 'TRANSP_CIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreTRANSP_OBS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_OBS'
      Origin = 'TRANSP_OBS'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryImprime_Pedido_MestreTRANSP_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_TIPO_PESSOA'
      Origin = 'TRANSP_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreTRANSP_PLACA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_PLACA'
      Origin = 'TRANSP_PLACA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryImprime_Pedido_MestreTRANSP_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_STATUS'
      Origin = 'TRANSP_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreTRANSP_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_CEP'
      Origin = 'TRANSP_CEP'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryImprime_Pedido_MestreTRANSP_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_NUMERO'
      Origin = 'TRANSP_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreTRANSP_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_COMPLEMENTO'
      Origin = 'TRANSP_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 40
    end
    object fdqryImprime_Pedido_MestreTRANSP_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_BAIRRO'
      Origin = 'TRANSP_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 40
    end
    object fdqryImprime_Pedido_MestreTRANSP_CONTATO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_CONTATO'
      Origin = 'TRANSP_CONTATO'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqryImprime_Pedido_MestreTRANSP_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_TELEFONE'
      Origin = 'TRANSP_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreTRANSP_CELULAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_CELULAR'
      Origin = 'TRANSP_CELULAR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreTRANSP_PLACA_UF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_PLACA_UF'
      Origin = 'TRANSP_PLACA_UF'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryImprime_Pedido_MestreRECP_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'RECP_ID'
      Origin = 'RECP_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_EMPRESA'
      Origin = 'CLI_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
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
    object fdqryImprime_Pedido_MestreCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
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
    object fdqryImprime_Pedido_MestreCLI_CIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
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
    object fdqryImprime_Pedido_MestreCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_FAX: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FAX'
      Origin = 'CLI_FAX'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_CELULAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_EMAIL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_MestreCLI_CONTATO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CONTATO'
      Origin = 'CLI_CONTATO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_MestreCLI_OBSERVACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_OBSERVACAO'
      Origin = 'CLI_OBSERVACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2000
    end
    object fdqryImprime_Pedido_MestreCLI_DT_CADASTRO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_DT_CADASTRO'
      Origin = 'CLI_DT_CADASTRO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_DT_NASCIMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_DT_NASCIMENTO'
      Origin = 'CLI_DT_NASCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_LIMITE_CREDITO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_LIMITE_CREDITO'
      Origin = 'CLI_LIMITE_CREDITO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreCLI_NACIONALIDADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NACIONALIDADE'
      Origin = 'CLI_NACIONALIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_MestreCLI_ESTADO_CIVIL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ESTADO_CIVIL'
      Origin = 'CLI_ESTADO_CIVIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_MestreCLI_PROFISSAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_PROFISSAO'
      Origin = 'CLI_PROFISSAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryImprime_Pedido_MestreCLI_EDITADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_EDITADO'
      Origin = 'CLI_EDITADO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_PRAZO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_PRAZO'
      Origin = 'CLI_PRAZO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_SALDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_SALDO'
      Origin = 'CLI_SALDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreCLI_COMPRADOR_AUTORIZADO_1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_1'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_1'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryImprime_Pedido_MestreCLI_COMPRADOR_AUTORIZADO_2: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_2'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_2'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryImprime_Pedido_MestreCLI_TEL_COMP_AUTORIZADO_1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TEL_COMP_AUTORIZADO_1'
      Origin = 'CLI_TEL_COMP_AUTORIZADO_1'
      ProviderFlags = []
      ReadOnly = True
      Size = 12
    end
    object fdqryImprime_Pedido_MestreCLI_TEL_COMP_AUTORIZADO_2: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TEL_COMP_AUTORIZADO_2'
      Origin = 'CLI_TEL_COMP_AUTORIZADO_2'
      ProviderFlags = []
      ReadOnly = True
      Size = 12
    end
    object fdqryImprime_Pedido_MestreCLI_ESP_PERCENTUAL_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ESP_PERCENTUAL_DESCONTO'
      Origin = 'CLI_ESP_PERCENTUAL_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreCLI_ESPECIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ESPECIAL'
      Origin = 'CLI_ESPECIAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_FORMA_PGTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FORMA_PGTO'
      Origin = 'CLI_FORMA_PGTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_AJUSTE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_AJUSTE'
      Origin = 'CLI_AJUSTE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreCLI_VENDEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_VENDEDOR'
      Origin = 'CLI_VENDEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_BLOQUEADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BLOQUEADO'
      Origin = 'CLI_BLOQUEADO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_AJUSTAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_AJUSTAR'
      Origin = 'CLI_AJUSTAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_REGIME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_REGIME'
      Origin = 'CLI_REGIME'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_FORMA_PAGTO_TABLET: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FORMA_PAGTO_TABLET'
      Origin = 'CLI_FORMA_PAGTO_TABLET'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_ALTERAR_FORMA_PAGTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ALTERAR_FORMA_PAGTO'
      Origin = 'CLI_ALTERAR_FORMA_PAGTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_TABELA_PRECO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TABELA_PRECO'
      Origin = 'CLI_TABELA_PRECO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_GRUPO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_GRUPO'
      Origin = 'CLI_GRUPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_NR_PARCELAS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NR_PARCELAS'
      Origin = 'CLI_NR_PARCELAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_INTERVALO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_INTERVALO'
      Origin = 'CLI_INTERVALO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_REGIAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_REGIAO'
      Origin = 'CLI_REGIAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_TIPO_TRIBUTACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TIPO_TRIBUTACAO'
      Origin = 'CLI_TIPO_TRIBUTACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_GERAR_BOLETOS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_GERAR_BOLETOS'
      Origin = 'CLI_GERAR_BOLETOS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_VCTO_BOLETO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_VCTO_BOLETO'
      Origin = 'CLI_VCTO_BOLETO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_PORCENTAGEM_MENSALIDADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_PORCENTAGEM_MENSALIDADE'
      Origin = 'CLI_PORCENTAGEM_MENSALIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreCLI_VALOR_MENSALIDADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_VALOR_MENSALIDADE'
      Origin = 'CLI_VALOR_MENSALIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreCLI_DT_INICIO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_DT_INICIO'
      Origin = 'CLI_DT_INICIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_PERMITE_DESCONTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_PERMITE_DESCONTO'
      Origin = 'CLI_PERMITE_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_COMISSAO_PREPOSTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMISSAO_PREPOSTO'
      Origin = 'CLI_COMISSAO_PREPOSTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreCLI_SELECIONADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_SELECIONADO'
      Origin = 'CLI_SELECIONADO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_PLANO_CONTAS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_PLANO_CONTAS'
      Origin = 'CLI_PLANO_CONTAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_PRECO_VENDA_CUSTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_PRECO_VENDA_CUSTO'
      Origin = 'CLI_PRECO_VENDA_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_MENSAGEM_ALERTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_MENSAGEM_ALERTA'
      Origin = 'CLI_MENSAGEM_ALERTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2000
    end
    object fdqryImprime_Pedido_MestreCLI_NOME_MAE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NOME_MAE'
      Origin = 'CLI_NOME_MAE'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryImprime_Pedido_MestreCLI_GERAR_13: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_GERAR_13'
      Origin = 'CLI_GERAR_13'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_ENDERECO_ENTREGA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO_ENTREGA'
      Origin = 'CLI_ENDERECO_ENTREGA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_ENDERECO_COBRANCA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO_COBRANCA'
      Origin = 'CLI_ENDERECO_COBRANCA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_DIAS_CARENCIA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_DIAS_CARENCIA'
      Origin = 'CLI_DIAS_CARENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_SUPERVISOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_SUPERVISOR'
      Origin = 'CLI_SUPERVISOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_REDESPACHO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_REDESPACHO'
      Origin = 'CLI_REDESPACHO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_TIPO_FRETE_RED: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TIPO_FRETE_RED'
      Origin = 'CLI_TIPO_FRETE_RED'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_CONTRATO_RESPONSAVEL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CONTRATO_RESPONSAVEL'
      Origin = 'CLI_CONTRATO_RESPONSAVEL'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryImprime_Pedido_MestreCLI_CONTRATO_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CONTRATO_CPF'
      Origin = 'CLI_CONTRATO_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqryImprime_Pedido_MestreCLI_CONTRATO_CI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CONTRATO_CI'
      Origin = 'CLI_CONTRATO_CI'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryImprime_Pedido_MestreCLI_CONTRATO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CONTRATO'
      Origin = 'CLI_CONTRATO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_DT_CONTRATO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_DT_CONTRATO'
      Origin = 'CLI_DT_CONTRATO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_CONVENIO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CONVENIO'
      Origin = 'CLI_CONVENIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_REDE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_REDE'
      Origin = 'CLI_REDE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_TRABALHO_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_ENDERECO'
      Origin = 'CLI_TRABALHO_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreCLI_TRABALHO_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_NUMERO'
      Origin = 'CLI_TRABALHO_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreCLI_TRABALHO_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_COMPLEMENTO'
      Origin = 'CLI_TRABALHO_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryImprime_Pedido_MestreCLI_TRABALHO_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_BAIRRO'
      Origin = 'CLI_TRABALHO_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_MestreCLI_TRABALHO_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_CEP'
      Origin = 'CLI_TRABALHO_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreCLI_TRABALHO_RAZAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_RAZAO'
      Origin = 'CLI_TRABALHO_RAZAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreCLI_TRABALHO_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_TELEFONE'
      Origin = 'CLI_TRABALHO_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreCLI_TRABALHO_CIDADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_CIDADE'
      Origin = 'CLI_TRABALHO_CIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_MestreCLI_TRABALHO_UF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_UF'
      Origin = 'CLI_TRABALHO_UF'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryImprime_Pedido_MestreCLI_GERAR_FINANCEIRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_GERAR_FINANCEIRO'
      Origin = 'CLI_GERAR_FINANCEIRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_REVENDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_REVENDA'
      Origin = 'CLI_REVENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreCLI_PREPOSTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_PREPOSTO'
      Origin = 'CLI_PREPOSTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreFPG_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_EMPRESA'
      Origin = 'FPG_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreFPG_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_ID'
      Origin = 'FPG_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreFPG_DESCRICAO_RESUMIDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_DESCRICAO_RESUMIDA'
      Origin = 'FPG_DESCRICAO_RESUMIDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreFPG_NR_PARCELAS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreFPG_ACRES_DESC: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_ACRES_DESC'
      Origin = 'FPG_ACRES_DESC'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreFPG_VALOR_ACRES_DESC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_VALOR_ACRES_DESC'
      Origin = 'FPG_VALOR_ACRES_DESC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreFPG_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_STATUS'
      Origin = 'FPG_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreFPG_ENTRADA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_ENTRADA'
      Origin = 'FPG_ENTRADA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreFPG_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_ESPECIE_MOEDA'
      Origin = 'FPG_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryImprime_Pedido_MestreFPG_TAXA_CARTAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_TAXA_CARTAO'
      Origin = 'FPG_TAXA_CARTAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreFPG_AJUSTAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_AJUSTAR'
      Origin = 'FPG_AJUSTAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreFPG_APLICAR_ACRES_DESC: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_APLICAR_ACRES_DESC'
      Origin = 'FPG_APLICAR_ACRES_DESC'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreFPG_EXPORTAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_EXPORTAR'
      Origin = 'FPG_EXPORTAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreFPG_VALOR_MINIMO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_VALOR_MINIMO'
      Origin = 'FPG_VALOR_MINIMO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreFPG_NOTA_FISCAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_NOTA_FISCAL'
      Origin = 'FPG_NOTA_FISCAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreFPG_AJUSTE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_AJUSTE'
      Origin = 'FPG_AJUSTE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreFPG_APLICAR_DESPESA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_APLICAR_DESPESA'
      Origin = 'FPG_APLICAR_DESPESA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreFPG_VALOR_DESPESA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_VALOR_DESPESA'
      Origin = 'FPG_VALOR_DESPESA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreFPG_VALOR_PEDIDO_DESPESA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_VALOR_PEDIDO_DESPESA'
      Origin = 'FPG_VALOR_PEDIDO_DESPESA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreFPG_FORMA_PAGTO_NFE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_FORMA_PAGTO_NFE'
      Origin = 'FPG_FORMA_PAGTO_NFE'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryImprime_Pedido_MestreFPG_USAR_NFCE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_USAR_NFCE'
      Origin = 'FPG_USAR_NFCE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreFPG_USAR_NFE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_USAR_NFE'
      Origin = 'FPG_USAR_NFE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreFPG_PERMITIR_TROCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_PERMITIR_TROCO'
      Origin = 'FPG_PERMITIR_TROCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreFPG_ORDEM: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_ORDEM'
      Origin = 'FPG_ORDEM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreFPG_IMPRIME_NO_PEDIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_IMPRIME_NO_PEDIDO'
      Origin = 'FPG_IMPRIME_NO_PEDIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreFPG_PLANO_CONTAS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_PLANO_CONTAS'
      Origin = 'FPG_PLANO_CONTAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreFPG_EMITIR_FINALIZAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_EMITIR_FINALIZAR'
      Origin = 'FPG_EMITIR_FINALIZAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreFPG_BANCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_BANCO'
      Origin = 'FPG_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreFPG_BANCO_AGENCIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_BANCO_AGENCIA'
      Origin = 'FPG_BANCO_AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object fdqryImprime_Pedido_MestreFPG_NUMERO_CONTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_NUMERO_CONTA'
      Origin = 'FPG_NUMERO_CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object fdqryImprime_Pedido_MestreFPG_USAR_AUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_USAR_AUTO'
      Origin = 'FPG_USAR_AUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryImprime_Pedido_MestreEND_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'END_ID'
      Origin = 'END_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreEND_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'END_EMPRESA'
      Origin = 'END_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreEND_CNPJ: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_CNPJ'
      Origin = 'END_CNPJ'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryImprime_Pedido_MestreEND_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_ENDERECO'
      Origin = 'END_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreEND_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_NUMERO'
      Origin = 'END_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreEND_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_COMPLEMENTO'
      Origin = 'END_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreEND_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_BAIRRO'
      Origin = 'END_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_MestreEND_CIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'END_CIDADE'
      Origin = 'END_CIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreEND_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_CEP'
      Origin = 'END_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreEND_NOME_CID_COBRANCA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_NOME_CID_COBRANCA'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryImprime_Pedido_MestreEND_EST_SIGLA_COBRANCA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_EST_SIGLA_COBRANCA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryImprime_Pedido_MestreEND_ID_1: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'END_ID_1'
      Origin = 'END_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreEND_EMPRESA_1: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'END_EMPRESA_1'
      Origin = 'END_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreEND_CNPJ_1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_CNPJ_1'
      Origin = 'END_CNPJ'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryImprime_Pedido_MestreEND_ENDERECO_1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_ENDERECO_1'
      Origin = 'END_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreEND_NUMERO_1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_NUMERO_1'
      Origin = 'END_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreEND_COMPLEMENTO_1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_COMPLEMENTO_1'
      Origin = 'END_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreEND_BAIRRO_1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_BAIRRO_1'
      Origin = 'END_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_MestreEND_CIDADE_1: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'END_CIDADE_1'
      Origin = 'END_CIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreEND_CEP_1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_CEP_1'
      Origin = 'END_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreEND_NOME_CID_ENTREGA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_NOME_CID_ENTREGA'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryImprime_Pedido_MestreEND_EST_SIGLA_ENTREGA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'END_EST_SIGLA_ENTREGA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryImprime_Pedido_MestreCOL_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COL_APELIDO'
      Origin = 'COL_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VALOR_ABERTO'
      Origin = 'PEV_VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestrePEV_VALOR_CREDITO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VALOR_CREDITO'
      Origin = 'PEV_VALOR_CREDITO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreTBP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TBP_DESCRICAO'
      Origin = 'TBP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreREP_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REP_EMPRESA'
      Origin = 'REP_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreREP_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REP_ID'
      Origin = 'REP_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreREP_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_TIPO_PESSOA'
      Origin = 'REP_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreREP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_RSOCIAL_NOME'
      Origin = 'REP_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreREP_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_FANTASIA_APELIDO'
      Origin = 'REP_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreREP_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_CNPJ_CPF'
      Origin = 'REP_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryImprime_Pedido_MestreREP_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_IE_RG'
      Origin = 'REP_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryImprime_Pedido_MestreREP_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_ENDERECO'
      Origin = 'REP_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_MestreREP_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_COMPLEMENTO'
      Origin = 'REP_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreREP_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_NUMERO'
      Origin = 'REP_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreREP_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_BAIRRO'
      Origin = 'REP_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_MestreREP_CIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REP_CIDADE'
      Origin = 'REP_CIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreREP_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_CEP'
      Origin = 'REP_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreREP_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_TELEFONE'
      Origin = 'REP_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreREP_FAX: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_FAX'
      Origin = 'REP_FAX'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreREP_CELULAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_CELULAR'
      Origin = 'REP_CELULAR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreREP_EMAIL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_EMAIL'
      Origin = 'REP_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_MestreREP_CONTATO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_CONTATO'
      Origin = 'REP_CONTATO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_MestreREP_OBSERVACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_OBSERVACAO'
      Origin = 'REP_OBSERVACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2000
    end
    object fdqryImprime_Pedido_MestreREP_DT_CADASTRO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'REP_DT_CADASTRO'
      Origin = 'REP_DT_CADASTRO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreREP_DT_INSTITUICAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'REP_DT_INSTITUICAO'
      Origin = 'REP_DT_INSTITUICAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreREP_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_STATUS'
      Origin = 'REP_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreREP_COMISSAO_FATURAMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REP_COMISSAO_FATURAMENTO'
      Origin = 'REP_COMISSAO_FATURAMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreREP_COMISSAO_RECEBIMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REP_COMISSAO_RECEBIMENTO'
      Origin = 'REP_COMISSAO_RECEBIMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_MestreREP_COMISSAO_IPI: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_COMISSAO_IPI'
      Origin = 'REP_COMISSAO_IPI'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_MestreREP_PRAZO_ENTREGA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REP_PRAZO_ENTREGA'
      Origin = 'REP_PRAZO_ENTREGA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreREP_BANCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_BANCO'
      Origin = 'REP_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreREP_AGENCIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_AGENCIA'
      Origin = 'REP_AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_MestreREP_NUMERO_CONTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_NUMERO_CONTA'
      Origin = 'REP_NUMERO_CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object fdqryImprime_Pedido_MestreREP_TITULAR_CONTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_TITULAR_CONTA'
      Origin = 'REP_TITULAR_CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryImprime_Pedido_MestreREP_INSC_MUNICIPAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_INSC_MUNICIPAL'
      Origin = 'REP_INSC_MUNICIPAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryImprime_Pedido_MestreREP_TELEFONE2: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_TELEFONE2'
      Origin = 'REP_TELEFONE2'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_MestreREP_COMERCIALIZACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REP_COMERCIALIZACAO'
      Origin = 'REP_COMERCIALIZACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2000
    end
    object fdqryImprime_Pedido_MestreREP_PLANO_CONTAS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REP_PLANO_CONTAS'
      Origin = 'REP_PLANO_CONTAS'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryImprime_Pedido_Detalhe: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMPedidoVenda.fdtrnsPedidoVenda
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item.*,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_unidade_medida.un_descricao,'
      '    tb_produto.*,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras'
      
        '        where (tb_prod_codigo_barras.prdc_empresa = :pevi_empres' +
        'a)'
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_produto.' +
        'prd_id)'
      '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')'
      '     ) as prd_cod_barras'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id) and (tb_produto.prd_empresa = tb_prod_marca.p' +
        'mar_empresa)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id) and (tb_produto.prd_empresa = tb_prod_grupo.p' +
        'gru_empresa)'
      
        '   left outer join tb_unidade_medida on (tb_pedido_venda_item.pe' +
        'vi_un_venda = tb_unidade_medida.un_sigla)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      '      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido)'
      '   )')
    Left = 88
    Top = 102
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEVI_PEDIDO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryImprime_Pedido_DetalhePEVI_EMPRESA: TIntegerField
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_DetalhePEVI_PEDIDO_VENDA: TIntegerField
      FieldName = 'PEVI_PEDIDO_VENDA'
      Origin = 'PEVI_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_DetalhePEVI_SEQUENCIA: TIntegerField
      FieldName = 'PEVI_SEQUENCIA'
      Origin = 'PEVI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryImprime_Pedido_DetalhePEVI_PRODUTO: TIntegerField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryImprime_Pedido_DetalhePEVI_QUANTIDADE: TFMTBCDField
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryImprime_Pedido_DetalhePEVI_UN_VENDA: TStringField
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 4
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_UNITARIO: TBCDField
      FieldName = 'PEVI_VALOR_UNITARIO'
      Origin = 'PEVI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_DESCONTO: TBCDField
      FieldName = 'PEVI_VALOR_DESCONTO'
      Origin = 'PEVI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_TOTAL: TBCDField
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEVI_VALOR_ACRESCIMO'
      Origin = 'PEVI_VALOR_ACRESCIMO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_FRETE: TBCDField
      FieldName = 'PEVI_VALOR_FRETE'
      Origin = 'PEVI_VALOR_FRETE'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'PEVI_QTDE_ESTOQUE'
      Origin = 'PEVI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryImprime_Pedido_DetalhePEVI_GRADE: TIntegerField
      FieldName = 'PEVI_GRADE'
      Origin = 'PEVI_GRADE'
    end
    object fdqryImprime_Pedido_DetalhePEVI_SUB_TOTAL: TBCDField
      FieldName = 'PEVI_SUB_TOTAL'
      Origin = 'PEVI_SUB_TOTAL'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_COMISSAO: TBCDField
      FieldName = 'PEVI_VALOR_COMISSAO'
      Origin = 'PEVI_VALOR_COMISSAO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqryImprime_Pedido_DetalhePEVI_DESCONTO: TBCDField
      FieldName = 'PEVI_DESCONTO'
      Origin = 'PEVI_DESCONTO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_ACRESCIMO: TBCDField
      FieldName = 'PEVI_ACRESCIMO'
      Origin = 'PEVI_ACRESCIMO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_COMISSAO: TBCDField
      FieldName = 'PEVI_COMISSAO'
      Origin = 'PEVI_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePEVI_FRETE: TBCDField
      FieldName = 'PEVI_FRETE'
      Origin = 'PEVI_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePEVI_FATOR_CONVERSAO: TStringField
      FieldName = 'PEVI_FATOR_CONVERSAO'
      Origin = 'PEVI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePEVI_QTDE_CONVERSAO: TBCDField
      FieldName = 'PEVI_QTDE_CONVERSAO'
      Origin = 'PEVI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_TIPO_PRODUTO: TStringField
      FieldName = 'PEVI_TIPO_PRODUTO'
      Origin = 'PEVI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_UNITARIO_NF: TBCDField
      FieldName = 'PEVI_VALOR_UNITARIO_NF'
      Origin = 'PEVI_VALOR_UNITARIO_NF'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_TOTAL_NF: TBCDField
      FieldName = 'PEVI_VALOR_TOTAL_NF'
      Origin = 'PEVI_VALOR_TOTAL_NF'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_SELECIONADO: TStringField
      FieldName = 'PEVI_SELECIONADO'
      Origin = 'PEVI_SELECIONADO'
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePEVI_DESC_RATEADO: TBCDField
      FieldName = 'PEVI_DESC_RATEADO'
      Origin = 'PEVI_DESC_RATEADO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_ACRESC_RATEADO: TBCDField
      FieldName = 'PEVI_ACRESC_RATEADO'
      Origin = 'PEVI_ACRESC_RATEADO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_TIPO_DESCONTO: TStringField
      FieldName = 'PEVI_TIPO_DESCONTO'
      Origin = 'PEVI_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePEVI_TIPO_ACRESCIMO: TStringField
      FieldName = 'PEVI_TIPO_ACRESCIMO'
      Origin = 'PEVI_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePEVI_METRAGEM: TBCDField
      FieldName = 'PEVI_METRAGEM'
      Origin = 'PEVI_METRAGEM'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_PESO_BRUTO: TBCDField
      FieldName = 'PEVI_PESO_BRUTO'
      Origin = 'PEVI_PESO_BRUTO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_PESO_LIQUIDO: TBCDField
      FieldName = 'PEVI_PESO_LIQUIDO'
      Origin = 'PEVI_PESO_LIQUIDO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_TABELA_PRECO: TIntegerField
      FieldName = 'PEVI_TABELA_PRECO'
      Origin = 'PEVI_TABELA_PRECO'
    end
    object fdqryImprime_Pedido_DetalhePEVI_TIPO_TABELA_PRECO: TStringField
      FieldName = 'PEVI_TIPO_TABELA_PRECO'
      Origin = 'PEVI_TIPO_TABELA_PRECO'
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePEVI_TABELA_PRECO_DESC_ACRE: TBCDField
      FieldName = 'PEVI_TABELA_PRECO_DESC_ACRE'
      Origin = 'PEVI_TABELA_PRECO_DESC_ACRE'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePEVI_QUANTIDADE_ENTREGUE: TFMTBCDField
      FieldName = 'PEVI_QUANTIDADE_ENTREGUE'
      Origin = 'PEVI_QUANTIDADE_ENTREGUE'
      Precision = 18
      Size = 6
    end
    object fdqryImprime_Pedido_DetalhePEVI_APLICA_DESCONTO: TStringField
      FieldName = 'PEVI_APLICA_DESCONTO'
      Origin = 'PEVI_APLICA_DESCONTO'
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePEVI_OBSERVACAO: TStringField
      FieldName = 'PEVI_OBSERVACAO'
      Origin = 'PEVI_OBSERVACAO'
      Size = 2000
    end
    object fdqryImprime_Pedido_DetalhePEVI_DESP_ACESSORIA: TBCDField
      FieldName = 'PEVI_DESP_ACESSORIA'
      Origin = 'PEVI_DESP_ACESSORIA'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_UNITARIO_FLEX: TBCDField
      FieldName = 'PEVI_UNITARIO_FLEX'
      Origin = 'PEVI_UNITARIO_FLEX'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_TOTAL_FLEX: TBCDField
      FieldName = 'PEVI_TOTAL_FLEX'
      Origin = 'PEVI_TOTAL_FLEX'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_SALDO_FLEX: TBCDField
      FieldName = 'PEVI_SALDO_FLEX'
      Origin = 'PEVI_SALDO_FLEX'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_DOLLAR_UN: TBCDField
      FieldName = 'PEVI_VALOR_DOLLAR_UN'
      Origin = 'PEVI_VALOR_DOLLAR_UN'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_DOLLAR: TBCDField
      FieldName = 'PEVI_VALOR_DOLLAR'
      Origin = 'PEVI_VALOR_DOLLAR'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_DOLLAR_ATUAL: TBCDField
      FieldName = 'PEVI_DOLLAR_ATUAL'
      Origin = 'PEVI_DOLLAR_ATUAL'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_TX_IMP: TBCDField
      FieldName = 'PEVI_TX_IMP'
      Origin = 'PEVI_TX_IMP'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_QUANTIDADE_ETIQUETA: TIntegerField
      FieldName = 'PEVI_QUANTIDADE_ETIQUETA'
      Origin = 'PEVI_QUANTIDADE_ETIQUETA'
    end
    object fdqryImprime_Pedido_DetalhePEVI_QUANTIDADE_ETIQUETA_CX: TIntegerField
      FieldName = 'PEVI_QUANTIDADE_ETIQUETA_CX'
      Origin = 'PEVI_QUANTIDADE_ETIQUETA_CX'
    end
    object fdqryImprime_Pedido_DetalhePEVI_FATOR_VOLUME: TStringField
      FieldName = 'PEVI_FATOR_VOLUME'
      Origin = 'PEVI_FATOR_VOLUME'
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePEVI_VOLUME: TIntegerField
      FieldName = 'PEVI_VOLUME'
      Origin = 'PEVI_VOLUME'
    end
    object fdqryImprime_Pedido_DetalhePEVI_VOLUME_ITEM: TIntegerField
      FieldName = 'PEVI_VOLUME_ITEM'
      Origin = 'PEVI_VOLUME_ITEM'
    end
    object fdqryImprime_Pedido_DetalhePEVI_LIMITE_DESCONTO: TBCDField
      FieldName = 'PEVI_LIMITE_DESCONTO'
      Origin = 'PEVI_LIMITE_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePEVI_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEVI_COMISSAO_SUPERVISOR'
      Origin = 'PEVI_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEVI_VALOR_COMISSAO_SUPERVISOR'
      Origin = 'PEVI_VALOR_COMISSAO_SUPERVISOR'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_STATUS: TStringField
      FieldName = 'PEVI_STATUS'
      Origin = 'PEVI_STATUS'
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePEVI_COD_DIGITADO: TStringField
      FieldName = 'PEVI_COD_DIGITADO'
      Origin = 'PEVI_COD_DIGITADO'
    end
    object fdqryImprime_Pedido_DetalhePEVI_CUSTO: TBCDField
      FieldName = 'PEVI_CUSTO'
      Origin = 'PEVI_CUSTO'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_DESCONTO_FORMA_PAG: TBCDField
      FieldName = 'PEVI_DESCONTO_FORMA_PAG'
      Origin = 'PEVI_DESCONTO_FORMA_PAG'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_ACRESCIMO_FORMA_PAG: TBCDField
      FieldName = 'PEVI_ACRESCIMO_FORMA_PAG'
      Origin = 'PEVI_ACRESCIMO_FORMA_PAG'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_RECALCULAR_DESC: TStringField
      FieldName = 'PEVI_RECALCULAR_DESC'
      Origin = 'PEVI_RECALCULAR_DESC'
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePEVI_RECALCULAR_ACRE: TStringField
      FieldName = 'PEVI_RECALCULAR_ACRE'
      Origin = 'PEVI_RECALCULAR_ACRE'
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_DESCONTO_FORMA: TBCDField
      FieldName = 'PEVI_VALOR_DESCONTO_FORMA'
      Origin = 'PEVI_VALOR_DESCONTO_FORMA'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_ACRESCIMO_FORMA: TBCDField
      FieldName = 'PEVI_VALOR_ACRESCIMO_FORMA'
      Origin = 'PEVI_VALOR_ACRESCIMO_FORMA'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_SETOR_MOV: TIntegerField
      FieldName = 'PEVI_SETOR_MOV'
      Origin = 'PEVI_SETOR_MOV'
    end
    object fdqryImprime_Pedido_DetalhePEVI_REFERENCIA: TStringField
      FieldName = 'PEVI_REFERENCIA'
      Origin = 'PEVI_REFERENCIA'
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_FRETE_RAT: TBCDField
      FieldName = 'PEVI_VALOR_FRETE_RAT'
      Origin = 'PEVI_VALOR_FRETE_RAT'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_CONSGNADO_DEVOL: TBCDField
      FieldName = 'PEVI_CONSGNADO_DEVOL'
      Origin = 'PEVI_CONSGNADO_DEVOL'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_IPI: TBCDField
      FieldName = 'PEVI_VALOR_IPI'
      Origin = 'PEVI_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePEVI_PERC_IPI: TBCDField
      FieldName = 'PEVI_PERC_IPI'
      Origin = 'PEVI_PERC_IPI'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePEVI_VALOR_ST: TBCDField
      FieldName = 'PEVI_VALOR_ST'
      Origin = 'PEVI_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePEVI_PERC_ST: TBCDField
      FieldName = 'PEVI_PERC_ST'
      Origin = 'PEVI_PERC_ST'
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_DetalhePGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryImprime_Pedido_DetalheUN_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryImprime_Pedido_DetalhePRD_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryImprime_Pedido_DetalhePRD_GRUPO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_SUBGRUPO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SUBGRUPO'
      Origin = 'PRD_SUBGRUPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_MARCA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_MARCA'
      Origin = 'PRD_MARCA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_UN_COMPRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryImprime_Pedido_DetalhePRD_PRECO_CUSTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryImprime_Pedido_DetalhePRD_LUCRO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_FOTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_FOTO'
      Origin = 'PRD_FOTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 500
    end
    object fdqryImprime_Pedido_DetalhePRD_NCM: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object fdqryImprime_Pedido_DetalhePRD_LIGACAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LIGACAO'
      Origin = 'PRD_LIGACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_PESO_LIQUIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PESO_LIQUIDO'
      Origin = 'PRD_PESO_LIQUIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 3
    end
    object fdqryImprime_Pedido_DetalhePRD_PESO_BRUTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PESO_BRUTO'
      Origin = 'PRD_PESO_BRUTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 3
    end
    object fdqryImprime_Pedido_DetalhePRD_CONTROLA_ESTOQUE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CONTROLA_ESTOQUE'
      Origin = 'PRD_CONTROLA_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePRD_ESTOQUE_MINIMO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePRD_LOCAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LOCAL'
      Origin = 'PRD_LOCAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryImprime_Pedido_DetalhePRD_COMISSAO_PERC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COMISSAO_PERC'
      Origin = 'PRD_COMISSAO_PERC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_CALCULA_COMISSAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CALCULA_COMISSAO'
      Origin = 'PRD_CALCULA_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePRD_EDITADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_EDITADO'
      Origin = 'PRD_EDITADO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePRD_APLICA_DESCONTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_APLICA_DESCONTO'
      Origin = 'PRD_APLICA_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryImprime_Pedido_DetalhePRD_COD_FILIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_FILIAL'
      Origin = 'PRD_COD_FILIAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_COD_BARRAS_CAIXA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_BARRAS_CAIXA'
      Origin = 'PRD_COD_BARRAS_CAIXA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_COD_ATACADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_PRECO_CUSTO_ARMOL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_CUSTO_ARMOL'
      Origin = 'PRD_PRECO_CUSTO_ARMOL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_CAIXA_MASTER: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_QTDE_CAIXA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_QTDE_CAIXA'
      Origin = 'PRD_QTDE_CAIXA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_EXPORTAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_EXPORTAR'
      Origin = 'PRD_EXPORTAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePRD_QTDE_ARMOL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_QTDE_ARMOL'
      Origin = 'PRD_QTDE_ARMOL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_ESTOQUE_MINIMO_NF: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ESTOQUE_MINIMO_NF'
      Origin = 'PRD_ESTOQUE_MINIMO_NF'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_DT_CADASTRO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DT_CADASTRO'
      Origin = 'PRD_DT_CADASTRO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_REFERENCIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryImprime_Pedido_DetalhePRD_DT_ULTIMO_LANCAMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DT_ULTIMO_LANCAMENTO'
      Origin = 'PRD_DT_ULTIMO_LANCAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_OBSERVACAO: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_OBSERVACAO'
      Origin = 'PRD_OBSERVACAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_CATALOGO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CATALOGO'
      Origin = 'PRD_CATALOGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_METRAGEM_CUBICA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_METRAGEM_CUBICA'
      Origin = 'PRD_METRAGEM_CUBICA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_DT_INI_PROM: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DT_INI_PROM'
      Origin = 'PRD_DT_INI_PROM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_DT_FIM_PROM: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DT_FIM_PROM'
      Origin = 'PRD_DT_FIM_PROM'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_VALOR_PROM: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_VALOR_PROM'
      Origin = 'PRD_VALOR_PROM'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_BALANCA_TECLA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_BALANCA_TECLA'
      Origin = 'PRD_BALANCA_TECLA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_BALANCA_VALIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_BALANCA_VALIDADE'
      Origin = 'PRD_BALANCA_VALIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_BALANCA_TIPO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_BALANCA_TIPO'
      Origin = 'PRD_BALANCA_TIPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_BALANCA_CODIGO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_BALANCA_CODIGO'
      Origin = 'PRD_BALANCA_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_PRECO_TABLET: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_TABLET'
      Origin = 'PRD_PRECO_TABLET'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_PRECO_CUSTO_LIQ: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_CUSTO_LIQ'
      Origin = 'PRD_PRECO_CUSTO_LIQ'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_SELECIONADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SELECIONADO'
      Origin = 'PRD_SELECIONADO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePRD_FRACIONADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_FRACIONADO'
      Origin = 'PRD_FRACIONADO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePRD_SITE_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SITE_DESCRICAO'
      Origin = 'PRD_SITE_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryImprime_Pedido_DetalhePRD_SITE_ALTURA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SITE_ALTURA'
      Origin = 'PRD_SITE_ALTURA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_SITE_LARGURA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SITE_LARGURA'
      Origin = 'PRD_SITE_LARGURA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_SITE_COMPRIMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SITE_COMPRIMENTO'
      Origin = 'PRD_SITE_COMPRIMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_SITE_IMAGEM1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SITE_IMAGEM1'
      Origin = 'PRD_SITE_IMAGEM1'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryImprime_Pedido_DetalhePRD_SITE_IMAGEM2: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SITE_IMAGEM2'
      Origin = 'PRD_SITE_IMAGEM2'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryImprime_Pedido_DetalhePRD_SITE_IMAGEM3: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SITE_IMAGEM3'
      Origin = 'PRD_SITE_IMAGEM3'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryImprime_Pedido_DetalhePRD_APLICA_DESCONTO_TABLET: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_APLICA_DESCONTO_TABLET'
      Origin = 'PRD_APLICA_DESCONTO_TABLET'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePRD_LOCAL_PREPARO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LOCAL_PREPARO'
      Origin = 'PRD_LOCAL_PREPARO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_ESTOQUE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ESTOQUE'
      Origin = 'PRD_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_ESTOQUE_NF: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ESTOQUE_NF'
      Origin = 'PRD_ESTOQUE_NF'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_SITE_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SITE_UN_VENDA'
      Origin = 'PRD_SITE_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryImprime_Pedido_DetalhePRD_SITE_QTDE_CAIXA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SITE_QTDE_CAIXA'
      Origin = 'PRD_SITE_QTDE_CAIXA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_SITE_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_SITE_PRECO_VENDA'
      Origin = 'PRD_SITE_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_FATOR_VOLUME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_FATOR_VOLUME'
      Origin = 'PRD_FATOR_VOLUME'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePRD_VOLUME: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_VOLUME'
      Origin = 'PRD_VOLUME'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_UTILIZAR_GRADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_UTILIZAR_GRADE'
      Origin = 'PRD_UTILIZAR_GRADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePRD_CODIGO_CARDAPIO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CODIGO_CARDAPIO'
      Origin = 'PRD_CODIGO_CARDAPIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_LIMITE_DESCONTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LIMITE_DESCONTO'
      Origin = 'PRD_LIMITE_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_CUSTO_PRATELEIRA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CUSTO_PRATELEIRA'
      Origin = 'PRD_CUSTO_PRATELEIRA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_CODIGO_ANP: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CODIGO_ANP'
      Origin = 'PRD_CODIGO_ANP'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_PERCENTUAL_GLP: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PERCENTUAL_GLP'
      Origin = 'PRD_PERCENTUAL_GLP'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 3
    end
    object fdqryImprime_Pedido_DetalhePRD_PERCENTUAL_GAS_NACIONAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PERCENTUAL_GAS_NACIONAL'
      Origin = 'PRD_PERCENTUAL_GAS_NACIONAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 3
    end
    object fdqryImprime_Pedido_DetalhePRD_PERCENTUAL_GAS_IMPORTADO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PERCENTUAL_GAS_IMPORTADO'
      Origin = 'PRD_PERCENTUAL_GAS_IMPORTADO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 3
    end
    object fdqryImprime_Pedido_DetalhePRD_PRECO_KG_ICMS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_KG_ICMS'
      Origin = 'PRD_PRECO_KG_ICMS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 3
    end
    object fdqryImprime_Pedido_DetalhePRD_KG_UNID_GLP: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_KG_UNID_GLP'
      Origin = 'PRD_KG_UNID_GLP'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 3
    end
    object fdqryImprime_Pedido_DetalhePRD_DESC_PROD_ANP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESC_PROD_ANP'
      Origin = 'PRD_DESC_PROD_ANP'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryImprime_Pedido_DetalhePRD_CONGELADOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CONGELADOR'
      Origin = 'PRD_CONGELADOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_GELADEIRA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_GELADEIRA'
      Origin = 'PRD_GELADEIRA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_FORNECEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_FORNECEDOR'
      Origin = 'PRD_FORNECEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_CUSTO1: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CUSTO1'
      Origin = 'PRD_CUSTO1'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_CUSTO2: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CUSTO2'
      Origin = 'PRD_CUSTO2'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_CUSTO3: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CUSTO3'
      Origin = 'PRD_CUSTO3'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_PERC1: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PERC1'
      Origin = 'PRD_PERC1'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_PERC2: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PERC2'
      Origin = 'PRD_PERC2'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_STATUS_CIRCULACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_STATUS_CIRCULACAO'
      Origin = 'PRD_STATUS_CIRCULACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePRD_ESPECIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ESPECIAL'
      Origin = 'PRD_ESPECIAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePRD_PRECO_VENDA_ATACADO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_VENDA_ATACADO'
      Origin = 'PRD_PRECO_VENDA_ATACADO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_PRECO_VENDA_VAREJO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_VENDA_VAREJO'
      Origin = 'PRD_PRECO_VENDA_VAREJO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_PRECO_VENDA_SHOPPING: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_VENDA_SHOPPING'
      Origin = 'PRD_PRECO_VENDA_SHOPPING'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryImprime_Pedido_DetalhePRD_MEDICAMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_MEDICAMENTO'
      Origin = 'PRD_MEDICAMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePRD_PRECO_MAX_CONSUMIDOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_MAX_CONSUMIDOR'
      Origin = 'PRD_PRECO_MAX_CONSUMIDOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_CODIGO_ANVISA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CODIGO_ANVISA'
      Origin = 'PRD_CODIGO_ANVISA'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object fdqryImprime_Pedido_DetalhePRD_RET: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_RET'
      Origin = 'PRD_RET'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryImprime_Pedido_DetalhePRD_RET_BASE_CFINAL_FORA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_RET_BASE_CFINAL_FORA'
      Origin = 'PRD_RET_BASE_CFINAL_FORA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_RET_BASE_REVENDA_FORA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_RET_BASE_REVENDA_FORA'
      Origin = 'PRD_RET_BASE_REVENDA_FORA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_RET_BASE_CFINAL_DENTRO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_RET_BASE_CFINAL_DENTRO'
      Origin = 'PRD_RET_BASE_CFINAL_DENTRO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_RET_BASE_REVENDA_DENTRO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_RET_BASE_REVENDA_DENTRO'
      Origin = 'PRD_RET_BASE_REVENDA_DENTRO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_REPRESENTADA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_REPRESENTADA'
      Origin = 'PRD_REPRESENTADA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_DADOS_TECNICOS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DADOS_TECNICOS'
      Origin = 'PRD_DADOS_TECNICOS'
      ProviderFlags = []
      ReadOnly = True
      Size = 5000
    end
    object fdqryImprime_Pedido_DetalhePRD_COMISSAO_FATURAMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COMISSAO_FATURAMENTO'
      Origin = 'PRD_COMISSAO_FATURAMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_COMISSAO_RECBTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COMISSAO_RECBTO'
      Origin = 'PRD_COMISSAO_RECBTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryImprime_Pedido_DetalhePRD_CODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_PRODUTO_REPRESENTADA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRODUTO_REPRESENTADA'
      Origin = 'PRD_PRODUTO_REPRESENTADA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryImprime_Pedido_DetalhePRD_COD_BARRAS_1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_BARRAS_1'
      Origin = 'PRDC_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryImprime_Pedido_Financeiro: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMPedidoVenda.fdtrnsPedidoVenda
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
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 88
    Top = 156
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
  object frxPedido: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45832.863381967600000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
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
      '      mmISS.Text        := '#39'0,00'#39';'
      '      mmTotalGeral.Text := '#39'0,00'#39';'
      '    end              '
      '  end          '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 304
    Top = 217
    Datasets = <
      item
        DataSet = frxDBPedidoCapaImp
        DataSetName = 'frxDBDatasetPedidoCapaImp'
      end
      item
        DataSet = frxDBPedidoItensImp
        DataSetName = 'frxDBDatasetPedidoItensImp'
      end
      item
        DataSet = frxDBPedidoFinanceiroImp
        DataSetName = 'frxDBDatasetPedidoFinanceiroImp'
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
    object ImpressaoOS_JBS: TfrxReportPage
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
        Height = 721.803508430000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo16: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Left = 295.787338110000000000
          Top = 633.472790000000000000
          Width = 460.118661890000000000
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
        object Memo38: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 662.472790000000000000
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
        object Picture1: TfrxPictureView
          AllowVectorExport = True
          Left = 2.779530000000000000
          Width = 94.488250000000000000
          Height = 68.031540000000000000
          Frame.Typ = []
          Picture.Data = {
            0954506E67496D61676589504E470D0A1A0A0000000D49484452000001900000
            0190080600000080BF36CC000000097048597300000EC400000EC401952B0E1B
            0000003C74455874436F6D6D656E740078723A643A444146314738714C503077
            3A32372C6A3A373534303536363532323830353530323135332C743A32343031
            303831334159FA4E000004DB69545874584D4C3A636F6D2E61646F62652E786D
            7000000000003C783A786D706D65746120786D6C6E733A783D2761646F62653A
            6E733A6D6574612F273E0A20202020202020203C7264663A52444620786D6C6E
            733A7264663D27687474703A2F2F7777772E77332E6F72672F313939392F3032
            2F32322D7264662D73796E7461782D6E7323273E0A0A20202020202020203C72
            64663A4465736372697074696F6E207264663A61626F75743D27270A20202020
            20202020786D6C6E733A64633D27687474703A2F2F7075726C2E6F72672F6463
            2F656C656D656E74732F312E312F273E0A20202020202020203C64633A746974
            6C653E0A20202020202020203C7264663A416C743E0A20202020202020203C72
            64663A6C6920786D6C3A6C616E673D27782D64656661756C74273E2B202D2031
            3C2F7264663A6C693E0A20202020202020203C2F7264663A416C743E0A202020
            20202020203C2F64633A7469746C653E0A20202020202020203C2F7264663A44
            65736372697074696F6E3E0A0A20202020202020203C7264663A446573637269
            7074696F6E207264663A61626F75743D27270A2020202020202020786D6C6E73
            3A4174747269623D27687474703A2F2F6E732E6174747269627574696F6E2E63
            6F6D2F6164732F312E302F273E0A20202020202020203C4174747269623A4164
            733E0A20202020202020203C7264663A5365713E0A20202020202020203C7264
            663A6C69207264663A7061727365547970653D275265736F75726365273E0A20
            202020202020203C4174747269623A437265617465643E323032342D30312D30
            383C2F4174747269623A437265617465643E0A20202020202020203C41747472
            69623A45787449643E34333265343633322D303464612D343833372D38343939
            2D3730663035663165323831333C2F4174747269623A45787449643E0A202020
            20202020203C4174747269623A466249643E3532353236353931343137393538
            303C2F4174747269623A466249643E0A20202020202020203C4174747269623A
            546F756368547970653E323C2F4174747269623A546F756368547970653E0A20
            202020202020203C2F7264663A6C693E0A20202020202020203C2F7264663A53
            65713E0A20202020202020203C2F4174747269623A4164733E0A202020202020
            20203C2F7264663A4465736372697074696F6E3E0A0A20202020202020203C72
            64663A4465736372697074696F6E207264663A61626F75743D27270A20202020
            20202020786D6C6E733A7064663D27687474703A2F2F6E732E61646F62652E63
            6F6D2F7064662F312E332F273E0A20202020202020203C7064663A417574686F
            723E506564726F204D617474613C2F7064663A417574686F723E0A2020202020
            2020203C2F7264663A4465736372697074696F6E3E0A0A20202020202020203C
            7264663A4465736372697074696F6E207264663A61626F75743D27270A202020
            2020202020786D6C6E733A786D703D27687474703A2F2F6E732E61646F62652E
            636F6D2F7861702F312E302F273E0A20202020202020203C786D703A43726561
            746F72546F6F6C3E43616E76613C2F786D703A43726561746F72546F6F6C3E0A
            20202020202020203C2F7264663A4465736372697074696F6E3E0A2020202020
            2020200A20202020202020203C2F7264663A5244463E0A20202020202020203C
            2F783A786D706D6574613EF4F112F20000FFFF4944415478DAECBD67771C5796
            2DB86FA4F706DE7B8000085A152555F57BFDA67B4DAF9E3F383F653E4CCF5BDD
            A5924A12291A1000E1BDF789F426CC9C6B22330141EA12AA4452E2DD6B059100
            D244461277DF7DCC3E6C68F0FF76A0A1A1A1A1A1F10BC134816868686868DC05
            4C138886868686C65DC034816868686868DC054C138886868686C65DC0348168
            68686868DC054C138886868686C65DC034816868686868DC054C138886868686
            C65DC034816868686868DC054C138886868686C65DC034816868686868DC054C
            138886868686C65DC034816868686868DC054C138886868686C65DC034816868
            686868DC054C138886868686C65DC034816868686868DC054C138886868686C6
            5DC034816868686868DC054C138886868686C65DC034816868686868DC054C13
            8886868686C65DC034816868686868DC054C138886868686C65DC03481686868
            6868DC054C138886868686C65DC034816868686868DC054C138886868686C65D
            C034816868686868DC054C138886868686C65DC034816868686868DC054C1388
            86868686C65DC034816868686868DC054C138886868686C65DC0348168686868
            68DC054C138886868686C65DC034816868686868DC054C138886868686C65DC0
            34816868686868DC054C138886868686C65DC034816868686868DC054C138886
            868686C65DC034816868686868DC054C138886868686C65DC034816868686868
            DC054C138886868686C65DC034816868686868DC054C138886868686C65DC034
            816868686868DC054C138886868686C65DC034816868686868DC054C13888686
            8686C65DC034816868686868DC054C138886868686C65DC034816868FCD6E0FE
            C9B20F7D221A9F389826100D8DDF189803468737602294ACC1E33560181EC127
            9512503CF7C2368D0F7D961A9F009826100D8D8F1FCCB0E10B55E8AB037FB88C
            40D8422C6DA3ADD78F5024047F20048748E4E2AC80F59726AEF6C32454B442D1
            F875C1348168687CCC70E0F19B8876E491EECD23186008870D3A8288C7A248A6
            53080643303C5E944D1B47C767987F7189E385186C4BAB108D5F174C138886C6
            C704F9E7C868ED675E521DC11A527D5768EBAB229D0A231E89201E8F21114D20
            168D22964AC1F0F951ADD670912B627B7B0FAFBE3EC6FEDB900E6369FCEA609A
            4034343E341C41181E3F1146C48437E888DC463861239A72D092F00AF24827E3
            4844A2482593743B85309149241E8709039757791C1C9D6065651DCFBF3AC4EE
            9BA026108D5F1D4C138886C607027360786C045355845B2DC4DB1CC4D2062251
            1F62F100914508D16808C95008F128A98F684428905834463F8F221008C01F0C
            A254B3B17F7C8EB5CD6D2C2DADE20752207BB3614D201ABF3A9826100D8D5F13
            374A6E89343C010BBE9089409C88832B8C3E20990E221E8F201D8F125104914A
            C4E9760209FA3E1AF02314F0D1E147C0E783C71780C7EBA783C1300C5C15AAD8
            D83DC2FCCA1A9697D7F0F6FB4B1CCDF31C88E743BF798DDF399826100D8D5F13
            A4327C36BC211B81A88550D244B4D544240944E23EC463612412441489985017
            E97858288F742C41241243846E873969180C1EC60F07367DB51C9E2461B01D1B
            A7993C96D67730BBB48CD5956DCC7F6321B313D555581ABF3A9826100D8D7F04
            F89F51D382CDFB3482965019F1CE32929D0612491F1D41241311228608A2440E
            B1485426C3A3F47D288868D08B88CF8B7088EE43DFFBFD5EF8197F669B0E265E
            C7A4AFA66D1089F0DB0E0ECF2E30BBB881378B8B585FDDC7CAB741148E231FFA
            82687C02609A403434FE5E38601E106198F01069787D0CA1548D94868564AB07
            D1844F9046321E433A19436B2A45B779155510A150888E2082441441AF8100A9
            0A1FA90DAFE185CFE311CAC3E0CF2F084A1E96E341D5A6AF7454E8FEFBC7A778
            FD6E05AFE68940968FB1F1228ACA65F8435F148D4F004C138886C62F4523AFC1
            1BFB02B132A26D16D2BD3622295210E120628900123C3C150E214C479497DFD2
            F749521A3C3415A3EFC3A100FC3E1F1D1E119EF2321B1E1EF282AB6788381C49
            1A0C8D3F537E2FAE422C1B28D03FDB87877831FB0E2FE716B1F4431E470B2995
            40D7212C8D5F174C138886C6DF08220B830E4FD086E1E5562216622D35B4749B
            48B785D1928E21994A22158B239E882241649188860551848301048828824418
            011E96A2AF3E451C243284CA10079384E1B8FD209C40DC83EECBBF3ACC0B9B49
            12C954AA58DBD9C5F7AFE7F0FD8B652C7EED45E184AB0F4D1E1ABF3E9826100D
            8D9F87E1B5447F46A8C5248561239C6608457D440C1EB4C47D48F1FC458CC823
            1E25E511279511478CD4462CC21BFF8838027EF83D06BC74F09094978880D549
            03526ED8B6B8A12CADE086ABE4972602E177753CB0984104029C15CB58DBDCC1
            776FDEE2DB6FD7B1FA7504D5BCFF435F328D4F044C13888646331CB1828B05DE
            67C11FAD22D15D46AADB41A2258844824881C88213452C1C445B24865498AB8C
            20A2F435C8F31981A028BB0DFAB9DA30881498200A43A4C165584A5001B31B2F
            493FE3DF19A2F296DF4BFDCE6EFAF36422374F3F3250A36F2B9683936C09AB1B
            9B783E3B876F5F6C61EBBB386A9A4034DE139826100D0D6556482AC31FB5104C
            D644229C778227DB1852AD2151669B20B248C4A2482592882513A2B9AF2D1245
            9C2B0CBABFDFE705F37A4861106930AE3600AF92188E10188E20005E51C519CA
            53AFDCE2EEBA4C56DD32F9BD141C5279384EF39F2827170F2AF41CC58A89C3CB
            0296D73981CCE3FB6F8E70F03A06ABAAFB3F34DE0F9826108D4F191E7F4D24C1
            C3290BE90113C9941FD1981FB1488894464494D972D3C278344A0A2320544694
            7E168946100992EAE02AC3C7C9C211A4C1FF98DCFE6FD694FC162460B3A66A2A
            260882A98015D7283653F755E90BF93C3670ED2F94D38F81323152AE58C1EE69
            064B6B9B7831BB88175F5DE064310AC7124CF4A12FADC62700A60944E3D3012D
            D83CF9EDE74AA38650DC44244DA4D16693C22095918C91BA20B28884D19248A0
            259D42341422D290955441AE2E7C32011EF4F945F59421FBF9E421624C22D70E
            B9843BF550146B5AD01DF75FFB66973A5721867804FF89A19EE3E67BB0E8A725
            CBC155BE88ADC333BC5BDBC0ABB72B78F5CD15CE57629A4034DE1B9826108DDF
            3F1CD109EE4FDA88B5D6D0D25A452C0944E301A124E25C6D0897DBB808514539
            81A412684D26657F46C007BFC72392DF1C9C0C44F594C12BA26C3ADC5094FCBD
            D1F49DC363572A77E1B8C5B94CDE66AE18A97F31C44C0F411EEA29A58A71C980
            7FB545F555B166E13C93C7FAC131DEADACE1F55B3AFEB386DCA19E03A2F1FEC0
            348168FC6E6138C2D936D26E21350024BA02A42CFCE8E11622A42862315E3DC5
            BBC0C3A20B9C777E4782A434FC01799BF769700B113A58FDAFC4AD8CB24930D8
            B03D4405061A496FB1DC372FE08E2AA272E9833504078CA67B891306EF48745F
            CA0070DD0E5126D76D9B21573571727E85B5DD03BC5B25F298DDC4DC7F19285F
            043FF455D7F884C0348168FCB6E16ED51DF8C226BC7E1B062F93350C04E20EE2
            03365A7A43686F4B2046AAA28514474F3480242FB1E565B7DCAC90C824E4F7C0
            E73188300CA134783EC3CB502FB3654D2FE526B6056978E97B8FBC2D7FA6E259
            75125109F1066BA0410B6ECBA02417BB297065A85098FB10A7F16CA281305BAE
            E1F0F4124B5B7B4420AB78F37A17CB5FFB51CB053EF407A2F109816902D1F8ED
            C1516B349FD6C79D6DCB08C56A68E933914CFB11098745E25B94DCA622C2FA5C
            34F4D1CFB939612B118828B50DFAE9088A10954F85A41ADDDF463D97218BA09A
            5448931A713CE2AE92029A2B6EDD9E8D7A229DC14DA1AB5FD1F31AEEB3C86C89
            0399FFE0E405D92722E50B544C4C06B46AF47DA65CC1D6FE11E6563731BFBC86
            B91F32D87911865DD316EE1AEF0F4C1388C66F03DC6F4A8E770DC42A08444CF8
            FC0CD1961AE269521A112F5A9251A4F898D76452F84DA5E3726A5F98D44624E0
            45D0EF07F379E1F5F1E640FA4A6A83FB4D09CF29E692877CADE6763E9E531094
            A21670291A1AF6ECCC60D76542D339AB3BDDF2769C26269177E1C688A62D9FCF
            0757FD58EABE10630AF95DAB443C97A53256B777F172710DF34B6B78F7D72A8E
            17233AFFA1F15EC13481687C7CB8EE6CCB7B3482A922A2ED65C4DA2CC49206A2
            910011431089584496DB864288F1BC46388224571CF1B8488CF3063FAE32C244
            203E2F138AC0B44CB1181BA22B5C12835BFBD4441BAEF45004E2086520F21075
            02915E58AE3AF8450472CBDBB5E846D591E5C05ED1ED0141203C3426B886088F
            BF362790D342098B1B9B78B1B08CB70BEB58FECA40764F3BF06ABC5F304D201A
            1F15981CEFCA0C6987EE8FD510499A68ED2D2191F6CB79E0EA481249F0C14BBC
            722A12F221E0F189814BDC772A1C08C0C74353865418DC464494DCA291589014
            60CBCEF07AD954D3B9380D0290CD7C4CF5F9F1EF3DD7CE57F49933E79AB068BC
            1A57368DE479BD8C5774A0B37A159745E75295CF24532BE23E3CB76209F27298
            7CBE0A3DE63857C4C2D22ABE9D9BC7EB57BBD8FC268A4A5677A06BBC5F304D20
            1A1F0E8D05DA1330E10BD7E00B81D48685408454462B108901C9181FB0144494
            BBD972C210041217798E644CF66DF03C8697C9F25A9F213DA71853754E8ECC3E
            182A392DC9C29625B64EA3D98F878EAEF76BB88686A89FA7788C7C2695307754
            BE4326C419BB2596E5B83FBBA66FEACF7D9D40789BA051271047F960B99DEADC
            C2BD4C3F3ACA16303BBF886FDEBCC5ABEF4F71F03201ABE2FDD01FA8C62706A6
            0944E38381CF04F7DA08C42B48F71790E8701023A288C565896D2C1E46341812
            5DE0091E8EE236E951396829C8E76804B8CBAD1CF7CAF319866AE6F3C069EA9C
            60A2614F4699142170A560DBAAF4B6A14878E888DD166E6A14545D5725EE2B30
            E574C5AE87DE7E0AF5340B9A08444C19B4515383A32481A06165A21A0C4DCB42
            91CEFD2893C7EBB905FCE5072290AF0AAA815027D035DE2F9826108DF70E35AD
            2F94AE20DA52454B8F85D6D60012DCC996D4458AD445322995464C4CEE0B1351
            0411087811F0FBE1F3F270941CB6E4E54970C39DD527CB98DC014C820E7849AF
            1BA2125F1BB76D5BF56E30753FC66ECF85DF0661AB2EB4132479B879F13B1208
            64C59654208EC8CB781CF57B511EEC110453B54C144C0BFBE75778F5760EDFBC
            7C87D9AF2BB8DA2002B17507BAC6FB05D304A2F17EE120DC5641E7440D1D7D01
            A4536119A28A47447E4394DFF2EE70FE9537FA8543441A01119612790C95F496
            CFD4C85F1BF5708FFA99632BC75BA36E2B02A538E4C36F2CB4ECBF597C1BF5BC
            EA6DB82FE491E1ACBF913CDCF36E123EF55019FFB7064BDC9204C25449319F7D
            CE5025C2AB9826B2A532B68ECF4881CCE3DB1F5631FF6786A29E01A2F101C034
            8168BC4F708BF4BEC7454C3C8C6178A81FBD9D1D488403A2333C12F621440A43
            D887F87D08F2F014918721B2EAD73308AEA988EB54CB2BAAD04C20759F10F528
            D705F747FA42698E7A1E033F72BF656EBF5FBDDB9CC3922623CC0BDE8A2E7214
            8EF377291047CC3B6F909CC756AFEF70A34569DF5EAE56719ECB6365EF006FE6
            DFE1FB17DB58FE4B08B59C4EA06BBC7F304D201AEF13BE9089B12F2B78F8592F
            1EDE9FC2F8483F91471061BF21CA6C6563B70C41B90398442AFCA66000EA8D79
            EEF73C24E5088B11A75165C55495936D28856249B241B3E270548F85D1442F8D
            214E8D97B69B1EE19A24CA96BFFA79FD420269FA892210537CEB11CAC986F449
            91CF5FA1F7962F57717891C1E2F636DEBE5BC6F75F9D61EB454837106A7C1030
            4D201AEF13DEA089D12F4A78FAE5009E3CBC8F7B4420A95818116E89CE7B2068
            91F4AAA63E393FC3AE2FEEF532DABA2D885CF805D4AACC6E8C8475D584CC6F28
            9502E95FC5DC425E913AE104E3966839F5F5BD1116736851B74508ADE905EB04
            72E71C887A3526AAB02CD4AC2A111C5D0B3729EF78C479F1D7E53D22A7991CB6
            8E4EB0B2BB87859575BCFC4B06BBAFC33A81AEF141C0348168BC4F7002197E96
            C39367FD78343389492290B67402F180572DC5B63898EA8110AB3B6BECC2956F
            BA0A1FC91F35AB10A9401A3FAF538128E975976B573D18CAE890D55FD556E5B2
            8E48B2ABF259711F0B5EBB2672135E3E61D07083680D02B96B0EC225399BCEDD
            B2ABC2C7CB7049895F094BBE1EEF11393CBDC0EACE01967676B0BCBE85D9EFF2
            387CAB2BB0343E0C9826108DF7096FA08681A719CC3CE9C2CCBD71A140781E24
            1D0DC2EF91FB70838F7A752D3C1CE14A2508445A52B9D3966E5930EBB90B197A
            92F9E7A6014EAEAFBA6AE2138B333DAFA528C576277088CA5FA53C5487B969D2
            F24D0727A100B743F11A8ACB1A55587F2F8148A75D535AA328AF5E8B939B05A1
            4ACA740F4E200BEBDB985F5BC7CAFA2EE6BF01321B3A81AEF161C0348168BC4F
            185E0B9DD317987E1A23F218C6C4703F460706D1DD1247D027E3FE86200FD5E8
            07A5145853DE82A16E2B2271CDC5F01A8F08C5E1F667386E3596230637F1FBDA
            8E4CAD5BCC91B76D696AE83E856D5AB4809B306BA43E6825F7793D8240F83029
            D9ACF88F2310370BD20C3EFFDCE60AC463A064DBD83FB9C0ECD21A5E2D2D6165
            F510ABDF84503CD516EE1A1F064C1388C6FB858344DF15263EB73136D48D7B43
            03989A18C760773B22011F3C3C04C577E18A40445EC1E32101A292E96EFD1593
            DFD7EBA2543195E40CC71DD921B3214D8BBBA1B486ECFD90B91593EE5CA3C7D4
            449593854ACD8465D982342AA5226AD59268548C86028885C3A27931C80984F7
            A35C2390C6EBFCA22BE2B82AA9B9B991A9F1511E31FF83AB92029DD3DED1397E
            987B8717F30B585DB8C4D6F3046A25DD81AEF161C0348168BC6F0413250C7D96
            C1C8481A93238378747F0A6383BDA2C3DC6BDB2291CE9407140F251944209C44
            A48A7013E81E5985C59C6B65B7228F613B7525A12A806528CA9DE5217C6F6DD1
            9CC7C356DC01B7503551285591CF97912FD291CF237B954121972542B3904EC6
            D1DBD9868ED61631C130E4F7C1EBF588D012DCEC8A3BD6F617A2412062DA0764
            B9B001D780C556C68D79D3C6CED129BE7F33876F5FCF626DA188C3D934ACAAE7
            437FA41A9F289826108DF70D4FA086CEE9530C4D04304D04F2ECD1434C8C0F09
            BB12BFD87373F004BA29F31A86A731785C0D796D2EC355ED12750562ABFC3B54
            D7B90C8CA9D4391154CDAA90C2E0154F36CA350BA58A891C91C655AE88AB2B22
            8E5C0197990C2E2FCE61D52A625A615F77374606FBD0CDFB56A241844881F8F8
            4C74A540DCA156ACA937A50E55A2F553155A8DFBDB74EE3531E950E6563CF5D2
            624E22D9B2858D83637CFBF215BE7EFE16AB2FBDC8EEBA1DE81A1AEF1F4C1388
            C67B07E36366B3187A94C3CCBD1E3C7BFA04339363684DC4113454A7B9A89AB2
            687194361E8D817E4CE543E47737FFF3BA04E2FE5686B2182A660DD56A0DB54A
            15C56A01E54A8514470957F91272850A1108DD26E2E047A15044315F1021AC78
            3482EE8E760CF6F762B0B71BED2D29C4427E04BC4CDAC02B72737B0DDD72DEDB
            DFF78FF54933D970F561F34A2F31D88A3FA3572910904A022E0A55ACEDECE1AF
            3FBCC457DF2E61E3DB04AA793D8150E3C3816902D1F81030FC267AEE1FE3C1A3
            04BE7CF6073C981AA7C5398DB0578E9695BD10B6500C16DF8537155D35CA760D
            F555FE8C4485501A50A5B886230734554A5522893CF274140A39228D2BE4B359
            64AE72B8C8E470992FD2EFCB749012C99332A999609E2A92F108468786303931
            8A81BE1E74A613A446420893F2F08ACE774B3AF832A34E203721BAD30DD6340E
            17B7E6FE252CA1400C2627227205C293E826116095C4D82991DBCAD68E5020DF
            7EB786ED1769D48AB775A0BBA314B532D1F875C1348168FC7A701A8BE68F5AC9
            1D247A3298FA92E18B670FF1E4FE247ABADA90E4F625A2039D9650DA8DF3EDBC
            45BB7CAB6E67E2F6A0BBC6264C84AB2C9E08372D5469F1AFF2F0146DD94DD344
            8954472E97478608239BCB1241E4719EBDA2DB442497599C9D1490BDA8A2C2C3
            589721547221C4491DB5F7D8A43A3A313D394EC704BA3BDB110BFBE1F77A1130
            58C36A5DD9B95FE386FA7B36A40662EE385C5541D634FEB6597FC8B9EA6E084B
            CE243489403879942B168E88F09637B6F0E2CD1BBC78B98D9D1FD2305D02E133
            E14335F8C31642094B28A162C683D2955F75A96B32D1F8C7836902D1F8878316
            40DEEF114C54E00D920AA87A502D7851CD05AEED8A792E64F88F657CF63FFAF1
            746A02E33CC7908C22EA33247958151912F20488407CE23122CBE0768CD35751
            4145FF9826CF6798C87082C85C21C3498387A5786E8316DECB6C1EB96C15C552
            0D574416F97C15E5231B853D03B59C0C7BD9A681482A8FD18705DC1BEFC5BD91
            210CF575A3B7A70BC9440C3EDE2D4FCCE63558A353DEF5B1722BC698F2C55267
            6B3B729221BB6977E2340911B75B5E95F18A01528657E4416AA43E4A153ACFB2
            899DB37322904DBC5958C0EB1747D87F935633401C045325B48F66D1D2EE472A
            11101994D3CB328E0F6C64F6C22813393AB66E36D4F8C7826902D1F8C740CE2C
            0FC44CC43A0B48B694906AF7C21BF1A152737075EEE068218AC2B1BF91F4A5C5
            B7EB61194FFE8F241EDF1BA5057B10431D29B4D04E9F3407F1504DCEC920F2A8
            8972564B55584194B65AA4382AB4332F93CA2895ABC85CE571464AE3E42A2B48
            249B2FE03C57C4E96101673BB4085FF8605638E9D063E99CAC3C2904D3A8272D
            02D11AFAA7CE31762F81FB743ED3E323E86A6B416B2A89603020AC4CC4DC1043
            06AC44D7BB2A24163E5C3C63416AC93556E43FB31C4759CFFB5C97941F11884C
            DAB8BFB464FF0B4FCE13F170022912815C15CAD83C3CC2E2C606DE2EACE0D557
            399CAFC5C5B5144509F72FD137E245672B9D6F2C01BFCF8BD36C0607E717C89C
            5571BEE745394F4A26EB1744CEC952AB128DBF174C1388C6DDE14EF273E08F56
            11EF2CA3B50F68EBF4A32B1D423215831108A158AEE13493C5F6660EBBB3406E
            5FED8689405A268AB8FFA71066C60730393A8289FE2E74A5A2F031D1A1215EA1
            44E451A235B552A9A0448A829345B95441B150448E0882574DE50B25E4497164
            4B255CE6E92B7D9FBDACE2EC10B8D8F2A278EE077EA65A894F44ECBC97C7F4C3
            10C6867A30353E2A9A1CB94F5738E017CA8309B3465E562CB5022708E1E1AB3A
            D705A1105988D1B3DC96C43205E179BDF478A128247E4420C2F3CB9075624420
            92443C8244AA82402C9C5FE6B0BCBB8F77EBEB989BDFC0EC7F3AC81F87C4C303
            A93246BF2C6064B80DFD5D3DE8696D43241C44BE562212C9E2F22283F38B735C
            5E66717156C6D99E0799ED28A942BFCE9368FC5D609A4034EE045AE03D3E0B1E
            BF8D785711ADFD165A3B43482713684FA730DCDD82643206F883B4C897B17B7A
            2C2A8896DE9C63EF4514665936BF45887426FE68D382DD4DC708A6C706D1DF9E
            2202A1BD3D2D80B56A15055A7C0BA643CF53C015298B2B5218D96C0E19BA7D49
            0BEBE5558EBE2FA198E7612C1BF99C81021DC5F300CA973E521BECE7174A918F
            2960F273038FA6078840FA3032C02D565A11F6938A7267A93BB23E98FB52C9A4
            BD2DC7E6AA9095ED1A35323939D0346B227CC5E7997858A357C3CDDF3487B098
            E3FA74D504213BAA8C97BE43A162E2E8F8026FD7B6F16E6D1D8B4BBB58FCCA87
            E245403C49BC3F8FC93F1A98A26B3736348881CE0E246311985E865CB92408E4
            E8E41427A7E7383D3FC3C9D9258E762A385B0BA19409C0AC1AD24B4B9389C62F
            04D304A2F14BC117B870BA84641F0F5579D0DE11422B2DFA6DE934D2F1843047
            ECEF6841221685E5F1E2E2AA88AD83032CAC6F62EEED3A56BEF6A170C6CB4F19
            FCB11A069F153171AF051363634420C3E8EF4C8B697C85EC258AC502B2B431BF
            AA994412B49BBECC10896491CFE6058964B3455C9E977179642077188365926E
            A9F8E098D2C5F67AD9D36D6FC6118D8DFD33253C78DC83A7F7273032D88BAE56
            22C078087E26A79FCB064435E95010085718A24D5E1088B043B17905578DBEDA
            F4B52292F85EAF17A15008019F9A6B82DB0904CA29980FB5E565BC7093E8F46F
            BE52C5CEFE295EBE5B1304B2B67684B5EFC2281181F0B0617A3C87877F8CE0C1
            E4382678DEA6AB13A978048E9FA14224C7AF150FE99D5F5CE0ECFC9288E48288
            848E23BA9E6735BA7EA4664EFC8270ADAAEE6AD7F8DBC1348168FC6D700471F0
            4A9F487B053DA35574F54645E96D474B2BDA79ECBD25493BDF28E2B460A6C241
            04037ED46881BDCC15B1797088B74B6B7833B78485EF2A38DF8C8B1D2F9F89DE
            325EC0F8A300464668073DDC8FCE549C16B21AB29767A43AB2382ED26EB95421
            6551C4D54501B97313E59CACB22AE749991CF3B8BEEF4647F6DFB69BF6C7AAE8
            9E2E60622A8A99E9093C9E1C431FAFB80AC96641FE8C32D7E1342AA8C4E5B044
            E597687BE4562BCC11E793CF17E8C8A1542A89B439CF9D44221122D3A4C84BC8
            33BB8540387FD8B291503AFD7A857A31C1554405EB5B07F8EEED12163736B1B3
            75864D52713C31CE09A475A2803FFC73028FEF4F626278107D6DADF43904E929
            E49C7593C8B754A9A1582E8B501F2F5F968492C1F9D525F68F4E707692C7C936
            70B21243ADE4536AE46F9BF1AEF1E9826902D1F8EF60786CF8A235445B2B68E9
            A9A2AD3B804E521C5DEDEDE8A4C54A246ED349A49251E113E5A385CF6739C200
            B0C63BA869F1DF3B39C5FCF2265ECECEE3F55FF3385A8ED543268144057D8FCA
            181C4BA3AFA71D89481095529908E49C482387FD8B2A8E8F81E29907E58C07D5
            BC4795A63A2299CEEDCE7FF94247E7E7B3D13593C3E4E39848E04F8D8DE01EA9
            8F74220CBF41EF413497CBB09474F2B555BEDD968BBD4DA4410ACB36BC429D54
            6B559C9D9EE1E8F09008A4800811693291A0AF61B4B5B52114904D7FB786B0B8
            8AB1AD3A81388EB489B70C2646D82EAE6CE3EB57F358DAD8C2DE6611FB6F12A8
            157D2284D8F5A888CFFFA91D8FA72731363880EE748A48DC47EF0FD27D98171C
            F07268EEF745E7CDC944141810899C5D5C627B7F9FAEEF394E4E2EB0BB56C5C5
            BE4F86B6CA5E716D1D47CF5AD7B81D4C1388C6ED90BB4F6FB086F44001ED03B4
            D3ED08A2BB2D8D742A89CE749A54470A2D8938D262967904A1A04F38D41A3C9E
            43BB5EBEE6D4884CCA551327992CDEADEFE0C59B397CFFD7236CBD8936FA1378
            18295943DBB885AE51DAB107190A79521C6705142E192E0E8332BC52336EEC8C
            EFBE43E6AEC089810CC61E7B707F7A18F7C7C730D8D3855E7A7FC2E78AEEE333
            DC99E4EE836CE19B228259162910FEFE883CAABCD9CFB488348AD8D9DEC6FADA
            2ACC6A05DDDD5D18E8ED458C14483A9D16E37971CB99BB212C5EBEEB38A6F0EF
            E2FD1FDC6ADE2175932914F1767E1D7F7EFE1AEFD676B03BE7C3E54E5C10832F
            C24BA14B78F6F9009E10810CF7F5A13D1A452CE085E197A37DF96C7587B983B3
            88E8B86964A54A245214E5CE1797A4442EAF707C7686C3E3532213FAFEA48CAB
            530785AC81FC7192DE8FF7CED75AE3F70BA60944E3C7A0DDB9D7812F6C223D52
            40EF88075D9D441AED6D18EEEE452B270E228D542C488A238090D70BBF578E9F
            E50B3CDF9D335BF64898CC438BA183CB62192B9B8778FE6A16CF5FAE63E97B2F
            8A17DC86BC51D2CB7B46A21D35F869512C09A5410B73D12BF21A3713BC3C9C26
            4A6AE93C99D7A91B261A411BDE880DABCA503EA51DB4F9E3454F9047FF15BAC7
            CB181EE9C0930733783031810E525131AEA00C652422BCADECFA022F92DBB66B
            176F8945B944EF2F5FB1512C167195C9606579094BEF1644DEE43E2DE80F67EE
            23118D2146874F19425E376071D4F331F99CDC4C915E97575FD97C0CAFE1119D
            F26FDE2EE37F7FFB126F678F70309B9015548440AC86F1FF59C5175F8EE0E9FD
            490CF5F4A225CCBBE5193C1EF919F02E14DE2FC3C3597C8E0A5714167D3EBCE3
            BEA28E7CB982F3AB2C8E8E4F70707884C3C313BA7D868BF32B9C6C8591D96B15
            FD3C9A44349AC13481683483D12E3B98AC20D15B4547B7071D3D617475B4A0BB
            BD9508A4157DBCC2271E4524104444CC31F788C5522CE08EB41E11CD736A64AC
            6D70472B86ABB289B5DD63CCCEBDC3CBB9252CCEE671F42E412AE4A693AC7CEC
            7583C0A6FD3AB345C82B9436E1A3D78FB478108C1BF0936AF0FBFCB0BD264CA3
            4C3BE71A8EDF7891DF0FFC887C42E92C469F65313CDA85B1C141DC1B1BC5706F
            97785FBC0BDE10ADEDB6486A73CB7635A2507A7071F75FA54278A8A948EFFE2C
            57C6E1D111F67776B1BEB181839D2D228C109E3E7A88CF1E3F462A9914EAC373
            EBDA6B378588843E90CA8D0FBA2202A990903BBA2C606E7E115F3D9FC58BBF90
            3A588BD5C37691CE02A6FED9C01F9F4DE2D9CC3406BB3A9120F521CAA099BC96
            FC84A5FA507354D42C1591F8876C43A99282CA154AA444B238393DC3F1C9290E
            4F8E7174748693834BECEFD1FBDC8D12B10775B596461D4C138886844C92F326
            C0EE7B0574F525D0478B514F6717BA4879B4B72490E4A111DADDF25918DCAFCA
            EF658DAE6C7EC80E3F69DFA1E677D81ED112886CA986CDE353BC5B5EC7ECD22A
            96168FB1F15D18D52CDF49B39F3C27B826BC90FE59B1CE3C5A872A88B5F81189
            45904CA590A4053A1C0D8B647586EFA24F4E70767681C3D50A0E5F4660951B24
            65782CB40C9DE1D11F0378F4E03EC64686E9FDB58A7E8F18AF96A2F3F5F006C0
            9A29D4808F4849BC0F4B8C0514BE568EE50855C5154F9E56DFDDF32C965756B1
            BCB880632212B35C4067473B1E3F7C40EAE63E5A922904BD9E46E643D9CACB77
            68CB9FF17015E339908A785E0B5ED48824724513BBC719BC5B5AC6776F96F0C3
            9FB3B8DC8C48B7617A5CBC2F8FE97FF1E37F3E9BC1170FA6D1DFD18A28EF59B1
            2CA93E3C721CAF1C02AFBAE45517BF3B7944983512615654436691D4489E54CF
            59E69C94C831F6F70FE81C2EB0B153C1C9A61FD9C3B0B647D110609A40343871
            849265449226DA876CF40F87D1D3D383C1BE5EF41389B4F2A46C848F9C95361E
            C41B22CC237204EE32E4286B0F9E0876BBEB78F7380F61D18255AC5AD857561C
            7CA2DED2DA2ED6BE3370B51BBB7547CBBC367C614B84687C5E4BBC66B4AD82B6
            7E209E8E1361C4104F26D0D2DA8A742A8D70244C3F8B921238C6CAEA2AB6B7F7
            71B495C3C1CBA8222908F510EB24F5F1F00A33F7FB31337D1FC343036827128A
            06E9FDD122EF672AEF614B0378265660D91828A6188A1D3D133BF66ACDC259A9
            8A8DC373BC7BB78095A505642ECFE93A01437DFDF8C393C7783C3385543C2692
            F2AA7FBDF95D2AFF2B71C14403A14B20A4AFE8F981AB7C15DB871744BC2B783E
            BB84575F1770B5D52090D4501E0FFE35827FFA6C9A14C804FADB5A1131148118
            2AD4275EC35033511A56F8F237EE182B199AE364C2C35BDC53EC2A972325C249
            E448CC2159D93BC5D10129C7555294C7DC9EC6A73BDA3F71304D209F321C7802
            1662ED650CDEABA19B87AB3ADBD1DBD58ECEAE0E74D2E2DC924A201A0ECAFC06
            91839776E8BCE6C8535706769D3C1C19DB91EB89213229C249971B215669513A
            BDCA617377076F97D7B0BCB685A5E7251CCC27E9699597ADC869F01095493BEB
            1AD2DD5EC41306120120E137446362BA25456411852F184238468A8848241C8D
            88DD35B7675F5DDBC0DBB9052CBE3AC5C90AEF9508CA2639F0FC4A11838FF2B8
            371CC7F8D830262726D0D7D38D243D9FDF900D8122CAEFCE4377977B91807684
            921279105A8C4BB59A6860DC3CCD6065FB082BCB8BD8D95845AD52416B22827B
            A3A34420DCA67E54A8362F6B28B5BAD7A2BAC509C45104E2280221DA448977A0
            5F15B14E0BF722A9B617B344BE7FAEA178227B6884A3F1E33C663E6FC7970F27
            F1746A14DDDCD198BB03F341EAE273B0A55F57BD91F1464515BD76CDB294153D
            9384C93F6AEE625CAD229B2DE0E2E202479759EC9DE648DD5D628F08E560FF1C
            27BB26CEB753A21A4C93C8A709A609E41305E3BE5555B48D14D0DEEFC5706F12
            03BD1DE8EBEEA3A38376F771695DEEE7E12A6505C87302A2F3DADDD542E424AE
            F992AB880CD48C714B846398E8ACBE2A95B14B0A616175032BEB9B987F7988CD
            5761D1F8E7F193DA4856116DB590E83290EE888A6A2FDE51DD4D0B72473C8844
            32856422092F2F87F57AE1F1F14A239F480E73C7DDFDE3632CAFACE3ED9B652C
            FC99217F14AB576DF98235F471F2781CC3747F378607FB303430209A1F83AAEA
            4AACB70E9A067A38A22990E70D6C55C5C42F04FFCA0750ED1F9CE0EDE62EDEAD
            EF627B6B1B6787C78846BC18E86EC3F4C418A98F196187120AF8AE11C8F53AAC
            1B046213819082E004922F55707496C1F2F6311689745FBDD9C3BBBFD0CE3F2B
            8D25832D658CFEB18AA9E97E3CBB3F8E871383684F10A1F267E327C949DC90E5
            C7721689FBBAD7FB6584BF983B3B853F4C3CC610C510DCE1B85C2E092FAE934C
            19C7A717D83D3C10A5BFFBFBA44C361C9CADABA4FE6DAECB1ABF6B304D209F1E
            98C746A4A5809EF10A064613E8EA68457F670AFD5D6DA440BAD1DE9AA605D72F
            CD34983CDC40850CDFDBC2725CBA924B33C1C6B43D773286ECDB36EBFDDB1EDA
            B55B38BDBCC4D2E63636E85859D9C4DE6E8E7EE347241E4234E9432C1696B98D
            441CF1680A896818EDF4BB162290682C8648344A2AC52B93BF3CD46339C8E40B
            3820625ADBD814CFBBFCEE00ABDF4651B90A8933E6EF37D57B8589A701DC7F30
            8047B4A8F7F4B4A1B3AD4DCC3817A5C74A45B904E218D210D114A1200F1C8F21
            C7E50AF75F9BDE47169B9B3BF86E6109B30BFB3858AEA29233313863616AAC0B
            5313DC8C7114C37D9DF5B260DC42204DFDED1055584A81541D1FB2B468EF1C9C
            61717D0F8B2BAB78F3FA02EBDF0760552401C4BA2BB8F7CF0CF7A706F1747204
            D3C37D68A3EB15E0762BFC73E1E76DA899BEF55C0BBB7532A2A388CC567E5F9C
            C40C956CE744C29D8E2F735564B2791C9D9F0A15B27770889D9313EC6D97B0BF
            1426C20E4313C8A705A609E453826C9E4BF55FA26FAC86C1C1368CD02EBCAFA7
            173D2D09B4A56248C4120885FC72ADB16C91CA30545EC0ED9876A3E74E7392BB
            3E735CF94E31B960597094B9A02192C2D9529E76AF87D8DDDBC3EEEEBE980018
            A6453C9E2075114F8A9E895084944F88CF1D0F0A7510F61908D30AEC0D06E0F5
            07C4E2C6ABBBF8829EAF567178768EF58D2DBC999F2325408BDA2270BC94865D
            93CBB62F5C45FFC32CA61EF7E2E1CC189E8CF5A33DC54B6BA3A220409CBEAD72
            38805A67A54B2FEFEFE08B30F37A787D14AA744DB8EFD61EA98FB5F52D7CF36A
            09AFFE5244762F842029BAC97FAAE1D1741F26C787313ED44FA4DC8A1029258F
            2369C251636F259429A3FC64D43CF49AF0C5AA11815C647358DF39C2FCF2B620
            90B99765ECBD0D8B0A35DE81DE3255C6F41FA3B83F3184C713C3982005C91D00
            FCB6292BC9E89C6128EAFF51EB4CD37444470DE1120EC296F2F85265D9E23A58
            222F52A931911BC9958A38E3C50AA7A7D83A3AC23611C9EACA2536DFF885C1A3
            0C196A7C0A609A403E05C855C31F2B233D9847FFB883FEDE36DA1DF74BD3C0EE
            6EB4256388FA0D116A11E11AD1CB61D122E22E40B6F8195F5464CEDB71477288
            DF2B83D9FACB8947299341A11620FB0FCAA689B34BEEC7748A135AF8CBE51AA2
            912852C9B4084FC5A2110449FD78F95029112E93E5C11E9E9CE7AFAD7A297868
            4CF497E425212D2EADE1F9CB97D8582CE164A913664926CE799F48DB481E939F
            85313E3581997BC3A4403A100F07C470288FD865DB8220E5680F7776B92193CB
            B49872B2E28A84E771326522ACFD23ACAE6F63736B17DFBF38C4CAB7BC6B9B88
            AEA58C99FFE5E0B347C3981C1BC2706F37BADB5208F864DE88B903A8AE11889C
            D72E5FD996668A74BB6A7B8503EFD2FA2EDEBCDBC0E2EA3A96DED670BC98100D
            8446C046F7E755CC3C4D13818CE0C1C800464841C6035E22909A202C8708C4E6
            F6F2CD9DEFAEED16E4B82BF5D1D6C9CDB6E5E72C0BE9D4747AA54AB8253DB76D
            A9719FB24A15175739ECD0E7B8B9B78FE5CD2D2291531CAD1AC81E0551C9FC5C
            759DC6EF054C13C82700D1E95D45F74C1683E3610C767762A0BB0B7D9D5DB4C0
            B50907DD4890161E7784AC2DD58670A1359A9C6CE54AA376E84CCD27476317AD
            6EF3DDBCC76E9A8D01B144435873D0F396CA1564F3DC08318F2A2988803F8448
            3822C249A140105E9FA71E32930B9E5C78F9F35B4C2EBA653A4FEE34CB5D6657
            D6B6448E6076760B9BAF63289EC7D5FB06E25D254C7CE9C314298FD1B1318CF7
            B562A25D2A0FB1B432776AA2D3504EB62A75553BF62A6400A84C2B274F26AF2C
            AE606E71091B9B875878C570BE19158F0DB756F1F4DFFCF8E2B3314C8D0C094F
            ADB66444CC4FF740529264A9C6C2EAA8B092CDE44C744E20FC56CDF6E3E43C83
            772B5BF8617E0D0B8BEB587DE5C3D55E4C3CCE17B730F03F4CCC3CE8142EC633
            DC41B82D8908A9359F6DC94022118865343AC8EB2148B8D425DD85654852F588
            B88D8D4E738EC691231F9997948F479CAB69F32157551C73AB99B3336C12896F
            91123938BCC4DE760587AF03289D7B75CFC8EF1C4C13C8EF18BCBBDB6F2298AE
            A16BAA82B1C918298E3EDA19F7A1A7B343D890C4434104C5985651742B2C3A54
            A44A92874A964BA161344255EEEC71957CB55D12712DCF3989D0E2257D9DDC5C
            365FA0248954AB35915F904E2686AC80627CD6B821548F1B0471D4CBF257E0CB
            ABCDC4328C5CAD86938B4BAC6FEF60FEDD0A2DB05B587963E3622B5D0FA1F823
            5574CD1431F3873E3C7AFC10A32383E84987D015F2289B12773D77D4905C99A3
            E04965F113953FA8F0AE6D3AF2650B5B87A798E5DDF4AFDE619DD4CEF16A4214
            01084BF8AE323EFFF738FEF4F934268940BA5B53A474FCA204D92B4281769302
            719771B84BB9B882B6ACCF15562647A797985B5AC7F76F97B130BF85F5973194
            2EE40C107FC2C430A99D870F7B303D318AA9811E0CA6E308F9187C745D854330
            27906B36F2B8A17DF8E958F43998E263E583B204E12B05223F6E562FB493C977
            9910B344489248DC3689C88948AEAE707891C1CEEE3E563676B1B59CC1C16B2F
            9DAF575AD06835F2BB04D304F2FB046F988BB697D0325041478F178343EDC2A6
            BCAFAB0BED2D3CDF10138D7341BF57868A4409AE252D48F813301996620DF6E0
            CF2A1BE9C42BA8922475DB9D87217F67AB642D270243CD7172FF9BC9E5D3AE8F
            71950BB9A33200B2128AA14900A89791E3614DEE504BE7785E28637D670F6F17
            68717DB78AF577791CCC27442889C317AEA17BF20A43F722B83F3D8EC733F731
            D0DB4D4ACB10BB74BE30F2BD395721A2AACC711A791ED175EE918A8716D32ABD
            26AF88DA39CB6065F700AF5E2DE0F97F9CE26CD38F5A4939EC7A1CB48DE7F0EC
            FF6C2702798489D121B425E482EE1113CE1D558CE088901C634EDDE1172A7426
            7A321C0F4C937B883152576778FE661EDFBC9CC3CA3CEDECE75AEBEF2F90B030
            F56F063E7F368AC9B1610C75B6A13DCE875F79E0E7E126C859F26E519CAB271A
            04A27AD1D57B664DA148B865CCCCA9F7BD388E6BAAE89636CB67E47A89BB1017
            CA65E48A251C9E9C639DAED1DEF1293656CFB1B5522492E5B3E675A9EFEF114C
            13C8EF108C0F79CAA2673287BEBE3406FBBA4553E0406F17DAD2295A44830808
            EB0FD9512EF687C28644F562A8ED677D8FECA0B153AE2FB06E03A17AC9C64DF9
            38AF5FE512EADD14680EA538EEF3D689A429DAE1DC70AB55DFF09C4795879478
            282993C7FCCA2A5EBE7987B9D97DECCF065156BB737E32E9C12B8C3FB1313ADC
            83A989613C181F457B5B8B700816DDF382406453A478FF3CE7E38673F873185E
            1950B21C54E85A1C921A78C74B763777F0767617F3FF1F29938CB77E869C40BA
            A6F2F8E2DF3AF1C5B347181B1D463A1E4140A90F3E20CBEB487B917A384BE43B
            1A7558A26FC6F2A14CAB7295D4C0DED131BE79FE065F7DF706EB6F2CA9AED45C
            F370AB89C7FF57107FFA620A1344203DE924929100427E43BCA6474C57976D9E
            06EA7EC24D3E5C9230E57577F597532719D75885A947BA2AC9560AD363D882E8
            6D43365DD648519649155EE588442EB2383AE79DEB4758DDD8C3DA5209072B61
            9433BE7A03A4C6EF034C13C8EF0B62D8535B19BDF70BE8E98F60786040CCD8E8
            6E6F47476B12D1705898FA196AE11434A1FA00E08674DC70918A7D8BEA1C3550
            C95D64DC99DF8EEDD477B18ED3A00A5E6ADB50281C8EBBB1ADEF5EF9636DA7F1
            DFAF316BE37ACC5E05E545FE8327B20BA51A0ECEAFC46C8CB7736B58F8A682AB
            9DB0F2CF72E00D98E87F7C85E927694C8F0C637C6400C3FD3DC23158108734EA
            823C435B94F01A226C63D763FF3C596FD179544C1B05FAF1DAF61E9ECF2D6261
            6D0BEB0B05ECBD0CD7CB695D02691F2FE0C9BFB6E0F1C3490CF5F721190B8BFC
            074FD6FBE9F9B83DBC976488FC0A916332DCE5D990EFD8865F543B95E8BA6FEF
            1FE09B17AFF0F5F773D87869207B90AC4B89F450199FFD5B125F7E364D643582
            EE541C8990214C2D79FA9A2B4A8B19B81E30BBF17FA54E20F2B5191A097EA614
            91FB098A1266E6CE46B11409AAC7DAB27A8B87B4CA550BB95215677C84F101A9
            90DD436CED9F61678714E2AA83CBED80B241D1F83D806902F91D8116E6484715
            7D8F4D0C8DA6D1DF23EDC47BBADAE5A0A7B05FD4F63BBC4BD9920BA66399B04C
            FAE317F322983443B44D98AA9C53CCA8B0E4EC0B478D73E510CD676AE1A8DF16
            76E48E785CCD3461BBD6E7AEEF935BCAAA92224E5DC13482624ED332572714DE
            012FC2291E51469B2B56707295C7EEE131D6162EB1FD4304B5A20A25D1FDE23D
            394C7E0E3C7A348A87E3634A792549751990062B465D69F1859629E2A8576231
            D93DCF17C47CB98A4CD5C4C2F206FE4C6AE0F5CB439C2E8744877B936412FF86
            5AAA18FB938989A94EE15CCC8B028221BF507C911057075E1132E48D8541BF1F
            419F0F013A04A11B32E762391E942B96B07EE1D54DDFBF7C836FBF5BC2FAF3A0
            18200595F86F9FA8E1F37F6FC3974FA7303E3A884E5E96EC938ACACBBDAFF8E7
            25BACA7FBC58379F754395B09FD405528D48AF6077B896B88EAA61B4EEEB256E
            72D7018819264744F27B47E7D83E3CC50E91C8D6367D5E2F6D64760237CC3235
            7EAB609A407E3FE03D1E9D8FCA187E1CC1605F1F067ABA85832E278F20776805
            5F8B8930AA555AE44D71D87C04AB698ABC8298B0A7488127B839B198BC07C052
            2461C991ADFCAB540FB6F89DFCBDADCA3DF9A440DA89566A3221ECAA97261271
            6FC3B9EE0CD580DC33BB6A08664D2C8C7C31E4235AF980AA6CA18A8B8B320E96
            83C834F969F1F9187DA43E661EB4E3E9930778303E8CB616525EB46873875A19
            28F2A898BFF4EE923B71BBD138E7C86AAF7CC5C4199F274E64354F04F2D5D74B
            78F39F362A57FEDBFDBB48FDC57B8BE89D31C5EC9448388468288804299F7432
            4EDF07100EF865877F282C7E172662E1530BFD4424BC67A3C667BAD3FBCB956B
            D8DE3BC4ABB905BCFC761B5B3F4485B5BDFC9C1DF43D2DE38B7F19C4978FA731
            3ED48BB6781811E118C067249AA28787F10A2C438DF665CE4F2B915BA8C30D69
            C9DBD22B4BA8525B963C0BA75FA62CCF9A9ED55167C09562B6CC95480EFBC719
            EC1E9C6073670F8BCB47D87A4D2AE5909488A90755FDD6C13481FC9EE020395C
            C3F0971E7475B5D1C299423CCACB483D32514CCAC21284C149A026C8C4E12461
            C9E4B4C5A475395F246A745FCE287C175EAB597505C227E6D9CAB25D3CB62609
            43A814C7AA978032D56CE02A907AEE44290E713745423F057749A2139631776E
            9F5EA61DECB10F85AC4FC4D44B5781BA253C9F9CD83651C0D8633F1E4C0CE2D1
            C3FB62C2608C94578016578F52483CAD2DCC6961D71B0845B32463AE733B9F4C
            8E4CBE84F5ED5DACED1F61797D073F7C478B202981EBA3736F9CB3C716C3B1A2
            AD2642495E99C5904886C4DC9400A98F70C82BFA5C42C110A992A06C980CF1DF
            F985F3AF9788A4428A878F9FDD3F3AC21211D7FCD779523D1199FFE08690BD05
            0C3D6578F264029F3F9CC6D860175A23418444251D27444920C28A57F5F1384D
            5990C6F5658D0BDDA404AF7F024EBD7FDE9206674A854825E212881B6A1454CC
            3CA25A8E2B91226D24CEB3451C9C5E606F771F6B5BFBD8DEA2EBB85CC6C96A18
            6649CF18F92D836902F97DC11BA645F47E15E91E83162A2F0C93F6A32543AA03
            AE1C3869D8969A7EA7F21FC2B34A76773B32D04D8B855C5CAB450F6A79AFF448
            F238F0C5ABC2F050E4402CD06EDC07ABC254FEC3A96F468DA6D0493D40558F58
            394DBFFB89FF7EEA79E4C2447B5AAF29C6B796B37E942EC244849E1B2AC04128
            5DC6C41F6D4C4DF7E0FEF810EE8D8F60A02D0D9F9709F5E565EEFB3668A157DE
            50B65C1E0DD52FC177D99C50791514DF3DBF9E5BC49BA555AC6E1C61E505C3E5
            56E46FFB20B895BA579249202677EA7C2D0FC42BF08701BF971491CF0B3F29A3
            681A08C70C31FA36994AC83E172291339E885EBAC0CEF380543D9083BEDAEFE7
            30F22082C70FEEE1B3FBF730DCDB862427219E3C178B7B4D5AEB3397409ACF0B
            EABADDBE683B4D9F8DEC0E753F3D2648A1F1F149ADC1949F2F73A38DB632B7E1
            637E89C0B8B22D12935CE60B383E3DC7EEFE8998C1BEB4B18377B3059C1331BA
            CA4AE3B707A609E4F706079EA0037FCC142115BBCAC46CEBFA36F2E682ED388D
            BC43C326B651ABC309A5295ECD77D8AE9592784AD3F8D163DCA76A9CD1DF0FE6
            3613DAEEEB5D5F00F9E8DDCEA92C1E7EDE8987D3E398147E57ED68A15D3E7F2C
            0F5FF9205592D87B1BB2CCB86E206CC89D30AFF42AD38257247575400BDE8B57
            B3F8F6E522965E5571B119FD59F5F1539F47731A820FEC92D31455A9321D8154
            19E1749548C483644780C892CE83AEF9D5490D272B1E94CEFCF59C813768A1FF
            5919E30F5AF170720C8FA746D1DF9946CC2F43941EB198CBDEFFFAF028655572
            E38ADE7EB6F5FBDE989AC83346CCA897F24A72579E5B8EDC6CB8555A62A0186F
            3A5476333CB756E203ABF2459CF20987E79798DFD8A26307DB6FCB385A08A2A6
            95C86F124C1388C6EDB85E7AFBD3BFFFB9FBBC1F7082480EE531FCB086C78F26
            F1F4C17D8C88098311440CD4AB867818CCB165712A2FE715D34CF8F0414726B0
            79396BD974501261973C36F70EF06A76017FF9CF1D6CBC0C1119DF65A77C33EB
            705B1642E64F782597276CABB0108472B42AD72BD9426D7C842D485D7563E6DE
            18EE8F0DA2AB258E885796090BDB97BA4372E3B16E4975F367F7537FF87561C7
            DCAA3CA5339472717B74589302914AAE61A329AD8095ABAF2292AA6912899491
            C916B1727088F9AD1DACAFEF60E9791EA74BD15BA6536A7CEC609A403E71A864
            68F36A225486B7D19FE17E75544883D5634B8DDF79C2263C01379FE188FC066B
            1236D76ED5258C734DF5DC58DFEA77E53B5FBE7855733C9C76337405525B350C
            3D2B6170388C4733F7F1E4FE94D8958779D5936ADC1325CB6260932A4E550AC4
            B665F59958E4E86BD1B270450BDC0E1F4CB5B983C5E54D7CF71F591CAF843EF4
            272593F443DC9A2588F1915E4C8D0E617A74001DE9A81822E51379264B1088A1
            E6B1B817F6A600717E4A23B2C6C412F7ABACD49573D4999A6A6830D743587910
            388DF0A5DB786ADB6E93A24784B4B832A9542D14CB55EC6772583E3CC1F2EA2A
            96E6B7B039EBE07227486A592B91DF12982690DF22FE968FECE7FF08F962E409
            D644DE80EF7CDD724E9EA8F6454CF8C3965884B89F9561182AC96C349C7701E5
            256588B9E18128E00D282342551E2C5E87B17A821AEA2B535BD8EBBB62AE10E4
            798B3088F05EA2DDB4C787B2C78F122983CC611587AF81F2358F250789EE021E
            FC4B10D313BD181B1AA0A3570C560AF90CDA95B37AAF07787299571171B5E131
            E4F267297B14FA99085F5936760E8E31BFB48EE5CD6DECEC1F61F16BE0723BFA
            0B3E8B5F6B01E40AA48AF17F723036DA81A1815E4C0E0DA2A7AB0D295E28C093
            E88E23FA4C0C0F73DB67A4258B38AD465D957BE6A2B6C2517EC06E584D25ABDC
            DE20412A8E6BBB2CFF0FA86C88DB5EA8BEFBA9828826EF2F07D249A06C61E7B2
            205C99D73636B0B64A6A64AE84C3C558BDBB5FE3E307D304F25B819B557644B5
            D1CFAE518C5D735EE561704FA02C92BA6252396DF2FCD11AC22D1531FD8F7FCF
            2DC7F94857411A44085E8F97166F7E5F8F7065F570775C3A82818020154766CA
            05B970E75C831EEB51E6897C21E2F3D2DDDDAAF89961D47F277A511459194D49
            5E439193AD12F47CE688C7E7C7A5C9704AAAE0F4F8145B7367387B1B4435EB5A
            88D8E89CE01DE0ED7838392E876275B4A13511A30595890555F67BF0DDB0A966
            5DC88B22AA851C3907A366F0126122105A4CD73776F0FCE51C1656D7B1BB438B
            DCCB18BD5EA0E9FACA64F6F5CFA671534C58BCF657F58F239440A28A913F5631
            3CDA42C4D181D1BE3E741381B4C6424271F18A3BEE6DE6F3F146484BACED1EEE
            3A5C3F8D9B668E0D2281E892578D878EADDC811BEF81A9644E73B3A1D428EE60
            DC9F5F4AE47DA5C341B6069C964C9C5F5C606F6F1FAB1BDB585FDFC5EA7C19A7
            EB415472416823C68F1F4C13C86F033CCEEF8D54116B2F219C32E51024654121
            86FFA883894559F9503119EBF7D24E3C10A9C1EF93F7F1D222E3E34D677E43FC
            9E2FE8A1805F9088084D88E7F2C8C71BF23E7CF11704120CD1571966602A192D
            C845BDBEAB32027E8FFA5EDED350E5A486FA5E8E4F953F77F3B686DAF08A2C85
            C84BC8E4F649D5C1F6D915B6D637B1B9B989D325E062312212CB7CC6F9C8130B
            9F7F398947F7EEA1A7B39DC8238A389F1D0269D122C32DCD611665D5C2BDA26C
            3EF44A3AEEE6CB2672D51A5636B6F0EDF3D778F36613FBEF02C81F44D50C0E1B
            A1147D069D36E22D5E99D857556D96EA83316B4442577E5835267DB40A5ED48A
            7E997CFF072C887C7263D74C01BDE35EB4B725D1DDDE81B67402E968588C1EE6
            A5C1DC6D8097068BF1C3441E41FA6C7D016FDD7D80C335DB956E042AF2A43E83
            667A91E129A04E1BD7261BBA3B14BBE9FB1B955CF27F6FFDF9DCDB05DA14E42C
            864AA58CB3F30CB67677B0BABE85D5AD3DECAC16B03F9F44351FC0AFA7E634FE
            11609A403E7EF070538488A363BC88D62E2F6251DE371010A5A07C9E85C7E713
            0B859F76EB0122012F3FF8AE93DB6788DFF904E1F0FB7245C117161E76126EB9
            6A5C2D7F9C0881301586321AEAA1F9E0E423FA255CC34326950953E10F99D650
            BB7E15EA624D5F1DA33911CB5478A451F8E32E4342CD40E6278E69315EDE3FC3
            FCDC1C96DE2DE378CE4066230C7FAC82FE4717181B4BE1D9674FF18008841B45
            C6033ED1F76128DF26B153766D386CD98BC23C9240B8AB2C27105E75757E55C0
            492E8F95F56DFCF5AFB378F9BF73C81E44A4BB2F534D820F4C74F7A5D1412A87
            7B8959D50ACC4A0535B326ACE92BE52A4A74F03927DC1BAA5CB051B8F420B3EF
            174EBAC2C683A9EAB69F2594DB93EDFCE781580D89BE02921D0E5A5B03628A63
            2CEA473C4AE4118D20118B89B92AA9440209EEB81C8B10A944441F8AD7600DB3
            44430D0B533D226EF6411589359A2D6F2D98706EFCA8297C556F10756E397BF9
            7A559B149F1AAD5B285570787A8AB5CD5D2CAF6F6063EB00AB0B559C2E276405
            A126918F164C13C8C70DBEE34C0EF01DA78D9EFEB8E8AAE69DE5E1609008C42F
            48C02B42167E6990C8779BBCA4D3E31564C10984F71B0845A194801B8EF27894
            4A71BD990035EF9C29833D77F16F38E736FCAE94FD3957114D4975B7CF435882
            2BD447A8B2EB3DCFAEA75683409832F093B917BE28F18AA883928DD9AD23BC7C
            F10366BFD9C0F12CAFD861E8BC7786A14926721E7F78F218D3E363B478461110
            D6F0326CD54825CB46486EF92B8844E441BCC236BD46BF2B544DEC1E9D62E7F4
            9C16B12D7CFFF52A16FFEC47ADE0158FF5C7AB18F8AC80A1891486FAFBD1DFDF
            8B08A9B15AB9884AA9283AF42B952A8AA532CA44287CE609FF5AE6A442EF2173
            5942EE9CA15A84B089A9143DA8E47D2207C3AF55B5E815DE5AA29B861735991E
            55BA7B3B89F070242FE90D44ABF4F992824CD490EAAC229A0820910A137144D0
            D3D18E8EB61624E271249329442341659DC2BDB90CF5FF44DABB30F9518A3260
            49204C4E24843B5AEB273C0318BB9DEA845B8DDDE041F17DDDD75F6C0C2CA57D
            B855FE55A98403BAFE6B5BBB4201AE6CEE617BC1C4E95A5293C8470CA609E4E3
            85E1B3D0369AC5E07D86A1BE56F47675A0ABA305295A1042C1007C864FD8A51B
            2284E411EA40A80B4F239C259408DFCD1B8D9091C83D70430FC3517FC27261AF
            4F6DB8F9B7AA48C39D98E1FEFAA6B1EAB562AEDB5204ECD6160EB5C8A89D71DD
            11982F2CB4F0922AD8C894F0667D1F2FFEFA1AAFFF238FFC6110BE7005E3CFCE
            3131D58AF1A1013C9899C6487F9FE8F896FD108AE61C37B1AF6C3854B9295F2D
            79F29C2F62DC92FC8A76C12B7C07BC430BD8E636E65E1E60FBFB38CC924F84AE
            5A46F84C750323433D181B19C2C8E080081559B52A299032CC9A29FCBFAA9C48
            AA74D0577E9B134B8DD44D999EBF227E5715479108269F27A5428FADD2E299CF
            DA202E22C2A971E716E4CF03289C86895802B76CE47F6C4AC2CFD11F2632A1BB
            47BA2DA4072CB4B684D092E44A248E542A29954834847858AA94543CA63CBAE4
            702D51EACC1AB98DC62C43374465377D94CDF579AADBFD8638614A9534CED686
            DD649262ABD20D4E2655DBC455A184BDE373AC6FEDE0DD9A5422EBB306CED713
            7A4CEE470AA609E4E3045F10127D258C7D666164A413A3B4E3EDEFE910219A44
            2422424EF2CF5E2536D5AC27A9069AFEBC0D37D4D41C8A72C34CAC1E9E602A3F
            51AFBEC17585503F2F5191A54211CEEDFF7584ED45BD13B179EFAAD4869B8455
            2759D72A8CA90E6AF96DB150C0FEF109160F2FF176E300AFFFBA81D5AFBDA43E
            8064F739EE7FEE25E218C6F8F000468786D0D19A96213C34C5F5F9E128E5E4D8
            2AFDA1162E311657CEB4B8A0C5EBEDBB15CCAEAC62757307EB6F8B389E4B8B8E
            773E0A78E4F31CA666E873181A10C7606FAF3049947628CA44D296E5CB7C5A9F
            254C25A54F98F0192312A9F0A35A15CAA448AAA550A4235F40BE9047B1584281
            D4CB4526274260F96C0599530B977B11B10377D3378E4A5E98159E5BF1DD1A06
            E39E687C0265206A2114B19068B3D0D2E913CA244964D29A4EA1B3AD95AE572B
            5A129248427EAE4C9818B425877BB1C686C225106637D9EF371BBFAB7BD64FC5
            ADF26A2E16963D2362CBE234884864591C8F9C064F2F735928639797F712896F
            6CEF6171711F1BAF0D64F723DA80F12304D304F231C241B8BD8AA13FD43075AF
            0DE3237D181BE8454F47AB30E60BA9C4B7CC5DBA259A2A415A0F17B9F3362CD4
            C3386AC893ECFDB8B18385A1CA6B1B890877C172DC7AD07A039EFB18D6180C55
            972E8E1011D6CF3520D66D4AD442C35F430DAAE2A370F94C768B16E5ABCB4BAC
            ADEFE0159FC1B1B1879557591CBE4D209CCEA2F7DE311E3C18C6678F66303CD0
            274C236391102D80860AC7304590AC6E37EF5612B906B2BCA9BD22668C3838CB
            15F1C39B393C9F9BC7CAE211B65E44513A97BD1F91B602EEFFB389274FC63039
            3A82BE9E2EF4B4B4089B766FDD50F086E8AAFB80C999F0163799542EC5E50A91
            089145A952448988AB582C1069945128D770952D933AA9214FE492CB6691CD95
            50A9F0C7494F324E40DC9FAC90F3E16C258A4AE67612697CB00E7CA11A621D39
            A47A4CA4BB7C686D4D08B2E59B91743C81B6640AB1689008318004A9AA30F7E8
            0AF8D464C8EB65BAEEA6C171F35A759A31EAD7C0B9A68E1A25E26E47BBFC19BF
            2AA6B095B11DD9C4C94D184BF45217F4596C9F9C6277EF106F1797B1BA7C8CED
            573E640F433F2161353E149826908F0FBEB089EEA7A43E66E2981CECC3E4D820
            C6FABAC580A2A057368C89463DBE59671E15016A54C908B8E6448E9A73D15425
            03F77E526240AEE69E46AE42E1A683AE5B8E2B1F8F5B422B129C406CD6686273
            EFDB3C5A0A4D0F7754084BCCE5E0A1267A0D1EFE393B39C1DCBB657CBBB08CB9
            F523ECCE05913D88A175E41003A3453C7DFC005FFCE1899834C84D23C3B4A01B
            EE82C564984E769BCBB97C5C3D09CD65CB3261EEC252A1DFF1F25D6E0FFFFDCB
            D7F8868E77DF1769714E893C0447A23B8767FF1EC41F9FCD606A6C18EDB4F8A6
            2261F1EC9C403CCDDE2EECC797455E7D47AA125EB1C5C9C0ACC1E46694442832
            CC650AA7E1326DC3AB26132AA4C0550A118C502C628E7C1199AB1CAE720564E9
            E76787168EE7B94F96CCD3C89A81E6E47C2301C10B31BCF4FF2ADA51128A2499
            36904E79918806D0D992106EC12DE924BA5BDBD0D6D6229449381012A5DC8DF0
            957C276E39AEFC741B4AC41D3F653711883B91E4C6FF2C48F23095A126FF3FC2
            BDB3BCC283AC444479418AECF4228B37EF96B0B4B68EE539EE09164635AFF321
            1F139826908F0BA24C73BA8091C7410C0FF51081F46364A0077D6DAD88F02A1A
            31FC48BADE8A44336BD2033733D475932A7717A9FED89BD73B37BFC16E8F315F
            B35F07D43C905BAC38EA155850D6DF685A38AED7E4B8667C32290F313FC45195
            5CFCE7A22AAA54C1DEFE2E66E716F197974420CF6BB8DC49D06EBA82FE07A718
            1C0AE3C98319FCE1C903F47775CA100C7363F84D17C17167B23785F678A8494C
            1AA4C5AA6AE28A76FCFB17193C7FF9167FFEAF25AC7CC33BDEE5E8581E0EEA99
            3EC597FFDA837FFAC35322901152816152811E116E13BB74D76FAA7EDDAFF7DE
            DBAA48C025923A31A3E1522CDDAB789E46B43D8A3C08CFA5F0647C818E1C11C6
            E55516994C06179774903AB92A14717A58C1D599251C7C79AEA59431C41C72B3
            6888F09B3BC1B071420E3C3E0BDE80057FB884785B09BD230C6DAD7152252DE8
            EDEC440F1D9D743BC9736DA19028FFE6869486D15490D0F4F95ECF87341128FB
            D18DA6FF58528188DC14A4C7967003E0238BE909CA746D0BC52A1637B6B0BCBA
            81A5956D2CBEC9E2788993881E8FFBB1806902F978C08DF65203394C7F014C4F
            F663727814233DDD68492590A0DDA0183F6B2B3F275EA6CAA7FE35ED787FC21E
            0F8D7B183FFACD5DFF0CD96D6B429D409AEE87A6BE807A28CC2DBB928B3B1F12
            651B720A200F891568079AC964B1BEB54E0A6405DFFCD72196BF0BD1826820D1
            93C5D4970E26477B718FD4C0D4E820FA3A3B10E085046EE5156BBE220DCF5811
            BAB3D54C72BA5F8954D765AE8CFDB31C960F0EF1766115DFFE3F47385CF0D5DF
            4CB4238389CF0AC23AFD4F4F9E627A7818E1881F7EB1DBB7554EC8B87E216F7C
            200D2FC3860293F901E3471750F289CCD9708552AB99B423AF89FC48519508E7
            05A9F090578988258F1C0F7711C1F05CCAD565011767A45432A4E07649B1EDC5
            7E2277203F7DEE4610EF2823D96BA1A5C34FC491404B4B0AEDC984C895B4921A
            692565928A73FB792F7CEAAD7AD434C3FA44C5BA0296BD3775531BF131CBF9F2
            4E13C118D7FE5F4AF5C9AF8723235C6213C167A3EC9F5E606B771F4B1BDB985F
            27327993C7E17CE20EA6961ABF069826908F033C69CE27E90D3DAAE0E10C91C7
            E830C6FBFBD1D3DA2A060FF9996C04734C5AB4F8AC07EEFBE16B2C5CEC261B38
            376E3615EEB0A63FDCFAC6F98669ABF3DFFCAFB89540D020906601E412873B6F
            BC11726322ACC30984EF3E795F46559474567074744A8BC60ADE2DAEE0E5D739
            6CBF898AC7B58E64F1F87FC6C4BC0F9E381FE9EB42574B52247F3DCAB244C6E7
            6DF7C24A1F27750D0C5B26BDF9591468C13ABB2C61EDF00C0B3BFB5858DCC0EC
            FF7B85F3359FF8BD1C537B89079F19783C33893F3CB88FF1BE7E04833E782CB5
            001A6EEEA8E9FADFC6E84DE5AC373F17D7B0502497EDFA8754CF41718B959A65
            A15A5309798B279C6D5122CC7327F91211493E4F0A2583F30B3AFF8B4B5C905A
            D9DC2B617F31805A89AE46CD11531BF91027EEA0EC34E54D84AD0D299240CC44
            3C6D21DD6DA2BD3340AA8414496F0F7A78CEA72D85CE165EB5E5178E055ED53F
            247B47E43447377F26AB776DF139B80753E375A52DBC1C16D64C9FF5E1BBCA0A
            47F4B6D33F57C5120E4FCEB14624220864750F4BCF1932DB619D54FF08C03481
            7C1C88761431F4B480D1F1363CBA372112C33D1D6D688B466977EDA11D9FDCF1
            F2214E621CAD9776BE7EDF8F9B7CDD58C9CD48BCEAB3909977F731376A70A1EA
            FADDD2D75F88660211CF55CFA1C866BEE650982410432CEC42812877DC9269E2
            E43287CDAD1DCCAF2C62656D1DEF7E7070BC9416E1BDFE279778F6A7413C9A1A
            C7C8601FBA783E221C140B995735303ACC693A27C3351D97AFC967A298552207
            2FF2F47A874719CC6FEC62766B1B2BCBBB58F98B892CEDDC3978A3E2F017793C
            9969C5CCD42491D62806DA3BE0E3562F96224AC3ADEAAA5FE41BA5AECECF5EAB
            C6F580240FDBA987DBEAB923A612F1B6DB1BCEC37C861C1D4C070F5FF1663C4E
            22E75757C21E8427E08FB3794190854211852CA994731BC51CBDBF137AEFA741
            98A59BF904595C116A2DA2633487B6DE103A48DD75F1E3FF67EF2DBBE4C8B62C
            C16DE60CC1CCCCA190142148867ED5D5DDB3AAA77ACD9AF99DF36166D5D44CC1
            7B95280E299899199CC16CEE39F75E338F502853CA54A6DECBF69BE9720C0783
            B30FECB34F75051A457452511AE506C5924858362672ADC996A943D5C9CEBFC1
            A1FE1A4A8B4B6A68D9D7B690FBAF3B8F1D708551489BEC2226805080C8DCFA96
            381E563139B587E5273E248E0228AE0FBB8C22807CF84586B1653486E1D152F4
            74B761A0B313CD4A92231AF0337878B8162E2708722F037584077C574E3E552A
            7E635E4ACFA5537F5210B6B827EF2F050FE72D5190C252698E2BB3D00BB3E786
            140467DAAB923DB948A5B9A16F9628B573335858D8C1DA7839E2872588D6C7D0
            F33089070F6E63EC563F3A9A1A5149AC3461D0292AA3B9E91E4336ACE92CBDCD
            1D21260F8A629B4C0092CD3180C40580AE6CEDE1D9A48872E657B0F0EA04DB2F
            836AC0918D686312B7BEB4F060A413C302D47B5A9A50278C27CBC8E45477BBA7
            80C0F026C030AE871D7A6FA8BF711AEC5CD910591B280442B97F6D15DAE50D09
            BE528EDE6696562693E77A49229140324D29AE0C2EE3299C5F0A50393EC38900
            9693B30B713B8EC36D6AD28B703DC1CE1B05DEBCFC3E34F82A5A9341B4CA83F2
            1A1FEA4544D2D956CBB59186DA5A392AB9B404616A5EA5A6445389613A19445B
            91370C97A1A728E59A9DA68F45536D02B762663B910AD743B216CEE249ACED1D
            080059C3E4E20AE6A78EB0F12C84CC65B11EF221975104900FBB4818B1A23386
            C10701DC19E8446F6F075A1B0478940B2F2FE8E3BA070188F4ECF272D635C052
            1C0C22B8963AD26EDE6BEB861C4AE172BCDD5F1F8138D9ED0200710D8A0D2D9A
            61196A5091F85D1953A6558E6371ACAC6FE2E5C4145ECDCC63EE451E47CB559C
            6669183E46EFED30EE8FDDC3FDE101340B23160EC8BE0FC3D20062C80E68E846
            35F32A8090C5A534A0B05A17390333CB6BF8FEF9041E8FAF61E9471BB183A0B3
            89CA5BD2CCBEFAF4FE00A7145BC9688642BC3F8CBCDC46B6F75AC9DC28DC1A6F
            D848376F7AF9B41EF16BE997AB91B2865B35B00D38751DCB76290ABC3D051050
            773BF5A47003A300142ABE1F09F038383EC2D1F12983C9E1E9390E7693B83832
            908899489CFA911417CD3C738E4FAF2CB857B6C5D07B3780A6C62A3452A1BDA1
            817B49AA281A11116038E885DFBCD256E816D83511A320D3C7A9AD02A6D695AD
            60A83A90B89911DB839A3D2553EE122B1B3B985A5CC2FCE22A169E2771301756
            9DEAC5F521965104900FB778BE43531C5D633606FB9B70BBB71B9D9D6DA8AB28
            4334E44780D25490DE996653B271A793D173136BCA356085C0529830B05FFF8B
            F7B6AE0288CA87EB67D4E83F9BF3DFD2486900E13911E27E4618BCBDD3332C08
            E3F072721213D3CB587E1E45FCB81465CD97E8B89D4577673D46EFDCC1487F37
            EAC576A26DC4004B8C2835A742A7B0B409CBCBC496FCBD6AFB91813D4A643139
            BF846F1E3FC7F7DF1C62FB55C81D6A24DEA3AE2F892FFFA1069F3DB8859EF636
            D4948A8890A9C2E2732CC522F3A8E8CD940D8BAF6F50FBA737964E7B29AFDD49
            FDD8D7D81186C7F9330D1C795C252CD82AA2646FDEB2A538A5F0DE93C924CE44
            547221C0F9FC22C6F591A3B3734E779DC712383A8F095049606B9E46F69648BD
            AE6BA92D924DA9EC48A0A13B8FBA8652340827A7B1AE4E5C6A382AA92E2F4109
            D5EA4C4349A240F6C8A08006AE5299CEEFD1CC3F2D7972C3264A51C44D9A65E2
            B517E90C760F4EB1201C8C85E5552C2D6D62F16506470B25AF015F71FD3ECB28
            02C8875B3476B6EB7E028323B5E8EB6AC3803052CD4D75A888861060C911796E
            69960BA7356C4BF64C989A87EFFEFB13377F977515B06C8795C5F7EC7C01D5D5
            C3462ECFC6DEC3C6252E3CCC8B780A5B07FB985B58C4ABC9694C3C3FC5F66435
            036DF3DD53F40E97A3A7A305438383E86D6B46654998B793A3BA2B793CCEC86F
            DB92B50FDB61D9AA6F68D1D4411A6A14C3E4CC1CFEE3D14B3CFAD70CCED6DDA1
            51A65FEC9B87717CFDDF7AF1C9E82D743436B2C22FEB6C510CA5532E5A81D078
            1380BCC576730AD03AC628A05C5FDB9BE4991378E4C81873B4683A58A3819B29
            DE9634E05E5BD656B25C88B7D820530FC9E9A5008DB30B9C5C9C617D77073B07
            07D8DE3AC7F69C5700B61F99A4476A73391222925410AA48A2A225819A661F9A
            5A2AB9A9B2BDB911AD8DF5A8ABAC4094549085B7E3171796D3D7BD462CF025C9
            0B50629DD4FBE1FEEE9B8F26EADE27BA7ADEA4615F162E2E53D83C38C2DAC636
            169696303DB585A5C701C44FC228CABFFFFECB2802C88759A65F78728309DC7D
            508EA1FE2EF4B637A3A3BE1615152588F83C32976FD96A04AB30045EE9A99310
            1FDFA7C2BA615E0590AB57BFFBBA19401CB3E6F6364AC1150120B2639D0CE245
            2A8BC353620E6D6176610953330B98FA0138DB28873F9241DFA771DCB9DB84DE
            AE4E747775A1A5BE5A18741F1771C9869B8A09240144D657D8D84239F3B6EBE4
            E672164B866C1C9E70A7F3F73FCC60FC2F1E244F5451567C51AAB70C7F0E7CF9
            D5183EBE3D84869A2A0485D1F3AB68D0B46547BBE551AAC3EF0420574F395BD7
            A36CDDAC07B88A51EE9FD876016B4ECD3BB7AF060A059116A5D972CC3863A0F1
            7895F617457A1662A914CE4444727619C7DEE1210E28C575728EFD432AC2C771
            7A9CC6E92E98EDA47B62F4DEA56337549115115A0E6DBDA5686F1120D2D284C6
            DA1AD4948B68B124C43D4B21AF87D35A1E45EDA5815EAE8EBC9AD7AE00C6FDB5
            0A60F88EC99122DD27D999B4B899CEE6712A007077EF108B4BCB989E99C7D4C4
            29365E954B6997E2FA5D97510490DF7F51BF47497D02DD1F59181DE9C6C8403F
            BA84175757164520E861CFCD5453F9580090EE7BA552AB06106A60F3158C2C75
            DFFCB5477EB7A541C22D95BB5C7FDB19856BB3D74CDF2F67C879E4048C278934
            B6F60E58D27B6E710553D3AB587C1C11463D8268CD1986BFC8E1DED820067BBA
            D1DADA8A9A8A522E9E137890D9E0991F5A0158697E31A90985DEB9AC1DA43239
            ECED9F6099270FCEE3C71F5630F75DD8998447BD118D778F317CA70A9F7DF400
            F76FF5A3A6AC5478F3167C941AE27E1C65CC3DAAB9D261DFBECD96BF014020EB
            1FDC9DADC60CBBF5AC023E9796AED1D233508CA50280D475083B9F9520020920
            AC40AC46F712F32D21A2B038093B8ACB453285E3F3180E4F4EB1777482DDC33D
            EC6D1F616B2E83A3A55264E3BEAB4D89E23BFA2339D4F4A5D0DC1B406B4B35EA
            05C87635B7A04B4487A5E120A2012FC2C45833E148A2D8BA0EC6E02115971DFA
            AFADA2C7826DA8A9BFC49ACEA8A643EAD8A78EFCE5D5754C4CCF60929A0CC73D
            385D8C16A9BDBFF3328A00F27B2F1BA1AA14DA4653B875A709237DBDE8ED6C47
            3375FE12ABCAB499D142F96B4B5B3F26DC4B89089EA0C73EBC00106D600A25B5
            3F640A4B15CD1D1AEF1B479C4ABA4E563C9FB3E440A9C358128BA4823BBB80F9
            A5552C4C9D636BA212F98C17D5ED0718FD22804F1EDEC7AD813E5457D52012F0
            CAF4954A93A8AA8A241AE8BE035BFAF37968F68FC9A0124F67B1B1B58BA96561
            78E617F0F2C51E569E96490011C62C529346F7C7710CF435E0FE9D3B181DE841
            5569949BE73CBAFBDC56456DD39D7BE2328E7EFE1870AF8D820C8E25BE5F0EC0
            751243A118484114C288A57FA7444B4D8290633FF2DCF12DA3328F0410B51D08
            B84520822C17A9894A6D232640FC544466FB4747D8DDDFC78E00F4DD5D71BD21
            A294752FCE7722DC4B52F83B3C7E0BA58D49B4DCA2DA4809BADBDA582FAC5A00
            7C9DB8503A3648A3850DB7B8EE16CB7561EFDA71E21CC81A36E5B8E12C24F59B
            1C0F522AD8D9D9C3FCE232E6D6D6F16AE90473DF78912E527B7FD7651401E4F7
            5C36BCA12CEA072F70EB4139EE0EDF427F7B1B1AEBAA51190923EC910AB772E2
            AAA6D6EA662CAD46642B4D53832390BFAA1A88AD073729EE90FDBA2184EAC066
            860DE5E62DF9BBF6CE6298989AC5F38909CC2E6E636D3C8C8BDD1204A2026C6F
            1FE0EEDD267CFAF1470240FA110D87B8E7C34F51985207D686C9CAE79D46454A
            93582A0568A9F1BA042617C92C9656D6F17C720673CB02AC662FB0F982E64E48
            E9F6EABE04061F7A05B037727478ABAB5D004809D71348468623109805BD37EA
            B719F62F88400C47E8512240EEB597D8DA4377840B55915DD5C59C97AAC84E06
            2D123A55C91D1C0318AE5E95ADE4439846ADCA1024F6181720727119C7D9455C
            80C919F6F6F6B0BDB78BCDDD332C2E67B13B15462EAE0B3FEA17B0727402F503
            19343795A3ADB18E470F74B634A2B9BE8675C3427ED907E2D5F510457D96EC65
            95762BE83ED57346F46DFA05396E93319891460CB3B3D3730172FB5816CEC093
            A575FCF8AFC7389E0917A5DF7FC7651401E4F75B9E4016553DC7681BF4E1D650
            97304E43E86E6A42757929A27E0F335864D1DC6203205318CA10327018FC2F03
            884D427E2E801886ABB9A4D78700106D08351DF5263AB056544A73473581480E
            EB7B4778393183671393987A250CD764157222FA286D8C63F07E5C806D071EDE
            BB87BEDE6E84037E4EF179A998EDD163582568D90A40F4085D4B79E796296314
            3242A7F12C66E616F1E4D524CFE25E9DCB606FBA82A31DCAEF378D5D62E45E39
            FABBDA58FBAABFB51165E188D421A38B7A6FE81A8FE91AC35F92C292DB4E6DB7
            EBDC2A878570350AB9914E6799054F73C253D6540C3D07505F68392224F2D3D4
            F02AEA74A71A11A5F962F10C0E0E0FB1BDBB87D5ED5D4CACEF60733E8DB30D0F
            52310FA7B574118640245C93426D57024DCD3EB48B6DD6D7D9C10DB18D359528
            8F04E11551A34F6D43832337D3A57B3BC789AB5AE02A1698D0228DB6AD8110AC
            6A7C22406E6DF700DFCFCEE3F1D3656C3C3311DF0B155959BFD3328A00F2FB2C
            43004245EB393A479268179EEDF0609F304E7D68A9A992F21086547695DE9832
            BE051DCE36DC72B4E6E8B8037FDC71B21F32027153325681248AEA9770EA2386
            545F05C9A81BCC0A8A279258D8D8C3F8E4149E8F2F60F23B61040E84C10E0963
            7E2F86DB0321DC1DE8C01D11B1B5B5B5B2948696D1903467EDB5DA4A79570397
            D6C002776ED3F7CA88078E2ED37831318D1F9FBDC0CAEA0E36A64238DF2CE11C
            3FA564DA1EC6F0E0B306A60AF7B4B7A2BDB60AD14040EA3F11DB4BF5AC508688
            6B159E770590D7B79B061025BA72D311A4FB0BE5AFBE46D7E602BC7DD5F3B6C4
            AF6677E34A6DDF655599EA360186D42EE619B7F25823AA73C6C6D9790C7B8747
            D83E3CC6F2B10093FD23ECEE1E637F3789C3651F62BB1161AC3570D94C78286F
            8EA379C044776703AB0550C367B388B22B2AA2C2510A28E283AD28D78A76AC8F
            1F0EAE68BEBCAD52718623F4693BDC74950C13AF496733D83E3AC5230120130B
            4B5826D5E609E124AC958BFD530491DF7A194500F97D9657441FEDA3A7181A8C
            A2BBAB0303FD3DE8686B4375499407F9B01020BD5031525E2FC86A10714F3AB3
            E0B9EB373F4C29D135843749A9182A65A28190002491CEE2E8F40CD3CBDB9898
            9EC6B347DB587814660A69B82E83BE2F6C8CF656E34E7733FA7A7AD1505F0FAF
            9EF9C1664F0F39D2797FDB8940E83AAF195F74B1F2480A63B97B9EC2A367E3F8
            EED133ACCC9EE360AE12995880DFC313B0D1FD490A5FFEA90363C3FD6869A843
            63791421AF8FE1884D97A1147EF3CA437600E417C247610AEBA66D571879FCE4
            FB5CA564E50DAA6F484FDE544CAFC23846C7AF9245ACE44650E08588A8249DCD
            E13296C4692C81FD745200C82156B736B0B9B583EDED136C4D06714E828D0569
            236A3E2C6DBD44735F1E5DDDB54CBDEE16914873631D6A2BCA10F4F984C32447
            2817D6EE5CA5027945CE80691A0E9940FA57961A8AA6224CF19A13F1FD2637B6
            B0B8B1CE0CBEB98903AC3EA9403651AC87FCD6CB2802C8EFB3FCA11C6E7D91C2
            C35171421115B5BB1D75B575C2B3F5C939E4B64E30484FDAD0B45067B99DBBAF
            777F5C8D403E1C0FE5BA2174BFA59E44C81DD48ABA9916372E12296C6CEF6272
            710D3354D07E74868DF1520EC42ABA3318FE3A82877D8DB8D3D180D6A6665455
            56C811BD50DEBF9ABFCE597DD3543D15AED1A106345D0DC8096F3546B3CF4F52
            F8EEF113FCE5DF26B1F8C887F445C0716F0365690C7E9DC77FFA6A18F7860750
            575581EA4890E53A4C953AA4C8500288E16861FD7A00D1AB1040AE1459F0DA9E
            2DCCFA3857EE6B083CF24E3B65E1D163B9912B746DC5E34E1BB4DDF7A16F4332
            29E97C1EE702800F8ECFB0B6B58D8DCD6D6C6EEF6073F3149B73264ED76972A2
            5B1B6171D0C64BB4DDCEA1A7A71EBD1D22926B6DE139EDA4A755E2F721681ACE
            F16AEB7E11554BD24DB3A6A1214FA91A5896AB98C0EE838504EDD3D30B6CED1F
            6062760E2F45143BFF3C8BB3CDCA622AEB375E4611407E87254E8892862CBEFA
            2F7E7C76A70B9DD430D8D2809292087BD350350F7EA9F2AAE5097FD5787031B1
            6010B9CE1BDF68B63E088A1402884EC528F3550020DACF4C662D1C9C9E636179
            052FE757B0B4B6C69DC5DB5395FC7CED601E63FFB51A9F0FB661A4AD1EB59595
            3C38CAF4E8598306DC81592E03E90A80D0D634A55E543A9DC2713C85F5C318BE
            7FFC147FF997256C3C8D229F71BDE768430CA37FEFC3D79F8E626CA81F956551
            9405BDF0A9CFE36CBCAE81586ACBEB7686F70020B6EDA630AF2E39CBDE7A3DB0
            73533BD79EB0EC42D9424B1D277A0FA817D9325DA469C1ECD9DB5A1BCB62D6B0
            A16A1549E4784607F5EBEC1E9E706D646D670FAB9B87585F48E1603E88F4B9DF
            AD8B8848A4A42E85F6DB16BAFA2A44C42D2391A6FA3AD48863BFD4EF87D7A344
            16AF2A995CBB76655158705277B6AB438EEA6827E91C8ECF2F0580CCE2C5AB29
            CC2D08709B2EC3E55E141FD2A5FAA32FA30820BFFD0A37E4D03A66E24FF71BF0
            517F375A9B1B51555506AF4F0B29C9E2A916423494ECB901E34A9A8ACD979695
            82E1D448DE68B67EF7F34601887DBD106C2AA97809801A402EC549BFB1B3CFA9
            ABF13961CCB7F6B03113C0D14A15BC210B6D9FDAB8FF6527BE1CEAC4AD966A94
            84230806028A75E50208D39A0DC3A97F380002020E93231E1A291B4FC479F2E0
            E2EE197E7C328E6FFF69177B732127FD4285DDEADE53DCFF5315BEFAE43E6EF7
            F7A02C1A4489D750DDEEAAECAC00C4B094D57B0F11885BCB80734C5C7D91E1D0
            B50BB7F64FED0914346FC2D0B70B014475A98BC88CD50D3C221AF678E498590B
            CED85FD394CD9A19AAA970DDCAE6C8F1504423EBD4BBB3BE292EDB585BB8C0DE
            4418A95357E090A2E9707512CD0349740E5761A0AF133D9D6D68A9AA444D2482
            5028C8EAC6323DE532B0AE4FAED1093679F0D8EE85CE1CF19D62E2775C263398
            5F59C1ABA939CC2FAF61693E85AD893266D715D76FB38C2280FCB68B0C61CB67
            26461E36E093F6468CB635A0B6AE0AE1B09FD32BCC56A2E8C32CF0AA9C7F6D55
            DA94F3BDA5735A90D6F0148C157D8317FABB2EE5FDDB5700C4FDBE1C5B19928A
            490F9F2412585CDDC4B3F157783E338FAD95047666EA90890705E8A6D0F77711
            DC7F388CAF87DAD15F578280F058397D654B1A331936D9AD6FBB3339F8773B25
            59692E99A29AC7793C8EBDE3134C6F1EE1D1D3293CFAA7339CAC079DDA0151AC
            5B47CF71EFB3367CF9F01E867B3B110D791131A4A6AFA1B6BDC1FC2F4D97D53D
            263733CEDE6AB301AE017DE35B68FAAEFB37F27243CE52BD8D69C97D223BE45D
            450057D2DF5611884C74994C69F34875007EDA252178D4244CD9156EB2CCFA65
            228D9D9373AC8A28649100647B17ABD3716C3FF5239B28D0D32275DF920C5AEF
            273074A716DD2202EF131178674D2DCA4BCB10087B40B4889CFE9DAA67C4010D
            052006E028FDCAB9299A98610A70131166CEC2C6F63EE60478103D7B46442133
            8F0D5CEE478B3227BFD1328A00F21B2E717497B66431F2DF2A70FFDE0046EA2B
            D1535D86EAAA0A6E8093F31DF29A4A241933B6A4371A5A324851750DE57D39E3
            CDB9785B3897FAA6CFFF7D7FEEEBC5E0EB4B7EDFBC525A3DBA4C607A71158F9F
            3EC393F165AC4FFB70B957C56F51DD2F8CCD57B5B8FFE02E3EEF6F454F65D89D
            C7AEB71173972D5958852A68EB591A6A69634833C84F63316CED1FE3E5CA1E9E
            8FCFE1C5BFC470B6117452EFE19A246B938DDDEBC5170240063A5B11F69B0841
            CE3594D2B76E0157FEA48284CB2FAC3F692AAB73FBADFEC6EDF57FD39BF2D6B2
            34F468BD2D386022BFB64E09A9EA8BA495394D9839B55D7DD4C3A46A123971C9
            8A2885F4B5681CF0FED905D6770EB02DA291D9C5758C7F7388B3A5A000118F9B
            CE126856D973868E3B407D4315EE0E74E34E27CD97AF66E913720C2C951234B4
            1C3F37889AAFABFB325D5B1D07DCBD2E9B0BE9FB4A399C1D11816CE0E5F40A5E
            FC708183E512AE57155359EF7F194500F96D96E9CDA1B4FE128DDD26C63EEEC2
            C70F46D1D7582DC2761F02D4C7A0B49AD88B32B537E9CA3C38D446650CF9F58E
            C4B75C4E0DC4E1CCEA273ECC6FD6F5075872B21EDF35B54150918730B8C4BEA2
            B915E4BDCE2CADE3F9F3713CFDFE08DB93A5E2EF3CDCD9DCF3C0C2D048370607
            7A71AFAB092D1525053F5137BCB835101764DDE7D8089261221A2F15804FCF30
            BBB481F1A53D2CAD6C63F2CF099CADFB793F98BE3CAA074FD135E4C1DDE13E7C
            764FECAFF656044818D07647B01AAA16253DFFABA287BF340271B6DF5BBEEA4A
            AAEBC63F72A315A3F0B5D73FA9A0714F33A06C5CED17E7D9F61C8158B2FE63B8
            911D5DD2623FC7D2591C9C9C61FFF80CCB1B9B3CD9716DF10C1B535EC4F65D91
            436F38839286342A3B0D8C3E6CC4DDFE2EB43536A2A5B61AA581200B559A7A18
            9AA1E8C7922921EB396AFB12A850FA902351D5FC6479E4DE49A473D83F3DC5FC
            CA3A9E4ECC607C7C1D2B2F224890D86271BDF7651401E4FD2FF2B6CA9B8FD1D4
            17477B730D46FA06F0706C4C9C2C95C2A355233E2185944C95027168546F340A
            3FF179BFD270BDAFA5673EF0443A25BCCAF501D3E61A84ACD59A48502FC6790C
            EB0787985FDDC4F88B698CFF7B0A27AB611EADDA7CE7024377CB30DCD78BEE8E
            560CB5D6A3B6ACC46920B3752A467EAA4CF5D9BAC89A674A2AF79BA8C15BD4A6
            405F87A6DABD989AC7F3F91DECEE9D60FEDBB400101F6F765F388BA6FB27E8EE
            8E6278B0179FDCB98BBED626D9EDAEE59A7473A7326A8E47AFA6EDFD1AE47EFB
            5D6EBFF3F1F1CB97963854ED86AA835C7F0F0D24D45B43351152F8DDD9A79AC8
            0616D7B630337982B51761A4CE030529241BE1C60C86FE8B0F23432DE869A374
            56331ACA4B516E7AE1651FCA62A783B02CEFB158B59969D8AAEE45092F8F2D25
            F5B5AC3EC923DB264546720CEEF2E6369E4FCDB034CECC8B1C76A6CA8A1DEABF
            C1328A00F2FE97C79F41E3AD7D74F485D1DBD18EA1AE1E0CF7F7A2AE2A0ABFC7
            E5DF1B0EF3052E80FC82F5D70220D062783ACDA61D740520A4BD4405E8CBAC85
            5DA2836EEF6156189A572F16443440C39CFC08A831B2C3B71B71ABBF1F5D1D6D
            E8AAAD4255D8CF006239464DA7C8E4351B14C8DE01D9D3A052845E131943CEFF
            D83E38C2939733783ABF85DD1DE12D7F9F476CCFCFDF355C23C0FE610C9D6DD5
            1811510FCD3FEF6CAC87DFB80A20CEF6360BF7D5AF07106713BEEB2B1DCAED6F
            741A3B29AFEBFD29A603E364DCA9B0CE3D3DE7E7D8148EC1E2EA06E697D6B038
            439A6654580F38DBC713B4D0FA7112FDF74B4494D78591B676EEB7A90B871132
            5501DD966A0679AFCDD1455ECDB5A7672580C8299D3202919A6416038D897826
            CBCEC2ECF21AA6E71731B370808527062E778A92EFEF7B19450079FF8BD45C3B
            C74E716BAC16B7FB07D0DBDE86B6E60694847DF0AB5E0266C51474D93A14D46B
            EBAF061CDE6215A6B094009553F9CC2BD13ECA579F2633D8D83D64E6CEAC8840
            66A657B1F09D0F89E3204A1B2ED0FF591EC3C3BDB833D0878EB65634954651E6
            A3FE1179B1553FBE511089785463A19D57B501EAFF1008628B08240D9A8591C3
            E6EE011EBD98C2A39975EC6C24B0F1830F9998EC1328698CA1FBD3147A3A9A70
            ABAF477C762FDA6AABE17B0380D8AA8EA0EB21EF0B40FE2A56A1BE96B32CC5AE
            836283A9F9B5900AB9595B7AFFC96C4E80C8255637A90EB12A8064154BB3316C
            8D47DDF1B32497DF9440FBC7290CF4B6E26E671717D63B2BABC4391280C76BB0
            B2323903794609197DE8F49A07528599D25D465EA5E03C36378AE684839215F7
            4F6329AC53417D655544212B18FFE10CBB5311D8B96214F23E97510490F7BD48
            CE218BA1CF93F8F8E32E8C8D8CA0BDA11EE56551847CC4DFB1E42C0953CE7DFE
            3980F85B02108785A5E6AC520A89EDAC69C9B2BAEA63381027F73281C7E22A66
            D636B038B78F8DA711616002A8ED39C3F0C741DCBE35C846BCB5A901D5A180F0
            4CE10088D64AE25E07D514C70685FB172C161594428A367F260108CDC058DFDE
            C6F74F5FE1BBC955ECAE66B0F7228C7C4A0148531C035FE431280CDA504FB7B8
            74A0B5AA926537BC0E1FC0959871523B7F4000292CEABBC18DEEB7D18F2BA69B
            25F74B5EB1A8C89E9344FCDEE12996367658617961750BF3CF13389C8D3AD30E
            5980B1EB02431FF931DAD389FEEE2EF4D34883CA5204833ED9204A4E87693158
            53FDCC524D855E48291B66C559B6D30B439A6A160F9F32454464E1F03C86958D
            2DBC989EC38FDFAD60E9BB2072C922A5F77D2EA30820EF77F9C2195493111C2D
            E74976B74786D15059C192D601E159F94C953E37B40727D71F2102812E742A00
            C9E7F332D3237BD3C489EDE1497A7BA771CC2EAD6162668E5358AB3349EC4D96
            F15B34DF39C79DFB55B83B728BB5A81A6A2B51EAF322A0245C0A2310FE485503
            715258F93C57EE0DC32301C44383884833C9125EF13ABE7BFC0A7F7EB68CCD49
            0F2ED742CEFC8852E111DFFA938991C10EF477B5A3AFAD05AD95922D67AA0884
            0BBB579AC3B508A0A918587F43FBEA27F7630159C1B9B65CEA2CD43E55D31169
            3B33255DED9F8C00F1CB781ABB0422C251585859C3DCBC70149E18B8D871FB6E
            3CA12CA70D6FDFAA429F0090E1CE767436D5A3A22CCCE389A57B60A9FD6D284D
            6197D66E5A7A542E390A342B47BC9A1864749C41F6196DEF1DE2990090478FA6
            30F56D1AE7DB11C5C82AAEF7B18C2280BCC725AC4C75E7393A4773C2A36AC7BD
            E1210CF6F7A2221AE63E0262F4F8CC9BCDCCDF1450BC693900225358F99CE518
            1B8E1E84674827F9E6D105266717F17C620A338BDBD89AF6E17CA384C513BB1F
            26307ABF1963B7474414D086AAF228226A12A06528D158E8F28A9BCA32AF0388
            E99586CD94B2F1C974168B1B6BF8E6FB71FCF33FED6167DA0FABA003BDB43981
            BB7F2FBCE1911E1650EC16914F4B65999C3E68196E0AEB7F0600D1BB53ED53B7
            5FC462AF9F1B5879D3492661DE960306785895788C8C37F5649CC793C2801F61
            716D5D449B2B989FDFC5E62B01DC3B25928128FEAF688BA1FFBE85DEEE668C08
            1019E86E134E4335C201AF4A9215BA0BAAA4A600C450F46379DC49214DC9BA93
            FD4609110E9D9C5F62727E054F5E4E606E66071B13015C6E078B83A7DED3328A
            00F2BE960D5F348BAEFBE284B8552DBCD80E8CF476A3BDAD09257E3F7BE5147D
            785591F03A15F70FB10A8AE8E4AD720A4BFD3CD6A2A2B1A4F91C56778F313E35
            8727CF26F1F2490C27CBA5C2F01B28236372CFC4DDE16E8CDE19417F47134AC3
            7E0461402B1AE9D2CA9B0144CD9A30BCC89341110890CCE57858D2C2DA0AFEED
            3FC6F12FFFE7258E37BC576AC2E5CD498CFD2F413CB8D3CF12E41DF535682E2B
            E56645B3B006A2FEC632250B4BF6ECFC310144EE52CDACB3582A1FAA684DC8EA
            A8E4AA5E0C6AB7A496C49C3C049024037E16C3FAF61E16573630BFBC82A5997D
            ACBF8C207516E43DE8135148F3F039BA874BC4F9D2C9F5A70E71CE549746D9D9
            92ED4FB6F33D4C150149009172FDCE3E31E0102D88B945237063890C16377730
            394383CAC4E72F5C60E3491899583195F53E96510490F7B1E4C15DD27089DB5F
            78303CDC8981CE0EF4B635A3BEB612418FA9152F64AEDEB8A279FA8759578BE8
            F2E496A9398B0BAC1C09E43258DA3CC0F35753F8EE87194C7DE317C624C0E0DB
            78471892BE32DC1DE8C3BD3BC3E86AAE4588E6A458864A8529C830A03466695D
            0510FE0EB66C862300A108249E4E0B6F3885B9E54506903FFFDF299C6FBB9A4D
            B4CA5B5278F80F617C343A848ED646B4D65473F19EBC6D8F4AFDDB05CD917953
            7ABDB287BA4052E60FB653AF348752C77A5EA91F7B4CA77153BEC494FD18B61A
            6365C8D92BC9541E072731AC6DEE626171093373F398799EC2C172053B0DF4D6
            A18A243A46D3B873BB09B787FA44F4DE8186EA2A6EE2F43A11BB060E578AC550
            33E22DC5F6A3C65A4BA5BA48C83E23803D23406FE750F685CCCE2D617A7613B3
            DF7A90380CE20FB7B33EC0328A00F23E96F4B42BDBE2F8E84F118C8D0DA0AFB3
            0DADB524D510664F4AF72ECBC8FF8FE8AB16028822DA124F9F3AEEC5E334833B
            99CD239E4A617E635700C8341E3F9AC3FC8F1156C3A52EF0F6FB69F474D76054
            00C8EDC17EB4D651ED4878A985C39454235B5ECB71A84E6A0740D8D29B52CF49
            3C9E13CF5FA69238B988617669017FFEE615BEFDE71C2E76025700A44200C8C7
            FF58824FC686058034A1A9B21C0DA511A9CBE48CEDB69CEFC00082020031A024
            433EF45E785F3BD3BD52D35C54C5DCE25E1B2948A64CBBA212B3E8A221852B89
            BC40CC290A5A2E9359EC1D9C62514400AFA6A73135B183F5A93062C761685656
            4D770C639F873132D483FEDE2EB435D4A3B2348480D754A3AF9494BEEE118156
            EC35DCDE511ED92B75BC0840A85B9E22A2E38B04B6F60E30333F8F67AFE630F9
            0DF51C95BE363FA5B8DE7D194500793FCB1BCCA26938812FBEA6D1AB63686F6A
            407930886838C083A23CA616008473E2FD516C8D5EEE485BE915E67239352FC3
            23A28F3CCEE2491C9E9E617E6D1713B30B78F5720DCB8FA30C20E5ED9718FACC
            8F91C12EDC1606A4BDB91135252184031E1EDD2B2544A0667A43155721B99CB6
            6460994E1A495E88119412162C9E4E61F7E88401E4FBC7B3F85E00C8F9F65500
            A96C4BE3937F2CC5971FDD45474B136A0578D486C36CAC1822C8285223A12DD3
            24CC0E22790F11E9984AE8D0F803859552974DB3CDDC7A88A1C50C0BFA606CAD
            E60B38E397196421E386B40845CE6349AC6DEC60627A5644018B989F4D6063AA
            1CF9B49CB11EAD4DA0FFD32CFA7A9BD0DDD5C6117C47739D88407D2C64499225
            1E95C2223A31E977E9FA133B2AE218D30A01B6EA19C91A724C6F2C9DC7652285
            A5D5357CF7F4059E7EB389CD8952E452FE0FBD99FFE6975104905FBF68804E4D
            EF193A6FF9707FA4179F3C1C43735D0D82E2A00E077CAC23C48547479EE48F99
            2F2FEC1F20A392C9C9DE618F4F8AEF517F004DB49B5BDDC2D4FC22A65EEC639D
            67917B51D115C7DDAF4BC4F6EBC3AD9E7634D45470F360506C3FAFED718C3303
            88A10BAB6E4AC9507592C27149E40927C4E72644D4B3757080B9C5053C7EB680
            EFFE398FF36B1148657B069FFF6319BEFA644C0248348C8A60400DFA920062EB
            E29500921C0308514A4D14A895FD3100C4893EEC6B0FBBF506D386EA85B15404
            60BADB538188A562B69CB8934CE5B0BB7F8CB9B925CC2C2EE1D5EC01A67F0822
            73E1E377F6867268BA7B81AEC112F48AE89DD2987DBDED2CF94E11BC975E0395
            FEB5299596932A074AE1D9E361BD646825140232AAC5D088DE94F0246874C0FA
            E636BE7F368E5722FA5D183771BA5AC653288BEB972FA30820BF76D988D4C6D1
            FB208DB6F61A96001FBB3B8CA6AA4A3EF0031E532AB95EB32E7FA4BE01674BD8
            2ADD614B63438388480091C0930AD97B27E758DFDAC5F4D23A66169630FD3486
            DDD90AFEDB7A11BD8D7E518BFBC37D18EA6E457D55192A425EF87DC2C3A75664
            C9E194461C8500A2F4C4348038EC048FEC49A008249EC0E6FE9E884016F1E4F9
            22BEFFFF6C5C5E03902A01205FFC6F150C209DCD4DA88E844504E9E3E8D1D419
            130740A8614DA675682EFD1F2E02B1353DDAC04D2D854E73FA154500C3D99EB6
            3AB6A9FB9F8C3CD543E85838394B607D6D1B8B6B6B783AB38AE78FE33859A4F9
            E532F517AE4AA2653489E191463CBC7D0B4343BD02C48308793D081088701462
            B2002917F479871BAABEE8755A4BB9A1D450B360208BE959F1F2ADBD7D4E9D4E
            CDCC627EF904EBCFA2489E146B21BF66194500F9354BEAF55477C570E7633F3A
            3B9A31D0D58E91C16ED494973170F894109D9C59612A41B83F56E399BB3974C6
            5C0E93C8E5A1289F06E2C4C93F3CC1E2CA1A5ECDAF604E80C8C2530BA71B6530
            FD163A1EA630FA511BEE0DF762B0A30535151194055411550008D32E59DF5BB7
            F0DD0C2050E27A860610015CE79731ACEFEF60766111CF5E2CE3D1BF1B88ED04
            AF0048757B165FFEEF95F8EAD37BE8120052190E8ACFF7AAF409DE0C203A02F9
            23D5401C00F93981940255DF82E8448A849A4A9EDE500D9F402299C5C1BE30DC
            3B7BF8616A118F5E6D60FDB14FCD0F91A29BE1FA146E7FEDC3E79F0F89F36800
            F5A442100A20ECF17213AE478D40B0AC1CF90872368BED88BDBB51127DA62923
            C71C518BA981F5E454382EAB3CF6767A7903734F73385C2A2D6A64FD8A651401
            E4D72C9B3BCA1B0613F8F8CB0A117277A0A7B5113D02482AA351F67F641F415E
            16204D396F01AADC7B95C1FB07B03CB6363BD22BCDAB6112644F6894ECFACE21
            A6E7E7313EBB8485C53DAC3C0DB14A6AA8328DDECF80D1B11E0690BED67A5494
            0410F510ED99DE88A4563D2C96A7A5C8A91E61E99CA04AC9737A23AFE89EA657
            180D1BF16C0E27E7E758DBD9C2ECA288409EAEE3D9BFFA903CBD3A2FBBA6338B
            AFFF8F1A7CFDD93D118134A222E047895F038892D2376D17400C4959665D2687
            7DF5C7484C3AFD1F05FA6CBC090ABA28A59EA46417189A66EB187049627046E4
            CA41F29CD23C3B8F63EFF00C3F4E2DE1878925CC5314B2ECF665788433D1F365
            169FFF5D078B6976D4D5A0AEAC0425627FB09CBC22331080700ACB23D95F3C6A
            D8365DCA2F1D85861C439C372457EFEC32C1FA6B540B199F5DC4AB677BD87859
            51AC85FC8A651401E4D72D8F3F8BCE8731E1317562A8BF076DF5356869A846A9
            08BD4D61E4C8A87944B86DD97971B07BA960E2FEF11587F566D3633B54D8AB5D
            EB1F6ADDD42DAFBF93FB9C3C892D95DAA182E645328395AD5DBC9A9AC18BE945
            2C2D9E61F34539B2093F4A9B5218FE2A80D1D17E8C89E8ADA7A906A5210F82C2
            77F43040F8481551018804274BCD4FD1D507A5D928A7129241510012CB66717C
            7A86E5AD0DE17D2EE0D10FDB78F5EF21649285FBC142E37012FFE97FB4E2EB8F
            EF4B0284DF87A8CFD4418FFA55509F9D671618DDA722BA47CFB4FD0900B9693F
            FE9AFDF95BAA16B80D845A165E53A75DFAB9A1261C1AAAC990030127ADA50144
            D62B78663C35910A708FC7525C0B7BB6B0891F2705804C6F61ED891FD94B1985
            983E0BCD0FE2B8FF791DFABA0488B4B5A3BDA106E52222F439B2FA541CCFF131
            C00708C9CD185EC5A750E061CB0E210F3B1B52013B96CA60FFF8021BDB5B783C
            3183278F97B1F4B8049958F0BD6CB7FF19975104905FB3A4EED5A0F098FEF4E5
            20468607D1505182AAF21244FC1E47FECDA394454113DF0CEF95BF774FFA379F
            FCDAF838B76F78ED6B3BF186B773521285C647A75EAECC88B8FE86DAF32F9048
            2AF83EF2FED5B7652143C394D3D169F05022C553EB9ED2F4C1C9452CCF6671B4
            50C99E67ED4012B73EADC4E89D218CF677A0B3BE0261614F02565AD19EFD0C22
            4EA602F61500D17D18742D3BD10B01248783A3232C6CAE338DF3E98FBB98FA26
            7A05400C4F1E2D6371FCE91FBA05803C405B63034A45E813F16860D29D07DAB3
            CD330BCB52292C4F811AEF4D7BD1D92CB67DC5C8DBD7EEBFD3915730FEF5A6F7
            B90E30EFF239AF0108A0E4D475B2D06600D1E06AD8B633F3455EEB7A88897C5E
            D26E29A54869A44C2A8BF3581C136BFB783C23F6C9DC12E6BECD2A55645970AA
            EC4E60E8731FBADB1BF170680003ED6DA8298DC2EF1C9E364F9864228329E9C3
            3E1D09EADE75EA01626A374B4073977C2A4B4CC09488808EF0E3F8147E7C3A89
            D91F4D5CEC94E00F9101F800CB2802C82F5FBE489AA5186EDD2BC5979F8CE2CE
            AD6154468228097911F0C019BDEA8102108A3ECC826976D00476C8C7DEE0A5BE
            C9737DEBE5CC1A519FF58EEF7553315527AB6E3CF16C299FCE5EA745054C3A71
            13985BD9C0A3672FF0FD0F1B587B1946FA527895913C5A1FA43074B709A323C3
            B8DDD786F6EA1204CC3C7CB9A49A6148E9263F65B11C755F4BD540A4AC85F27B
            DF1081ECD1DC91F5554C2F2EE0F9A33D4C7F5B826C81A81E0148DBBD04FEF4DF
            7B1940DA1BEB11F51A08AB08D1D40DE81ABCC403D467405EB94F75825C55367B
            E3867C27D5F537BDFC8DC7432148BC17007117D362E17019AE5CAEF466E83750
            93342D4B038B8C4A7202D02F5369CC6F9FE2E5F22EA617E631F17817FB1361E4
            33F23B062B33E8F83886EE9E4A7C76FB0EEEF4F7A1B1B282A5DEB5340EE9AC65
            298DA998587E0272DBED5CA7A647AEE133E558CA9B6488952740E4E43C861F5F
            4EE1F1B371CC4C9C637BA21CF994F767B74B71BDBE8C2280FCC2254E988A8E33
            340CA644A8DD82CFC64631363284A8DFCBAABB6CEBC441EED1C387480ADB23FC
            55D3E3985EF93E0537DE223D74A3F17883A5B9124CE8AFF113EF2DDFA7F0F64D
            618C7D85A583C2CF28780BB2E326EB50194867B238BDBCC48C0090EF7E7C826F
            FFED143BB3520FA9A42D8DF6310BFD7D1D02400671BBB709CDE51104282D928F
            CB097546405E9C7AA90690BC6A329330E36A6119AC859503198C1C76F7F631B7
            B682A90501204FF631FB5DE91500310940EE27F077FF6B1FBEFAE421DA1B6A11
            15D10725363CB6CBECB20CE969D375CEC8F3F6211696C7F0FCA2711CEF8827BF
            EA7DDE35D2710F0377E6870610BDADE91DB946E4F47F43A52E2D1E51EB249C6C
            DDB16E70FF46521C0F2B07294C6F1C6266711ECF9E2C61F57B2FB2712958637A
            2DD40C9FA16F34802FC76E63746098A5F5A35E939D1243EDFF8CA9A6168A0FF1
            DA321A341C961EA452AF9659216746A921D0F0AB47937378FA7C423835BB587D
            E1C7E556A8D04B28AEB75C4611407ED92239EABAFE0B74DEF1B07AEB7D011E43
            7DDD28A1BE0F1D7D88F05D320DA534B52900C46000B9E90DA5389C5E6FAC7D28
            BDA92B8CD1AB0ADBF236AEA69B7E7227AB13E7B5A8C299A10D97D96217706F6C
            952EB075CA44277AE4F7CE33071F3C68E8F8EC4200C8BA883EC6F1E45F1338DD
            0CF1FBD5F427D17BDF8741D20E1BECC3406703EA0580F8B8609A50E93561EC0D
            9F4EBEABDF2F8D88A9689BFCA9B6ACBD30B40900A12EE478268FAD3D11752C4B
            F6CDCBE77B98FD9E2210D7E364007998C4DFFFF7017CF5E903B4D555234CA36C
            A989D0725504F49C6E022EEE0221F050C27E5736BCB30F558DC06900BAA2BF5C
            B0BD6C6773BB159DABE06C18377CC04DBBB1F090BA7278BD630472ED86ECE728
            38428CC208C4762210CB9652271EA7D67795E144DB249BCB61EB3C83A5DD13B1
            4F16F0E3E3594CFFBB85C489CFF9BC686302BD1FE7F0C58361DCBF25877B112B
            CE2380C043D30745F4418026B35EB288EED1C3D9F497D74D8F869C0FC3693871
            979A0A2716D63031358FE9F575CCBE4C627FD2959A2FAEB75F4611407ED9F206
            73687F708EC1BBB5B8D5D78BC1CE76340ACFB52C1CE2A9833C310DD280B0A950
            A9156E97C60DD972B7CC208DA0521A9513545DB3AE4E534883A9DF4735737191
            D97480C3D61A41A6A238EAFBFACDF4220340A9066762A9EE2676010290DE27A5
            0EA8398B0C454E4455749FEA1D34CCC7F9DE44A11586232DD02396B57199263D
            A473CCAF6D62FCF92216FE22BCD0132F33D81A87E318FDB454441E9D2292EB44
            5B730DAA4A233CC8C93432F2F7A97C3AFF76C374010CD2FB35D56F60890DC894
            058B2942B2BFD6B676F04A188C85A5154C4F1C0800095F01106F288D9E8F93F8
            D3DF8FE0B38F1EA0A9AE1221AFC1EAC97A3FCACFC8F146750C3EFDE7CC3C315D
            2B5F184C6AC9155367EF757A4F6B482952B28A743C0A92D48E717711F47160BE
            5EEF509F691518FC427201F0AE00728D3550F039D7FC891B62D0EBCBB8F60E52
            23ED2891C5C6D129E61697F1FDB349BCF8B74B1C2D479DD711B5BB6D2C8EAFFF
            AE130FEF8CA0B7AD0955A4EA20A21076D00C790CCADF66AA24A251F01D6571DF
            50696243C549A48F76194B61E3E0184BABDB18A7DEA067DB587F1C412E511458
            7CD7651401E4972D7F348381CF13B873BF1D23FDFDE86E69447565394A823EF6
            84E870F62A560ACB43E595E1510274C66B7A58D74EB4C27472C1C96F38CF5B6C
            BC9DC70D385A44B69277B0B57493294F2CCB360A5EEBD643387A50C379F447D3
            B7E539E6794BF1EE2DBE9FC965194038079DCFB15C0931623490C814868DB4B8
            9D4EE670913670919153EA56B684F17E76809DE70260D226CF4EE9B897C4DDB1
            26DCEDEB60FA73637D152A22214E0B1946CE91306130B3A52252610AD0545108
            9BBD7C5E81A3C9F526DA3A97992C5637F7F0726E95D560E7260F30F7C3550009
            9425D1FF591A9F7E7A0BF746EFA0A1B60A219FC9428E34504A2763BCB6A4639B
            6ADBD1B595CB337598E45A647A4582AF7C85526174401C6E6F84DA998E4360C9
            48CA6BC8A4D07583AC9B3375D737356816BE82F759412ECB545D8D1A8ADE8560
            EC10060A5A3C54BFDE1BD79B26323B8719DC80962E172232DC393D1300B2821F
            5FCCE0D9F7DBD87C592AA200AFF3A1359D397CFD3F6AF0D1D830FAA937A83488
            80CF8BA017AC10404E99C46E0DF186D3DA68AA73C499FC694B578ECE8B442A8B
            FDB34BAC6FEDE3E9FC3C7E78B688C56F83489F05505CEFB68C2280FC82250ECA
            92BA38EE7C057CF4D130867BFBD0525B29A70E12D3CA9646CDE90F5086584B2F
            C802A39B2EB20BFC39CD63B72D5B35644149675FF54B39856359CEDF3A318A4A
            5791334E0C184B191D9636B764DA072ABAE1FBAC2B642397B5D833E6191AE2B5
            3906882C0304471DE2425146262B00830A9404280238B2B9BC032079052079F1
            37D97412198A4032C0B90010D2C1DAD94960FD8985D8AEAC19446BE2E87D98C7
            EDDB5D18EDEF44577B036A1984FD8A1A2B00C1321C1E2D6DB1BC23EC2E970610
            DE72A48F64CB28055C44D700B28BF1B9650690F9C923CCFF1041B6A068EA09E4
            D03A96C2D8E7AD18EEEF414D6519CFA308F9281D6972373A4F26A4DB5E6A6E34
            F936E5F90D655C498BC9F47AE463A66697DAEADBDAAA56E3EE3F562A7689C10E
            8F8CE5E1F9B76BC17AF5374E542A0DA269BAD0506838E5BBC009135C8AC6DB37
            393AFA57FAEFAFE44BAF9C086ED8AC5F77FD159A09ACDE427FC7B838CE8E2E63
            629FACE3D1F80C5EBE5CC4CA0B3F627B5127A4AA68CAE2937F28C5C3B17E0C74
            B6A2A9AA1425E1200F66F31852D491BF2381373C28846DA310409CAD6230CA66
            04E09F2693D8DC39C4939905FCC7E3194CFF9B29A2E26204F2AECB2802C8BB2E
            19515434C7F0F1DF87F0F917F730D8DD2DBCA308A2A1204B2E702A8565170C75
            1E4B436F18A6EA9C2DA061C2F5CA74ED80F57D6C396B5A33B30CF39A01823442
            FAB653BC26032E0C794E1876928FE048818C7C4E460B99AC04057A2C238C6B96
            220AF1BA24DFCE33F0102050A491CD64B8F98B5E93CD4BA04825339283AF5246
            0C260454B68C58F8375164944D09EFDC423CEBC179524421A7368E570388EFFA
            D444381B658D9718FAC4C4E8DD3EDC1FEC465B4B03CA4B22083309814C000182
            C735A69CC736DD8D009D8797F3EA640A8B5EEA91AF15AFB948E7B0BA212290F9
            45CC2E2D090039C1E2A3E81500E19C7B7D16DD1F19E8ECA94145A97004FCC2D3
            1500E21740E117062A40B2F23419D1EF175EB0789C44FE7C1E84822104A9C94D
            442C3E2F5D7BC5B547008F47824FA112B39E5DA1A33EE49D91AC864E6F9AC6D5
            68A1207D69BDA117484625DA25515DF1051184A1C387B70610F5AF43EF2EB876
            F2AC5701A9F09537BFA1DBDB4E7753E24B9F25D258DAD8C293C9394C4CCE6361
            3C8BC3F952757C18286BC8E0DE7FF663F4763786BADAD0D9508DCAB2525668E6
            EF91CFABF3CAC3B5C582F85C3537BA33EC658464CA3935E2D998F8DB83C33309
            20CF26F0FCFF4DE06C3DF49B598D3FEA328A00F2AE4B7893BE3C1A7ACFF1F99F
            EAF0D5171FA1AFBB1325C2638DF8493891BCFF1CB3AE3C2A2F2E1D2AD9CC64EB
            AE66E7E0867C1C0A10A820E851E1B82D7B28382D64A9E72D954EB248525C4AA5
            EBC7F3799B8D3D81445A18FF6C468144563D96CD20954A2195CE209D4E8BDB69
            F99C8810E299344F91E3F7C84800C9247348C72DF19A3C4725D90C153AC56766
            959C886308AF927CE9D7F80209E1ADE7103B2F41EC34824CC2871CA58D0A6770
            345DE2D6E73E3C78780B0F877AD0525F2D40D88FA0C72E88B65C9AAE0610A774
            001414D1F3BC0D748447CF50D1F73C650900D91600B2C0F9F6D9A9332C3F8E5C
            0310703D265297424D9785B26A139188C952E20101129436F1077CAC0C1B0C06
            10F407C4FD007C02544AA84B3A128187F49AFCF49C00180128F4DAB0B810E878
            98A9654855664A89F1102AAA77E4D43160C82E7AFA191E538A145ABA5665A87A
            C915EEDE15E695743AD47027FD246FA3C2D4A79B36FBF923FCE61A887EC8A9A1
            39B45937E9F62600B155CD4E0B6166C4DF9EA73258DF39C0F399254C4CCD61EA
            711CBB3361A98D25DEA9B43E85E12F6C0C0FB6E3564F0706DB1B51575D85A0D7
            50C414154D3369C2E3FC461700F3CE39A6BA576473A3B826003BBD88E3C5C22A
            BE7DFE128FFFBC8BEDF16851D6E41D97510490775B86994779CB09DA07337830
            3A802F3F7988CEF6565974A514061DAD79596C351C5287CCC1E60D35D7D93298
            C723DF8F2B824EC39DADBA69F3AC25652BE36FC988212B220701021441508D21
            C9692572C4244890A1CF641438108088D71238E4E83D28DD4411053D9FC9F235
            5FD2E2765A18DA0B13711129642F3DE222BF5F3E65F0E436676C287D56DAC48D
            F4DE2BCBE6DE0A62AAE5333E75525E270DD81CC58D7E1DC4271FDDC5C3E16ED4
            D75472EDC16758BC1D9D3AB4122AB4B8ABDD54DBD3355CA68AC3380AB1158018
            B207E53C9DC7EABA0090B9051181AC626E5A00C8A3B00010CFEB5F9B524E010B
            FE481EFE680EFE9085507906E1521BFEA00013E124F88324F0E8170012848FEA
            24E1000202547C949B67E008202CC0251C0A20EA0F22CC80E31551959F231A7E
            2E1854D10D785E8AA1B3744C53568458D5E92DBF57C19501C5D6D3392ACD40D3
            E40AFD721D91B8E3AE0AAF7E6E399FA0EB1F856D44783DE2F8D900474BA22819
            FE8CF85E97E2D8DBDA3BC2E4E23A2667E7F1EAD931569F06C47127F74DB42E89
            DE8FD2E8EB6BC4ED1E92F9EF404B431D038862EBBA7521D373E5BB4BD723A7C8
            E6868C62193CBC9209266E5D26D3985ADDC68FAF26F1F4D922E6BFF3217554EC
            4A7F97651401E4DD962F9244EB9D23B47596616C78100FC7EEA0ADA55E78CDE2
            39537241645A42A942A9213C7410E76966B421C3E81C0AD83BF24F1CD0A00841
            461179244594409794F0D6520218D2FC5C862386F34452440D391111645D6020
            4048D1DF8ABF11C6339B96F51759C390D10BA7C7F21451D8485F7A791E47EC30
            845CC6032B6BB883C76F5C37B6B6BDFEDC95E6849BFB49AADBE378F89F4BF0E9
            27A37830D88DEAF252B10D45F442C93BD37D034D6BB50B00442FD90DAD12792E
            ED4C0188850B018EABEB3B1C81CC2CAE080039C5D2A308723701C80DDFD1E3CF
            8B7D9E81478496FE880095921CD73BFC119B2FB4ADACAC07C1B02D221011A184
            3C88447D2811C0120D8610116041A0511E8DA2AC248C8AD25271294399B81F16
            6044A92E8F471D3754EBF218BA94E5A6372D95E0E4E8A5B032A2B779A1492FDC
            E6BF0C405EA7F1E267FFF6A75258AEC4898A14C5BF342D302E9C9BDDA333CC0A
            809F995FC4AB573B98F98B89CC858C0E23B50974DE8BA3ABA396C7DDDE1BEAE5
            615F216FE16F2A9093BF1681D8468E6B68FC9C215F0712E6B4E5AC109A15B3B8
            7D846753B378363183577F49E16439FC160E5271E9651401E46D97AC28D2E09B
            9EFB497475356064A017776EF5A1B1AE1A01530E1E927459DB990B9ECB522A29
            CB463B2B8C6296E614E42CAE2DE455CE9E5E97E502759E1F4F1030106050CA49
            004692220A719D4AA61844282D9510A072968849D048E5913A176090B4041878
            9149CA86AD4CDC8B5CC2E3D27AAFA52668A4683EE3E508C1B66EF229819B0D93
            BB3DF81165AB48C7C81BCCF37D6F28C5CF250E236C60AF2F4F208FB6BB71DCFB
            B856442063B8D7D7817261604D3BC7D22F94FE7329A8B20C5D0820FA5BFD2480
            88FB970C20DB7835BF84191181CC4C1D63E9C730CF20F9D9FD7DDD2C9A346151
            7E06FD5602178B002463C21BB0D4EFB61028CB21143550D19045A4D42380C227
            C0A344804804E5A525A82A2B13BFB514D148109130D550020C3E7E6A4215110B
            49D853EDC5547D409A54C1E92F530FCED2DFB190D48C82E61F7706A64BB0F840
            67CE0D00926500C9E2F03486C5DD43EED1199F5CC5E4BFE711DFF3F16B831549
            B48D5EA0A3BD1CC302403EBE3D80EE8E7611CD790A529C12184C9DDA7422575B
            CDB0D731887CD41200C2E41181C4D4E44A54E28985158C4FCF60FCD92ED64574
            9A4B14BBD2DF7619450079DB65F33959D911C7E0030F7A7ADA70ABAF0BFDDDED
            A8AE2A835F1CC85E0EF58591CB490F3F2FC0209D4C8AE821C929A44B0108975C
            7FC8229995F507623F91BC4352441029E191A5C4730C20E2E44A73D13BC769A8
            6432CF7D15C94B5B0004A5B884F1F28AE8E4C283C4811F99732F470FF9ACC751
            36BD9210FF89DFF5B3B6859EF7E59D5C32034528A7D9B20896E78501151E7A18
            EC959BC2D07A7D29FEEE878B515CACE9262DFD7E3622F569F47D94C1EDC1667C
            FC600CB73B5B5112116F92CF3020783D1E2782933502CFD51416AE0288C10AAD
            79E56DCAC416A5E12E32C01A47208B9CC29A993AC2E20F370008693BF92CAE85
            38009B33AF4463AF7BE637FADB124CC5FB84AA93286D4A2052212217AF009290
            172525019446C3282D89BAD7222A2911E042F76BCBCB110D073935E6F7FA5486
            4AD6B9BC866C5A341D76177F4BF70BD9D7805E33BAF8EE87F3AAAF03082D0290
            A438AE4F2E93583E38E6FAD48BE925BCFC8F24CE96E4AC1662C735DD3E45777F
            8823908F4787D0DBD589A8CFEB0288CCF94A0AFB95DF590820EEE7D300298A4C
            6567BA89FD8B4BCCAD6DE2E5CC2C5E4E2D61FE5B0F623B117C30B4FD1B5B4611
            40DE7E9171A9EA4E61F8B330FAFA057874B5A1A5A1964F7EBF21B9FC04065484
            CE733A49440F899430FE714E291D8BEB33114550BA299116D729F11C17B5B39C
            9A62F08809AFF908229230B9BEC114DB9C08B7CF7DC8A5C5419FF628960AB8D9
            8A6A12573B687F26C5445EAC000333200DB33792852F4474D99C3AD96441D634
            0CA7AFC1E3B31128CF92120BE7FF7DE2FCF6858541333DF091B71C14D77E958E
            11886278C5773748FF2A86C3C324361F0711DF0E5CDD8E03310C8C199CD7BE3F
            7A1743ED8D880AEF5BFC1801089280C0E4024BB1D08C9F8E4024EB260FED75C3
            901309CF04E8AE6FED092F5344200BCB98991400C229AC8246C2600691BA244A
            6A2D844286ECB111D160528032BD8E29D3B6EEB216C62FE9E73E128AACF2194F
            41CAE37AA4265360DE30F74C0B50CD235C9116918607914A01A2655E94550751
            595B8AF2B212D408F068A9AA46B588524ACAA2880443CCFAA2C88469C39ACA6D
            D92C73AFCAC20E79959B55F370E683EBD1014E1CF58140440388545690751AAA
            4F516DEF349EC6EAE129E696094096F1FC2FE7389A0BC843958E93CE73F48C02
            B7073AF0D9D86D0CF67621EAF7290055EF67C1E9BFB902209C28D67B43C940DA
            A66C79A20855387A87890436F60E30279C8BE704227FB9C0E17C390D13F920DB
            EA6F6D19450079FB450774454F46004804BD024048B5B58CBAA685776952215B
            A59928EA20702096535AD53008202EB2295687CD52C4912296930098A4008D0B
            1B29011829114D642E45341113462B5B90CFB5E1B0B77EB27C59C0C96705548F
            8C9A28ADE48DE4112CCBC1EB37E08F0A401017AFD78B40C414C6DF4050BCDE0F
            3941D0E7F1F2C510BFCB4B9454AF87D32A94ABF7FB02FC9847808557BD8EE8AC
            749B7A20C8D051ADE75C44125B87FBD8DE3DC2D29314F65E0560E714F0094FBF
            FE4E0CC3778567D9D381BB23B730D0522F00C4CF0062B00CBE4C5B15F6B8FC64
            0A8B8BCE79876523074AD93849D01C927D4C2E2E618ED258938702404A1C1616
            19F79AFE73D4B40035C290579595733284080814499243C004842C111724353A
            2922C01431D4120652675E244F7D9C2ACC8A8BA5D38157F2E83AADA4F60B5D0B
            F0F78A8B5FEC93CA9E2CAADA7CA8A988A2B1A414F5A565A8AAAA44A500948AF2
            32718C95A03412121189A9D85934A8CC900C34A5CF457536EE8BB054CA8667CF
            98BC1D3E2478F0AF2F8840349997868D51F47D2ECE81B5E373111D2E637C6E09
            E34F0EB0FB22042BE3E1DF55DA728ECEB12CEE0CB6E3CBFB7730DCDF87D22B00
            A21A14F569A059DE24B468E79C2E2953D71CD9B9F070532DD5184F53491C9C5F
            B25AC1E389497CF7FFEC616FBAB438EAF62D975104907758E2088C3665D1F7B9
            0F9D5D8DA8A9AC40587888B9AC0089F8A5000E719D8821158F4BBAAC0087644C
            D26089529A14062919F709EF56441831128FF38ADB86303C5E8E2238657263ED
            C1050D0231AA1F14960BF9BC09E459D9963338C258F882948BCFB2B71B2C0303
            45302CE9A87E6A9023BAA99FA8A83E0692CA60509C98040C06F733F8FD925944
            34541FBDDEE7E5B4124520141D984A44900BC0DC5427BBA3E992140677FDEC14
            CBEB1B58D9DCC1D2DC2156FE227EF3A91CDC13AA4EA1F3A32C7ABBCB79FAE0ED
            8101F434D70B8FDBCB2060406BAA68E85014D59F0110A66D16000875CC9F0943
            BFB1BB8F89C515CC8A086476621F0BD407C29DE836CADAE268BF9742435D25DA
            5A9AD1545BCBF5089B7B5D2C4E3352DD292922C6383908A92CCF584F66529C66
            4CC6C4E5D2424A0055E25CEC5F7604BCEC0490BA2C53B1A9CE645DEF2E77F7AF
            379243B8398592CA9C00B01CEA1BC268A8AF4183F82E8DF5F5A8ABA9414D3535
            5806D5B61791A069A879ED9A62C0743CC85A107477A34C631986D32BF221D6D5
            1496AC21511490CB0800498963E5E80C3322027936B78889E7FBD87912966C3F
            F1F2D2E63374DE2300E9C057F7EE6068A00F6562FF481696AA6DD8AAEE487467
            D3FD1C4BF75FE928CD96AFF530A89A488BF331463A6DF10456B7B7F1F4D504FE
            FC7F6D636322EAA6818BEB2797510490775BBE923C5A3ECAA3B9BB0425E1303C
            24DB21BC98443CC64CA9C4451A9787C2433D97C5EC6CCCEF485A53C13597F629
            2512E35A54A1D735D050C5695F5878AB5111450823132ACBB31E9087523DD45B
            40863D24A28830D52784A1F7CA82AC3F20C04378F5816090414036C0F9B909CE
            B9A626386194CA44541151B452BF8700860ABBE23D049810D8107870CACAEB95
            4D8DDABE1B507979DDC0662026BCF4C513E955CE2FAF61617E1B8B7FA1827A50
            D2773B2ED1FBD044776B2DFADB9B30DCD38DCEA63A44023E0601F6530D091C85
            DCFE7706109E43929700B2B4C279F69957FB98FF3122004478B85E1109DD3A45
            F7880F1DCD8D18ECED474F5B0BA262BFE689024D69C6AC64B71191219691E946
            02142238A4292A11EF9F4E500A92529574492321BCEA785C4499E2B95496224C
            1FB3DD92673E2639D83789F6792CAE9B04221954B55FA0A1CB83BAFA6A34D7D5
            A149804843432DEA2A2A5022229150807A4C04B09BEE58709E0EA81A58F5F6E2
            A655357FE6AF250271FAC4095885013F174ED6FAD139669696F0745E00C83311
            B55E03908E7B3202F9EADE5D1740741F903A97F8D799B2CF44D2E295E0A524FA
            3A11084F5560991CAA811848521444FD28BBBB78F2F225FEED9FE6B1F0382AF6
            7FB12BFD6D96510490775C2A0AA91BCE0BC36CB0D7978AE590125E683A2EBCEF
            632F6BEA90D77975DDC49EBFFA3C01059D111C727B6C599F080091BA2C22D536
            C2255E84223E06839000079A154DCD6E5EAA4BF85464E19391058103197B6A6A
            A3FE048F4A4751B4212F227AF052D7B48FA38E9065214845681A232B8C0EBFDE
            2353521EEE6F515187C7D4BA80FC9D5F5782A72E5F0BF3C7E798989BC7F4DC12
            1617B6B1FABD0FC9A3304C6F1E7503C7E8BD13412FCD90EF68425F673B5AEBAA
            B8FB5B7750CB6186BAE74419C5770610E02295C7A60290F985154CBFDAC3ACD2
            C26245E5A163F4DDF1A3B7B3157786875915B82C4ACD6C398E3E2CD5C94F9794
            45BA5F16A7B1327CDB4696A8D2A99C8C52886E2DAE130268129924E2024CE249
            719D4EE2E42286B3A3344ED63CB8D808318D98D85B37D54FBCA10C2A04885436
            180244426814D151535303DA9B1A45545283AA8A324E69513F844F1120184054
            53A7A17A89E4B8578F7BD47DA8080428C831B900621380886DB77678C600F244
            4520AF0108A5B0863AF0A58A40CA854343BBDBD4F466CB706B206A933280A8DC
            16A5443DAA49D70110534E4C4C8B97109D786BF7108F5F8DE3CF7F7E8E896F23
            489D453EC8B6FA5B5B461140DE7D511AC95792E3F9CD7476E452A6000C938BDB
            5A86C15DAE0404CD39A0F493D79F875F789AE4C9D3394EDE3B0186BF240B6FD0
            E2E82010F422526AF075588006D13B09086434E1E706B5AAB22847151C5D704A
            CA27A38F808C300840A8B0EDD500403971A5C7652A4147FD985F18469F6D394C
            2BC3D1EDD291852AC71A4EEFDAD56D0238E28D1481CC1D9EE0F9E414A66616B0
            B2B4878DA711244F44C416C8A269E408FDB7AA30D4D38EFECE6674B434A3B1AA
            1C419F093D34D566EEAE060BA9AA6ABD158D17D0796EA9859517C6E100538B6B
            981511C894009099EF824E0AAB5C4443FD0FF318E869C5D8C86DEE78AE288948
            8972A5A76429ED30A205B3A2AB2DA5CD595A84302B27A56398524D4D9E391181
            A4522C1B1E8F277021A2D3BDE3239E8972799EC0F17E0697C739C48F3CDCA7C3
            8EC75950D19DE52FA36385149FCBEA52A8EBCCA3B5A30CDDED6DE8686D414B63
            3D6AC5F6A2882DEC353953E5A15EA3821A9996C4314CF383D740F82CD0C25A9A
            6A4DC29839027811811C9E728D8A229057CF0F5E4B6151043232D889AFA806D2
            D78BF2805FEE1F4B8207EF714DDFF5DC0C204CB4B0D53165380300482C070971
            ECEF1E1C8B086402DF7CFF44809885E3E5CA6257FA5B2CA30820EF6BBD5EAFE0
            7B949A50E050DE9A44A44C80471008460C65F4BD6CF8593F491850BF30FA9170
            98C182A2886040A69EB444865F8144508008E5C4B9C8ED80888FA3059F8E3048
            E04FB730C0959DB85E5DA17B14B07BE072E85DD522C34D41B81AE58EEC7BC1D0
            11C7CB8C65F398DD3DC25371424E4DCF6375ED005BE365024022F00A00691600
            327CBB4E18856E0C74B50A8358871A0243AF5B30979061EA164216E3FE390091
            5A58BA71CC05909DBD434C2D1380AC60625C00C8B7014E61D12A6FBB44CF830C
            06BB9B714F00C8486F37AA4AA30CEC3E034E0AC4963D83AABF59CE7997D45A35
            C88A4A10C498A366504BD2B13902211049247016BB444C01CAD9F9254ECF6388
            C504B8C4E2383D89E378CB14D14914E94BFF6B1A54E19A041AFA13E8E9AB44A7
            00DBAE8E5674B636A1B2B4041591005384495C50CBFB1B7641CF8FA129AEBF7C
            7CEE7B39336C7D34A99986968C402E3802391100BF84C7730B02400EB1239C0D
            8ECE08405ACE19406E710DE42E86FA7B5141C7B9D4F991292C2E7F98D2DF7843
            04622A72819A38C51A6BCAEDE028E4E0F80CCF2766F0DDE3C798988E89E3B5EA
            2D7A858ACB2802C8AF581C550893E62D643F810F7C9A954ECD65C17271897A10
            A9002AABC47550378C051116404160110E87100E48BA26E92E510E9E53502CD0
            E76503C1E27C9456F2E9CE65F11F9D40449DD5A929D3C38D664E8401C9FA91A5
            14FBB5A8412FCA1B3345D426FA6D21BFAB003494E85FC13F6CD0AFE2873411F1
            B400909D7DFCF8EC85009039ACAF9D6277B20AE97302900C5A6F1D6264B401A3
            B7FB85E16E477D4D352AA32135E741D63EF20EF1524A939BB6F5935226BA0FA4
            1040781E48D6C2F6DE910290354C8EEF62FA3FA83E2501A4AC3D86DEFB690C88
            48E8DEED11DCEEEBE699F6041E7A9E8BF6E82DC39DBDA701C4A4F48803B4869A
            9468B0A025B17CD2AC2B269BE728FD954C66707E91C0E9D9390FD93A3E39C191
            884E8E8FCEB1B399C3CE4A1089439F43D5D675B06059124D031768EB8CA2B7AB
            1D83E27B36D7D7A2A1BA1251012201D3112D7635B0B454B0736CFEF5A4B0C8F8
            730A2B91611AEFB4009047738B78FECD390EA7834EA052DA7A8EF67B39DC1E54
            292C8A40C889B2E531695A703BD14DFB2A80E8B93974FCB01A844706A7FCB75E
            C7292092F5C9791CAF66E6F0C3B3E7985838C5D2E328524575DE9F5D461140DE
            7D510ACBF4E711AA4CA1B43E017F5835BE51BDC0238D79B0848ADA7E010E4171
            1D668DA4D2A08F0BA024D017128F874361948482AC8D140A78594B8BC082BA93
            893D45AC4D960ED71216DA81322555D4CECA5E0E92B3E654949289D7C275CE78
            1D5B7B9F2ABEB0ED2B91031384A8D8CA46F78AF0C5958ACD9BCC8FAD2613EA7C
            7E3C95C5F4FA0E7E78FC9445F2D69652389CAF63020145206D238718BDDF88FB
            778731D4DD81EACA0A9485A850AFD357AE483B2D0FEB125BCA785F9F07F23A80
            70BC652A00C959D8D93FC2F4F2066697D630F1621753249791507A4B4D4974DE
            4FA1BFB31E0FEEDCC1D850376A058090EFE951851D775B4874A5F7CDA9F4968E
            476C9596D1B69BFA0D68C35A96E11A3848D9FC78228BB3CB382ECE62383B39C7
            C9C9294E8ECFB1797989C5E304769633389D37918B17A6506C84CA9368E83B43
            5F7F05067ABBD0D5DECA45FF9AAA72717C99D0FE32C3AE1E5E5EB0D38C02F0FF
            2DD6F5E999D7472F5F219F53B3AD88540940D60E280259C6A3D9453CFB730CC7
            8B01E7C5A56D17E81400726B484420DC07D2A30044FE46D3B21D869914A3947F
            57082028885B593446499A701A4DDCCD897D7326A2414A713E1E1FC7CBC543CC
            FCE8C3E596AF286BF233CB2802C83B2CEA95886610AD4B884B0EE53506A22504
            062282084539ED1424698A10C9538458EA3B244022C0827A3E04A98F02527451
            32A1E8710F17BF89E3EF332550B028A3471A303D2CC91990030BFA4CE17E6443
            2A93CA328BA2BB2AFDAD429AAF664CF1B2E47BE9B4869C19ED2D30DC053FF9DA
            B5FB9CE6F5BB00A2E752C55319CCACECE09B474FF0EAE50CD6A63D38DBAA161F
            E9E108A46BF4040F3E6A1300724B18EE16540A831DE571A59AB22B8D81A5668D
            EB6F653B90E8AA41799C7BAA918E97A946DA8AEFC2007282591181CC2D2DE3C5
            8B7D4CFDD9E34420FE5201680F2E84675B8D07A377F0E0563FEA2BCBE057DBDE
            76EA2B90E86D48D9C61CA4912270A38BED0C9C2FE80057555D8367812BF0B755
            636832CFBD40C4E0BA4824111351C9F6E5395E1DED61756317EB2F04B0AC19C8
            9CFA9C9E0443B8DB956DA7E81CCAA0B3B511FD7D3D9C726B6EAC438970567C5A
            F25F095F721DAB606CC855D7E0FDAFEB8071C3090409BF06F704E54474761E4F
            61E5E018934B2BDC48F8EC3F62385A2A04904B743EC8E3F6403BBEB83782E19E
            5ED907220F3C1185438A4B7279C35092F890736E90778E1ACDE77392A27C2AC9
            63DF12CED745328985D5753C9F98C2F8D20E265FE4704C9150AE5807F9A96514
            01E4ED16C92A94B52650D39A445D9581F2EA282AC211113DF845C41045345ACA
            40118E88C7C4E3042A7256848F25292842A113DCC7FD13E06885870771215D32
            9BE49442D93E67AADBCA2214B06C14C30685144DCB6140C917A8B4CB95E8C37D
            5E46286E8EDC958090C6DB7292478546C7AD8A704736746E5D0D095245659A1B
            72162795D33D7CFBE3733CF966055B13D4F92DF58DBCC12C7AEE5FE0934F3BF0
            D1D808FA3A9B110D89EDE63554FAAD603090218D3C278E6C1D015C2728B8B0C2
            DF813C52437661D3F74A082F7777FF98BBD1E71797F0E3D315BCFA2680F485EC
            49F145B3687920BCFABE4A3C18BB8B8FEE0CA2A1A25C003DD537A8489B2F50C5
            95E040EF9F952A4CA4ED2A41CC09F074EAAD201768158CAF958DEEC89301A5E6
            BFBC2D75D1D2591C252EF16A67039B7BFBD8DA3AC2C6DA09365EDA38DB0CAB82
            AE0D5F2887AAA67374F4FFFFECBD07771B69762DBAAB1009E69C00926026454A
            0CCAEA5687E9F1B53DBE77BDB7EE2F7DCBBEB6277418B5B2C49CC40810CC1104
            9153D5FD625581A248A9A7C756AF87AF175B2408162A9E7DC23EFBA8181EEEC6
            D8702FBA4914525353C68660718CE23B4CD946DC700AC9F3FFC208E4F237D08F
            D74C4A3B39F6E3481C0BA16DCCD126CFD52DCC3DCBE264CDC933770425EA48C4
            D535662700D2892F48C43AD0D5C5A54C34DE3CA90AE504736C02C4F7DC81B2CC
            2333EF6285537F35F1075425FB3C11476873874421AB980EECE1CD8B1876A7DC
            425ABEB83EB49422805CBF78476C1C9DF772F0357AE0AD2E47537D2D6A0858D0
            A9756E17893248A461A7350C378F3EDC2EB7288EABCCB3663506D5668C43A5CB
            F4E18D4FBA622FF44B7EBE383B5B729864F1D7B2599DD36015FD43DBFA10BD58
            29F8DE0010F6F12680B08841D3D81C92E3F31466824778FA7202AFFEB88BA365
            B7C168711000E97B90C0A32FBBF1887894BDFE16B849C45542232EE641DBA4B9
            23DB9449192992A8BC978EE3A64233F6924D45A4E7C56667063E4500E4E0F088
            7C9D3000F9F9F512A69EB9103B28617F4D01A4F54E18DD7D55B8777B140F4954
            D4545D0917231610709033CFE95EC991B5E4EF68DE9CFAD2740F1D1F3C5FFCEF
            D848634DEEBEA4B17240D018CB4B6339FA683A897512811C87C3D83E38C30689
            4496170EB0FAD28DF8B139ECC8E624A077E31C63F71A313ED483BEEE76343556
            A1B2B4844D4C94E7CB26FE138338FECB0044B7382D05692D96E2135A581484C9
            B9DD3F3DC7E4CA3A169696B1B2798895573AC26B6EB6BFCEF2347C6311747457
            60986A618D0CA0C7DF8132BBCDEC7B012FA05360D71403A34DA7481751986EEE
            A3317F47DCFAB4DC148DC5B0B7BB8B8DE026A6D7F7F0F4C91936279C4500B966
            294500B96EF1FE0CDF581C4377ABD8D8D5CEC63A789BEA50E5F6C061E3427FAA
            C3C53BB26D9C256597D3E85854CD73F880A94D64DDBED51CF27F94F77E6FFC54
            0000D60477C19F98AFE90504A942E513E3AD7A01E0BC67028D3C304F24E54504
            A22AFCA864B28C4E27A473480E2309CC040EF1ECE514DEFE690FC7AB2506BDD9
            5596C18D2FD378F0451F1E8D0DA1BB8D02880A3753BAA5857C1B37B28A041029
            53A2141E10C4B8522BE388A696F23C7E62C25D64D1B92947C7C7383C3AC1CADA
            069EBC5CC09B277644F73980505A75D348183DC3657870778CECD3305A6AAA49
            049287539753040540B171B582C62B9862F453ECB8704E8DDA35D76AE2E7BF90
            59A51BD10A1F2B4C379AD67208A7623827C66CE7F81C1B5B346ADAC2FCCC39B6
            A77913A2A484D7F9631879E8C4E82015F46C87AFB5818DE2A5931319399546BA
            B043859982F994B1B6BFE849B904400AEF74FAC553584C4C319FC3DE51189324
            FA985B7C87F5CD23ACBDB1E39C4E06246FF63424D1713B868EF63A06207786FB
            D1D94622564A5D36D2B93212368FCD7492643D4C2DD8375DCCDFD12DFB954826
            7170B08FE0F60E26C839FFE98743045E3B0A45408BEBBDA51401E4FAE528CBA1
            F7CB14C6EFB561A8A713BD2D4D6869AA2537B2838910B29E059BD34CFB18D459
            E9B3738909C50010996AC2FB0FB47289076B35F51FBA5A970188F57797043A85
            2FEBB8006305EFD0453EBF0040C0BD3E0922549E3E91220F62388EE9C0015EBC
            9AC6C45F0E70B256CA0144A172F849DCFA4AC7FD3B43B8373A806E5F13932E77
            311D2E9AE1100FBBC287FF706B202DB264EF4B00018CFA8458342D42758E143B
            07900CF1EC4FC367383A09130059C74FCF17F0F2471DD13DEED1D334496D6F04
            FD779D78707F1C5F8EDF84B7AE1A24662200C2D362BA0010C5022059318D8F5E
            51BBD5785DB87605A9C58B178231CBF81C79A644C218411484B3383CCF20B873
            8885D50DCCAF6C636D36CAD8496CAA238D889BA318B8ABE166BF0F035D7E74F9
            BD68258E4D99C7C559473A8F412E8EB3FD1426D67B2929CB78DD825B577AF797
            D0FC2CF107FB49130042E78124B2196CED1D61627105730BEFB0B21241F08D07
            E98893BD970A5CF6DC4FA3BBAB0943BD7E8CF677A3ADA519A534AA376A82FC4E
            D4AD872952653C5FC80926F25834E14969B2C82F0E8245CEA727D8D93BC0EB77
            41FCF87403AB4FEDC8441DF8BBA2EE6F7C294500B97ED1214283DFE471EF5137
            46FABBD0D55C8FBAEA4A7828FB8976435198504DCEB834C5AAEC0C661188EC5E
            10647549AB2DB837155CF77C4BEFEEE2C36D78BC6207AC545C9905B7A6802CBE
            B078A766D98B8B4B31A210A368AE98D5070E203A9B951E8F27B1178E6266E300
            AFDECC61F2C72302201E03402A9A09107F63C3DD3B83B87B6B105DDE4626C941
            D58C5972489396E0028058EA30460A4B31A52A245B868EE465A6C3C66B20593A
            95F0FC1C27E108960980FCF06C16CFFFA221BA2B26CFA9B4D7E01CFD0F80470F
            C7F1F8CE2DF81A6A4145065C3AAF15C92882D56784F7CA8BE83202512E29529B
            807FD9F532AEA7C299072C23A3720527A6229CD6B07578CA9863D3C4A0ADACEC
            20F4CA81C42157357657A4D1F320463CF37A0C7477A2BFB7031DAD4D282FF5B0
            DA0D6D8AB80C2C3E16404CEAED7B37D9FBF7C90700E4FD44A92E98517CA05434
            9D66B5A9D733544A7D09CBD319EC2F56185E7F79530A37BED2C8B179C931B663
            A8AB0D2D0D0DAC5E6697EA03D045C3E945C294BC27D44200B1DCEDBAE5F94BE7
            B2383B3BC3E1F1295E2D05F0FDD37758FA49418AE9B71501E4434B2902C8F58B
            02C8F0EF747CF9CD20EB13F0D755A1BAB21C25361E4ACB814774594363B378A7
            599E3D535EBBD0632A8C5EAE5AEF83C7853FFA500472C9B6CD873E5FF0F68BFC
            2B5DE7856156FF50249FC6285F73634D1EC2F3680CBB2711CC048EF0667201D3
            3F1D1B004273D1B51D718C7D55823B6383B87D7300FED67AB8546A88394957E1
            F42B51DCB7F1C6612308512C0D71A2702DCEB8DC3F5A03D104B38C7270A8DE11
            CD6F9F85CF190BEB879F67F0EC2F7944765DC6B1B92A93E8FB328DC7DF0CE3F1
            DD51F89A1A504A8C0E55765734115F89FE1488B45D569C399A247A1F402C719D
            6E9E69149C57CBEB9255AD6890235FA379959CC728962833E85D800048081B2F
            3544826E714F66D079EF1C833DD5C4B8FA31D4471C1B5F2B9B29623722E1F7C9
            D81F0320E62E5F0004E5923B437F1F38CC4F34E0DD788F26A2323A6E8C4ED45C
            0FEEE0E5D402666697B0360D84035546BAB3AA258DB1DFDB3038D8C11A4E7B7D
            2DC471AB261188C2986FC6672BAA75A78DBDE357E27A00A1DF67C8BD1B8D4659
            B4FA6629883F3E59C41C713452E1620472D5528A0072FD72110019FD471BBEFE
            1D6D34EB426BA50795B480CE0AE4BCB6A1E828A807987DD49A68E633DBDEACCB
            9A94315EB8625D8C40E4F7BFBC49ECFD08E4F2CFE5A9374D1838FE174AC15FA7
            B319E6ED870EC3980D1E6162E61D667F3A656342A951B07B72F0DE3AC7CDD13A
            8C0C0F626CA8177E12CD39198088D641599167519D6A72902DC7AD28F2BCCAFD
            D745519A17F2595708EB44E7E5F5582281733A38688502C82C9EFC2983B35D97
            71E8AA234F8C710CDFFCA11B5FDD1B47470BF1E4ED0E02200A5307A691240332
            C110930042FFA500E2B8340231AFD7475D05962ECBF32F723EE29A0D8767092C
            04B7F1763980B58D20D62753389A2D61004B01A4FD7E8418D66A02227EDCECED
            41370190720A20C21517E424CB7DA57C9429FC140029383E0BC8CB259F07FE25
            AE0DA57A67F33821C0BEB2B189E713F3987AB989C0DB5264E3A6C75FE3CBE0C1
            1F3CB875B30B7D7E1F3A9A1BF87367E37527A39F8969FF0B4FC3B23B3CE02E04
            10ABBB2413B6D429A21234F1441C67E43E794322BE3FFE489C9F3F65912C3613
            5EB99422805CBF5C1579DCF92707BEFB1F2318EEEB4443A98B0D3FA200C2A89E
            C233E59EB862F0A314C3B5141DB142A3C9286AB3657928FF5B1C9DEB0044167D
            794A242F26048AB47D410442876685CFCE10DC3BC14CF0103373AB987F7A4600
            A494B1B04A6A5368BF1DC78DFE168CDCE8C7C86037DA9B6B59D7370510D5D828
            A7CBF2A1488202FBA90042BBD959B46443229D265148828D4DFDFEC9147EFACF
            14C2DB4EE3D0A9DC8C6F8400C8FF6CC357F7C74954D4822A970BA532C2148557
            F6B9AA9022E79FCAC618DB3F002056E36A685315A4B3ACD18A2E0642E5580350
            926CF5F02C8EF98D103168012CAF6F62ED5516E1773C02715000791021E05183
            A19E2E062074BF2B4A4A98CC07BBFF782391415DFD38F830EF0AA3A744DCB0D7
            02887C5D8EE2159F2BBD7D5E015118D59ACE01D93F39C3CAFA069EBD99C7DB1F
            CE71B8624E02A4CDBACD379278FCCF0D1819EA630D93ADB5952821D785122E38
            80C83674DE77A32B85FBC2F7EF028088539EB7BC8FD645E8CC175A48A7CE068D
            40FEFDFB394C92FB2471520490AB96520490EB979B00C8BD3F38F00FFF34865B
            FD3DA8F310EF944A8C30BD2411812876A32E2088326001BB2E8AE8D480D0697D
            02403E9FB0D80A20CA07DFC30CB4C229BCB21E216DBDB4FB6CEA62388C8D9D43
            4CAE1F606E610D8B4F885717F230AFB9AA2386F6911C06BB7DB835D8879B048C
            BD0DD5AC0662177340545D28B55200B171D96DE9697E2C803010A7292C4AF324
            E73C9DCB231E4F3179F91F7F7E8BEFFF18C1E1AABB2069DED893C237FFBB1EDF
            3C1A47A7B719D5251E5438EC7C9F34212F2F26236A8C4BA4838FA0F83800A1FB
            A518694AE5F273ACF1991ED41052003908C730BB1EC0EBA5752C2C84B0FED48E
            E421676231007918C1507F1D867BBA0980F491C8A911654E17EC62E81403109B
            CC905E161F5D7D47482FC748B9CAD2D3657F63395669B0E97168A23B9FDF23FC
            BC51CDB023028E5BFBC704180378FE6A01B34FB2886C9B0AB80E4F06FE7B717C
            F54D3701900174B7B5A2BEA2144E3ABA40D145115D903B3E28D7A2BF0720D201
            D2ACD709603D39743A2815C17CB314C0BFFD79066FFF4F02F193A21ED6554B29
            02C8F5CB5D99C7837F71E21FFFE936F19CFB505FE260DDE20E7A23B331AAAA61
            6045B5D56CD913F3BA7921D6664420BF5D0031BDE78B00924AA770747282F5ED
            034CAEED63663688C5EF73DC8B23EFABED89A2730418EC6CC7CDC11EDCE8EE40
            6B7D256BAC941188220BE88A39925516093E2D856502081D2C954C65580DE4A7
            E713F8FEFB7DECCC94B2E98172D575A4F1D5FFAEC2B70440FCBE16D49696A292
            78BB4C4645D34C001111510E5CA5970DD5126EFEC702087B9772C9FB984020EF
            6A4F90E3D93D3E6314D7E773CB989F38C4F69B12E44507BDA32283CE2F63E47E
            6CC230893E863ABBE06BACE7E35E657D599E3EA08041F5517785F57C431026A4
            872F52550511C8C55A88ECB55064F421987AF4DC116F7FFBE81CEBA13D1281AC
            E3F9CB55BC7BEA40FACC29FE56676CBD9E07597CFDC5206EDDA0B53202EAA54E
            A62AED84502610D42BAEA6A0888EF40F03882EC612B354AC5A984AA6C4059A82
            4DA43378BDB8817FFDF3145EFD6B0CF1A322805CB59422805CB774C61CFAE25F
            2AF0FBDFDD239E732F6ADD24FAA0F3C45572336A597193F25057572FA4A42C11
            0833882C1524B7FD3980C8270288EC8883F25E0A2B9E8C637FFF002BA17DCC6E
            1E61763684773F1060397330A350DF1B47F7B8CA24D387492437D0E9434B6D05
            97B4D7735CA2DB32A94A5354511C171EF5470008EB46E79D10CCC0E7A9074CAE
            099D24B8B211C0CF2FA7F0FD5F4308BCF5209FB2194758D396C2E3FFB71C8FEF
            8F300069ACAC2406AB84196355133D27EC92F1F032A770036663C913733B17A3
            0BB9BF0CD87453665D954D89AC7B5E808BD082A1C62C497E0EEE1CE1D9D41C7E
            78B584951739C4B64A0C5AB0BB3A83C1DF657067B40343DD5DE86AF1A2B9A612
            A574F68B260C3B6DCCB489FBEC135B402ED3B1D22EF424B1EB62B2BF8533C18F
            878A7CF26B68D606E9A2C796C864B14AEE91C5D54DACAE6DE0CDF3436C4D7BD8
            185BBA31475906DE5B71F4DFACC6A3DB434CC2BDA5AE9A8023DF9853E1F703A5
            6CD30F556DB6C2E652EB5CF48F8840D8DD4FA9D95445399B6335907FFF6902CF
            FFF510E1801B9FC773FA792EA50820D72D1D351D097CF9CF35F8EEAB070440BA
            514300844A58D869FA2A9F65055B9B2A9ABC54188F99C15152F2EC06E6ECF5DF
            308040A4B03E0020B1780CBB7B7B58DEDCC55CE80473735B58FE49619E252D54
            370D9308E48607377B3B196BA8DFEF45534D19138BA40042B7A28AA6307A9E18
            194793E4E78F0410484F57316677D00DA4D359AC0537F1F3EB19FC3CB98EC0A4
            0DD11D8F91C6AA694BE2E1FF2AC5C3BB4304405AD1525D83FAF232966B5765BF
            81618475B66F2C7949E7ACE8AA916ABB34B210DF5B890F8A98B362185F91A6D3
            48044247E69E67F258DBDAC3B3E9597CFF976D84DEBAB9C439DB808ECAB6186E
            7EEBC0FD5B7D182400D2DED0883AB2BF6E878DB1FF9811A720F52B03C8C54A8A
            AA9B146AFE7760BD2D8A10E1CA4344210A6FDBA0A9A2683289F9B52DCC2CAD61
            653988A9276984599A93D73EAAFD67F08F023D5D5E262DD3D7D589C6EA0A94A8
            1AAB9FB854C9B8E320AE8AFE1CCECCB3D20DDF07102AF12EC8F5E2DCCBFE14DE
            084BD39D6FC83EFDF1E9245E7F1FC2FE5CA998D3525C972DA50820D72D1DB57E
            E29DFEA116DF7D7D1F37073A51E3B4B3F90B4C2C83F581A8EC266661BBCA9F16
            93E02A898CE2A1D26D8632EB6F1140A407771140686E3B168F63677717CBC11D
            12811C637E611BAB7FB53100B17B8857391A45474F2501902E0220DDE8E96841
            7395876B838951B6129C74C82E77C598F9711580F034A27924795D3552260C40
            B2796C04B7F0FCED2C5E2EAC6373358DC3B9723EB888BCA1DA97C0DD3F78707F
            7C009DEDAD68ABAB43038942687DC326BA9EA597CB72FBE2AAAA2C81757904F2
            9E11D62F78C8C2F6729BA71BD22BA72767D80DC7B11CDAC2DBD945BCF8739C51
            A18DCFA09314072318FFBA8A00C80006BBBAD05A5F8F2AB78B49E6304660DE0A
            209FD64078D9BE435C634910914B35F8E8AA5133916365F33CA03200844684C9
            4C0667D128A61783985858C3BB851DAC3CB3231571B10DD1415AADB722E81F29
            4597BF1D6337BA99D6179DD1E2A60ABBE479A3630BE85DA1699C6CA1AA9281A5
            5D38D60B292C986936AB20A77C3D4FA578C8799B58D9C41F9F4D61E2C51A76DE
            96211B2F16D23FB49422805CB3C88DD9D093C2D7FFDC806F1EDF2500E2470D2D
            AE2A3ACBDB533D1E63508D10DA637F065DE81E81E640447E96FECE264CE26F0F
            40648A429C98C2D4040590580CDB3B3B580C6C613A7088F9F97D049E3A908D72
            00691B8FC3DF5F85D1DE1E0CF474A2BBAD19CD956E3EF44A1793362C00C2A996
            BF1C4058715458BC4C56C7E6D60E5E4DCDE3F55200A18D28426F3CC438F01C77
            953781F17F74E2F6481FBA0880743637A1B9BADA022096215B8A0491AB0184ED
            DD15345E5DE3627F36513FA0510D1DC6B5B54DA2B8AD7DBC0B6C12100E62F189
            03F123B7712DDCD54974DD8961FC8E1FF76E0E9248CE6F34B61ABD1954C34B35
            1B537F0980581963D249D0753E3B462E5516C18C7B1A069924ABE9462A8DFA1F
            5434F22C76CE5401A6C871BD9E5BC5D2DB080E16CA84E61439D70E0D9D7793B8
            FDA811BDDD9D6CE4B1AFB10E55656E384894AA936DF0F49F4DF45EA94C020730
            1B3E3F148114DEBFAA4148379C20C1C69A5CDDC69F5F4C637A62195B134E240E
            A50ED9E7F0BC7E5E4B2902C8558BEB60B58EC6F0F8EB367CFDC51DDCECF7A392
            CA64909BD5AE0B8912C91A92745EE655CAC40E4C00810090DF6804C2BD360919
            850042BDCBF31831CA5B5B58DC209EF3FA3EE6DF86B1F5C6C53A8BE99CEF8E3B
            09F4DCA8C7685F0FFABBFDAC89B0B1DCC50184D5017E650051B8B40909FA183B
            766B6F1F13B34B78FD2E84CDE009022FED489EF0BE834A6F1C23DFD93032D48D
            5EBF0F3D6CCC6E0D1F2C6591C6E787AEB354083F5B9F0620EC18345E27E0D18C
            8818A89231D96298D607D682985FDEC0D27A002BEF4EB03D5581749477A0DB9C
            79B4DE0CA3EF660963B28D0DF6A2CBEB4585A784CD8FE19FC9AFA455B8F397F6
            094913CBA7F74A008171AF1811880540D87D414E7ECE70A0A8E2AD8E442A83FD
            E34312A5EE636A298437539B587DA12271EC363E8FCAEB0F7D0D3C7AD48581BE
            5EF89BAA5047A20F3A88CD4ED39CE442B2F3ADCA74B06A4686BA56500BE1E7E2
            F2084493DDB0C6DDCF7B9C322402995EDFC65F5ECE627A6A11A10907A23B2596
            7457715997520490AB97AB2A8DF63B713CB8D385AF1FDDC1506F3BCA555EECB3
            EB7C361DEB9E5665E7876A34124AE96A99EC517EE30002984D62DC63339F2BFA
            F0D2D4C4260190396200DFAEEE61E1ED39F6A64A0880D026C22CFC7753E8BFD9
            88F1FE5EF47476A0A3B9160D654E21859EFF552210F11B88AD317145DEBBA160
            E7F008D30BAB78BBBC85E0E601D65EE670BECD8D43656B0243DFE818EAEB60EA
            B603FE0EF8EAEA589323AB81D0FD9313184504C2EA01945567A9BF5C95C2B2BE
            4E534CEC486DFC6FE94CF528893E42E7312C2EAF636671054BF3BB084ED848F4
            E131725DE54D49DC7898C3606F0B01E14E0CF5B4A3B5BE8E0D2A63335E745D18
            55D522DBF9F18DAA975C79B1CF3285A509B8E4CF80AACBFEBDC26E6F3EC1115C
            3B0C54BA84DC1FE4D8825B216C6CD2FAC736265E90FB63A1C4902EA1E9ABDADE
            386E3DAA64B5A8A1813E3457B8514EC0C34DBBCFE935C8E70D36A3AEA8A2B953
            F48440B74420E229D495F70184B10655114D9AC7CA3AD209B0CF6CECE0FB57B3
            989959C2D6B48EF04699C88E7D0ECFEBE7B59422805CB57494B524D13196C2BD
            916E7C452290C1AE360620F441B23339051E813069735DE4EEA58133146365EE
            9BA7AF3E470031D26D96657876C67EAAC60348ED595EF6498AD4403812413014
            C2CC6A006FD676F16E328E03CAAE1100D2F9208DA191168CF5F5A18B78F96D8D
            D56828750800F975535852FF3897D35804427FBF7F12269E7D0093AB3B582746
            62F14912912D37FBF38A9618FABEC8A1BFC78B01DAD9DDD3858EC6260B8070CD
            33D994276BB0928765DDB78B2A01FCFC16BEC6E9B1DC0BA6B9F7542A8DFDB328
            A677F699FED5D262102B04E0C241DE434397C39D6375A4D1B13A0CF777A2ABCD
            874E12C5D5100FDD6EA3DBCD899E0F9B00109BC106542E78DC9F78770800E195
            1F9B71122000448C3D93B7B4A87768822840CF5C3C4D8EEFE004CBEBAB5821C7
            37B7788CB9670E4EF1660E1879D61A53681FD77063C8877B6303B8D1DB857A8F
            838DEBA53D5754774E46F2BA4189178E8322C1531CF0350022276F4A7281CC17
            5000990DECE107022073F38BD859C9E070AEA25848FFC0528A00F2E1458B95D5
            BDE7F0F56BB837DC8BC75FDCC640671B4A19C73DCF0044358CA818C624B49220
            C501759330489B0D95CF8C85251FA82BA54C0C4557D5307CAC29CC42C0A1AF9F
            46CE10080631BDB281D72402599949E288F65B1000711000E97A98C1F0989744
            207DE86CF712CFB98A0088FD6F0610E975CB08842716F9CF594A9F65921E2A8E
            C3112CAD6F633AB0CFB4A566BE8FE26CD3C1DE57DE1C45E7FD24BAFD4DCC708D
            0F0EA0ABA599182ED58C40A43FAEC08C4060177B78F59254DD8B00435F4F2413
            0887CFB0BE778C276B1BC4433FC4DA9B380E17DDC8A7C5502D471ED5AD71F48D
            3A313EDA89D1811EB434D7A1590C92D245AF9131188C32DB98D08AEC95B05CCB
            8FBB310CC780CD336146372FBAEFCD7BB710401483DBAB431173E381542E87B3
            588CD5A0E6DF2D62F1DD061666B3D89EAB8696E35B735565E11B4FC3DF5B877E
            12E58F0CF8D1D3DE8A6A3ADA99CE9D27E79F1257F8344D134000C97E13DCAA0B
            8777690A4BE72C3D59EC977FC299583AA683BBF8F1D51C661980A43980648A00
            72D9528A00F2E14543EA9A7E02207D3AEE0EF7E1F1C37126EA464B6A14406817
            7A0180E87C8A1E771885F913B32C788F831540FEFBC1832E33CD22E5AF75B321
            92BFC3925236C7DDB20844131C336114A98CC9C6661053EFD60980EC626D966A
            37D102A90A6719558FCD6168D487B1815E74B6B5A2A5AE0AF5044054238555C8
            C2CA2BDC28C9B9E7F2C34D00E1FFEAC22B355A29C01BCB6899214351CEC69B38
            4F2351AC6EEE619E18E8C5E54D4CFCE7294E8376969EF0D4C7D07E270A7F471D
            860880DCBF35841EAF8F8D1AB669A28FC7A0658B53C5BEB1993337140E2997A5
            AEAC0062BC46EB1E990C4E4E8FB14B228FC5D00E7E5A0E62732D85DD090F32E7
            BCC0AF3A355478E368E9C9A2AFB305B7893373ABBF0B753515A822E7CF61E373
            47188828329D44337776DEE468DC6D9FCAE5E540C946F2B23B9E03886A6E4DC8
            C6F3CFD3C5D02A5DE5E7801A635A388FA552383C2500190C6066610E33D3DB58
            9FAB42FCB8DCF040CA5B33B8F18D0BBD7DEDE8E9F4A2AFBD11DE861A540AE144
            956A92C9B88101964863E98A01728A915684319385DD3FCA054EA466113D5579
            36408105400214404804B2B0C400E4A008201F5C4A11403EBC38809CA1B54F61
            6C97AF1E8EB219DEA5ACE899659DE8ECF1D485F01F03109EC2B2125D1561FC54
            E1317D7E0022BEA42C842E73FC853AAB8AF88F2E46CF14DDC07961C8C3E7E758
            0EAC63727E95D540D626F3387DE761E343CB1AA2E8BEAB6168B8870048373ABC
            CD68AEAB448DC721E69A73E3A71A7524EEC1720320A5F1C57E189220A23B414A
            CD8B484476E0D0A981D42048C31289122F78E7188B3B47985D5CC7ABFF3CC2E1
            8A8319147B490EDEB11374F57830D8D78B47E3B7D0EF6F63D21976D6E428A207
            697A148866345B813694718684F185E8AED7441F0B44A444712D458C62F43C82
            EDDD7D06BC0B1B5B78FE3A82DD79373267420596F57C44D13CA8C1D75486BE8E
            368C0CF660C0EF65C289B4F461A77D4606478C6B75D123B61BE9524B15E41744
            204CC25EE752EC66815E6C4ED30DDA3ABB0E3645A4B014248887914CA618706F
            1D1C62757D1DB3C428CFBD2680B2D62094001416E9370F6771FBDB3A0C0C76A1
            DBE7453B1D195D5E8A329BA9D46C21751B0C2C0E5C044E6C3285698DA415E3F8
            4DCAAEA8D3507285CAA3354591447B4EE59D0D1EB01AC8DCFC12B6570980CC56
            983D38C555B09422807C78490069E90501900101203402A14F5686E5C7F9AC72
            85E95CF11496EC7295A1BE6C5B922CACCF1440AC8106783358DED2A820BD4DC9
            EC31BC6C028A69704089C463985F59C1F389394CAF841178A522B6ED627F5FD1
            728681BB3A6EDDEAC7D860377C2D4DA8ABAA4075092FA22B05CC7CC9F8323DDD
            CBCE963585C5CEBDC627F1D19E1CDE110D23A5A2E534C412491C866358DE3BC1
            ABA959BCF87113A1E9721621D1C152355D61B40F6671E3462FBEBA7F87697539
            89017331ED25010D524C92D254756EB039A597EB783914C59412A1462A2F4CBB
            8D0B43E6543E0E37453CF3A36412BB87B4737F0B1B814DAC2C9C60E58903298B
            022C9D214F59571D7D6518F4B7A2AFBB03BDFE0EB435D6C24E9C169BA289B850
            1A4A45C4928A38AFCA8573F60900026B17936E91B1A13821A2014DB09F646E8F
            1E27897CF2C46938CFE70878C410DCDBC752208877CB012C4D85B13B6751DDA5
            C480E604061EABB83DE6C7405F173A5A9A19B9828D3A1663A0CD7B43A4E80C20
            E10E4FA148A5595F3446EBBE777806D5A5005C68A3E25CE8103FBC2291D2DC02
            3657524500B962294500F9F032008444207787FB09808CA0BFAB0DA5AC8929C3
            3A627911DD04105D4CE99346AFB0DDEE730510188E9B2EF2FB794800E1DEA622
            C800762302118843C50A45DA284C00646E6515CFDFCC628A0048F0A50DC93D5E
            24A70072E39E8ED1913E3686D5D7DC849ACA2A541A00C27742261404645D7996
            8C7E3C790817EA0C7C9220F730E99C90642A8D702C85D583305EBC99C4CF3F6C
            6063B21CF90C9769A1FD155C6EBE1DDF3EBA879B24522A71DA51429B46152E67
            2FE31BA348AFF321501043C358E77A5E444C39CEB6A2C0A23159111B72C428A6
            C87E86E371848E4EB1BEB589C560106B2BFBD89CB02112E0111B3F4002BCAD29
            F4DDCEA1BBBB0943DD3EF4F9DBD1DA5487DAB21223DAE111AECAD5722F5277AF
            9B1DF3C11B036604C2A2418D79E72C85C5020D5E0B33C7C78AE23678DD214D8E
            FD984EA724C7F82E18C2ECEA3A966649A4F5CA5D30A4C9599E45FB9D186E8C37
            318A7C2F71D0BC0D0DA876D99842017DA7AACA629BE848544CC6A32539F74165
            60795F1BC765FE56F0CACCB1D294623DB32900649E02088D40CA8A29AC0F2CA5
            08201F5E1440AA07680A0B0C401E3F1CC3202DA25358C8678977CAFB3D388D97
            6BFF5801C4089E45AA4511A1B779CBFFF72F2B80982C1ADD0011DD1241A98C73
            C43B8E35235870880844E700B2BC8CE7AF67F076FE0CC1672E64CE6D6C9B95CD
            6718BC078C8FF51300E986B7A511D515E5A8743B3940892CB46AD41614318344
            9EAB0FCD3CD10D1B69951291C279AC535924B853D90CCE9359048ECFF1ECD504
            7EFCF332565F952027BAD1A98C466DD7196EFFAE0ADF7E71172383BD28270057
            4AA210079D3EC91D661181C84E77DD8013767EA4A89F688C96827F39D1489AA1
            A9341279504AF15268072BEBAB585C3C4070D28ED89E8B442C36E3B83CF51974
            8C6570A3BF1E3D5D74A8522B3A9A1B5155E681DB664619DCF4C9FBCFD4AC32E1
            F77D8FFCD3EE0F0E20B95C8E85A176C5C62467A46F6F765E28EC386937773C91
            C16EE40CA19D3DA6823C35BB89E5172AA2BB1E23E56877E7D03C1CC7E07839FA
            48B4479FAD363ADBBDA20265767E7C0E9AC854680D8AEBC8F18F1184154B7DE7
            43B5271340E480290319C5EBFCDE3598581440580A8B46208B08CC6771FCAE14
            7AAE18815CB69422807C784900691100F29504106614B2AC71EB2280B0848262
            EA3741F4835853587C7D5E0022FB1EA59621F7CB88D7A970106163DF759E5356
            34B3584DE7841B00128D62F6DD12930B99983F47F0150190301F4BCB00E4814E
            00E406C6867AD04A0C614D390110272DA24BF303918F967EB55973B96A96C565
            86830388EC89E0DBA606309ED5100A27F03301909F9F4C62E98D86E87E854195
            2D6B8C63ECF7767CFB780CA337FA515DEE2120676773DB5545354613EB723EBC
            51E712D3EE75B9B796C49BAEB03E880CF9ECB3641ABBC7C7D8086DB1B4CEDA6A
            08CB6F48E4B155C666A6F083D551529D8677248FFEC16ADCE8F4A193F6CDB4D4
            A2BEB20225248A612A08F413451AD5A809D07D5278DDC526815796BE3F35F2D5
            2D3503D0A2788EFD354D9D197AD3462A939F130A2089541EA767116C1CEC638D
            1CE3DC7200532F62387A576ED061155543953F8681FB760C0CF8D1D7DD896E6F
            23EA6B2A514E677E289C84427BAD5455E37D4852F15A80655E7C2E4FADAAA239
            13054EC44500310FCDEC676280AB4B0001A683FB2C02999C5EC2FA6B1D9190CB
            00BDE22A5C4A11403EBC188DB79F03C8BD9B04401E8D721A2F2BDE65852AA808
            30C4B4BABCA25E800A0E201642AADCFA7FF7E1F1BDBB1081288A99C6D2048818
            E9388535D5F3874F1329040120D4133F8D9E636EE91D9EBD99C1CB57516C4F94
            209FE627A9B2254C0004B8333E8C7102205E022074BA5C8593CBC218A918C534
            BCF25599D652AE3B868BAF4BE560D9ED4DFE4B9397B622493C7B3D8D672FDF60
            6DE518FBB30DC8269CEC53DC95690C7DABE19BAF87307663000DB555A82B75C1
            452310616814295B0319594A032EE4E4599AC59C9F4EDF96257F78769EC0D6FE
            11D636B798B0E3C6E61E82F3291CBCAB413E6B461EAE8A345A8752E819AA457F
            4F1B93BFF7795B087894B0BA0065FF39981AB01011B43460B0D28BC10F7BFF8C
            7D5204620110C63B145221AA053CF8470BD69BCE596F91588A110316378324C2
            0A607EE6182B2F3D059A52CE321A5DC53034D68421729E7BFC1DF052C5DD5227
            89AE5438F40CDB3E5502500D01441971F0E7488E5466D4945F0940F23202619D
            E84B587D0D44681DAF0820972EA50820572D1D65DE384B23DC1DEDC5D78FC6D1
            DFD58E32F6CCE6F8CD2D29A430FB40E4E3CC6E7745B6287DDE00A2CB9A86D835
            9E79E120C20AC8722CAFA0F848F9168D0048069C55747A7E8ED9A5253C79398D
            A7DF2771B8E4366C5B657318371E02F76FDFC4F8702F5A9B1A5151EA4199C366
            4408D63E107EF6458732AE06900B97CC340E5600018FAA52E4C0F66269BC9A9C
            27403781B5B57DEC4C5618721A76B786BE2FB2F8FAF79D1819E88597EC677355
            391B20C6041F35DD00107E12F26262A1F0FEF37CEA9EAEF24E69620691A5299D
            5416BB074758D90861656D03C1E01E42CB1A8ED788614D988CAB92EA389AFBE2
            E8ECAD444F77076B6AEC6AF312CFBC0A1E3A798B4A79100071D9E4BD243BE14C
            1504C91D508DC6BA5F98C2B2028862697E040CF613BF702AAB0565721ACE5329
            12619D602318C2DCCA1A565776B13E69C369C8A4ECD25461535F14C3B71D18EC
            EFC68DC11EB4795B9960A2CB0EA63D66230E1A4D41D268876A5D99464A1C3315
            CB5478B44F8F939723F58263FC24008162102FA6037B4CCA648644206BAF1506
            20C508E4F2A51401E4EAE56948A2E36E1CF7C77BF1F8D13D9EC2A229292D0F07
            4D6B6839911E28AC8130CF483CBCCA6F05403433A7AE2B9A18472A1349A2E745
            13293BD1FB92279E79963CE89459741A2100B2B0889F5E11EFFECF691CAF9A00
            52D17C86E1873AEEDFBB85DBC3036869AC4385C78352BB2A2210E55701908B33
            BA7546B596B2153A9264DF0F12694C2DACE0250191F5F51036A76C08074A399D
            D7A5B18EF9475FB5B07E904E9F171DF5B5F0B89CE49A6B2C5DC4A8C6AAA07FE6
            733CD9A6D859A15C233FE7280B8932AEC82EA408B29E2792D8DD3FC63A8D3CD6
            378951DDC6D6521EA79B65C825B9574E0FDB5D9524D16E18EDDD95E822F7595F
            17018FF6363436D4A08C58560785C07C96BD9F0E34E351A19057615598427D32
            3B2C51F0DF0420922E2D75A744DF89AE1BEAD369021ED17406FB47A758DD2420
            4959572B240299CAE364A3CA6818641156750E37BECCE1CE700BBABB7AD0DB4D
            8EB1AE121EB7831D23036A9DF7DE50F0E051964C632A8631D7989C896407FE8D
            00A22B468FC81401F73FBF986111C8FA1B05E7DB6E630E4B71152EA5082057AF
            92FA04DA1980F4E0AB870440BA3A50466936F93C9C76454CABB3C1E4E7FC4601
            C46C6F104574AD206A57A4682475D1349E77A65E368D4068DE9B525A4FCE2398
            5958C24F2FA7F0ECFBCCFB00F248C7C3FBA30C409A29809494C063533E024014
            8B09FCA88382410E1233EB2580A429802433585C0BE2CDEC125689410FCC26B0
            3FC7F3F336A706FFBD2446EFD5E246673B7A3BFDE8F635917D75336701C20B57
            25132847E32FB2DF368710F8239F4129BEE42B91CDE1384E22B193532C6F0499
            06D4E6C60102131ACE363D051A50E54D313476A4D0E977A1DDE76345F3CE761F
            9AEAEA505EEA06C10BD8595D47D406549B71652CD5361EFD88279A018862BE8B
            7FF34B8AE8B2014FF6B22842078DCB95D0B91C91780A4767510436B7C9B95DC3
            E6F60ED616A2D89EAF14E9411E61B96A726818C8E2EEED7ADCEDED44BBD747A2
            8F065494BB5843A4114389F9282C7D256A37B21A2609DF6CB0AD0010DE8A743D
            80147436E9D60844B2B080C9C02E17539C2400F2B60820572DA50820572F4779
            9AD10CA93AE8D734026129AC3CABB63100C9EB42D48DCB47E8FA6F1340A4EBAA
            88FA07ADDB6805C68747201A6F3FE7028254228218322ADB9D252F1E9F4530BB
            482290972402F99E44206B25172210E0D1C351E27972002973BB19C309BF3A80
            08432100C4F84B0A20E4A08ED27422DE3613567CB7BA8EB5C530B6DF94B36840
            75E6D1763B81A1B10AF4B5535DAC6E12757A515DE6E11DE9340A51850A2CDD6E
            36CBAC8EEE20C64CB533AA6B921C462C47C0E33C8AADA330B6F60ED834C450F0
            881854E291AF98D3F7549B8E2A2F018FAE2C39271EF4F96BE127C0D145C0ABB9
            A11EA51EB76076E5F9E02D45B2AF4C3D35DE79CE8F3107133CE9FB6DEFF50F16
            9EC5ABE4E62FBECF6CD4E4FA566C8A1F05CC741EFB2767D8DE3F62C7B9B8B286
            9D9D0836A74B103B2833B6612FCDA3F17612DEAE12DCEDEEC4DD9E4EB43636A2
            BEAE022EA7CD501B60E95263D4A1FC5EEEBB906117CF9A240F2B526F05D700C8
            07272D2A461FC8144D61BDE06ABCEB6F544476DC22BDFB793CB39FD3528A0072
            F5A26C91E61B097CFDCFCDF8F68BFB18EAF3A3DCC653190E1A5EE7A947686346
            E5371D81E4E4C30BA3894533143AF87BA82694CE5BD0B9934873D0361E81A489
            E16400B2B4881F5F4CE3C50F0440D63D46F6A4B225825B5FD8F0F0C108C687FA
            8871ACFDEF011062684F3339840E8E88A10B62FEDD0AE6DEEE61F3551972293B
            14120D340C44D17D4B25C6BC15A3C34318E9F5A3A6BC4CA457E4B43DC1B8D2F8
            C9A08D823427CF26EE91737944C02340A73306B7B1B641BEE6C33858B521BEE7
            34220FBA81D29A24DA875368F5D5A2A3B51E43BDF5F03637A0A9A91E1565E52C
            4DAAB366BD3C4BE7D815530F405C1548E912B3E388FF8609E71400C82F030FEB
            FB35216B22A73E26721AC2911802DBBB5827A0BCBA1EC0BBC503EC2DBB113DF0
            18CC32AAE5553798847FBC94A910DCE9ECC0CDB656D45655A0ACCCC93AC9697D
            4932FE74E3D9B102884CC8E946AF903C2236C9F2238AE8D6884A2E53AD8ED7B0
            263776F1A7E7D3989A584070CAC1A8C74500B97C294500B96EE9A8EF4EE2EBFF
            5987EFBEBA87E1812E54D9F983C92438F25996C2527FE33510DAA9CDC77128C6
            0020E32156602A0A534F34CFF3CD2CF0A70042BE639DD5E1334C2F2E100099C2
            AB9F7238DD283540A9AA358A91AF1C7870EF26C66EF4A2A99E0288EBEF0B2090
            E7DF4C6165C8C509937D3D3E3BC75A680F33F38B78F934808DE725C826EDE02C
            A80C5AC722181E6AC0C37BB77187EC6F4365391F2E25F59664B55A6C977E4B1B
            04E3990C8EA349025007580D86B014DCC4F2C43963A4E592364B215983A72E89
            FA8E14BA7BABD0D9D68EDE8E56DCE8AC467565194ACBCAE0763A0DF0D6857864
            61265F345C324D28615805B2701696E59D9F30E8EA43EF91F232948D9513758F
            D35882D577DEAD05B01C0820B0BE878D4917E207654643246533D286C8EE7B40
            CF60077A3AFCB8E56D42674D354A4A5C7038F9B1A00027CC26565DB5103CF88E
            71A054D40200B99A8565DE1BFC1F9314A019FA6B1A092873985CDFC11F9F4EE1
            EDAB4584A63C489DCA79259FC733FB392DA50820D72D1D755D497CF52F35F81D
            01909BFD3DA872F1E9E6766AF8F239CE04510A3BD17F6B00423D695D336775B3
            02BAC1E011845AF1C0B1063956502686D9CE19386912891D9C8631B9B0809F5E
            4CE0CD5FF30440CA4C00F14631FAD881FB0440C6870480B8DCF030DCFDFB4620
            053510725011B2AF91581CC1DD63CCCDBFC3B3A72B58FAC98E74CC2E2E8D8E4A
            B2BFB7BE70E0DBAFEFE2C1C80D34D554329912D60F23F2EE144469CA8AF2AEB2
            79DE20B87F7A8CF5BD236C6C6D23B845229BCD73EC4C9520BE5F62EE1F8D3C6A
            D3681B4AA0C5578EAEB63674B6FBD1E96B84AFCE8E528F9318556258D9E8567E
            FE3509E4C6B9905DD8267D57F0208CBBEB2A0029B8F62834B6F267F6A5198531
            2E65A8F2BB998DDE3D4F60F3E0101B24CA5A5EDDC05A601FBB2B3A4ED62B993C
            0CFB2B72A22A7D71F8867574F735A1B7B707DDFE0E745597A3C1E582D3E9806A
            97CD7D625F55C90AD47801DD9C5565EE2BBD65A5261AB860A276650AAB701BBC
            979077B86BE2F82831209BCDE0CDDA0E9F89FEF30AB6A6CA914B1447DA7E6829
            4500B96ED199E8713CFE4315BE7D4C67A2F7A0C66563923F9455791140AC345E
            A9F1F45BA0F15EE07F5A3A1CB874297B59E1234C99A1920F2B39115905ACFBF8
            F0F4141373F3F8EBF349BC79720980B008E416C60C00717100C1DF3302111742
            1C6796FC9320D78CCEA7D83A8E607E7119CF5ECC63E2FB3C627BE6D858BB2B8F
            812F73F8A7FF758B092BB6D455B394253525369B60ED10E44C697936C52E9E4A
            E3E02C8CD0CE0E4B5B51A31A584A617FA584CD84D7354BDAAA3605EF500A5D9D
            15E8F079D1D5D101BFAF15CD75E528776970D87983A6ECF6368FC52C24CB9F75
            E35CC9B48E797719421FEF452E85E0213D77365BBCE04D9A65FB604409CA41A3
            CCB2F0799CD576E8D85DDAEBB1B2748CAD793BE2C7EE8266C1D2C604BA46B2E8
            EE69407767277ABBFDE8686D441D893EDD2AFF4C9966D34DAC623F307D31557D
            EFC21BFA6D96BA0E8F40AE00900FDE2A0AE4D8379A264CA73378BDB245006482
            00C80676670880A48A00F2A1A51401E4BAA5A3A6238647FF588E6F0880DC1AE8
            456D0997D0A6427B9701089F952D1930BF110011750D664A6CBA9078E0E90AFA
            1EA6F3449BE904FF5FCB8B0D1000E18D840440C22402999DC78FCF2880E4D824
            3703407C3C027970FF164B6135130029FD2F0310717C0AA5D6122F93EC3C05BC
            FD4802B34B04405ECDE0D97F24100E98A3552933AAF35E1AFFE3FF19C0C3D161
            B434D4A3C441A2031B2D7CDBD8F672991CCE7359C4E2291C1E1D23B8B783D0F6
            2E36B649E4B116C7CE5C05D211B7653F689F07018F5B496250ABD04D40A3B3BD
            8D8148536D152ADC36724FE9A24C6C51D135EA1826C3CAECDD973FEB965CBE94
            193461E3AA08E432A979B1BB461A930F5B029224F2382191C7CEDE3ED6825B8C
            CDB6BA7C80D08213D1BD52334547D3564D51B40E65D0D3DD88DE8E3674F90950
            7A9B515F55068F5D15735E641F8B950168EEDF65FB25A70FC2726C94467F650A
            CB729E9482F366D29EF324324D65D278FD6E13FFF1F3045EFC710747CB15A636
            5971BDB79422805CB77454B54571FF1F4AF0ED973402E9451D9D92E6B0312E3E
            A376AA7CB0D05500F2D94B99F09949BC8150A846D046AE4C3E4BC0220F3B3918
            A7DD099B987B22A93ED423A5004207371D9D9DB108E4A7A76FF1964420EF01C8
            574E1E81DCE84173431D8B404A549922FB1501C4B87205FF83CC73335D2772DC
            47F12CE657D7F1ECF5149EFC691FBBB3A546D197A65E5A8769EDAB1DF74607D1
            D1D284CAB23262E4F900AC6C9A4431D1388E53291C84CFD828DFB58D0036374E
            B0B3019C864AF81C7339B98F18D4D2BA24BC835974F612F0E8F0A1BBAD15BED6
            2634D456B3B1AD34A2B58BA855B2AACCE2F745E55869774DA55A7987496E96D5
            505E0520D6015730B66B7E8E9EE77D3E4912799C9C4511DC3D20E011C47A2084
            A5A5536CCE3A5823A6116591BF725765D0311A45575F2D1380EC6FF7A1A5A511
            0DD5552823E7901150606177F193CE5356E60E8AE849351C02C9082C5C9C9576
            1D80C8BA87AA989196E1DED1F925B91C12A9245E2D05F11F4FA6F0E2DF8E110E
            797EC19DF7FF9FA51401E4BA45476D2670EFF7767CF3CD5DD69DCCA4A61D0EB8
            9D3636298D17F38416D66F1640B82C852E726F544F299D4DB36979D94C968087
            0D6EB79B00A7134ED5618CBBA5C5D404ED03112CAC89B939FCF46C02937FD508
            80941600C818051012818CDFE84313019052A7E3EF0B2097168A398788FE1726
            C8475330CFDECEE0E9F300D6A8F863D4292E0F893CDBB2B8FF2F557830DE4B0C
            7E1B9AEA6A51E571224B3BAE89213D393945E88C7C1D1E23B4B58DC0C61E8213
            C413DF292F30A63687468E3F066F7F1E1DEDF5E8F6FBD8F6DA5BEA190BC94322
            5A36F38219373E639D0D7252940BDEB2040A337505A17B654D3E151A590188D7
            D4403E700659149ACB661127D1D6693C83D0DE0196839B580B04100C1D6263CA
            85C896D965CED27F9E3C9A8653181C2A455F8F0F03E4583B0978D4527280DBC9
            34E454D1CDAF71C5494E8B5655C3D0CBE3284CD9C9E393B956133E3F0640F859
            D1CC01603069BCF4BDE9741AF144122F9702F8B73FCFE0F5BFC7113B2EA6AFAE
            5A4A1140AE5FEE8A1C6EFF431EBFFFFD184B613596BB59673295FAB6E1BF1E40
            3EA43A2A87FF5825BCAFEB3C366B20A6EE2EE5F8A773199C47C338390D23491E
            2AAA465B565A8AAAF20AF26F199C0448549B0ADA879DA4004259583402999DC7
            5F9F4E60EA6762A0038511C83803901156036966004280D8D009534CC3A05C0F
            20572AAF9A6FBAF00E91FAD0698F4B1ED1AC0DEB5BBB7835BB849753AB589948
            E064AD0C79D1A351D19AC6C8776EDC19ED417FB79FE977559438118B2770B073
            80BD837D2C90C86375F31827DB291C051544764A2DD2DF3A1CA559D47424E1EF
            77A2ADAD1E1D6D2DE86A6F455B73034BE59438683D8DF697E4B8F4BBEAE28C3E
            451ABFC2748B549C3147D4C2001003381479ECB21262F9838F9C96C83F4F63B4
            D6443C8EC308A5259F62637B9B441FDBD80C1D60679D44716BD5C8A7AD1A5739
            340CA5D1392CE6975021C89666B454979388D3C634BC94BCC6FA8728832FAF0B
            83AEF079299A10C154156BBD47DC1F06666AC61E42DE21D715D1E5B1D2CF53DE
            07109ABE4A269388926BFB8A02C85F6631F11FC4810A1701E4AAA51401E4FAE5
            2ACF62ECBB2CBEFB6E1423D47B2E2F219E948BCDA2A6BA3D4CD6E2120031130F
            32672B00E492A2E6A7AC4FE5EF7FD436F98619B79FD60722B173ECED6F637B77
            1B914884C9B8575554A2B1BE1EF5B5F5A8ACAC4289C7C38E3DC5525D791C8779
            0AEBC9D3C92B01647CB88FD5403C1F0D20303DEEC213F1FE6B17D93696E353D8
            4C6D02F85A964970247527F1A88F30B1B082B70BEB58DF384068CA8118E5FD83
            CE494F63E0B182E1C1767477B6A385829EC34E40F5043BA11D727EF630B9BC87
            E5093B522725C8A56C059EB8AB3C87E681385A3A4BD0D3EE45BBAF051DBE2602
            44B5A8A9284509AD03A8546B2CCBF287346A51687447E211DD50252E3C36693B
            0D635AF06535AC171D96ABEE2731824A55ACE8CB1866F11801D5E32304F78EB1
            1020C0B1BB8FE0D6093697EC38DBA6B354ECC6FB6D6E1D4DB732E81EAB2040D9
            8AA1F666F8BDE478AB2B514D9F150A94B91C930182DD8EBCDD21AEAF1C204627
            48E6D9A8645A3CB72B6601DD24A5883B43C8E8436AD1A92AB4C26184E2DEBB50
            03B9C83653C08E93293513A08CC6E278F52E88FFF3FD3CA6FF94250062C7E792
            2DF81C97520490EB170590D16F33F8F6BB11DC1AEC454B8507651E02222E079F
            0AC1BC2509208A3178F3EF0120D782870283DFFE298B3EB4D413A56AAAF14C16
            87C787088636B01A58C5C9D109F3722B2B2AE06BF5C1DBD28AA6C6465457D5C2
            4180344B6B0A5A9EA5B0A6E616F0D7679398FCB9308555CD52582EA391B0A981
            0088C3019790BABF0A402E4B6318F31C2EFEC60220D6DF89723103102D976614
            BAB4EEC2EE5118B3CB1B982446633DB883D5973AC2414EB92DA94FA3EB1E2D02
            D7A3ADB505F5D555ACD2757048BCEFD016F6F64EB0BAA6E270B9BA40EB89EE3E
            559B6D1EC8A277B80A5E5F33DA9B9BD0DAD4006F630D6AABA9AAAEC29C0F4A8E
            B5293931B08B461E0E265FA95F381C6127CD9E3ACBEFCDF367BDD7207E63BBE4
            EC156E5D06AEFCB42AEC3EA01E7982CE323F38C6CE3689B248A4B61838C2F64E
            04BB21E068A3F0985D955954F7E4D03D5C819E9E36B47B9BD1EB6D446B03050F
            273C54929D02472ECB230802209A9DB53A420A98D0AF0CF93D9546A12C34875D
            4C231441B5AA589E29397FC038316AA13F61008F5588B1F06E5104038B464199
            4C06B1588C44DD31BC5A0EE1FFFC791EB3DFE7918A1401E4AAA51401E4FA4501
            E4D6B739DCFFA21783DD9D68239E68436D252A1C4E6EF45858AC9B2924297321
            FD42914E303CA8BF11400AC275C93852ADA652B3FC5F1808DD942257589E1DE2
            E1E3A9AB342D8693E73B9ECEE0E82C86CDAD4D2CADAF62652D88C3AD3879C054
            9494BBD0D1538F4EBF8FB187BC4DCD242A29235EB9CA14624F4FCF3037F70E4F
            5ECFE1C54F499C6C9418C689D540BE76E3D18371360FA4B9A1061E62409CA2EA
            6B63C7951727A730CDC721E6FD2A88517C956F65351C5EC8611D39E2DC68CCF0
            F2414F04EA90D3B34C86254B22100A7AEB5B3B585CDBC6FCFC2AA67FCAE224C8
            0BA7AA53437D7F126D37DCA8AFAF41453989B872791CEE9F20B47C86E34D05F1
            533772699BB16FB4585EDE184353570A9D9D35E8ED6A27E7CACBD256359565F0
            10C07539E55C11117D29E6F05EE9884862AE79D86A4193E07BF705242CE8C694
            C00C639D71F36C6335963CFF5E4C97D485DE141302A52C2650369D1D99AC8EF3
            740E472767580FED616D3D84958D6D2CCDA4711652912191563E2BBAF1C9752F
            AD4FC03798425B67397AFC6DE8EFEE20F7463D1A6B6B5056E222D758C4188CA8
            9167F7AE4AA32FBB6C8414C7A7F368483E2FAA2A66B95800CEBCD0FCCE80A543
            5C6A66495AAEA888C8C1B7BC19360FE32154046184EA7AA5B31984CF23D83F3E
            25114808FFF1EF01AC3C21D150A6081E572DA50820D72F0A20C35F673172A703
            FD9DEDE86E6D265E783D011087689ACDF32FB10CB96F6B6241620BF02B018850
            F0D1CD8D734F2DCF995434B526DD55CDBCC40CDA28E5585A1C3ED21DF1BC8228
            351AC4A06EEE1D6235B8CE26C92D4EA4115E7333836177E9A8EDD7D13B5E85DE
            5E62185B9B583F476B05CD6F3B113D39C5E2EC3BFC3C49A29027711C13002964
            61B9F1C5430220C394C65B4500C4C124F159D31B7B5F9E7B8CE654AB429FDA9A
            A32F6057595E14130115E3EFB830A422AC2F2B9FEB599EBA8013E7F138F64814
            B2BEB98FC9C9793CFF4B18BBCBE546479EA32C87EAEE1CAA5A1CF054D9D9793D
            DA48E368CE816CA270CC29ED7BA8F426D0418CA9CF57852E1F2D967BD1E66D82
            AFB98145AC6609DCE81612AC2B7E634872829567555807B9A02A6BB1A752230A
            624E470A5CAB8A6A69D10154AA46F5B472AC6EA7D2FB95D6226834A0D294999D
            44912A126915916806DBA7516CEE1E6335B48FE0E62E3696CFB1478E399F520B
            F6A7B43E86B6E128FABAAAE16F6D440F712CBADA7CA8ABA94259A9878B3EEA62
            47155EDFA000C2A44B6C30B67531F368FDBE60E4893CD706555B31EE05F931B2
            049F171BB5897FF99861B12BE60C01AEA44000E4281C26C7BC87D7CBDBF8FE3F
            77117841EE956C1140AE5A4A1140AE5FCEB22C061FA7706BBC0DBD0440FADA68
            3EBB11E53607BB3915E1DD15D0212588E8426BC7001005166AFF272F6B0462A4
            1E2CDB338143339FC2028B0361754494A4296C18D45946C3DED93936B7F70878
            D0614701ACBE3BC3E64419325131AF82316C34B48E65D13B5A89F6E61636DBBC
            87525189C14846A3589A5D2200422290A7A90200A9A4004222902F6404525F4D
            22170B80409C47B6BF6A018D5413ECB08254966EEDF42864ED2896C3E4518AD9
            0EC7FAC6691D847DEF442293C1693489C0CE1126A666F1D35F8208BC2D359AE1
            5822CDA91320D1E1AECEB31A44E2D0865CDC021EE47CBB2B32A86ACDC0DBA3A2
            B38318535F0B31A8E4FCB43490C8A30295A56E36D5D03802DD2C92EBEF994ECD
            D2F36131AD86E3612647ADA359CDF426AFC36518651962563B8D3A720444B20C
            402488F15E1F959C13AA1EACE13892C1CE7E182B3B3485498CE8D62976D7D338
            5C259149D4021E2A6F88F4DD48A2BBBF0C7D1D242AF511A06C684003D5B72A2D
            259196931F07B5E4BA625074D9356132EDE6F15901C49A6462C0A014BE629E27
            738C2DA3032B52D78A377A52497D7A80369915A5209297AC2DDDE8DCA794EE64
            268DBD93436C9068F4EDDA2EFEFA97436CBD441140AE594A1140AE5F14407A1F
            C671E366337A3A3B70A3AB03FEF616543A790462E3E250300C99041023029100
            A25822905FB60A3A88A55D29D89E98634EE5D845E863140D752BF0D002AE0D5A
            9E3E3C39EC2652085035D59535BC5B594760F5083B8B1EC40ECDE630B94A1B89
            E118CDA0D957490C643306C83969F7B640CF65B1BABC8A5753F378FD24C55258
            1701E4D1FD51CEC2A200420C8CF33D00E14FBBF5A6D4C483AEBC772E4C9E9149
            70955061495B58489CBA303ACC01272E709A80C9793A8F20319A6FA666F0C35F
            16B1FCDCF1D1F215B45FC4539B46735F1A6D5D25F01230EDF2B5A2C3D78CD686
            5A021C1E3645D06557997A01E44447C880CA42A732A67988C27021A1CE3866EB
            99A0699EC21928BC87841B53F11ED95B427B963431BFC4C61D9CBC18411B4F65
            1026D1D8CED13982DBFB58DEDA43307880E00C1FE99A4F17026619B907DA46D2
            E8EEAA4477BB0FBDFE36168150D14937F10A5C0E07EB19D235887B4E81CDCED9
            6D0C4C14A373D072FCEF7F2B7FBC188789629FA5380E413C30DD890B3C34FE6A
            DE7C662480D00EFB783289EDC33D2C078298DC38C0CB2761ECBC568B0072CD52
            8A0072FD7278B2681F3F47DF701D7A09788CF477A3A7CB872A6200E923610088
            A04F1AE1311FB6694961FD0A00221E401DD68745C6133A8B401499BA52740330
            985A290DEB25579ECEAEA03D1CA934229128D60E4FB040D5540978BC9B3DC0EE
            7C2952116B7398B914D61497427D57124DBE32F49373E1EF682386C386DDED5D
            CC2EAF63EA7916E180A7104068119DD278A9982255E325E7CFA55A0044D10C0F
            FBC25C289E8E283C1110A7D232A75C13C6C934D2BC666039537C5E2FFB998E1F
            CE917394C8EA081D46F1767A9A49D12F4F27115E2BB7D0712FBF12764F0EE54D
            29B4F6E6D0EEAF2151692B1B3DDBDEDC882602902CEA1013F39CAAC25249FC5E
            B002889561A61B5198AEC85C8C30B6E29C5801C418012CAEB7A68BA9E80C5955
            A35E22B37D1A050F3AAC8969D2F0C89309229E25D8CC92D0D111018F438448F4
            B1B913C5F63B204C9C00A96BC5F799800739E6B6310D9DDD35E8696B44671BB9
            FE04381BABCB5122A24A764DA8234053AD799E9A63A025CDBA21D72ED37816BA
            D5A73C0F161ABAA6C82BADC300105D61F54945E0B3A2152607590442FE8D2613
            E4D8B7B1B0B282A98D434CBC88636F92C46DB922805CB59422805CB774266BD1
            D07F8EEE313706BA3BD83C8BC13E3FAADD2E0340B8CCB722524C308AE96CF426
            DFCCAF178108EF29AF9BC101D7A932698E80592495BD039A488B50E344E9B7E9
            6C0EA7E108760F0E3115D8C2C2E636820BC708BD71221576E1CABD240F2505D6
            6A5F0A5D379DF0B637C153E6C6798478B0C1232C3FB52371C89BF24C2913176B
            241C19EA430B933271323D24062032157801402453E6FDCF4701887007DE526A
            B79C1B6E3B78E158C993EB9117D6C4C6F3E4B19C8EADA33826E666F1D7896904
            D6CF70385D81CCF987A21002081559340CC6E1F3AB686BAA221118F1C0DBDAD0
            D4D88086EA4A94BA1D4CEA8696A6354DCEF228D4AAD2C5D472CDB2DDF7FD71B3
            2B9D23A326D23156F694241BE846EF11DB126533E5A91361E6FBA9B414BD0FD2
            E4F518751E88E13C388D305DABE56008AB1B7BD85ACEE064D38DD4A953C878F0
            EDDB1C790698FE111D3D3D8D240AF7A2CBDB8096C67AD45757A082517555A846
            0C20A23D5D8A742AB04A892830A3905F541394A409F180C9FA87666EDD985628
            6E59B3882EEE0F0620E48B4E8D5C0D0630BDB084A9B5034C532DB735BBA94E59
            5C972EA508201FB1C89D57DE1A857F2C8FA1011F1E8CDEC430F1A26B3C6E9682
            910062E473D933276B20CAAF0F208060CC98B501EA19AA3A3752422ED7E4BC8B
            7DC8190F8DC23AC7CFA231E269EE21B0B54D1E9A4D2C2C87713063476CDB0A1E
            3A4BD330D0920F9371C728B0BB73A8ED8EA3A9474559A50B994C0E079B59EC4E
            9671F972713E2A7D318C7E69C7FD7B240219A60052C701C47635805CB810E679
            2878C5C2DBB5FEA129E664C46B0AF1A6F58C0015BB82649E188A640EC1A33026
            E930AC9FE914BA1C013F07F13E2FE9A1A053F5AAB268194DC3DF578EAED67AB4
            13034A67BC373736A2A2BC946966D904F389CD9327FB6057DFBFE89281245329
            9777945BD3962635C0A89C5B0819BC4E2DBBF9C9CF54A23FCBE9D0EC259AEE22
            514086006D389E6443A0F64F4EB07348A28F3D9AFFDFC3DA4C8A0DBCCAA7ED05
            FB6A73E5D1D09B40E7800D9D9DCD24E2F4A1C3D782D6BA6A549163F690637628
            3CFA358658894157CCB18222EA34E671A99683FC7500441225F81675D34FE05B
            D7380BCB980DA2F0A88566A922F1049BA4F8766616D32B47987F42FB81EC40D1
            3A5EB99422807CDCB2B972F08E9C63E46E1D1EDF19C3ADE161D49639E0120AAD
            AAE4FCC8E6252302C1DF0540A8239515AFB1D924E22AAA226523154B79268453
            2469B130475EC810F0A01ED7DEFE21DE0502D8D8DCC4F4EC09D65E3B9136BC4E
            308BE62CCFA0A221093B39FE2C01843C31BE89B31264621264C8D61D54753509
            5799C6BCDDF801D94EC4092BA0567A63B8F5D8CEE7810CF5A3556861B96CBA00
            10E50A0091A3122F3B23179859BAE587020011B10C6DFACE70EF34490CCA6934
            81FD30899A8E8FB1B0B286A77FDAC1E6D4E59EA7DD9D45455312F57E1B7A6E56
            B13A473F655991A8A3B2BC0CE59E125628A7465CCFF31E054A99B5D14844D6C4
            2C11832E128F5C5C85238850762968142C3C36E3DD2695D588784DD067BFA21E
            465E128655DE244AAF7D3285DD63021A3BFB08ED52D2C43EB642091C6EE611DE
            BC50EFA0A9BA923CEA7B53181E2F41675B031BB9DBE66D41337102689ACE6553
            983C896423DA558B10A4D124A8585862668BA3BCACBF184064F54BD2B414DD12
            D15DD07FA0D343F3DCA962C3D018C55B6700123E4F60F6DD329E4FBCC5ECCA29
            D65E94227954EC42BF6E294500F9B8453DABEACE738C7F538A6F1EDEC6D8AD9B
            A82975B26E620A2236D1226CED74A5FC7A23A4FE1501846E878241866F96CFBE
            86A807887E0FA3802E9E526A4B32BAC2689DD1549AF1DDD7839BC4EBA2BD1EBB
            78F7DC81C876A9C5B5A7ACA30C9AFB93686CB5C3ED72209BD190229EDAE97E16
            87C17224C21E01362265A18A00A0A0E82E01248A5B5FDA9998E2E8501F01907A
            94BB3F01402EA087612A15D562EC754EECB7BAB9168A2735273962E3D209AAF3
            059CC4E3D826201A3A3CC46EE48C00E92E667E8CE324E02AFC2C9BC6E8BC8DBD
            4974F43AE0F5D6C1DFD2C28C28651ED5575570AAACA28BF1B33C6DC5FB227556
            3C36471F49820507107A72344B31D89AC232BE97155FF9257A8E14E92C80E769
            1445FE64D67BE87BF254763E4B7B7CB2388B936B1F899288E3181BA13DC6B45A
            7A1B63C0914BA905CAB3ACD6559F465D970E7F7F096E75B7C2CF28ECCDA82791
            076DA675537280A0CAF28E760D6AC1CD2DC0439700C28F9D5707150B80FC9287
            E12280C08CBE6002096F55044F71E6455A543876144032E497A767314C2D2CE2
            C9CB17985B8823F4A68A394CC575F5528A00F2F18B8A2A8E7C67C7778FC7307A
            EB161A2BDCF0386DAC506A2F188C299D429B51A883F6EB47201991FAB0896C3A
            33C4BA98DFA189105EE1217B4EA3EFD791C8E570727E8EC0CE1E9688C73DBFBC
            86D5A90C0EDF5592E8C2A469BAABD3F08DA4D0D55FC7E65697959431ADA6D3C3
            23ECEDED617BFB1CA18552A4CEAE532BE5C6BC924E24FCD2C6A44C3E0640F8B1
            CA6DE451E857CAFF5BBE04B180CDE9B05C07F69A261BCB742489253D3C882342
            3CCEADE32304425BD83CD8C7DE590A07A10CF616DCC8C6ED908045A3AB2A7F0C
            4DDD0AFCACD7A1095E127178EB1B505F5B8D9A6A0F4AA88C6E9EA731ED369537
            C0C91413DB5545187B714D608E3F360C9D000923D0D24D0FDD2815E8B2B9B020
            D412AC3B418B15465517F70A63D9A533388BA571741A6169ABDDA31302202704
            3C4EB0B5428E7BD96D4C639451A3DD9947655B1A1D3755B47734A1DDDB809E96
            7AB4D4D590E3AE21D1961376028C4C3D58D32D019075DFF88DCEC143F42E51F6
            9FC2DB25A5DED52F0610CBF3201DAB02F69E380F4604A249B2247F1F2511D02C
            258D400E8F2378333F879F9EBEC0FC4C06478BD54213ADB8AE5A4A11403E7E51
            3AEFC057397CFBCD00EE8C8EC1DF4CBC30978309C4D92D0550BE4C43F8770110
            9D8F50A54560FAD976F160AA8CF56261B7A8BC509C255E689C0200F1BAB7F669
            C13488854502206F223858F4209794BD1EC4983BA99A6A0C43E35518E8ED82DF
            EB434D6515F3DEF677B611D80C62957CADAD9D11E3538D64A4E43DAAAF658FD9
            66CB5BCE71EB918287F747317EAB9FA53F2A5C6EB81DB81640287B4887E45F8A
            7487AE322AB26E49DDE89A590691FFB2C63572ECB9ACCEA4E923893482DBC7D8
            DAD9C7DA5610A1AD3DEC6CA6711CF2201571229F169C2EBB46CE83C622A7F6A1
            3C3A3B1AD143CE432FF9A2F58EBAB2721295D989A1056B2094A3972EBBBE865D
            951DF6825C21C1C37AE718991858E449C4C1148A1DF283D57441316069199BB8
            3734661C69AA324D1C86F3780C7BC754727E8F4D49A4FA5FDB01021C2B0E248E
            1CA2931EE2DAE758E36C5D6B02BEAE12F47637A3CBEF671A5EFEA61A3686984E
            115468E4A1F0C81C9A85F9F7DEFD4AAE2A1D91AC737493C7CA23100B4557F965
            4F44A1247DE18937C6D62A1240F8344D76FB88288482074D65EE13507D31398D
            3FFDE90DE69F51124951C6FD63965204908F5F0E4F0EDD8FD2F8E27127EE8C8C
            1263D2C072C06EE275B2E984051EA479F39900228CDFDF9AC282C2BA67B322F5
            21D3018C6523C690B2CE6B95A7AEA838221D417A12E3E0B142C0E31D9D224719
            5713E5489F9B291BBB3B8FFABE24FC37DDE8EBF6A1BFB39378DDADA8AE286716
            FAECF48C18DF5DAC6C6E1020096173238EEDE512C48F4A2EA5FC9A0012C18DFB
            14406EE2F6CD4112D5D4A3A2A48478EFD703884C8D48DF9AA7746C1C40840962
            86CA9895CDA311CA584EA77324DA88227C7A8ED3B3088E2251720EC2E4EB089B
            A1531C0433086F7B48D4216A360A6758D574A550DBE882D7E7425B6B2DDA9A88
            17DED088B6DA5A549597B32E7A2641E2205FF6BC8515A698EC2F993E53203AE1
            05B555F8C49AACD1189937113B88FB44B584528C0E2BAEBDAC30E8E24374213A
            480BC294A69D21A04181231C8B9168F30CC7E130760E48B4B17544FE3DC5EE76
            12BBB31E244FCC79250A4B59A651DB96425DA39D5C9F52F8BCBCA7C5D7DA8CA6
            866AD456BAE1B0AB863E958C380A633E145E3F4511EC3F510FB3C48F058481BF
            11405874A698951423B2A3324342CA863D880240980A19BD3FC8DFC5C8B3B1B5
            7F48006412FFF9FFBDC3EAEB128BCE57715DB59422807CFCA285F4F63B49DCFF
            B20563376FA2BFBD197555E528A7FD0CAC785A284C2717630E4ACA3E7D41F945
            2543B66467759E6D973FC8AC70CE642214185417FE31C8928784CE7288C49308
            1D1C60697D034B2BEB585921C664DE8DF88139CB81326D5A8652E825E0E16B6F
            25C6A3057E9F0FCD7535282F71B27D4EA7B338222012DADD452014221E2D0193
            D5336C2FD9113BB8ECC11300D21CC1C003E0FE9D21DCBD35C8A4D12B4B3C1F05
            20A6689E664EAB83A0482BDC9364BF95F6989C8B1CF92193D6D8E8554A16D826
            FBB97B40BE8E4E110A2571BCADE374CF8E64D865505569CEDF531F477D2F955F
            AF60B3CA5BEB6AE1ADAB47536D0DAAE9402927ED28B7C14EE7A1534910170511
            B1B396948C4858194C2BC530A0863213DB5F997691B50B8D32FA68242928BE10
            F78E1CBC6434830AD61195D4A7CAC2741B945D95CE64114B26D9D716B9DE9BFB
            BB24E2D8476895449A813CA2913C6224EA4886DD16F0D0E0AE49A1B93F8ED6D6
            32784984D5D95C0F6F6B0BBC0DB5A8ADAA44299D8163D798B7C2C6EDCA7D532E
            5E6B93ECA019D40549EC35935536715C060BEBD70010CB76ACB52043DE541320
            A2F074264DEBC6E96C77DA44BBBD8BE704407EFCD710B6E6CA8A53083F722945
            00F9F8A5D87434F62771E7EB728CDC1CC0A0DF473CB53AD4783C0440C4DC8A82
            E96EC21336D211BF0E80C8D2A1D5DCCAB48D4C88B09C33F9269DA1914702BB87
            C72C6DB5483BCD970E109C2A41E2D86314A0293836F627D0375A4EA20E2F7C3E
            2F3A9A1B98E759515A02979D7F568EA6C252299C124F7EF790369EED6295F68F
            040FB0BDAAE12458866CCC69DD63230219BC07DCBB3D84DB2303686B694295C7
            C35469E9B25FA0F1021240CC9E16691204F78B1926BAFB144CD9E0236A147274
            2C6916F1640A679104F68FC3D8DBD92751D30EF60F0EB143C0637B91475D9A6C
            1223FFB888F75DE54BA1A54B435353293A0870F6B4FBD15C538DE6EA2A549796
            9148D3661ABEBC1822EBD4188B41B75A4379BF889E1BFE11E6BF5265588A254A
            50CC3321C1BC48B9A87C26BAECA110A7825EDD2CEBEDD058844969B9F493D3E4
            B8E3492A0818C549F80CA7D108824707D82040BFBE4422AE572EA4C34EC1F036
            CF314D5756B65266590EAD2D656827E041E7B377B5906BDF58839A8A32464BB6
            DB398FCAF0846CAAC9389427D1BCE26C19552BA5901461CC2FB19CAE5F0220E6
            FD211D2BEB4629455733EA47EC4BA3E02BD388604E46989CB35D129DFE5FF6DE
            B3BD912B4D128DCC8407086FE8BD27CB4A2DA9ED4EEFCECE3FBE1FEE73D7CE74
            F7C896A5F7DE82F0DEE53DEF3189048B6AB92A493D83A307228B0401640279E2
            7511B177788CCFDFBEC6BFFF7FB7B8DE0CF501E47B2EAD0F20DF77894F7D64A2
            8AA77F72607565164FE6A7303D3E824430C83617D3F661EDFDF0C9F92C0B44BE
            0F8098EFD4BCBB3FB7580D1D5BC4A56801F26AA1F2166D34F95215C797D7D83D
            64E0B17780BDDD0B1CAD3B913B0EC35E6B49CE1431FF5CC7FCDC149666A630C6
            8E2B150D21EC77C1E5D0B8DA2E9FE8E988ACA6D66C225BA20DFA0E876C833E38
            3EE5133DC7DB0D5CAD0FA0595132D8E2A404877358F90CF8F8A3557CF4781193
            A3C3ECB1198018624BFDF60C44B0EB21652AACC9004D882E5289AEC97D4C800A
            03CB027B4DE96C01D70C302FD9067A757387DBEB0C6EAE73485F32303D1A402D
            E7B536342289929AECC86A1D23D3214C8EA478044E830383D1287B8D5E5E6AF3
            1882DB21A69FA8D724418347E51D7CEB3B6A6BA4030A40D431762C66B912C06C
            9B2DE146282084838832D4E27D045330A7C540968606FB1B7248CC96D971B38D
            9048A1E45392CE66709EC9E3E2B284B3370E14C99A55292FAA46B9A785E85415
            D3AB068618580C2752FCF8C78706197086101AA01E95834FF971691CADEBF867
            EAF6CFB97D66ACDB46EF6DF577AB7CFA3B7FF1D301C4227D68B008BDA66CA36B
            EA0C72356031F926B27313D7A483767983EDDD7D7CBDB98157FF56447A27D207
            90EFB9B43E80FCB0E58DD6B1FCA7065656C7F06C69162B73B3EC620B735972DD
            0E12B675FF22BA5FE37AE7FEF758743D0638566719DC2D4E530C67593950F2D4
            D5760BA56A1D57B7196C32F0A089ABF5F54BEE5F5DBAF2F5949A8818B7FA6913
            4F9653989D9EC4FCF43852430904036E3EE32FE4C65B568757700A1888B08D8B
            4A6314E51F9D9E63EF80AC4ECF71B0DEC4D54E50182CF5008889E7CF96B9A114
            F945C406823C031125AC6EE3F8FE182F4D7F71CB5D0D52E25B1023F9241AFB79
            9945DFD57A9BB3AAEF18789C517F83BD9EB3B3339C1E969139D5504A1B68949C
            9220A7F1BE853BD04068B88491D936C64763989818C3CCD804CB8E8690088710
            2036B94307B956883292925FD7BB14135E3FEC589BA368EE3FB4F998D6B9B040
            F09D7B70A9C7AE4FB829A5F7F96F750E20341EDCD2C527ADD1A291EC2672C50A
            AEEFB238BBB9E199D6E9F9252E8E4BB8DA73A17C67F0A9327B7F8A9AFEBE680D
            F1E93246A6DC589C1DE3C73C944A628C4A5691102FCB12F951B7821ED983D294
            8DACF28E174066BE7BA4F746A9C537AA87D3859E6E16F843979AD6E6D784E2F1
            6AAA8A46FF59D2BB4229A2A35BE7C134C4F93BCF1459667E8AF59D5DBCDEDDC5
            F6574D64F6FA00F27D97D607901FB65C0335CC7CC6A2F5C5249E2FCFB3687A15
            E3A904D7745269F93B0329F766DD7B4D6E7AEE66ADBF9F8140306A5BE86A360A
            D2BBD85469DAAA58C47536CBC9621BFBFBD8DE39C1E6973A3247C11E929C2BD8
            C6F073139F3D8D63754288008E8F26110C0FC0E352D7243D678B4FDB70A55C5D
            D02649C19524318A0CA8AE6F322C0339C7FEE129F68FAFB1B9DEC6CDB613ADB2
            264B58392C7F62E2E993453C5B9D631908CBDC4241F8DDC63B3D10F3DE4417B9
            C5F1DD428EC876E4486EADD942B1D4C05DB18C5CA184CB4C06B7EC76CEB28FE3
            E334CEB66AB8DDF372D975AE082BB779327B8ACC949018D5901A0E603415C368
            32891116790FC7E388850610F479B8DDACAEC93213DF803A7CAACD9411AEB082
            259144A377C354DB6E175560EDA2AADEC897CD424FF9C9C8A8997F5E4C437E5A
            64D35D0E0A34187057EA2D142A75DC30C02400A772E2E9CD35CE48C76AB38EBB
            7D0F07CC9E8D5013FEECC1D12A2656DA98988C7235E5496A92276248C6A28805
            7D5C08D1C903FA9618D2D02493DDC672175D8CEEE86C47EBC1099BCE177A7EA1
            CB104B5D013FB6F7A11E5C241EF6916905206D9131A93E8F021049AC2400A9B3
            54FA9065A76F770EF0666B136BBBECF3FB951B95EBFE04D6F75D5A1F407ED832
            DC4D0C3D4E6366C98F8F5717F0E9F367981B1B81CFA1CBE6E7C31F3DABBCA47E
            6B27BB3D74E7EF5A54C750BA3EBA35CC833ABB50C8B3CBA3E1DC00007D2A4944
            4154FBF8E60A472C1ADD3B3AC136DBD4F7DEB470B31541ABDE755833BC1D0C7E
            D4C1D22749FC6E721CCB432924136124A30370B91DDC6E95479E3CFA6C593A5C
            90B6BD9D8E832BDAB6D89397CB02444E2FAEB17F7685D72769EC6F1470FD92FD
            6559E763BC0B9FB4F1F4F13C9E2ECF72F5DE64388CA0D7099B9F23DE2D6E880C
            44939674A626B29F6AA3897C8981649A0106BB5DA7EFB07F7A86ABEB3C2E8F80
            DB131DA56B373A4DDB3BC2BE38BDA46195C1C8BCC1097193230C3487861870C4
            F8A45990735374CEED3174F99EA9092931AD202678A4F1914317AAB3E8091CBA
            9AC0DDEFEC47A580A32D7F672FF874D90B9A35EC2A2441286226A9987CA5CACB
            5554AA3B63C07171CDC0F2FA1667A765A44F3AC89E792597A55BB2223E8B3752
            4764B481911907A6A792981D2777C914E2D110CB36BDFCE67339C43BC0158B85
            B70C01A4F20EE447A74E8AF58AEF7D64B57B076C7603117B19D77E7E7ECCB23E
            8F1D1BB659004225B7B60C962417DE0210F663F6E652D6BA73768D176B9B78B9
            B68137DF5470B939D0231ED95F7F7F697D00F9A18B74B10A987E56C727CF66F1
            FB4F3EE672E64116AE1B1AEE0188BD2E6C5AA43055C6E882CA3B4F816EB9C3F6
            485DDF5151D2698932076D6C1D59D3ADB49ABCFEBD7B7484CDBD03EC3000D9DB
            29E1E26D1CCD92076AA773FADA88CC9A58F87D0C4B8B33F8746418F3B1300682
            6C13F1A9ADA24D060A0C484CFED592439759421B4E4E61E49B3AFB75A9D8E02E
            76476C437B7976C39BEB87DFDC20BDE1823F5EC6FC476D3C5E9EC3939519BE71
            27A31176DE9C7C4312C432C917B7A920F2C3A786754BF8AE37A9595CAB23572A
            7105D9D3AB4BCE2427F03A3EBFC3E58181CC414C90C0D4B9637BA93BD6823BDE
            4188DDA6A7750C0F4730C15EC3C4C828C61249C4A959CC364FB754CF25EB5BBE
            2B51194717E5B3961A95E57D08B1D13B3507BFA914A40B1C5246FD0196B9AAD5
            9BD284CC22E0D907054CD1F3A0924B8B3D214DBF15CB359459D691CE15707973
            C7CB56248278769EC6E911CBF80E03BCF7D469774198CA55DE481BB1A9169263
            0E2493010C0FB1631F1EC4F888008F30952A59B6E5E0922B6A9A4CBA16CA12A9
            610A8FF2EE866F08F974B327BF827516AC8C4414BB2C22A5BA0E6CE3BC3FFA4A
            9463CDE63D313171D94800914E94E20F749E8972215276ACE56A0B9B8767F8F2
            D55B7CFD6A03EB5F18C85F047EE2ABFACFB5B43E80FCF04564ABC1F932FEF0DF
            E2F8E3EF3FC6F2CC34227EAF2C7974E7DBBB0385B4F41E60317B90412CF3DE8F
            BEBD3722AFDAB6180F15E0D141B5D9C46DB984B38B2BACEDED6193A5E6FBDB39
            5C6C0651B9F3435D5A9E701D438F1A985C8A637161866DA893588D2730E6F7C0
            E1D16138054075B8F5AB98A3E75D634B1757F9580BB354BE45B08DAED1E8A052
            6EE0AA50C65BB6A16F1C1CE270730F977B39F6B4658C8EB9B0BA30C740843DE7
            F8280390280618F0AA8D561DB52609711D450464C7D96CB2CCAA5AE15346B70C
            382E6FD2BC617C7CCE22F0AB3C3219B6B19E89C9B256CD050BA9D9A6E21BAC62
            F8791BD1D1010C2782584CC6906260998CC5D8061AE3E3B9A428407A4E8694FF
            801A9B5559088D06438C4AB70944E4564FAD758383B8DCBFAC4C4475097A0D79
            3574E9741DD33E6AAAFE508E9842540C9B4DC19EA7121D81733A93C3D9E52D4E
            8EEF7097ADE0966522570740E12AC0B2CBAE761309603A5C35F813558C2C02E3
            D311061C83184A26B894FE20892006FDF07B3C3CEB105E251D51B622D0903D3D
            91D96AFCBC3834C3F699342CB033ADB3DD9B67A90049B7FDFC7E70F55301A4FB
            BD4C45A032A40EBAB28AF2E2320D5ED2E332F6ECB785521D1BFBC7F8F7AF5EE2
            AFFF7A8483372400EAFAC1AFE33FF3D2FA00F22316E9628D55F0C97FF7E30FBF
            7B82F9C971C44301C4C2033C82E592DB10A3A922CA3485F18FDC6CC50577EFD2
            B997F60B4F6F153989BD8558C7CA8747F461DBFC0A6DB0C72553A8DB7C09BB17
            97D8DAA7ECE3043B2FCAB8D972A24163B57202C7E96B6074B180C5D50016E7A7
            B0323DCD4D90529130021E17E7045063B82D5F03B780E523915D7413819ECEB9
            0A1C4C784604D19761CF536C77B095ADE2EDCE2E763736707A7888523E8D78C0
            CB99ED8F97663037338E2116F9FBDC6EF13CE495CD9DEA9CD00D273FE6267B1C
            1A43261D272A37E4F2659CB2ECE6F0EC1487E7670C406EB96745EED48D565343
            93D8F4AAE66D74F8C0C340B281D8681BE353118C8FB12C6B3C85251679077D6E
            9669F9E0717BE170382C8974311125CB33A6CD29CF8AA87589DFA6E525A10A31
            D67491D9E1AE7F068FB6855BA5A63C3A24A94E487BD84084A27BDDC10714B8C5
            2A8D23375BDCA33E57AAB26C238F930B966DB08C6BE7F50D4EBE021A3531564D
            5987D524A73E87DB4430554534758B78AC8EF189414C4F4DB0E39FC0506A10B1
            08E958F9E07238C53BA86B362B008B69A7D220EB43293EC35DA2E3BB1FE06FBB
            5EEC2193F67DFEE27B2D8B852E3E7AA2F04780658A7E9ABA0E4DDBE0021F8366
            91499E9DD70C0B74D676F6F0BFFEFA129FFF3F65E42E7CEF6F8FF84FB2B43E80
            FC88C52EACE04819CFFFECC6271FAF300019C5703CCC233B0F5D642C64A6B4DF
            A90044535B0C770FB1F9368B653560BB9C28BEA89C60E52D1DFB2F4D798D8BD1
            CA2A4BCBD3D9228ED806B3767882ED8363EC6C6571F2A5DFE66941AAAA4D2417
            B2985FF062616A14F3B3936C431D438A84F1FC3E3E71A4A926AEDC5069965EE4
            1E5D570E9E7F98C48950564E724AA92D2C520B6C53DBCA55F17A631B3BEB6F71
            7A748472FE0E89A00F0BB35378B4388DD9E9710CA75218F07A79B4AC0E4B88C2
            E8BC5C55A95459945863177A5544DB6C133DBDB9C5F52DBB6559347E5BC5D55B
            3FCBAE3CF633C9EBFDC15196F1ACB631321664D946848FA82613440A0C613412
            6491B7032EA70B0EC329D55915135C0E62DB6A8B1D9B509FBDA7213B43D6F071
            57D0524C3868FC7360724051A3B81D55BE3495569990FD17EC7943B8E3D1E6C6
            8281DB6C869336C9A7FE2A9DC7C54D1617E7059CBF74A078D66591DB3F97049A
            F1993606C71C0CA081A1A88B7D2E932C4818412AC9C0231C81DFEB8393C6922D
            FDADEEF0B455FD9720A9488C5D8569FBF3DDFBF0DA3EC3BDAFEB9D6FDE5BE6A1
            DE8B16D488B0D2853361E996C89139557E2513AD74A98C4B96D1ADEDECE0FFFC
            651D2FFF5FA092ED671F3F74697D00F9314B5CA8ABFFA585274F26D9663C89E9
            F1414CB048DE6BD0C44F93476B2EABE9D1110040A519AA97DB2754D04DF5BBDA
            4FDDF15CAB9ADD0320421E827300DA2D64CA35AEEDB47920B81EDBDB77387DE5
            43256D631BEB1DC4A78B987B0E2CB2CD7B8945A4939323182361BC00DB509C52
            A242F22EC4B8A688B2EDA51621C942F735241781B2064178A35253A3D144BADA
            C0DA4D11AF36B6B0B7B98653F67AEAA50A4646352CCC4D61756106B333042083
            8830E0D27551F03125CFA446E52A061E59B671DEE5C862F51AC71777B8B864C7
            B5574731DF44B5CCB2921CCBAE8A2AFA16B2F2243F1F61E0313EE7C0E4D43066
            C647303E3A84A1781C032CEAF6BB747819603919BA1B6C13D5E5181B57BA90E7
            5DF104EC52F0DDA52AF9A61C25D624D3C0A6EFC4CB5F6D9E7928CD2A4DB3A059
            EA426968E98668CA9BB2AF427EEBECFC658B055C5E9333E0394E5946797993C1
            D56515B7A70EE41970D47336C97DD52427167DBC8A91A52686C72348C642EC73
            19C5C45008915008E170187EBF1F1E97070E6292CB810F7A6F759971C91981DE
            2294BDC1711F40EC67C5E22399DFFABBF776F53D00206D79FD708EA3895E00B1
            0A6C624CA3DA6CE3EC2E8B6376CD5096FCF9D77BD8FC3F2ED4729E1FFE62FE93
            2FAD0F203F6E919DE9DCA745CC2F47B038338D47CBB3989F1A83CFE1E0DED306
            CF40ACB8934FB45089827CC8BB76A572597B8164987764546891CFC07B125639
            C11425A60A793B944A38BFCD60F7E0101B3B07D8DABDC1DE376E94ED5EE60C0C
            FC891AE63E6E60617908ABB3D358981C6391691431B6A9B89CBAD5E0EFDABF76
            C749AD51499969508F827BF374C47D0CBE11520FA48D7CA1CC2ECE3C5E9D67F0
            7A6B07475BFB387B41A5A51A669E94B1B83086E5F969EE2D4F535061F6FCF4A0
            041C8D660B15CE20A77A7F9637C9D32CD338BB4EE3E422878BA31AAED6895FE2
            E8918DD738199001C77813F1210DC34303181D8CB3DB302686C9E82926BDBA0D
            4E883424DB5BB3F98E77E99962C3B326AAEC9373D652E747C974A8E154D3D2D9
            E5865EB2110DD94BB1F8129A98AC223F171AB9AED6EB2CDBAAF12639651BE95C
            1697E91B9C5F5EE1EC228D8B8336D20701D4F25E69B1DA7D3DBAA30DA7B78DE8
            5803C3731A4647631866C79D6499D6DC781CC3C920BC5E373C6E377F9FBA4189
            6649EFD067D292C479F06369EFD3C03A470FAD5F0A40D42458371354D74BB795
            6F4AE97C92B5DFBBB8C2D6DE11DE6EEFE0E5AB4B1C7F19927A68FDF54396D607
            901FB768D31A5ACA626259C3F2DC343EFDE8099617671074BB84AC373429CF21
            66D23BAD16BF804947E8DE23C92F6637E0332559CD1E0B2A7B5ADEB0EE70FEC5
            1DDB6CA999BC7772829DDD3DECEE5D60F78D81BBC3600F714C48B3D7B1BC12C5
            D2C23496A726313544EE795E96316996339CC88414B87564BCA60044CED46B42
            0597C0A3C542662E274F59178BAA4922FD926DF6BBE797F8FAE81A6FDF9CE1FC
            550DE50B16F57AEB987E9EC7D2931456D8F99A6720363632C2C5285B2C75A956
            9AECEF0B1C38AEAE6F717E75C3D9E437E9226EAFDB2CFA76720DA77A51A906CB
            4D8DED7AC1F102C657DB189F4C60349562B704866231167907B9CC8CDFEF86CF
            EDE4C438EA4918BAF6CEA666AA692955DF3755ADBF5B67B78B065AF57C531CBB
            9225E9111634BB122CBA61F0027D47665A04C035061E8532CBB4B20C34322CCB
            B86540797E814C3E879B0C3B175735DC1CB950B81860A079CFDC88441FFD3544
            26CA488D3A303216E6BDACD1C1411618A4108B04908878B9ECBA61E8568F4795
            A30C65DE62427E2EB56F071079F4DD4AD4B70FDF5AB2EAB64DFE4303082DAB07
            826E198E7377D43B27C7AFE9135DA00C79FF10AFD636F166F3006FBFA823B31F
            B27185FAEBFB2EAD0F203F76B1A83E59662092C7A39531FCF1771FE1C9CA3222
            010F9C8698997741F9B0757856C2452934439648EEA5FC16E949F60320366AF1
            4CAA6C22AE7992AE28549B386499C7C1E9193677F771B87F8CFD376CA33D08A2
            DD7058AFD1136E60F44903334B210674E35860D9D2CCD01092213F2F5BB9F846
            D716DC0E4D34F8392743D6EE01E56BAD2269C5D8207326D93B602FB3C6A2BA8B
            2B061E07C7D8383CC5D77B77D8FB1BCB28CE1DBCDC4225B4D147453CFA43084B
            B333989999E21988DFEB44B5CA2EE04C9101C60D03A06BF63837B8BA6491F749
            19577B5E54732E917508E30CBE793ADC6DB8832D84524D0C4F773036C622EE89
            092E91324C5E1D9120CBAC9C70F30D526C989CEE47A79FA49375CD2A2DF592DE
            4C7EECE25DE95823D5AA1FC097AE74E3691376888D4765886A1753644325A7E1
            708A69391A0C68B551A7A100160008C064C7CBC0928EFFF8E21C997485BD8F03
            28DDF9D1AC387BB4ABF808B6B7C999E4A9E90A8627FC18194C606C7044122193
            8847C3F0F91C703BE42007DF3C3B423F8B97AC34EE5DAE7C4A745DC4EC56E40E
            759E619D234BAC10F8BB00F2B35F85367F1C3B8088516825B028AE21EEE249FA
            57A5325E6C6CE3CB176FF0FA150BBABEF4A35EE897AF7ECCD2FA00F2E31745BF
            FE44194FFFE8C09FFFEB133C7FF40883ECE2259F08DAA3B8D5AD2926717834A4
            89B15BBBB89CA66BF7526D9397B0A8C7A069DD892D35A448258F5AA5866BB6E1
            BE3D3AC7CEE12136360F71B259C6ED3EB9A875AD64A91F30B45AC3D2D32866A6
            26B0383D862922F00503187019A2496F0ABE037949746476D4CD91E4082AAF0F
            C8892459B7E75B6A475C9455B621A6EF72D8DD275FF56DACED5C62EDA586ECA1
            474675E01BDFE072192B7FF062866DF413632348C4A39C3B93CBE7717D7DC737
            50E2735C5D14903E6FE1EE848147C6FB4EB9CF1BAF6270A181C171174646A33C
            EB188CC6383131190923CE328F019F1B14F41B52FF8FBFFE8EF0C0E6D30DF265
            E9DA43E529F55EC80896EF4276BA9CFC3D498DB41D9C9C26DE42767F4E06D22C
            B915A1B02B9AF3749E0AE50AB2F92232B9021F04B8BDBBE319170149F6AECCB2
            912AD2C77E142FC3B62C524E41B99A7C043B3E59C5F0A40B838311EE4D42BDA4
            A17802A94808E181007C1E17173F145224107C0D881E0FBD224365B75A6FBEA1
            3473BF75C056939C8A07A7B07E99A50044BD3B5D8F11B33B94A28912160D28D0
            641B0D267CFE7A0D5F7CFD0AAFBF2CE172330AB34F1EFC514BEB03C84F5BE493
            BDF4870AFEF4E7253C7B22644D065816E2730A529AC623BEAE2BB4BDA1A71AB2
            16B18C3FA2706EE3BD1228D90E11CDB678CFA38C74268B6316A1BFDE6700B277
            86DDAFD9CF0E3C96CE132D0E1E8FCA98A51ECDDC246626C7313B36C4ED57A991
            2C5C144D3E2D440DDF8EE66000E290532CB0085A4A844E0C01408287E042D005
            5969B470932BE1E4E41C5B7B7BD8DA3DC0F69B0ACEB8A35B2FAD323451C5FC1F
            758C72025B848FF0D6EA947D30F060D9CBED790D77E7068A370ED48B0EC12257
            32E8C4D1F0B4E0259BDDE50A26A783981C1BC624110107C956368201F6787E22
            033A0D06E03A2FEA8B7D5F6480745E09400CA74B6E97A6B05FEDD11A53B6755D
            1E0FCF4834D3D2C2EAD676A89CC8CE79CBE86A3C72957929FE4292F26DF2E720
            8560967114CBB861EF1D95E7AE6E6E717597C1DD5D1E77375576DC3ACA19071A
            1583FBCDF3AC4313410A093E92174D78A488D8780B63A371CCB260609081C608
            CBB662EC5C46037E616EE634F814922ECF995D2E5EF5D05495B2634D58A953A0
            59D9866AFD08EC157A683AD7E6BA57CEFA0597A9BAE6F6ECA8FB5B2BF092A30C
            A8363BC89559F0759BC6DF5EBCC6DFFEFD2D36FFE64439DD270FFED8A5F501E4
            A72DDDD5C2C4B3027EF7A7093C7FF608D3C32976412B490C831B0151A4EFD0D5
            E6D49DE9E11F70BB7096BAD83BA207D2E1CD6AE17F4EE051ADD57193CE70C1BC
            DDB36BBC3DBCC2F6CB22AED7DC68551DDD87619B4E7CA182F9DFB839DF628E81
            0711F7C692C4F570C0C100C3608FE9A448D96C7300693300694B00118FA44B2B
            5848469F94DFD04533B2C936B8128BE668DCF4E8EA1A7BFB87D8DEDBC7C1E10D
            8EDFFA50BC0EBE3366EA893631FEBB3A92C301F8BD644EC480A2D9409AC653B7
            1AC81E78D128BA2DD050B1A4C3DB4660A82AD8D4236E0C0D8630924A62627088
            1B3D916AEE804F187B59106AAA121C44894E8E219B9C6FE1B44043618726B5A8
            B8EDAA3C56C362749A3203E94039095A66161DCA331DF2BDEC9E2EE27154EA0D
            AE1356AED13832CB2CB2795CA4EFF864D5C5F92D03CD1AB2173A8AB72ED4731E
            5BC6618AEC3659863FD682276062200624527E24D97B384263B943493E7E9D62
            C71E62E0E165E752087A8A5D9F46C9618D09F7CED76AB20449629C6D1EAC68BD
            431B9673A6666DD29A2C7DA9C3FE3540480F4FE7FEEF7A00C4E4D372242E7AC3
            32F77396E9FEE59B57F8CBFF38C6C9AB015BC9B7BF7EE8D2FA00F2539688F206
            D966FDFC4F412CCC4DE0F1FC0C26C6C578AAF2196241211C8A94A5A258534879
            8B8A96668D8FF298BF23363A2157AE71C5D91ADB680B2C823D39BFC4D6D60EDE
            6E9F6273A389AB2D371F65554B77B6111CA963EEB90B4B2BC3589C99C2F4C430
            922459E113EABA3AF5634C53683DF1D74100E2444B77487F7539A14411BB4A90
            94DC862E44FD2A8D0E6EC8DD8FC6878F8F3980ECEFDFE274C3C959D10F39BAD1
            98AD7FB089D05007DE509BF424D028B30DF4AE8DC2995BAAF7CAA589734B9137
            651CE3F3243F12C7F8C8308693095EAE8A0543DCAB84D8D404860EC906D724A7
            43933D085E4284C2338347D29013589AA67A4E2657BA5525113EE6AA8E59BE5F
            6D4D750AE4DFF18D58E881A90908DEA36227AD5861C098CFE396017E9A651AC4
            9A271ECBD5751917A70C4C4E349E7110F9B1B7792B3202A7BF8EA1951B24463D
            88B20C2395A2E9AA14861878C44374DC6E0E9A5C6ADE25C40F7599310A474A79
            BCB2E4281EB93B4D254AA51D39C6AB59BE25E2D8EC5A08A6F5175D65DE5F037C
            F436ECBB9362DD22645BBEDE96268A917996BD1F9DDFE0F0F4149FBFDAC037FF
            872C9983FDE6F94F585A1F407EDAA24831315BC5C26F0C0C26C2F8DD474FF068
            650EF1A05FD4DFD9EFB9309F20738868B8635AD908552A8444B96AECAA491D53
            EA256A7C6E9DEC496FD359EC1D1DE3CDDB757CFD791AE76B3159B652AFA583C8
            7419138F81A585092CCD4E6161668245EB31B8D9EEEAD1C4266B082B26F02DA5
            2DA2730E209A43644BFCD174FE3A3B52E994375A3521154F44AC6C917C466EB0
            BD7F80F583031C1E5CE1E88D98187AD8DA562D931B7339BC2D74DAEC55340C89
            A9DD58D2F030A0493658F46D2092323135E5C5C4108BBC538398181DC3502A2E
            CDA854C6A1C9BE8D5497D435597EE9B06312C7D95100C0C0C3653A248840CCAE
            CAC105021091111A62D2D6EA4D0900113D7C312041A78336A506AFAD6B9C8FD3
            A8B7506B34B8522E49ACD354D5F9F51577443C3CBEC0E5711B193E8EEB44BB69
            F41CB378DD263CC126CB36EA1888B6919A045283510C0D0D637C6C0863247619
            8B72A560F268A163774AA033F861B6057074A4C616818761DC3BFBF7DF8DEE94
            59770B16C3139A2D03D1155FC4E6BCF84B2DEB18EC00D21119220DA9D031D1E7
            B42D0BC46D1A1367AFFD9613070FB0B5B38B37DBC7D8FAA283FC71B07748A1BF
            7ED0D2FA00F21317FB700E0C5531F1B48191A1107EFF9BE778FA780143D1205C
            86C61B994E2E162843799981D875AD2C96AF74145113232D5390EA322C723ABF
            BEC5E1C9296F9AEF6C9F61E773374A6447AB5A9E6CF30924EB98FCA88DD9F914
            96E6A7313F3986D1C1048F562942776B62BC58F464A4B6956C305314DD8643B2
            DFD528ABE29F4012DEC0BDD5495A83C4FC764ED8EB3860AFE7F012479B4DA477
            433FC04BBA876861FDCCE96F213E57C3E8A207A99114CF9C46E303180E7B1109
            8691884410224E87CBC1C15097D524912C08852A58B5FF0E9A9A6A647778246A
            98063C0C4094C5AC22C7A95E818AB8DB1D126E6C0942A77C3CDD56BAE1534D04
            A6ECC9C88F245F28E18E782B991CEEB27964E8DF993CFF77FAB68CCB3D207B12
            B8C735E896E97406AA54A69B7C646268D08778328A64228A583C86683884288D
            24B3A02440122C4E069CBA2EC88BF221F806AFAC7F3B724AEC1E80286878F79D
            306D00D2FBAE88D166A57C66CD37FDB20062DA3F3FF27B55AE94D9132FFDCACF
            6C83FDBBC1FEE8F4FC1A5FBC7C838DED5DAC7D53C4F95BD2BE32D0078F1FBFB4
            3E80FCF445BA4B348F3FFD44C71F3F7B8CE764D94A1BB7C70937BBD8F934166D
            641D39D5A366F2819E092C2569A11AE7551646D1667D767B87BDE3536E0AB5B9
            7E89F32D207F1A40A7293FFC6C630C246A987CDAC2C2420A733393589C9B6051
            7B12E180878F72D2A5EFD0D5048E48F095708760AA50BFC5903A576263B5E43D
            24439C1C0EC985F092BD9E03061E5BFB27D8D923032996911CF98502EE8F3877
            86AB03A7BB0D6FA881C85807A3335E8CB1887B94FCD863718CC742483010F4B8
            C897DB2958F37AEF26264E69DB42135336BE9B9A1265243061990F8B36DD2D4D
            4EC3C1E2B5A80C4B3D2835BE1B4D965F90E4875310F054E3B9CD9EA7D96CA2DE
            6CA1C49E325FADE286651B67D4DBB8BCE4265EE96B32B2D251CAB2F731EBE259
            879009D77A8E9DFA3B2E5F1BC1E12ACB3834CC4F0937C4E1A1210C0EB24C2B1C
            84D743C72D8603282871CA20A0CB7950FD1EDB28310710DD1ABBE6CF2789740F
            F2221F7C73A40A815428307EA50062CAD2B0A63EB79CF7C1DE7B5224633FAAB2
            6080863D760F4EF16F5F7C8557AF0EB1F739096F7A7FC1A3F88FB1B43E80BC9F
            A5BBDA187F5CC13FFDF3249E3D5DC634DB0053A100025E272F61092E9E544E92
            A514B1D389097611E48B0B5E641F1A8AD526CEAE33D83F6391FEF131363659FA
            FD39CB00ACB45B3C84275CC3D8F33AE61613589E2147C1094C8D0C22C62256DA
            700C536E36B29FAAC9892229AE2D473C35B9F7E8AA0224004413827D54B6AAD4
            EAB86099C7D1D939CB3C4EB0B1738AFDD76DA48F1498FDB04596AAA459154A9A
            08479C88263D48C4C34825E248911F7B2A89248BBC13011F424EDD624FF3C3B6
            A49964A664CBAA947E3837D742578E854A820E76409EB6064372964D995DF171
            6ABD3BB1C4899204F886148CA4F25D87CE4313A54A05C56289FBAE64CA55DC16
            F2B891E3B85737595C9FD471BB2394813968DC1B26E04AB9DE1642E325C4C680
            70C28F44D28F38038BD178820F0524D9B1C76361F8BD6E318ECB4B8B9ACD32C0
            06209A222D766C6A0510E0A8DBFD50346BEAAAE7A2BFB7032876BE009C8E0010
            4BF2E4D709205ABBC5CF43478E2893F8674B236D31220ED639F763FBE0087FF9
            E225BEFEBF37B85CFB21D9727F7DDBD2FA00F23E96B828E35335FCF69F4378F4
            689E6DE2A3981E8AF3B2835B92D5A89FA0FC10D48493889A21C985C25BA321E7
            D52F3259B6519F61FBF088FB8EEF6DE470F635793EB8ACE775071B187954C2C2
            721473B342976B6A6C1889D000BC6CD3151B4EC7724BA4C8DDB4653D7CF248D3
            ACDE7E474EEDE8103FA74DB8CEA2B79CD4A6DA3B62190703B3DDFD0B6CBE669B
            E7F60F9C62A18D9081ADEE301122C1C3C53662C9108693510CA7E24846E37CC4
            37C436D3201F4D75C1CB3641B7294B2DA6902ED4B5EEC8A9355EABFAC59A2AD7
            0865DB8EE4AD5034CA9E162EC80C049AA5E725766351F268CAAC8BB781409917
            C9AAB751AE0B1F92BB6C1677E92CD7ACBA2069F9DB1CF2E93272370DE4AF0C14
            AE3C68165DF79C15C56495C343D94609F1511383633E0C0DC530944C21198F22
            CADE33927609FA7D0830D0F431F0E0A45413523445B3805335B479AEAAD9DE53
            AB6DA37A4136DF191356B3FC5B93909E6F344B2181FF4D17597ED9A28FF59214
            D183DEB48600105D1871517C5667D7138D51934AF5653ACDAEA3637CF162132F
            FF479165CC03620CBBBF7ED2D2FA00F23E960085D058058F7FE7C4FCFC389666
            D86D7A0C438918BCC408960D72A8E918695FAA499E01A41A2BF53D0AB5266F9A
            1FB248FFCDD63EB6F78F717C5C6551931BE56B690AC51645B1A99502969F0478
            D6313B358519061E83B108022E03BA2C99E9869CEDB7CDFB9B4ABA1C82A5CC37
            6553DAB5425C9A24BBD4608F512C967195CD7181BF37DBFB383C3EC5EEEB262E
            D6033D4DFCEF3C4786095FB48ED8640DFEA08158C2C336D00124D8391A1F8E63
            7830C9F91C41B689BA5D4E380C517577B2D76558C5FB8E040F791AA8B92DA7A7
            748721887C6A63E918A21CA8296A9926CE096F960BD286A9FA51BAF8379F7A6B
            B7F9E8346521D4F32957AB7C02EEAE487D8D1C1FA54EA7EF90C9E7717A5AC2F9
            B6815AD68156C521C0F4DE18327D21A027BDAEF0601343A30EA4C8932319E7E5
            AA21F635C15D017DF012978365A14E439793602607BBAE9B9F90DB7F780B57A0
            680AF09218027546545AA932CC8774ABDEF957976B611DD57B9626F9C1579B69
            FB46A4F6303980805BD5EA9A8367A47596B395D9CF4F586678704AA4DB63BC7A
            7B82F5FF69A07AE7067E5918FC0FB1B43E80BCAF657235D4998FAA989C486069
            76024F1767593630023FF5425CBA707BA36563A2EBFC8216CD6C32BAA189AB4B
            B6419D5DDD60F7E8146BBB87D85ECFE17C23805AAE2BE14DDED6832B25CC3E75
            6191811581C7C4F80886A341C141A1876D09916B55DFB7DAC49A028AAEBFB810
            9A570D62930319D9E3566A35DCDEDCE1E0E21247676778BB7584838D322E3742
            9CF0F6BD16D5EB1DE4A152C6D02230321A442C16453C12E69223917008A938FB
            19FB4A13461E4757349DB20BBD43322442F08F979ABA61B6689C9B0240B85820
            2760DA815A93F9976C154BD324E1F32DC66FB92CA22EDAC47599FD116850B691
            2B5679539CC89B77B91CCBC272C8648BC8DC3140B964D1ED811FD5ACB7D77BDC
            B60C37CB38C84676514322E565D955809B39A56231A418684458A645EC71BF8F
            655A0C345DB2396EE5509A69A9248B1DD2E671D1230629C103DF222C68651E36
            D224FF9F69C739F4FED2D64C5783064ADAFD275F2DF73E22DFFB9EF2A7367C16
            194853644B144090CD32FB52639F9B7CB98C6D16F0ACEFEC71999DCDB53C4EBE
            0AA25575A2BF7EFAD2FA00F2FE1671305273198CCDE958999FC06F1E2D619EDC
            0A5964E9F7BA643F537CF275E910A1C6284998B0463EDFE50A0E8E4FB07374CC
            2D61778F6F70F8C287C245105DFD0D13A1893A1EFD5EC7FCC22016A7A738239B
            A441C85AD7AD5399069CEFA1A9C85D29C24A810E4E52A4889B7327449FC4C1CB
            36A2EE4D4DE462ABC11D004FCE2EB1BE77C02EC0136CBEAAE0723DC8359AFEFE
            12F2EA86CB842BD0C240B28591190DA3E3096EA53A9422225C8C651C03F0F9DC
            0C38D806CA3208E2CB3834EE3A6E35F9DB26019DCB5213EF766E4C29990E1921
            6B50DB2F27FCC99D968B1D4A332E48C32C25D7DE91998629AD6A2B8D060A952A
            1FF9A4610122FFD1D7DBDB2CF75C29E4D8EFB326F2175E16C5FADE61DBDB8F9F
            F029325BC1E413030BB3A3184E26197844F98DCCC7C26E175708761101D210BD
            275D3887490E83297CE9A13E37A69ABFB07CC939F099DDDE8D120CECC0725317
            B37D5AAF2C8A75CE3828747AF669ED811DC194E3E6EF0340ACF253CFF3DC233B
            DE1364FCFB0FD80510D310EF070D4F9459FC74CD80FFCDCE2E5EBEDDC0CED605
            F6BEF1A374E57BA72FD55F3F6E697D0079BFCBE523A98D2C9E3C8FE3B327AB58
            5A9C472A44512639DF014A2342D89F2A8E82864ABDCDD9CAB7D91C367677B1BD
            B7873D028F1D13B7BB31D967106520EF700B131F77F07C7590651E23589C9CC6
            6022CEED615DBA00032784848AD08082DC754443D994651D93B3DD453F406F77
            F8282895854982837319AA355CE56EB1777084579B3B587B91C6D99B10EA85EF
            4AFF4DB8434D44266B880D3A108AFB58C61140221A463291C408C9C8C7428806
            031C381C2CE3205560978CBA353263D2A409133572C9179C6720AA1ED3EE0288
            22627242A42CF3285D1153F894A8E124E1F14D952DFABB36DA2CCD221148CA36
            08382ADC6BBD8C4CBEC8B28D3CCB3C8AFCFDB8BCBAC3F9611BD94B37AA05179F
            36133C0EC04EB6BBBF1CFE16C63FA9617A318EA5199A8AA309AB3886D8B1934A
            AE4717AF89308236675D9987CBC7159943A7AB6060CA7C494D8DF11A9561EDC5
            5CB651537D1D3564605A3D13B11E0090CEBBC3BD168752FE430C75FD4400512D
            0B98F7F1E2FBFDE1B7FC86F713DB4D39792788AE2D06C185460767D7D7F87A6D
            139F7FB986F5CF9BB83B0AB38F4FBF79FEBE96D60790F7BCC87B235EC1E3DF77
            F09BE733585E5CC0048BB853B120FC0EE14561AAB6B62136469205C99549CD36
            CB320F72142462DE398E37EA481FFA64D39C349CDA884E5630F6D883F9F9049E
            4F8F627C8C24BC8778E3D5D0855E913237B2BA1932CD37F5EE8E204044E442A6
            9C52126C6B1D35168A9344C9C9B5908ADFDE3DC6DB9737387F4BB5632FBE153C
            34C16720DBDCE44201A3D32E8C0E2530323CCC002EC10024C28034C825DC6934
            D54BBA55B2D66FC88D4E5A1BA25B839216B35AB7B0637900CAD97F53B2C8B935
            AB2E3B0514C5B7C5A66B186AE24D34D21B3459C6FE5DAF7590E7CE7F39EEC191
            CEE53873FCF62E8D9BAB0AEE6E18B05758C671ABA178ED458BF737E44BD1E434
            95BBC5DF9746D9F9CE300135CC273EADE1E3DF8DE2B3A72B981E19E4AE8C0186
            1C6EAEEE2EA4E089CB499F09C31053569A8547DD525DB721AF487EF47D6FF673
            9FCBA1CE57F72EF73A27DF37C2577FFD534B58E643C445FB2BEB5219ED7F643E
            C85EE91E336F21B685099A92FF2935DB2CF82961FFE40CDF6C6CE3AFFFEB0447
            5FB97E40CFAEBFBECFD2FA00F2FE17092CCEFE268F956729EE01BE34338DA9B1
            14C2EE0EDC68F2CD9B58DFBAEE44A963205F6DE1EAAEC836EB4BBCD9DCC5F1D9
            258ED76AB85DF770A6362DCDD14664AC80A9550DF30BA3DCBC6A756284B3DF89
            2BE076B8ACBE814567B0A5E92222EDF44856283741FA1B1A7724E215C9A6E44B
            759C5D5D63F3E0145BA4B0FBFA06475F90FBDF7DD25537F2760E341148B53010
            D6104E75303CECC650228A91410670E408C8BE275327BFCBC5AD739D3D0DE2EE
            D6A1B4C16C1E88961CB762B0A85154D81C143BD2C35B977D12EEAAD8165EEEF4
            1CAD568BF33A2AF50E8A2C7BA8B0032E97194864735CE0309DCD2243DF13785C
            E771F6D687F2AD5F44F36D3100411E309E4803FE64074E067E1EBF8668AC4D9D
            135C1D7570B93DC065E7D522114492D2FFFDBF0CE3BF7EF6888B5946FD6E966D
            B5E420804B0C4EF00C4BE3D232C2EDE4E18CE6472FED5BFEF10301C47A84F704
            20767D63FBABEB157651F77CF0E1A0620E8D9721C109B10D161965CB551C9CDF
            B2CFF031DE6C1FE19B7FBD63D793BB2F5BF29E97D60790F7BFC8252EB57087E9
            55271666C6F168698901C91406C36EF80DB18937C988886D1C59061EE7E91C0E
            CFAFB1C5B28ECDAD235C9E5470B3EE453D2F3623C3D54668B88CD19536666652
            989B9EC2DCF808A6A814140EF068DED0554945345D2DA12DB94C15AAC926B4E8
            9DCA709AFDBC414D73769D162B559CDF64B07778C42E3ECA3E2EB0FBB981C2B9
            07EFD48D35314146865583AB750C4FFA918A86118F07797F231A0C22160D211A
            09F2F1D4006F128B285BB483CC2EA14FBEBE9E18D42232DA8C81242990838D72
            C2A28C4E9677ECDA817C928CDD1AB5162AE5320AC5229760B9CED71848567843
            9C1AE3994C09A55215A5620D995B2A553950BAF273A9153A3EC3D5823758C7C0
            700BF1090389E1102291286F7E0FB8591090CF636BE7146FFFD646FEC467650B
            44144C2E56F1D19F23F8E3B3792C4E8DF2F255D863C0E1A014849C1A0DD9E311
            CF25AA9CDF1F4014B8AADE9075E2BEA34DFD60D7E63B00E57D34D14DD9B4E7EF
            A3350D60EB7DD88FDF36ADF8D02B56738492C8C4EF42193D1F44C9E4B0B17F8A
            375BBBD8DC65C1D05F3B285D3EE023DF5F3F69697D00F9308BDCE28657EF30BF
            14C2D395153C79BC82A9E108C25E272FC9D4DB40ADD6C445A688FDE333EC1C9E
            627BEF025B5FD5903B73A15516E0411B6278AC88C9474D4C4EA5304BE3BA9313
            181B4C20C99BF34E619864711A3A524DB55BFBB70678AC3278AFD10ED5CEEB24
            00483D0FEE70C85E0F79ABEF5FE068AB8EEBADB08CACE5C648A51B7F9B47E36E
            2F10273BD5491F46A9C69F4C21958C632899C080CF0B1F7B7D5EB78B6548066F
            EC1BF27975D376F1DF5FFAFD8BBC23A7AD843697B2D2A5629DA93B388B9E487E
            1D39E24A7B099100C9BCA9D66E33F0A8219B2D70C0B8CD1277830147268DF46D
            06B71755DC1D7BB9D32171D148DC909A1286D384CBDB8467A08560BC8E484247
            343E800403C641F21F61B768380C9FC78D9B9B2B7CF97A0D5F7E7E8EE3175E9B
            5C8909FF500DABFFE4C047ABC3589D9BC6ECF82086C27EB89D2EE1F9A226E1B8
            CE942A3DC2DA3FFF4345CBF60C44B1DC6D653599545A136104A85C8BED414035
            D544B2D49613D974835D57C4593ABCB8C48BF55DBC78BB8DAD974D5C6F06A412
            407FBDCFA5F501E4032DEE435EC4F4B30A9E3F9BC6F3272B989F1CE60D758D6D
            A6256A52670A38B8486363EF904F38ED6F5670F1865CE8BA0DF3E05005138F5A
            2CF38863666A1CD35363181F1E449C58EE068B640D39B9680A2050D348A2396A
            4A15763185D305104D7A56989634479E6DB2C46F383A39C1E6FE21CB408EB1FB
            A683EBBDB025154F53559E480B03431D44870C44532E6E8B1B0BF9118F0539AF
            61301AE756B2E1019FF0E57008374007D7A1128C66CD466C54A5366BB45F36C5
            7BCC8E78C6D194FF90DC0D0886376DBC5CD49098F2752A51D551AED4512A5759
            365541A956E3ACF15C9E651FB9020A8522322CFB2007C49B031DF97321214FD9
            A0E16A22385A4430D54420E8C400BB05831E763C013E6A1C0D865936C56EE108
            1F410EB063349C1A2EAF2EF0D58B357CBD7680AD6FEAB8DDF6CBCD4A48D15323
            7D65C587A7CB0B78B63C8BA95494010F49CC748B8EBCF028071AB46E0286FF50
            00822E807464166C6A8228A9388BE2884DEBAB8D6F7EFF817ACE8DCA538AD506
            6EB239EC1C9FE0CB575BF8F2AF17DC5EA051EAFB9D7F88A5F501E4C32D52C74D
            CEE5F1E48F03587D34CFC76DC970CA703B912954707D71C3B28F536C6CED636F
            3387CB4DBFE07AF03F060692A4AC5BC5E4748233CC67A7C7313E3AC819CB7EB7
            43703D34C10BD02D00E9FA3AB4DB6D51AAE26ABF72F24A3E367DE5169FEC3ED5
            5A15372C2A3F3BBBC2DEC121B6F6F771CABE3FDB8CA07C1BE5951692550F0E57
            101F37101F0C22158BF2BE462216416CC08F20DB64A3EC6BC8EB87CBE512627F
            624EC06AF56A2AEBB0D5B575A95DA44044819CF595E0A6D5607FDBE013478AE7
            A1382CC41A277FF82A59C496CAC816CADC1D91C670B33906168502F2B932EE6E
            EA28A49BA8159B28E75806583551CB0A0F0EEA55D008B62754C7D8A33C12091F
            528904974E0F0D087E4A341442C837C07D4CC8088B4BA8BB34E22AE23A7D8DD7
            9B7B78BB7786EDDD736C7EAEA370D62DF90D8CD630FDBC8C8F9F2FE0B7CF1F63
            69629093253DBA34B4EA985D5E077A27847E69D2DEFB5C76F678C7ECB6C6F5FB
            5988F46EE1F796DA5E8A77FFEE129A6DC2ADB3CD32CC3C4E2EAEB0C502A0176B
            7BF8E6FFB2F7FE30F81D0AD1FDF56397D607900FBB028325CC7EDAC0CCFC3016
            18804C8F8CC041658F6C1627240B72748AED57199CAD5324ACE42F48A2A48ED1
            C745F67721CC4C4F6089FDEDC4D810E2D110779E23814487D2D582280999564D
            5946B6669738483F6B6B3D143CCE322F94CBC8E572383EB9C0E1E129FB7ACC19
            F0B97C01B57C080EA71FFE881BC19817E18807218AC659F43D188F633815E3A3
            B961BF175E8F137EF22077185DC90BF4CA6EC81705A1022C7EAFC6512D4D2EC9
            F250FA557C755ADC048BB3434CE1F247F22AB50611FE84695389A4568A653E3D
            4696A5B7E91CE76DDC5DD7B9A861E1D2C932299D0F785123956753A1067CF106
            3BBE0E02111DC1309955F9F9B418B9FDA5D83186D8461F1D18C080CF073F0939
            1AD2F14F4EB5990E9AA0CB639F01EEEEE92D570EF8F25FB3B878DBB5F3A5E78A
            4E16F1E97F4BE28FBF5DC5E3995196C1441022732FC9A617BD01456ED4AD73F7
            1F2103E9D5DDEA6620AAB3D1756457F7ECD8EEAEB26A3BB0DAE8F59AE8A59072
            40A95AC3D1F905760E8843758A4D02F32F74C1A132BF0D80FAEBA72CAD0F201F
            7651641B9D2D627C596740308CD9F171383D2EEE15717C7486A31D1631BDF2A0
            9A77C9FA8D096FA88AD45C1993F33ECC4D8D61616E1A33E36348C6C208785DDC
            794EC5E0B42CA1BB9E6855E9B47639022D582EE7BC67506617DC753ACD156477
            760F70C400E496BDAEBB429E5FB85E5F10E15004D1780CB1448C45E111845934
            1E0E0E20420DF2700003012F7C4E832BFD3AB5AE9FBA666BC85A51B4D6053653
            AA112B00E958AF5310FADA3452DC69F31AB8937C3F58A8DE621126F136886C49
            F2E95906729C15CEBEE61978A473F4EF0AB2D90672776D14D31A8A576E344B4E
            C914175C18A7BF81C84411C929203EE4E52537BA514F231E8DB1EFC95B9C8186
            878ECD8980CBCD097F4EA901A5F1968C28A4990EA0D6AEE196653BC7D705BC5C
            DFC4BFFE651F5B7F31F8F3AA4DCB156CE0F1BF38F0D96F67F0787A947B7B8C90
            5E994B176448F2F0D00DEE96282C64F5DE732797659CF40F949998F7FF65DE07
            90FBC22C360091CD714B7CF4011020D5840AB963B26C738BFC69B676B97AF5FE
            6E1527AFC36856BEA762427FFDE0A5F501E4432FE1691D18AA63E2B986E9D941
            78BD5E5C5DA571B096C3CDA60BB582B32B51E26A617825CBC0C38DC989112CCF
            4E638E6520C38908FC2C73A19E07B58D450F81A68F84219490BB70D84044B7B1
            9361957B5AD21889A4C8491CF1E8F4144747C738D83BC4CDCD2D6AD526BFB8FD
            2CF28E84A388B00D35410E80893817FC23FFED80D7C3365427DBFC048BDA20D2
            1F91FFCC4E97280958FB8008FE746B53548C69F53AF9EBB395D51ABC01DE42AB
            D916653808991712342C90026E36C7C50CEF32195E7ABBCB6491B92BE2EAAC8D
            EC69008D8A03ADBA83671B2415CF29374EF2896FC1EDEB203454417254479232
            A8180347960D24D871C6A351C48321F87D1E6EC045BEEA4E32A0D285AF8B9A0E
            D244C8CB91A463B0D7C8A099889797B90ABE79BB85FFFDF95BBCFE9C65447B7E
            F61AC431531632F1690BCF7F9FC0D2D4280B0858463A4872FB5E38D184DE69F0
            17691A6E79F6DE2DB93CC4CEFE470012F39D7F48032F083D43C3925191FEF3F6
            A95D4EFEEC705D3325DD627F309E49B3F7E2B6C28221F6B958DBDAC29BB71BD8
            DEBEC6F19B302A773EF4338F0FB7B43E80FC3C8B463AC96A7664C5803FE242FA
            BC8C8B574ED46DE0413D9340BC8EF94F9A989D4B6166620C4BB393181F1D46C4
            EFB2CA1DB45953E46EE83A6F800B9F11A1E6ABA966ACD6CD51F8CD1493566D2E
            53D2E292E4973737D863111B0148866DC4CD460B2EA71B81801FE1489445E451
            0459544E0DE418358F234104FC1E318A0B8D671C6214B7C56FBA25A8A489F131
            534E8649B1485E9ED1340B28D4EB3265839FFB74D33871AB895AA38E5AAD812A
            BB65F325144A15F6EF3AFB5A6619460E99741EB94C11B94291FDBB82BB633F8A
            D7031C385469C31BAD203E5382CBEF802FE0C640C88381A01B0932A78A04B855
            6C987A1B030196550511645F032E0F03696AFC6B5CDA45979351BA1A8F862027
            8AB9E1B6286391F7043BA0BB4A03AF3777F16F2FD6B1B17D8993174EE4CFBBE2
            9791D90696FEE0C2D2F42097DD7F3235C20DB33C0C848C7683818793C4B36439
            E7FB8EF1FEFA37C7874A58DF06205D8D33353A68F2CF08CF4034A377B6020242
            AA8D0E4ED867E2F4FA166B1B9B78B3B68DCDAF88751EEDB3CE3FF0D2FA00F233
            2E8D7A1B6D3859145C2FB18CA0E4B0C083C887A1E11286A74DAC3C1EC1FCF414
            6627C7303E92E02C730F3783527A4F6D49A253732AEA62D36DE5227096B3CA3E
            4C451634A9EF51C2F9A568981F1D1F239DCEF091D201FF00DB546348259348B2
            5B8445E33EF6DC6E9714FA73EAFCC6FD294C21C0C89DA63A4D5E84B232104D5C
            ECE206AB69CF652620EAD53462DB966067811C84E746AD5E479E0103CF2C0A05
            9C5F6759745941A94822860564CE1B285CB1FBE50D5ED66AD635B42A2E3E5EAC
            CEA52BD04064A488D4B081080937C6E3883350A41ED208CBA6022CC3F2FB4832
            DD0537CBA6889761507F43D785B73A6CCD7FC892A1295C0EA1A9129D7498E4DE
            2140916D64FBA71778BD738CB5FD13AC7D95E563BD9DA6C8260C6F1B434F1A58
            7D16C6F3D5057CBA3CC165EC030CA95C54606400D2D11CE299E530841D20F820
            84941D513FFF470010C00622560FA45BA8525D9F2E6950799B48DD010ED63494
            E1B0C4233B524092C0A550A963EDF41C9BFBFB58DFDEC6DEE61D03EF30EAC5BE
            E2EE875E5A1F407E81A5F592FCE852088D9530F9B88ED1D1285697E7303B21B4
            9312E100F7BF366893E6F6AA3ACF2B94B8B7F590FCFF7A0F254B35A3A9A6CE33
            0FB6F954EB0D6472599C5E5EE0F4EC9C97B1A834E4F7FA100A8659A61145826D
            B094750CF80370BA0C3E516548E6B8AED98880F40CC4C9E05EDC8AF0076BA2C8
            9221D135CB69912E7E62BB53164455A01603926AA3894AAD8A4ABDCA328E3A2A
            952AF2F93C32DC1AB688CB740957D916F257ECB5EF03955B071731A4BE06953C
            DCE12A828345F8063A70BB1D2CD3D0110AB18C23EC478CA6C3A2EC98E4787190
            7A3781012E9BEE22E974A7A3C7AA96CEA0A129467C970FAD8EA85B14941A53D2
            DF9E8A8AC46E3FBFB9C5CEC915D60F4EF0F29B53ACFD6F038DA2C37ADFBDF126
            16FFA471999BDFAE4E6362641051AF035EE29E389C6C9F7489C0400A267E570F
            E41F0540D47994152CB4D1051595E159C190D235B374BD148018923FA2F19611
            8176A3DDC275A6802FB676F09681C7F6D6294E58665FBC1CE84F5EFD0C4BEB03
            C82FBD4C1E2D4F3CA962F17118D3D4F7989BC6D8F020DBFC8218F038857296D9
            E2A19750F1952E719AFD02B137182DE708BEC8E3A2C56D3D1B28964A486749EF
            E90E7916D1D388AF9781C780CFCFA2F201047C0104077CF07ADC703A1C3C8950
            C3A5CA11508CE4AA8BBD2D3654A9A5C53F4C7A578DAB23391DC29C4A7A5413C1
            AFD5E64DFC62A9CC5E4709994C86015B1E85429EFFACCC5E67B15861BF6B217D
            A5E1EEC283EA9D03CD62572A84CA82DE681989B91CC2718D4F8445427E96390D
            709E4698CA6E03ECB8D88DA6A8887B41253A0FDBA4E9D80C8701E5646BCAE62E
            F7E0B06986D1EAF4C86998D65647BFE5F44A531871916B23F708B9CD61EBF014
            5FBDD8C117FFB384DC89D7DACCA81732FCA48E677F48E2B78F66B924CD50D487
            A04B6381820BBAC3CDF5CCEC0C88BF0712FF3800623B221B80884CAFABAE2CF4
            343B965C8D29CBA0AA87664A9333722AA8D5DA5CAEFDE8E21AFFFAEA2D36768F
            B0FF751BD98380ECA3FCA39C9B7FDCA5F501E4975D4E6F1383DC142A8CE5C519
            CC4E8E62724480878F45C86E5DD5DD5B8A6E264B453C56E68FA169B6428B2263
            D9AE9D8E2C19912F74B14CD34B39144A451EFDFB037E16AD87188850E3D8CD6E
            14951B429810DD9ABF013B44C932444728C5F2728326252E78B028E4E2057075
            F8F3D08C3E91FD28F3A836E9D6E4535434F595CB97707797419681087137F277
            35544A4D94EE5C28677C68945D68549C22E277D01415038E1079A877101F6D22
            1A3310662031944A707F11924A277E4A94320E2A51B9C4F82D0103398B38E0B6
            B831FC5CC9A9307E649A9248312DF6BE604C772C85902E9C98DC22D790E79F54
            8CABB51AEE8A55EC9E9CE32B62A7BF3AC2F16B0F8AE7DD66AE2FD5C0D29F747C
            F67402AB0BB3981989211E74C3E7F2C26138A5B157AFB4C8B701C53F168068E2
            CC4900E948651D51FEB47D66CD8EA5262C94E6654F4D17592C97A76998EC7353
            C105D76C3BC1DFDE6E63E3550EE90D7F8F1E597F7DD8A5F501E4975BE4A33EB8
            58C4FC53379616A758E6318BC9D161C4D966E8733AC4F8AAA61A8A6D4BE14393
            3A241680D8B7F607C63CB9E705071113F57A1DA56A85978CE8C2A4692B8AD01D
            86E02428D96FC11057242E010E5D4B55192F72A6BB10B1230143F59CB4B9D6A8
            69DF6059468D381A6576ABF109AA12695255AA5C3ABD50A0CC238B52A9867C56
            6422859B3632472134AB0EB611B844E4AE75B8E26D806DBCA111203A487D0D37
            C2549E6237020F72F32379F808911907BCFC67945591DAAF26FDD2F948A84913
            556E790CAA932B762ABEBD69927829CEA63491EC4A0076A4C688A2BA712976C9
            FCA74D91BB18369A2C2ABEC4D76F36F0F5FA0E0EB6CB3879218E89FF8DD3C4E8
            47157CFC09952BE7F1686E0C93892806FC3EF61EE880AD3869019BE528F9F078
            EFAF7F75CFA1F02F91CD714DB34A835D57135366B85AB7DF41FD3339F24DBDBC
            4A95D4ABD3D8DE3BC0FACE015E6DDE60F77327EAD93EE3FCE75C5A1F407E9945
            0DDFF06405CBBFD5B0343F8685D929CC8E8E21198FC0E7E84A9418508640B668
            D4626D1BB2710ECB9E4A2D7BF46A5AA241A2494D23B28D5653784CB18CC3E572
            884DD0EC480F11356D29495CBA2CED40704D84F992C9330C2149219E99F336D8
            374DE298343B9CE047D905653CA47A4B37222D92DF46BE5043294B59068BDA0B
            3A6A791D2DB633344893AAC98EDFD3E27C0DD2F972B1EF07E275C4475C480E0E
            70E32CF24DA7F1DB5838CC391B7E3E5A6C70F9140F035F928A7748C9744DCA2A
            8AC62C9F1F535D5B719E3A36094729076FEF7ED8DB553CFBD03A5026B3C2E75E
            131372B2E442D2F257B7B778B37B80D75B7BD8D9BDC2EBBF3851BCF2AA3710C1
            A13A7BEF3B587D3283674B33581A1F452C3A009F2E4A93760051375DBF5FB6FC
            470292DE12564702881A06911D32A826BA66FD5FE359489B3E73D2EB83C41233
            85320E8ECEF1667D036B9B47D87E0BA477BCD6D8747FFD3C4BEB03C8CFBF083C
            0283154CFFC6C4E34723589A9DC6E4F81086A314857AE1215F67BE99ABFAB05D
            1748E3063A3C8A23D29976BFFB2196A5B6ABB44B6CD3505C46C2EC0E4D768746
            05D14E9910C1ECDDA0549B999711E4BE4B659BA61CBB253678A55A459945E0C5
            5A93EB51E54801979AE1041C44F4CB94707B6E227BEAE6F2F0A4FB45173DBD5E
            B2E975F83A080E96111AECC01F7470AE4930E0E4E3B734721B8B86391785487F
            7CF496888C1E212DE2D035D9EC079F583378EF488D7E0AEA9AD8FA0D8BF1DF15
            EE7B40ADF6812BC3B49DE8B62C5B51D6E2A40103882CAD63B65028167078798B
            AD8333AC6DEDE36F7F2DE262C383764D648DD40B195C2AE1F1EF6278B64AE4C2
            698C0E4511F351B9CD290996EABD34ADA672CFEBD41E7646FFB52E7B50233A67
            9257D3959444F75309585C186E10A5A3C1BE6DB0C024C3B2D8CBEB3476774FB0
            B1BE89B5D7691CBE8958195E7FFD7C4BEB03C8CFBB28931818A962EA79138B2B
            A3589E6399078B3E530992B6F070AF0CB7066539D50501C9AF10D52C2126D871
            38AC5F09D647B7F841E5A5FBDB0B7116ACDF4B773EBA663B6AA852D724AB9DDF
            A3E7BE6D32ECA17ABFE1100D636285B7DA9CAB5124FFF06289BBF8515F834023
            CDBE27AE4999814826DD4021DD41A9C06EB74E54D22EB46A4E74370A9665049B
            884ED510E263B71E061003080E3080F0BB311AF7211172C1E7F5718E8ADFE787
            CFC780D645CD70317AAB71C1462988A12CF9A0860E04C39FFB45583354EABC09
            313FC3EE192E0705D41D15855001B0FC56E82FD16392AC0C31DC21B6BC76A781
            7ABDC636BA0A4EAEEEF06A6D0B7F797188DD376D64F7829215AFC1136E60FE0F
            6D3C7F3A82472C8898191BC44422CCD58BE93C2B10112AC41D0B40EE8FF6AA63
            F9FB02EE1F6A7DF7F661BEF30D95FB3AFCBDD02C911295817401C4ECD20B59C0
            C2B254528C2E96714A24DC9353ECEC1FE160FF04FB6F4CDC1EC6B8FC7EBF71FE
            F32EAD0F203FDFA2CCC397AC62F2A326E696522CF398C5FCF418469331B6517A
            E0E53A4BD28E16CAA2D5060AFC7FA26ECFC97786615D64044CBAD9BDAFB80E4D
            CBDE54E7A3B4A6C51DE96535730A9FD888A43AAA9A4AA2B20F37636A3458A621
            808BA68DCA2CE320E028542A5C4684CA52B7B91C57BCA5EFAFAECB28661860DC
            3950BEF5A05974716560AE526B5752A531DC501BA9952692932E4464592A198D
            211A0B2312F46034E244D2CF320AC3C9851A5D0E397EABE677E4EE29CE5E9784
            D691E3B9CA884A1CA5D8B83A3C43D164D640D3547A6FDFC794A515FB9EF64E29
            0B6892C48ACC78B86F249DAF768D012E3B5F6CD3BBCE95F0F59B35FCDBCB6DEC
            EF6770FEDACF00D4CFA36A522818795AC2934F43589E99C2FCC4285658264ABD
            10173B3EE2A5A865F13F745B81ED1E6A6816C0FDDC99C9BD93F3C06FC5FFBA14
            73DE2F827A0F5477C9940D3E217222C6CF05E093CF070D81DCDE6458567784AD
            DD03EC1D9EE2F4B088F3F518EA452FFAE0F1F32FAD0F203FD3E2F2EE654C3CAA
            636E3981F9B9696E0C45BE1E346ACAA5CFF91D3B962B1D1927710F28F9F72660
            495E5B4D74CBEA556A4B758BFBFCE7A2D14D56B3FA83D797266B552D9304394C
            2989221E931AC20DEE155E45B95243A55A478164D2D98D8B30B24C834681F3B9
            AAFC799997AD32372C223C0870EF74B2101511F7C3CB156A62F4E316A6E68348
            A6120C38224845A21C4462C100DB4C5D6018029FDE16BD1E4EF633B8F697264B
            731C447884DE2DFB28497BB54CC972EFC8516355FAD32560EAAA1C44A0DB9684
            CD7BFD86DEE15E0948A46A42AF8B3210B949B65A75F97EB99065E7EDEDD6363E
            7FB38BDDA3131C6D3471B91E45A729C06160B88AB94F81B985513C66D9E8670B
            5388934918CB4274436580EAD965C94729689ADDD7A232A2DE4ADC870612F35B
            BEBF772FEB570A40C42415DD0C9A8BE38725C56DCCEE802F052B443AA532618D
            FD385BA9E2F8EC0AAFD8F97CBB768083372CEB3D75A39AF5A36F14F5CB2CAD0F
            203FCF72059A98FD288FD5A51096E6E630373F83542A8540C00B8FC321E43320
            2E318766D100BB12E8123974290DD24DFE9541B7EC7B6862EC56BDA9F7EBE7F6
            CC43FD8E2ED91A29DCF2F85C3C0E11CC492FAB5C69205B2821572A0AC1C24C96
            930FEFB2EC962E227DC2B2912B076F8053139D834EC92958C0DF7551B3171A5D
            AC61F5CF7E2CCF4EF009B4F104CB3E4201F89D2EDE5026D9146AF4EB6A32EA9D
            9E0C6C59987D93573D0ED33A373D08AADD8B9B950F873A5FB8777FFBF3A88154
            CD94D98C789F0C533586C5B4548B655B45062097D7D79C99BEB9B387ADED336C
            7FED43E93620DE4F834CA79A98FAD48BDFFE6606FFF27801E38311F8FD5E7ECC
            72E04E1E9B2C536A267AC0C1EC96B27A4FD1CF01200ABAD4BFCD87EF658A52A9
            2619E40C62B98532053C4E19B2E8928C4ACD35C5F9E0E0D16823C30293E3BB0C
            57DA7DB1BD87B57FCFE166DD254676FBE0F18B2DAD0F201F7AB13CC1D34174A6
            8E8F3F71E2F1EC10A6A7A6303931CE65D1DD548AD1B51E133E8755686A5B44AB
            FB17A7D6A5B1DD7BBE87AAE1F75E91DC24A934D56C36399BB7C0BE961960D49B
            75AE785BADB5F8E82D651B39062064014B9B21F1470A04249735DCEC92D5AD17
            9DFA8FD41B62BB49E2510D8FFF1CC4EADC38976E994CC530186011384D5411C3
            9DFE234312ED036B1A7DF769831DB2C4FFA91C269C120D09CC42955D14668829
            5D65E792C0F6E0FC0AEB5B3B58DBDAC5DB2FDBB83D8CB08D5266382C2A18FCD8
            C46FFF29897F5E9AC5ECD830E2890897C8176A30CAEBA5C34B65BAAEA4CF9535
            3164B6A4F5BECC9F350379C8B75CB265BAD18CF5574D767E9A9A2ECB870A4020
            A5614CC17322EB6716981059F0F4E60EEBC76758DBD9C5AB6F323879E1125240
            FDF58B2EAD0F201F7299700EB4905A6E627CC1838FE786B13A3582E1A1216EFB
            EAF1B8E568A6CA204484296E5DCD5AED9DC84E36B835A7ED67F602FD77030881
            077142AA55E26430306040715BA2A6378DD89685835FA1C4C50BF3599685A459
            4652EF706260ADACA170E6422DEBFC6972110420AB35ACFC538001C818E6A727
            31333C88E181002750BA887DCFB326A90F75FFCFB5FB7BFEF741816FBB8FEA1D
            990FDCF3FE366C0310B3C5DF2943EB36BC85A787C137FD264311E2B95C321059
            DFDEC5CBB575ACBDB9C1D1EB10CBD2BA428B81D116B7BEFDC3D22816D979989C
            20CF90201C6E9D6FACED8ED0DD7272114D11F5ABFE98C8477F0D0072FFDC7641
            EEFEB96DB173D4927D2743DE57BDC354766DCB3217B94BDEDCA6B1737286179B
            7B78F5F21CFB5F7A51CF77A5F2FBEB975B5A1F403ED432E1F0B530C436C8D9A7
            614C8C0FE1D9D430E64653DC6F82C6750D43B72248F537B48416134434267920
            DD8D4C5C94AAF5FB6DA643F7CB546AA912168147994576A4394559C569B688EB
            3C59BFE691CEE438C12F932B33E0D0B8447AE5D6CF67F0F963B635091C7FBF79
            FA9D8B014864BE8AC53F79F0686E140B733358621BE748280817F582EE01C8AF
            85F3600D185051861B5D99D6141794EC0607102143DF68B451A835B0B57F8817
            6F37B1BE7180ED574D968584D16989EDD3C1B2D4F18F2B78FED88FD5F979AC2E
            CE636C24059FDF254A637C02017091169A21591236BD2E0E23E63D90D51E2AC4
            BDFFB3D1FDFA30A0A88F9F29550D68B53980C88100B36381300F0ADA824B546F
            3471717B87E38B7376EE8EF162FD101B9FB7903B09F7CB56BF92A5F501E4432C
            061EEE16E2B325CC3FF36369711AD39313581C8D61303200AF47F84D40C96498
            8243A0E6FAF5AEA6838D03727FBE46C46E3F0440542F843C362A950A27F5DDDE
            DE7271C593BB3CF7B3202DAA3B0620D90203915B0DB73B436896BDE8B4357C88
            ADC89B6C60EE9FDA78BC3C8495A5053C9E9EC0683402379DC37653F413740784
            94F7AF63D3B0038852C652BC19718EBB00C26FB4193200383CBDC4DBED036E61
            BCBE7E8EBDAF03A8E53DE2DD64694670A48CA58FEA78F46816CF1EAD606E6A02
            B14880F781F86831C35327913A0DD5F0EF743F0AD637BD3C11E0970210DB38AE
            0210CD0620A61854E767CF1460A3EBE21A20C50412D8CC15CBD866A0BB7B48B7
            0BBCFDBA828B8D003A8D7EE9EAD7B2B43E80BCEF65C2E96D203E55C0D482130B
            8B13585E58C0D4E41886A33E0CB80DB848C44FB3C9399852774AB7CB88FCFD67
            119BA934D8512345B63121F3813296BDF7512A91FED41D6E6E6E906600729C29
            E2265FE3B2238542916B66954B1D94335E346B0ED468A2AAC32EEE725709B7DD
            D47F7224E8F0B631FEDB1A9E7C14C193D5153C9F9FC164220617DB691CE4854E
            8743464BFAAF0F40C4F74A15CBF67F53F424382B1DA2A4DF60BFBBBECD62FFE4
            8A6D8AC778BDBE83D77F6D227BE2B7A6D41C9E06C69E65F0E8A3143B17CB589C
            99C1C8600221AF5BC8CC5006A2A926BA92B4819508769BE89A35922D3F0E1FF4
            6CF49E17FBAC5A2FA0F4E88975148074ACD0882B1CB0DF571878DCB1CFE0753A
            83D76B1BD8D93BC2FE4E11472F82A817FA5225BFA6A5F501E4FD2E97AF8EE46C
            0613B32E061A23589C9BE591E4D05012119F01A7D1E69327FCD291E606FAFDC8
            F13E20F0652F4F989680A20520F796F97710883210EA7D14C95F239361915E01
            57A506EE2A2DC124AF9659865246ADD644835DCCBCA95E253144F67715A05E35
            512B9BC89D79781FA4DD70DC7BADDFB7B4650A46F6B3121E7D1CC4F3A7ABF8CD
            F202A653714EA674B61B62728C6520BF1A00317BCFADCA42BA4BBD71BAE80743
            2A10B3EF0AC50A6EB3651C9C9CE3D5FA3ABE7E758293173E54335EA899DCC854
            06F39FE9589A9FC2D2CC1C6627C731128BC0C7020FA7A989B109CD36CE6D7B5A
            EB75DC937AFFF067CD069FE6FD4CC47E2F29BA4913591DD9E9D320CDC4343EB2
            5B6BB6187814707A7583D38B4BBC59DFC6F6F62D4EDF7851BA0EF44B57BFB2A5
            F501E47D2D9679789A189CBFC3E49C8199F151CCCF4C61669281473281012E90
            C8A26ABD2DFB1E42925D39F709390DA95B652D55C0D22C3512F55C8A8CF76006
            62DD4BC676763E84CC423A92E351ABD55027191216FA95DB3A6A8D1A038B1A57
            95AD56EB1C5004A8D4850022039B12FB7DB95C479E3C3AD26C63BC72A35ED2D1
            281BE8343551EEFA5E17BA20B944662A78FC7B031F3D5FC1674F563037948287
            65634ECA40687C97329007BC317EA1B7B9E7DC7654194B31DF2D1E8D1202D4AC
            0CA4D168A15C6BE1FC3A8D170C405EBEDDC4D14E01175B41D472A294451A6089
            9512169E7BB1383B83958559CC8F8D2016F4C3CB4094BB246A7278DBE24C9A16
            37538D3AFF7C1948EFF9B000566AA8593F965C0F2B3F69CBF9425D100A5B2C0B
            ABB65BC896CB38B9BEC6D6E111F60E4FB0B3798BE36F3CA8DC78FAFE1EBFC2A5
            F501E4FD2C9D6516D1F10C2697EA981E1FC432BBF817E667313E32285456B9AF
            7687FB87436E3A7CD61DBDE437EA956A9A6EEB6D680FC673F6B2B7F600807CBB
            B0A2D9B3111390B4F9062766F3C974AAD5EAA0596F71390E220F52BF84088265
            062A2459C235AF68C49780A5C2C0A7DC60D94C03854C13C5BB36F2276EB6213A
            BF77B4E84F55B1F25FDAF8F49325FCF6E9632C8C0EC14B62928D361F34D049B2
            45FFB50208B8AD7087EB6E997C424AB766E9C4C0424B6987D160761BB8C9E6F1
            9245D65FBF798B93930B1C6F53AF292A58FA6C39FD6D8CFFA688958F9378B6B2
            88A773F3184A441120126547D8ADD8BB008AFF63CA44F6FEECD5873E6F5DA992
            1E7FCCEE4752EB588295A62603A27647F89EE832F3683591ABD771CDCECDCEF1
            315E6C6E61E39B1B06AE4E942F7C7DF0F8952EAD0F20EF6391BA6A1E63CB15CC
            4D2558E63189E599194C8C0F731F71B7A134A6DAD2AC484DA8D8C96912284CD5
            DBD094AAC63B8286A6020DC54C56BFE83EEC8325ACFB7D114E5493173D496437
            35719DF35B5B4A98344519ABDE100ABE5596B554394FA48132FB4ACABE35F6BB
            7CE9FF6FEF3CBCDB38B274FF552367669162CE51D192A5719A9DDDB367FFE577
            CE9B77763C339E719044055214738E60402232BADFADAA6E00A4285986655BB2
            EF6F06068824A001D457379FABE0FBFE7E1CABCF32D8795A1BE5FA637842258C
            7F91C7C33F0FE3C1CD194CF45CD7733CE8FDC8761EBA8AFE0311107D70F59C77
            4BB73331ED99283A01C2E906602745C8761CB0AA0394E45C16392F44BAB15EAD
            AD6379750D0B7371AC3F8A9105E7B33F644B89EAF85702F7EE0EE3DED424FA7B
            3AD11A202BC425D378A580D45AB6A887D4197DF505A3D56FC92F74ECEA9D798E
            F5E14C53BC702F516BE0A92E54EC4C42FA0E16E8D825CFB3D83939C1EAF68ECA
            569B7DB687B57F7B913BF5BDB59301F3DB2258407E2E16BC91027A679218198B
            616A741853634318EA96E21181CFEBB81D4CBD13137655B9B35DB4A9CDF4A89D
            CCBA8064FDEFD1E968252E3CF6F2ABFA691FAB1AF0633FCA2988D3FD97CAF6B0
            415DCCA65A5094758AA56C2F412BBCEA9125FB5FED1F1E618516C4278F3731F7
            378FEAB6FB2EB87C250C3DCCE0D3FF18A0C57202E3CA651341D4E385C76554EB
            643E080179CD02B1BB02087B868575A99D8825EC59F0DA7D5328579050D5FD59
            1C9C9D61E1E502BE9F9DC7C2772612DBCDD5F468E1B270ED76069F7CD98AFB74
            4C86077BD1D7DE819660005EFA42B9EC36F4BA70516F50EAD7D9AB9A2E36FC96
            DF5657549731E88C9F95826A18D556A0A8E5115AAAC64306870C957B6028EBEC
            9C36257BC7A758D8D8C4CBA515CCBFDAC6D2B73E6464FB7B8E797CD00816909F
            83A526E45D9B4C63EA7610C3437A1CED20EDA03B5BA208067C2AEDD2650F0352
            3F3251ABD875DAC8D5FADED60B48FDBFE2DCDF6E0A682F546EA376FD6B881FF9
            E15FA23E97C8C99851D3061D4BC9FE219BF66C73291A25192536DC6AC6B94CB9
            DCDE3BC4222D00DF7FBF8C27FF57A09078B7744B29207DF793F8E48B3EDC9BD6
            02D2D1D484669F0F5E3A80863D83E4831010E70859351756CD0EB0DBCD54AF71
            CEB580A8E346C72A5BAC205BA8E03895C4E2E2321E3F7F86C5855D6C3E6F42E6
            D809145B08B61731FD1F26EEDEECC7D8C820260706D0D5D2049F5BA8EEBF86F5
            E6D725A917915F4240EADBA758172C104B65A1D5376757C6B1DDD3CBB24D1139
            4F2699CDE3E8E40C9B7B0778B5B981C5B52D2C3D25719D8B55FB85311F2E8205
            E4E721D35027BE2AE3FE83018C0ED30F7DA80FD7483C42B239A2A12D078FEDA3
            AECF9471AA88255675B08EC674EC11ABB64039FE65EDB930D5A22A77E7D527C3
            C5CAE9FAE5EB2A2E2F0A56FD5E51BD1E537596ADCD9173BC64BAFEA462EF1EE5
            C25EA01799CA14B0BD7F8017F3AFF0AF6F5F61F6AF868E83D41FAB6059096E31
            7DA97F116D473B6752F8E43F5B70777C1493FDFDB8DEDE8AF670982CB85A3CE8
            431590AAE7D0DE283813F6AAFF15C29EC2A767889464716145B6E8C8639D76DD
            4F5FCC617179154B2F8BD8996B560D28252E6F05DDB79398BA15C5F4E430EE4C
            4D61B0BB0BA1A0075E7A4E97E58C84AD7E49F46B723AF7AAF9EE4EB34D5C328D
            DEE13DDAEFE9F27BBE3C93A4FEB6EA77D476875AF6785AF9B7F35ACC0A544783
            949C2A7874828DAD5DAC6D6E6179670FEBAF32D89B0FDAE9BA1FCEE7CD5C8D60
            01F979784840A6FE02DC7F3880E1E101D5C7A83916845FA8B1452A78EE958160
            3AC9CBAA7549DDE3B5CBE8EADFF66B99F4757FC89FA2AB3AF5E9D203ADD71FFD
            A6C557FFF0759B0CFDC337AB2B92B02A171C65F23EBA59A09BEEE7D629AA7236
            082D0667A91CB6760EF07C7E810464114FFFE6B5DB4D4029A1AFA98CD6F12CDC
            3E81C49617995D2FCC622D46D23292C2CDBF78716B6C04378607D17FBD0B5DB1
            187CD202D1ED883F0C01B9ECC2B2E320CEF11670C2E7A67D2FEDEBB72CBD23AF
            0827F00EE4CA65ECEDC731BFB4AC046461E908F37FF72377568B8504DBCE3178
            2B87993B3DB87FEB26C606FBD1128B20E4F3A82684CE002DA3EE93AA5FE82F66
            6289775E932F8B47ED796B3197FA0B1704D5722AD0B53B0BB69019F6F12A29F1
            2C60EF24818DCD3D2CAFAD91886C616D2D83DD1731168F8F08C102F2F3900232
            FA658976899DE8EBE9466F573B9A2224206E3D5A3514F0D18FDD070F59246EC3
            6D0F3FB27FF046CD056038758455ABC3B2C7C86A2E7B11B480FCC88BB3EB4CAA
            01D52B166027FDD4366DEC85510B4AB502DEB22E584796ACCB800C0EBB9480E4
            4A264E12296C6CEFA9BCFDEF7F58C60B5A089DA2AFE0B53CDA260B68B9E6858F
            8EC579B6848379E064C9ABDAA2489A069318FBCCC23489F0CD9121B2E406D1DB
            D642C7D0B077D91F8E80D4170D3AC171D8B5198E80A87857DDEE40B5B2B2F468
            56A7F6A140ABE959328D753A6E2B6BEB985BD8C2BFFF5AC0E9A6B71638A6276D
            1D4C63FA0B373EB935815159A9DF790DEDCD4DAA8BB3C7B678745F6667AEB8FD
            82ECEF9565BB4A9DBE59AF7F4DAE76995EE80B2650AD18AF3E7F7D17844B2E3D
            2796E68CAD754AF54B25E9BE2B622B9EC4CA769C04640BAB6B1BD8584C627F99
            C4F33458B701623E74040BC8CFC3EDAFA0E77E16FD636174B4B7A1A3398A48C8
            8700ED10A301BF9AD71D5603823CF0B9BD70BBF4043DB7CCA671EBDDB54B5D07
            75BDCBEEBC2AE4ED7502826A505BBBC5E4FDB407EB8A8AB23770A580547DD7CE
            DFA692061994D5530D2B70D2C154F697E152457D7A1EBA4BB96492F90A8EE227
            B410EEAA6EB34F1EAFE2E5372114D35E3534A9F3761A5DE33EC42251048221E4
            4B456C2F27B0F60F03E573EDE70EB4E430F0F01C53E3D7709BAC909989090C76
            B6C3EF752BA13480DF4E40ACABFE7404C4AABA1CD531B6F470A9DA41AD3DD8AC
            E8E25179FCD4302ABA295B28207E92C4E6F616E61637F1F7EF76B0F198AC93B8
            AFFA385FB480E18719CCDCECC2E0600F4606FA31D4DF8388DF0FBFBDB377CB14
            624B6E4E9C18DBC5CB6FE35D04E462AB92AB9FAF3EDE71F911A62A122C219BC9
            21994E617E9BACAD8D23ECD07766EDE529F65EF851E42AF38F0EC102F2F390D9
            324D0359748C54106BF1221AF421E8371024010905BC88048308C894541290B0
            3F44D707484CBCF07A3DF0D27DBC1E1FEDCAF5A43D9FCBAD26D1797C6EB8A5C5
            E212551F7775A890A55D224E3199FD2AECF35AAFA1AB523ADF86FEE13B2E18DB
            FAB0EC6D73D54A518E6C7A6E2D206535F0872C897401DBBBFB58DDDCC1C232ED
            A49F6F62E5FB084A19B2BCC2450CFEA9809E9136B436B7221C8DA84573639DEE
            FBB70C529B7A6E88F4F777CC24307337883B93A3B87BE30646A5BFDFEFAD0AC8
            55350EBF1A75717147409CC5B2362649BF3E29AB3A6054BF843A69D942D53E48
            E195C907B2064216691E1C1EE2E5EA0EFEF57C0DCBCF69417DE64621AD632186
            A782F6B104466E09F4F77791C88ED169046DB128A23EBF1AE52B33FD945D68BB
            9964CC45188E3BD2899589D74D59BC45409C372B449D457A593C1C37AAA8A684
            D7377637D540285315ABCAB10027B4D1881F9FE0F9D6015E6E9C627F3D4DE2E1
            26CB83DD561F238205E4E72368972D0746F96265783C16FC913C42CD39120D28
            1F7E204827DA49C7423144FD61DA5507E8BA00FC213F42740A92C8C853C0E753
            8D16A3D110FC243A4A4CECBE59465D20D950E358E5E029E7C7EC78B86B4B597D
            E6967295FD8880A8D1A142D83B68BB525E5922CE3D9C36192EB588C8413F2595
            55247098C862657D034BAB9B589483939E1ED3A21043A5E822CBA280F12F0506
            C6BBD1D1710DCD4DCD48E7CEB1BCBA8AE75F1FE0E879400FA1A37F33D293C6CC
            9F2AB87B7318F7EFDCC1545F2FC264C5B90D3DFAF49D3F0FC72FFFB6FBFC940F
            F8423575ED4A1D14AF05D175E28350F53EE28280C89333D545BB30A500E72B64
            BF901959A1FB9D9C25B0BA758427CB07585ED9C4D2A3531CCCFBECE2424B0971
            E7E42906A70398991AC70D3A7577B4E15AB41901DA9C78ED547161F756736A31
            84E1F43DF9398BB35364543B724E3CA4BE0931E06C42843D948CC4A362AAEE06
            727AE5E1C121B6B676B0B5BF8F977B492CBE10385BF3A2987171BAEE478A6001
            798F385303DD15784379E5BE918583FEF0397CF40BF7B8C92A0903D1168BCE03
            0847C288C60288454208D30D41121539CA34E427AB844E7EDA7DFB7D5EE5FEF2
            B8C822714BD797B44E3CF47C1E155B715D486F35513F24C371511B106F5D4CE5
            6D52102A96BEAF1427E9FE10A2A29FA73E1E4F16880C92CA8985651940A707ED
            9E9CEB20F0F21A9656B6B1FC348DA3A566E5C78FF5A530FD791043E383E8EEEA
            5233CF93D92C5E2EBCC20F7FDDC1FEACAF1A0791F534A39F65F0E0D37E3CBC77
            0FD3037D64C191C546C7D023EA7CEF3FF63188B7BF5FBCF333D51D205C2D2066
            9D0BCB3919706A7DA093139C8DBFF601EA8EC87445B64C12EC56CE48350E78E7
            3085C583345E2DAE60FEF90A56BF359139F2C1893778C379F4DD4DE3F683EB98
            240B64A0B71B039D9D680A3A491BBA3DA11E3E2FBF7B5EE50AADBED9FAECE2FA
            83F04E07CBE99A8BAA405CB406852AAE543582D02F417634C817CA489DA7113F
            3926F1D8C6E2CA9A8AF9ACAD19D85B6C41397BD55034E66341B080BC4FDE7028
            8555DDA9B9BC65045B485082B420F8DC08B5818484CEE9E40BC84EBD7439E855
            3524413F894C2840E764A9048208D3621A0C85E872804E7EB268FCF04B571759
            39AAE547D543E15829A21AD475E2B98E0B43D4F9637450D71E5B25E31E32CF52
            26EA0A1DE8D70265EFB30DEDE0520B84702B01D98EA7F07CEE259ECDBDC2DAD6
            3E765E99385E69A1FB08340F2571E73F641AEA28FA6C01916D5164EAEA37FF6F
            05EB8F0228DB130D654BF36B93493CF8AF18BEF8EC016E0E0F224AEF3FEC250B
            CE9E48E8349174DA845C38CC75350F97BDF7D5FBBCE1F2BB7CAC179E47D4E65C
            98979E4F54AF15754F70F156F9DA551D8DD0752EA5721967D912564FB258585C
            C68BB9792CCC1E63E76910A59CBBFA5039437DF23303A313BD98181D5449079D
            6D31844988DCD226B4646A834AB0A6E7F5430E1DABDA416F110BE7D519D54AF2
            8B07405AA3B209A7FC3EB8E467A1EA014D3B4EE6D29F87CACAB37B7FD1572895
            2F219E4A61E7E8106B3BDB58DDDCC4EAD2198E574954E2B21167E8A77C0ACC07
            886001F9B5B19C2E170AC36BAAB1A5B29D87DB67AAA07AB0B982D8350BB16637
            2261120E291E241C51B252A22A281FA69DB98F4E6485F8DD6AF4A9B4483C6E9D
            E5254FD262F118B2FBAF507F6B37582D0553542D15FBE3B75BC95B523C2A65B5
            10A9D7597581D405D12D2D2225BA9C2F5AD83C3CC593A72F30FB6C0E1BBB8738
            5AF7E064B55D592A52401EFE7733EECE8C639004A425D6A49A313E79FA1C5FFF
            9D16C96F03C8D7A56D46BA93B8FB3F1EFCF9AB4F717B74184DD1309A7C1E440C
            F785B9EEA6F9BA5BE62A01B9EACBFDEEB6CCC527B9F05C752DD52F56CAD43FC8
            49ED7D834554B54CB4C597A543BE91CA62716D0D7324C68B8B5B587D56A66319
            51EE4089DB5741CF9D3C466E3463626C10372707D1DFDD86E6107D0F5C968ABF
            B84549B9200D04E9A9FD7659E84577E755AF5138595C32DEE1C4CE4C5D13A4FE
            676A0151CF64EACD062A86EADD2653BBE543CB2A3DD9443A5FC46122838D781C
            CB7BBB58DAD8C4F26C02472FBD2827DD7696198BC7C78E6001F950A8D573C89D
            B82F5242AC278B708BA532BA8261B24CC27EDB229127BACEEFD227DB22F1FBFC
            2A4DD6E7270BC627AD138F7281F9BC3A9E22FF7682F3F2376FD8D64A750134F5
            B9BD9754C174DDF3493B6AB405A263201535D3DA8573DA65AEEE1DE2C9931778
            F27C1E5B1B09C469C14B1F469550C9FA8ECFFEA7159FDE9EC24877375A4940D2
            D9021E3F7D86FFFDFA199EFEC38BDC99339E94DE77AC885BFF5DC69FFF7213B7
            C787D1D6DA8C0E7A7F61B7BB1ACF51AFF252AAE7E5B61D575920978B2B7FEAF2
            65BDE3B5B57A8CBAEB6C7FE29B6251F25A19543FCA15B0BEB78F572BEB585AD9
            C4FAEA21561F7991DE0B56BF1BB1BE1C066EBB30327E1D37C6FA313C701DDDAD
            51340765A69FCCC82AD8C5A6017A8023CEC6A557EA74F01517E25CA22A77F512
            6CD6FDD77E7FA6365D457500B3A15CA0E7B9B2EA4A70984860FBE8186B7B0758
            DD210B842C8FDD59AFEE4EC069BABF1B040BC8878A6E9322B393A455E20997E0
            0F9B08C44A0844685F19B24814485C022E12151FC2C11082C1B00AC6CBC0BCB4
            5AA4888482242E64C5483798CE08B36B52546163CD3251AE08D54DD650B116B9
            24B8ECF90DD255215388D5E2E772E95B5401215435F5E2E62E1E3F7E4EA7652C
            FE40A272ACBBA7CAECA1EB37CEF0F0BF7AF1F0CE4D8CF7F6910512452A9323B1
            7981BF7DF3183FFCBD80E456B8BAD87A42654CFC25872FBE1AC5ADB161747775
            E27A34AAFA6249DE94CA7BE5F575C1F4AB9C49C04F5BC6DE5D406A5265D9D5E9
            F50D062F6A48ED0FB97B4F554C1C24D2D8D89105765B5859DDC6DC2C2DBE4F82
            552B441ED796A10246EEFB303DDA8D89913E8CF676E1BA7465F9646D48918E3F
            5921C2AFDD5875EFF4B2B05E95D85D1BA1AC85C4D93C381E50CB7EA4920F9991
            473717E9C5670B259C25CFB17F74829DF81109C72ED6B64940E64A385AF4A194
            E560F9EF0DC102F29120F40C6C41A2E2F196E10E94B5A512282218AB20D25E41
            B8C9A302F0D25291C1E780B2547C2AE32B4882120D93C8284B4506E7C93AF1FA
            D4658FC7ABFCDAB2358AB254A43B4C354AD5C587C2EE5F546DCB210C1528CDC9
            CEB267592CAC6DE2D1E36778F4DD06D61E8551CCEAC5DEED2F61F061120FBE1C
            2601B985C9BE7E7A0D0124D33955B1FECDA327987D76809DD9188A19FD18E9CA
            1BFA3C834F1EF4AA82C2E1C17E0CB4B5224696957E2DE28A35DBBAE8BE7256E8
            1F1190DF6C29B3EA2FD6FE90C7344FAF3D9DAFE0F02C81B5AD3D2C2EAFE3E9DC
            3A5E7D6322BD5F6B2EE8F299E818CFE3C68300A6C707C812192611B986E64808
            3E43D6EE94D52C7901EFC577FDA6207AF566A798D4B233919D2E693A3558BA0E
            2D5587A45D57D21029944CD51CF23491C2C1F1A91E06757088F52D128FF932E2
            2B2194F3DCD7EAF7886001F9D8A11DA3CB84B72987405341A5FD066202E156B2
            564282C4C1AD02F37E192F91EEAF80141699E91550D68ACEFEF2AB00BDBA8E04
            45898E5FC65474FB15553D0F3B70ACFCDD86CAEF9715E847C729BC5CD9200121
            0BE49B7DECBC88A06237C193A9CDE35FE4F0F0CB113C200B64A2A757D5C62469
            B179B9B882EF9FCD616E790B6BCF04CED6A3CA2FEE0E96D0F72081A99B1DB831
            34808989518C5FEF545D68550AF3557BE6BA6A7BE08ABA86BA761E3FC702F9C5
            3E419DD2A41663D5ED98D6EC44AE488B701CAFE8D8CEBE5AC28BEF8FB0F39416
            6227A02EA31BCD058C7D9EC7CC4C0F6E4DC81630FDE86A6F43C86BE85A1425B6
            17FBA5D577CF7DFD28D8A2E1D41355C54607D6CB15DDBA0676D2850C63144A15
            246843B07718C72EBDDEDDBD03D5136DEF30819D450B474B613DB192F95D2258
            407E27D8168A0A7CBB2CD562C51B2EDA5954802F5C863F62C1EB37C852012264
            AD44A22144C2618448405A2261C4A485E2F52A919159602A7E225388653D0A9D
            64A697CB45E71E8F72639D178A242009BC5ADDC4ECEC4BCCFEE38C168C20AC8A
            A15E4F6C20879B9F01F7EF4EE0DEAD1B18E9EAA2E773910592C5EAC6369E2E2C
            E1E5FA265696CE9415220B0F650AF4B5992446EF783139D88BDB33D32424FD68
            A39DB5610B88B8B48DFE3101A92F00ACDEF22B4EEBFB31AAEE22CB4E0BA62D7E
            CE24713E4BABB921CF57D730BFB08197DF16115F74AC106D8D76DD4862FA5E88
            2C9021DC1C1DC6E0F51EB44683F07BACEAE85BAB6AA1D5F7C2BA2820F5D5F5D5
            962796F3043A2A562AD7BA31EBE2403D41505A1DD2E5B64DE2B1B17980F5E573
            9CEE1AC8EC07593C7EE7081690DF136F4A5885CAA491C222454616A585DA8B68
            EA2923D2E2210BC4AB52822364A148F7952C6894E2216B52641C451637064864
            A4CBCBE797817A3F4845545BF2E3D3335D81FE7219F3DF6670B21252751D2EAF
            89EBF7D3B87D3B86DBD313B83B3389C1F60E122081D4799E76AA879897FD9FD6
            36B0B8B487D56F83C89DF87590782085C13B458C0D74E1CEED5BB83F3986EB2D
            D1AA78D4F27744B57B70BDA45C16903765AF7E10BDB550DFA4D0B46B2D0C94E8
            15A7F245EC1F9F61410E59224BE4D9F35D2CFE83C4255ECB5A0BB56731FCB080
            E9F16E4C0DF561B46F107D9D1D688E78C982D456E3E53C310B17CC0BD42A3A2E
            B9B954BAAE9E3322DD5785929EAC28AD8E4C2E87B3640AFB2727D826EB637377
            0F3B3B74FEAA80C3576194B32E7C18F2CCFC920816903F26C265AA3E5EDE6805
            9EA0499689856053892C0D816018F087846AB11221710987830891752203F291
            480C81409084C0AB76A489541A3BFB07585DDAC2CA0F15A476432A9BCBD75CC4
            D01739DC18BF86BB5313B839398ADE96166545647225C44FCEB0B44D56C8F22A
            9EBFD8C0D2373E648F65C0D752BD9F7AEE9E617CAC09F73EF9049FDD9E466F7B
            8B1290FA64D45A9FB0377F85753A2AECB4DFD7B3B53E049C40BBEA7526D3A885
            7615E52B16EDF0F3583F8E63697D1BB30BCB78F6AF631CCC86EC4EC624D4BE32
            5921098C4F8631DA7F1D6383C324BC7DE8B9D68C50C0A507995503E117FE55D4
            F7B6121722434E437A433D4E55DC9B06B2051379120F397DF2803EBFED830312
            0F793AC4E6461A078B02E91D3F2A79168F3F0A8205E48F4ADD2ED4AE4B9195F3
            D20270F94BAADEC0E3B510BD9645CB752012D531935853130949186EB747B531
            C964B2881F9F627D3E8DDDA7B47814F4E213E9CE62FC4B1333A33DB83D318EE9
            D1217437C7944724972FE33493C6CADE3E9E2EAEE0C99315CC7F2DB3B7B48048
            4BA96D2481A97B6E3CFCF42EBEF8648676D5EDAA758BBBCEF5542F20D51E6076
            D564D587EFD4B054B3A18CF73264E9BD7E12D58A442920251D0F313C2A553A43
            0BF65E3A89D5AD7D3C7BB584D9D975ACFD1BC8ECFB752D05FD3FD096C5C81DB2
            4406DA30393848D6C81806FBAEA339EA81D765BD6658A01A2477E6BD380B7E4D
            442CBB239A4CE1967DBBCAF4B21299029D72389256C7DE1ED67777B04E9B87ED
            B52C0E5F869197E36739CBEA0F856001616ABC9E9EE3F29711EAC8C21B80EA24
            1C881908C604BC410B851C903E74217F6E2275E0B6E77F584A84DAC693B8F155
            04B7C60631353488A1DE6E5C6F0AAB6CAF5CA182742E879DD3333C5FDEC0DFFF
            318BA77FB590A976A0B5E08F1530F9791E0F3F9FC4C35BE318E9ED42241456C5
            91EAD555D74559396FEA3DB4DD2A5DDF6EA91A16F52EAA6DEDB52B46D83DC49C
            DA8CDF9A9A805460C9955A262BB83CAA6B6F5E66BA150A38384D6269631B738B
            CB5878B68B957FFA904FD8A9CD2412EDC3A7E81DB33031DC8F1B9353181EEC43
            77BB8C6B7954769D818BEDFC956541CF5DA17FD3256B6C8451ABACA7CF48C661
            A4BBAA227B59552AC8668AD83A38C6FEE109B6F676B1B9BF83BDDD040EB6044E
            3702BA932E8BC71F0EC102C2FC288669F7D5122AE3CB907DBD822594F306CA59
            8FDA09EB6C4F7B672F5B924CA770F72FCDB83B318249E952E9EC404724A40440
            F9D069513C4C9D637E750B5FFFF311BEFD3F3924769C9A054B5940A30F3378F0
            E510EECF8C606C8076D464FD043C3E5DFCA6DB12C29055D3B6C5219CB913D5C2
            473BAD57D4078725AEEAFBF920963C670E8B59260DD16D48040988CC762BD0A2
            9CA2453E992D60F3E0084BEBEB989B5BC693FF4DE1643548169FB61E3C81223A
            4692189F0E61822C90213AE663031DE8698F22E8F7D2E7268FD5A50241D309B0
            BB744A2E6CBBC4B247EF168A48A5CF913CCFE1F4348DD59D3D1C90886CED1D61
            633D8DF8B20FD9331F194D063E0421667E7D040B08F3D3797B775759E8D67B27
            83FB7FEEC2BDA9318CF5F7A2ABAD092D7EBF4A099613E90AB4D38ED3C2B4B0B9
            877F7EF718FFFEFA103BB341DA816B1F948B0464E85E1A771FF6E2EEE420C686
            BBD1D1D6A60A2655EDB33D13C5B02CBB036D9D4B4A98D5C0BAE3C652AFD832EC
            4DB2EDF37FC7F6F06FCCEEFA59C7EFE29F3AEBA9A24FF22A6525B955572B32F4
            502C975556D6C6FE1E5ECC2F62F6E922F657E8BA95288A199F7A127FA480DE1B
            590C4D769080F4E8E336700DD17058F54CD3E36374A0DE502D490CDD00118E43
            4B8B4889FE23E354A764F51C1E91D5717C8A78FC8CFEED7DC44F52D85DAEE068
            C98F62D6CD56C71F1CC102C2BC5F2C7823458C7D9EC3FD8723B83F3D81919EEB
            688D8610A5454CA615AB468CB4289F154A58DC3EC0B74F9EE1FBD9352CFED3D0
            8394D47C9012FAEEA63079FB1A6E8FF76062A407DD5DF43CCDCDF6A02DDD2C52
            4DE2B31BFB09276F55EDAE75C19BA80A88939CEA048C8D777261BDA961E3CF3D
            4675CF0867A897163EBB85BED02D42D4DC10E811B8995C1107A709350257CE9E
            DFDB3DC2F233932C816655F92F1F186ACBA3FB560923131D78303386E9915E74
            B436AB8ECFB2A607B285BCEA69257BA66977A0140D597B52A2DBF2C53232F912
            8ECF52D83F8C6367F700BB747E144F6077378B936D03E9BD00CA390E94332C20
            CCFB8616B170D739A63EB7F0E9FD695AC42631D8D58168D0ABDAFAE9F9E62E98
            B498258B15ACEEC5F1786E01DFCF2FE1D5A30CE22F42304B2410DE0ABA661218
            9989627AB80B53A33D181E1CC2B5F676D58245CD9BB7B4803882512F2035AB41
            074BAAED97AC9A80E8DB1B1190B7B5687C07AC3A3752D5ADA6D3784D554A685B
            46961E525BB61B5FE669953FCB6455CDC5E2CA063636B7F17C6E0F6B8F4228A4
            02FA39E8FD467B7218FB931BF76FF46366B85FB583B976AD5915890A7B48980A
            9D0BED7A2A933AE548CC53E7E7384B6570749AC6E1F11909C811F6F76571600A
            F1ED0ACEB6EDC6976C753036820584799FC8053BD67B8E5B5FC90CAA9B787063
            127D9DAD08BA0C78A47F5FCDE375ABB6F0C952051BF133CC2DADE0D1AB55CCCF
            C6B1F52FAFAA21907194E68134066F9A181B6AC7CC642FA6C626D07BFD3ABC72
            260AA0A6F0A9215A96658F42A9B340AAFD9A60574E3BCBB4DED9D76E7BF36278
            55E3C38B02D25863948BCF5BD7378BDE849C1352113AE6E4524E2661BBDF849A
            D9729E93D6415AB50A595A5DC763B2445E3E3B57F3572A458F7A46C363A2E366
            01771FC4303DD483A1BE5E0C0E74A3391A86CF6DD8ADE82D3562B74C9FC1792E
            AFA6051E9E9CE98AF2F8090E8E93881FA770B453427CD58BDCA99B631DCC6B08
            1610E67D22C7A8B68DE570F7AB20FEF4C92D7C4A02229BFCF9697174574ADA35
            E376A9853B459BED1D5A0C6555FAECD206E6E637B1F4CF3232BB3A1B2BD05C50
            03948606432420FDB8333383A1FE0104BC5EE5BE9222E2B2DB8FAB29B276CD87
            855AB0D859F02D270EA22327FAB60B95D90E977AD65EFA75BC3E27E3C705E4F2
            2D6FEAC8ABE20FD206B12A4A38DCC2A5DEA3B0CD2759CA522A99C8E52B384EA6
            94807C3FFF122F5736B1FAD48BC476B45AA5EE0E99187F50C0CCCD668C0C0F61
            9C4E5D9D6D0807E8D89138574838F2D92232D90C4ECE4E5547818323999E7B84
            EDC3531CEE5570BAEBC1F9915FF7B1E20EBACC15081610E67D62F84CF47C92C1
            DDFBB285FB6D1544EF6C0EC32BE754480151D16F432D7469D3C051268FEDFD38
            9EAF6EE185AC66FFD7198EE67531A2AC666F9F38C5D0848999891EDCBFFB0926
            46C754CF2E39A150592150A1039BFA2C233DAD5C38BD9BE0C441501D8024B9E8
            C27A43BFDDBADE8C6F9F0C7C550B15EB8D0FBC6C8754E89A02FD57C687DC42BE
            37B7B2B29CB6FB5075867A7264265FC4BAAC0D595DC5C29A6C7512C7EA0F2194
            D276953AA94E4B7F1AE39F58181DEBC7E4F0087ABA3A118B865497E56C368B54
            22A9C4632F7E84D333B2384E49440E32D85D73E16C278A52CEC3C2C1BC15C102
            C2BC4F6497D8FE8759DCFBB48DAC8F1BB83331828EA6080948D91610973D16D7
            C2B965E0AC6062FF2C81176B3B7832F70ACFBF3EC2FE137F75CC5FA8FD1C83B7
            4F7073A6130F3FFD942C9149C442F47C240C7276BB2C2C342CBBEEC332511B6E
            6117CB391D796D5F96A816CE193FF9BD5D9C2CF253793D76625D6A4D25938FF3
            6AF69F65C7785C507580B2CE45C6432C55AEAE1E2727411E9D24B1BC778085F5
            0D3C995FC5ECDF4A2AC0EDC428DCBE12AE4F273171AB09C3762C447664961327
            53C9040E0F0F118FC77174748AB34401C98485137ABC9CE5A21B62B270306F47
            B08030EF133961B1F75E16771FB4E0CEF4346E8D8FA2B32D8A006DA93DD235A3
            4ADE85CA9ACAD3A2982D0327990C5EAEEFE1C9F3E778FCF50ED6BF0BD202A6D3
            793DC122AEDF38C48D3BAD7870FF1E6E4E4DA34DD583B848446A73C05D4E1AAC
            3D2250A8F1AAF2AB6DD8E35C75B6938C25C862C637A7EFFED8CFC1295FAC8989
            65890BDDA5C465CF98EE8B7E4593C7DAA8436177E3551957807E5F32E02F6F93
            A3642D3BF06F07C04B964EB5DD4FA6B1BCB583D9855778FC64073BCF5C388FFB
            AB6F23D89A43EF8D0A06C69BD1D1D1AAE6C2986699AC8F04E2474738D838C7C9
            2E3D57C28F42D68F7281AD0EE6DD112C20CCFB4406BF5B470B98FECC87F1D121
            4CD1A9AFBB034D9100022EE9BD126A22A2B41EA4A7BF620A640B79AC6F1FE2F1
            EC13FCF0FD2BBCFCD685D451B4DA0DB675E40CD39FFB70FBE6346E4C4DA29776
            D24D211F3C72EE7B852C1B51815779AA2ABA084F387D9C74E7D88AA5CF65EC41
            C516641697655D2D15B58E8CF567FA26E14CE173EE6ACFC8B00CD4CDB6D5058A
            D58A783B3CAE26043A6385EB5D6D170E9E724F3929C7D56A7BCBC92AD382222B
            C44B2AE06E20912F6167FF182F646AEFAB652CCFC5B1391B4231A3A73CEAE699
            2622DD153475035EFA10CA050BB9930A72991232075EBA2F8F98651A43B08030
            EF155AB022DD790CDF37D1DFDF89FEBE2E74D2CEB7391244548DE10D202C3BFB
            FADD305C1EB598CBECA3DD83533C7D3187C74F5F60E1C52976E6DA509283A9E4
            58DCD1338C7DEAC6F4E4389DC630D8DB8D8E58580992619180907048313144C5
            5E70D50BB1E780C8BDBC63A7680BC42DECECAD2B78DB8FC1A924B92020F2792D
            E3ED4BAFA573079C51B1E22A01B175C5340DF5BA9DE55CD4DE10600BA2690B88
            BC9CCE97717098C0C2CA06E69756B1BCB283A54702A99D202E0882145BBFA91B
            ECCA584ADEB8D03DE0C78A4319E62A040B08F3BE9155E4CD03795C9F003A3A23
            2A7D341AF22B2BA4A5298AB69626C4A211D59431180CC0ED75E32C99C1E2D20A
            1E3F7B89970B1BD8781C44E6300CB9A80565B3C007054C4DF761627C04A303FD
            E8B9D68258C0A36BB5CD0A099114938A9DD6AB975FE5B652560CEDB085CEFC52
            AD4FE02CE6572F98176C13EBE2BD9CDBF47AEF0C7F7546D5DABDB79CD624D591
            B6869AA5A2DC545501A99BC2614F7B94AFB52C9D71C20EF3DB968C367C2CDB55
            666901B1F40CF564B688C378022B5BBB585ADDC2EA069D9EE571BC18D1735918
            E61744B08030EF1F4BED74C39D59C4AE17100C0B449B045A5B7C686B6DC1B5F6
            66B43635A1294A42128B22100AA15034B1B9BB8D17AF56B04002B2F29D1BE9FD
            901203355B7D2685A97B514C8E0D636A6C142364D9B44483F049FB428982EDBE
            52A94AF66C3DA1AF11864EF815765694ACF636CC37BFF6BA1E28B860295CF853
            D8FF8669BBCC9C815656AD3589FCB72DDDA8CB9015944E4A316A2D5474EF295D
            0829BD4825A183D72EFB3EA6CA52AEA052A9A054315196E77465BE5C46B650C6
            693A8FC3D333ECEE1F637BEF10DB7206F9A30A121B412EF8637E71040B08F38B
            21DD26B4F81B2E397E3587F6810CDABB3D686989927848AB248A70248C105D16
            C283443249227280F58D43AC9380A45446918EABC4FA9318BB27303136885BD3
            93981E1D447B730401BACD6D77E41576019E33A049EFDC0DBD1C0BC7EED05D68
            8D375693D7B9970C03F5EE23CBAE081755EB42D7BD549BA48B7A61A8250D3B7F
            5D2A6FB4537C0D953D264544251E1B2E2D85B2A05016FA9150140A05E4730564
            F379E4E9722E5F423A9747FA3C8B93149D1209359B3E7E260BFFB2D87BEA4721
            E9FDAD3F7DE60F806001617E156835F786F364959C23DA5E41A4854425E0815F
            CE67274BC2E30BC02A9B6ABEF6F1D139B67EF0237B240B0AF502EC6FC962E8D3
            738C4F74E3F6D4146E4D8DA1ABAD057E322E64FC43BAB15463451519B07B5DC9
            73C3A82EE4C21610D833C85FD390BA7A0DCB36182E3532B1CF9D60BAEE5DA582
            09CAE0A9B98C6A4D1B9DA887763D551D58BA78DE16154B0988AC422F93195292
            DD70A570144B4A38CECF3348A53348D229737E8E4C2687B3741AA94C06C72759
            9C1E1790881BC82605CE8F3DBAAD3E5B1FCCAF806001617E3DF4AC1097B7024F
            A8A0E6B6BBBD16C21D79049B68B1751BC8E55C486C7A90DA0CDAAD33342E6F19
            D76F2730762382E98971CC4C8CA1B7AB03619F1B72CF2EB3AA5461A18C1FD02E
            5EA5EACA7397B05B9C5C7E256FA66A875CB1068B0B0F3455EAB0EA2FA5E4C0B6
            5284763DE96C2C7DD954E2402241A732594096DD4A5D8946A542964605453AE5
            8AB2A1219DF239B234A47864719E91E29156B3E4D3D9B46AB17E7A46D79D1571
            BC1144261E50D5E266C560E1607E55040B08F3DBE04C42B4D458564FA8AC3AF5
            960B2E94321E3557FDF2FD83ED79F4DEC96162BA136323C3E8ED6C47D4EF83D7
            05F8DC6E84E5653AF7B83CF0B8E54C700FDC244A2AFC60886A78C37A530AEF65
            DEB2163BA173D9005DB60671DC66A63D43DCB4EC3C2F4BA8BA0E2906B2D3AD9C
            85522C97502A95555CA3A82C8D225D5F20F12C92404857150947F61CD95C8E4E
            79B242726475E4E93ABA3E5D46EAC8D003BCCE5D2866FC1C2C677E33040B08F3
            DBF39A2FE9EABB91D8043B648A7009A324229DEDAD88050208926804493C227E
            3F7C5E2FBC1E0F7C3E3FFC3E9FBA2C2729BA842E26547520AA17D75B5E8BD0F1
            8BEA80AA2BEFE5E4DD96F524414B0B53C539A9F65CDAD29097CF490472852289
            4849D5BD14E872A16092C551D02291CFAAFB483755364B8291CA217562D17DCA
            28E6C932497A51CA93859692CD26BD75D6195B1CCC6F876001613E2664D0BA69
            28839E1B404B5B08A18017219F1B018F1B7E120B6981F8C8FA90E2E19327AF4F
            59221E8F5B0982746979C86431547884AC1339EE55C6490CDDF9B656406854D3
            681D5472AE4CF23275DB14594D6F911551510262D2F51594CAA67247A973E9AE
            3275D694B2400AD20229938814502401915954857C498989B43E7259BA2E4D56
            C79989CCA91B99A31069939EF668965DCA9AE199E3CC87846001613E2E68EFEF
            9133D38B08B416E10900C1A60ABC5ECBAE72A7DBFC80DFEB211171C3EBF36AAB
            8444C4E576A97A0C2920D20AF1A8EBDCEAB29BCE0D251A863DA9D0502D576AC5
            7C500173D3D4310BB3A2536B4D291472B6B85556816FE99A9222512C969588C8
            53B14482909601711D0F9173C64BC50AB20903E5A2CEB62AA65D28650DB22C2C
            35ACC92C5F8E6770A11FF3E1215840988F131D9097EBBCCB232BAC75F695B450
            7CE1BCEA18EF0D9710682EC11F36B51B8BC4438A855F8ED6751B242E2E75EE76
            C9AA7897B638A0976A659D18BAF84FC64F54B346D93E448A8529AD0D3A97E251
            D40170698994E8BC90D7C1F0A2744F9128E4921E1473060AE76E94F3EEAAB74E
            05D60B76834465D9080E80331F1D820584F97879D3AEDCAEF436EC007DB068B7
            1211FA9CFE63B82DF89A8A7079A1FA53A920FBA5E7521689DB84375252B52CB2
            C16331ED562DD59D455F5587ABFC5C0BA5BC4021296F5761111465ACA2E8BAD4
            3284617E3F081610E6F7CD9B4546B8EC4CB0B73D5C8E2FF1959518C934592908
            57A570A9ABA4A098EC7662FE38081610866118A611040B08C3300CD308820584
            6118866904C102C2300CC334826001611886611A41B080300CC3308D20584018
            86619846102C200CC3304C23081610866118A611040B08C3300CD30882058461
            18866904C102C2300CC334826001611886611A41B080300CC3308D2058401886
            619846102C200CC3304C23081610866118A611040B08C3300CD3088205846118
            866904C102C2300CC334826001611886611A41B080300CC3308D205840188661
            9846102C200CC3304C23081610866118A611040B08C3300CD308820584611886
            6904C102C2300CC334826001611886611A41B080300CC3308D20584018866198
            46102C200CC3304C23081610866118A611040B08C3300CD30882058461188669
            04C102C2300CC334826001611886611A41B080300CC3308D2058401886619846
            102C200CC3304C23081610866118A611040B08C3300CD3088205846118866904
            C102C2300CC334826001611886611A41B080300CC3308D205840188661984610
            2C200CC3304C23081610866118A611040B08C3300CD3088205846118866904C1
            02C2300CC334826001611886611A41B080300CC3308D2058401886619846102C
            200CC3304C23FC7F0B92B36DA8DB49830000000049454E44AE426082}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = -6.574830000000000000
          Top = 599.197280000000000000
          Width = 302.362168110000000000
          Height = 37.795300000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'AV. EX COMBATENTES, 396 - SANTA LUZIA'
            '(32)99986-0878 ---  (32)3531-3996'
            'brunojpneus@hotmail.com')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Top = 7.354360000000000000
          Width = 755.905511810000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'PERON REPRESENTA'#199#213'ES LTDA')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 285.354270900000000000
          Top = 37.267780000000000000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '(32) 3531-4455')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Top = 68.181200000000000000
          Width = 755.905511810000000000
          Height = 3.779530000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Top = 119.385900000000000000
          Width = 563.149481810000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapaImp."REP_RSOCIAL_NOME"]Representada:')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 568.149970000000000000
          Top = 119.385900000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Telefone: [frxDBDatasetPedidoCapaImp."REP_TELEFONE"]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Top = 144.842610000000000000
          Width = 755.905511810000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 14079702
          HAlign = haCenter
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 6.527520000000000000
          Top = 187.606370000000000000
          Width = 60.472480000000000000
          Height = 11.338590000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cliente:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 70.747990000000000000
          Top = 186.606370000000000000
          Width = 430.236240000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 503.747990000000000000
          Top = 186.606370000000000000
          Width = 183.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'OS: [frxDBDatasetIMPRIMIR_OS."OS_ID"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 75.440940000000000000
          Top = 634.118430000000000000
          Width = 512.055350000000000000
          Height = 27.212598430000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome do produto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 592.440940000000000000
          Top = 634.118430000000000000
          Width = 40.440944880000000000
          Height = 27.212598430000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Qtde')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 634.440940000000000000
          Top = 634.118430000000000000
          Width = 47.244094490000000000
          Height = 27.212598430000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Pre'#231'o'
            'Unit'#225'rio')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 683.440940000000000000
          Top = 634.118430000000000000
          Width = 64.252010000000000000
          Height = 27.212598430000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Total'
            'do Item')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 141.401670000000000000
          Top = 694.590910000000000000
          Width = 79.370130000000000000
          Height = 27.212598430000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'digo '
            'Produto')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 70.590600000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Data do Pedido:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 93.267780000000000000
          Top = 70.590600000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapaImp."PEV_DT_EMISSAO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 196.535560000000000000
          Top = 70.590600000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Previs'#227'o de Entrega:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 306.260050000000000000
          Top = 70.590600000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapaImp."PEV_DT_EMISSAO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 574.165740000000000000
          Top = 70.590600000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'N'#186' Pedido:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 639.299630000000000000
          Top = 70.590600000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBDatasetPedidoCapaImp."PEV_DT_EMISSAO"]')
          ParentFont = False
          VAlign = vaCenter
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
        Top = 801.260360000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSetName = 'frxDBDatasetIMPRIMIR_OS_ITEM'
        RowCount = 0
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 0.212430000000012000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS_ITEM."OSI_PRODUTO"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 83.000000000000000000
          Top = 0.212430000000012000
          Width = 512.055350000001000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS_ITEM."OSI_DESCRICAO"]')
          ParentFont = False
        end
        object mmQtde: TfrxMemoView
          AllowVectorExport = True
          Left = 600.000000000000000000
          Top = 0.212430000000012000
          Width = 40.440944880000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS_ITEM."OSI_QUANTIDADE"]')
          ParentFont = False
        end
        object mmUnitario: TfrxMemoView
          AllowVectorExport = True
          Left = 642.000000000000000000
          Top = 0.212430000000012000
          Width = 47.244094490000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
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
          Left = 691.000000000000000000
          Top = 0.212430000000012000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS_ITEM."OSI_VALOR_SUB_TOTAL"]')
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
        Height = 17.007874020000000000
        Top = 978.898270000000000000
        Width = 755.906000000000000000
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 600.291280000000000000
          Width = 154.960730000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'g.: [<Page#>]')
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
        Height = 78.677180000000000000
        Top = 839.055660000000000000
        Width = 755.906000000000000000
        AllowSplit = True
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 50.330718420000000000
          Width = 370.488250000000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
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
          Left = 2.000000000000000000
          Top = 2.330735510000010000
          Width = 370.393940000000000000
          Height = 45.354360000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'Obs.: [frxDBDatasetIMPRIMIR_OS."OS_OBSERVACAO"]')
          ParentFont = False
          WordBreak = True
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 568.000000000000000000
          Top = 3.653370000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'SubTotal:')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 568.000000000000000000
          Top = 21.653370000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Desconto:')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 568.000000000000000000
          Top = 39.653370000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor ISS:')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 568.000000000000000000
          Top = 57.653370000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object mmSubtotal: TfrxMemoView
          AllowVectorExport = True
          Left = 661.763760000000000000
          Top = 3.653370000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS."OS_VALOR_PROD_SERV"]')
          ParentFont = False
        end
        object mmDesconto: TfrxMemoView
          AllowVectorExport = True
          Left = 661.763760000000000000
          Top = 21.653370000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS."OS_VALOR_DESCONTO"]')
          ParentFont = False
        end
        object mmISS: TfrxMemoView
          AllowVectorExport = True
          Left = 661.763760000000000000
          Top = 39.653370000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS."OS_ISS_VALOR"]')
          ParentFont = False
        end
        object mmTotalGeral: TfrxMemoView
          AllowVectorExport = True
          Left = 661.763760000000000000
          Top = 57.653370000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_OS."OS_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 1.653370000000000000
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
      end
    end
  end
  object frxDBPedidoCapaImp: TfrxDBDataset
    UserName = 'frxDBDatasetPedidoCapaImp'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEV_EMPRESA=PEV_EMPRESA'
      'PEV_ID=PEV_ID'
      'PEV_DT_EMISSAO=PEV_DT_EMISSAO'
      'PEV_CLIENTE=PEV_CLIENTE'
      'PEV_VENDEDOR=PEV_VENDEDOR'
      'PEV_OBSERVACAO=PEV_OBSERVACAO'
      'PEV_DT_LANCAMENTO=PEV_DT_LANCAMENTO'
      'PEV_USUARIO=PEV_USUARIO'
      'PEV_SUB_TOTAL=PEV_SUB_TOTAL'
      'PEV_VALOR_TOTAL=PEV_VALOR_TOTAL'
      'PEV_VALOR_DESCONTO=PEV_VALOR_DESCONTO'
      'PEV_VALOR_ACRESCIMO=PEV_VALOR_ACRESCIMO'
      'PEV_STATUS=PEV_STATUS'
      'PEV_FORMA_PAGAMENTO=PEV_FORMA_PAGAMENTO'
      'PEV_QTDE_ITENS=PEV_QTDE_ITENS'
      'PEV_VALOR_COMISSAO=PEV_VALOR_COMISSAO'
      'PEV_COD_PED_CLIENTE=PEV_COD_PED_CLIENTE'
      'PEV_COD_PED_VENDEDOR=PEV_COD_PED_VENDEDOR'
      'PEV_DT_FATURAMENTO=PEV_DT_FATURAMENTO'
      'PEV_DT_ENTREGA=PEV_DT_ENTREGA'
      'PEV_AJUSTE=PEV_AJUSTE'
      'PEV_COMISSAO=PEV_COMISSAO'
      'PEV_TIPO_FRETE=PEV_TIPO_FRETE'
      'PEV_TRANSPORTADOR=PEV_TRANSPORTADOR'
      'PEV_MENSAGEM_ALERTA=PEV_MENSAGEM_ALERTA'
      'PEV_LIMITE_CREDITO=PEV_LIMITE_CREDITO'
      'PEV_LIMITE_DISPONIVEL=PEV_LIMITE_DISPONIVEL'
      'PEV_LIMITE_UTILIZADO=PEV_LIMITE_UTILIZADO'
      'PEV_DT_SAIDA=PEV_DT_SAIDA'
      'PEV_VOLUME=PEV_VOLUME'
      'PEV_TOTAL_NOTA=PEV_TOTAL_NOTA'
      'PEV_NOTA_FISCAL=PEV_NOTA_FISCAL'
      'PEV_RECEPCAO_PEDIDO=PEV_RECEPCAO_PEDIDO'
      'PEV_VALOR_RECEBER_AVISTA=PEV_VALOR_RECEBER_AVISTA'
      'PEV_VALOR_RECEBER_APRAZO=PEV_VALOR_RECEBER_APRAZO'
      'PEV_VALOR_RECEBIDO_DINHEIRO=PEV_VALOR_RECEBIDO_DINHEIRO'
      'PEV_VALOR_RECEBIDO_CARTAO=PEV_VALOR_RECEBIDO_CARTAO'
      'PEV_VALOR_RECEBIDO_CHEQUE=PEV_VALOR_RECEBIDO_CHEQUE'
      'PEV_VALOR_RECEBIDO_CREDITO=PEV_VALOR_RECEBIDO_CREDITO'
      'PEV_VALOR_TOTAL_RECEBIDO=PEV_VALOR_TOTAL_RECEBIDO'
      'PEV_NATUREZA_OPERACAO=PEV_NATUREZA_OPERACAO'
      'PEV_VALOR_IMPOSTO=PEV_VALOR_IMPOSTO'
      'PEV_TABELA_PRECO=PEV_TABELA_PRECO'
      'PEV_PESO_LIQUIDO=PEV_PESO_LIQUIDO'
      'PEV_PESO_BRUTO=PEV_PESO_BRUTO'
      'PEV_METRAGEM_CUBICA=PEV_METRAGEM_CUBICA'
      'PEV_ACRESC_DESC_NF=PEV_ACRESC_DESC_NF'
      'PEV_TIPO_DESCONTO=PEV_TIPO_DESCONTO'
      'PEV_DESCONTO=PEV_DESCONTO'
      'PEV_VALOR_DESC_RAT=PEV_VALOR_DESC_RAT'
      'PEV_CONFERENTE=PEV_CONFERENTE'
      'PEV_EMBALADOR=PEV_EMBALADOR'
      'PEV_PEDIDO_TABLET=PEV_PEDIDO_TABLET'
      'PEV_CARGA=PEV_CARGA'
      'PEV_PLACA=PEV_PLACA'
      'PEV_PLACA_UF=PEV_PLACA_UF'
      'PEV_DESTACAR_TRANSP=PEV_DESTACAR_TRANSP'
      'PEV_CARGA_ORDEM=PEV_CARGA_ORDEM'
      'PEV_SELECIONADO=PEV_SELECIONADO'
      'PEV_SEL_IMPRESSAO=PEV_SEL_IMPRESSAO'
      'PEV_CAIXA=PEV_CAIXA'
      'PEV_ORDEM_SERVICO=PEV_ORDEM_SERVICO'
      'PEV_USUARIO_LIBERACAO=PEV_USUARIO_LIBERACAO'
      'PEV_DT_LIBERACAO=PEV_DT_LIBERACAO'
      'PEV_SENHA_LIBERACAO=PEV_SENHA_LIBERACAO'
      'PEV_DT_CANCELAMENTO=PEV_DT_CANCELAMENTO'
      'PEV_DESP_ACESSORIA=PEV_DESP_ACESSORIA'
      'PEV_TIPO_ACRESCIMO=PEV_TIPO_ACRESCIMO'
      'PEV_ACRESCIMO=PEV_ACRESCIMO'
      'PEV_VALOR_CUSTO_MEDIO=PEV_VALOR_CUSTO_MEDIO'
      'PEV_SALDO_FLEX=PEV_SALDO_FLEX'
      'PEV_PRECO_VENDA_CUSTO=PEV_PRECO_VENDA_CUSTO'
      'PEV_RNTRC=PEV_RNTRC'
      'PEV_CALCULO_DOLLAR_NET=PEV_CALCULO_DOLLAR_NET'
      'PEV_OBS_NOTA=PEV_OBS_NOTA'
      'PEV_ALTERAR_VOLUME=PEV_ALTERAR_VOLUME'
      'PEV_ENDERECO_ENTREGA=PEV_ENDERECO_ENTREGA'
      'PEV_ENDERECO_COBRANCA=PEV_ENDERECO_COBRANCA'
      'PEV_ORIGEM=PEV_ORIGEM'
      'PEV_ID_ORIGEM=PEV_ID_ORIGEM'
      'PEV_DESPESAS_FRETE=PEV_DESPESAS_FRETE'
      'PEV_VALOR_DESP_FRETE=PEV_VALOR_DESP_FRETE'
      'PEV_SUPERVISOR=PEV_SUPERVISOR'
      'PEV_CLASSIFICACAO=PEV_CLASSIFICACAO'
      'PEV_TOTAL_GERAL=PEV_TOTAL_GERAL'
      'PEV_VALOR_IPI=PEV_VALOR_IPI'
      'PEV_VALOR_ST=PEV_VALOR_ST'
      'PEV_PEDIDOS_CLIENTE=PEV_PEDIDOS_CLIENTE'
      'PEV_PEDIDOS_VENDEDOR=PEV_PEDIDOS_VENDEDOR'
      'PEV_PEDIDO_UNIFICADO=PEV_PEDIDO_UNIFICADO'
      'PEV_NUMERACAO=PEV_NUMERACAO'
      'PEV_MARCA=PEV_MARCA'
      'PEV_ESPECIE=PEV_ESPECIE'
      'PEV_REDESPACHO=PEV_REDESPACHO'
      'PEV_TIPO_FRETE_RED=PEV_TIPO_FRETE_RED'
      'PEV_DIAS_DESCARGA=PEV_DIAS_DESCARGA'
      'PEV_COMISSAO_SUPERVISOR=PEV_COMISSAO_SUPERVISOR'
      'PEV_VALOR_COMISSAO_SUPERVISOR=PEV_VALOR_COMISSAO_SUPERVISOR'
      'PEV_IMPORTADO=PEV_IMPORTADO'
      'PEV_SEPARADOR=PEV_SEPARADOR'
      'PEV_RELATO_CLIENTE=PEV_RELATO_CLIENTE'
      'PEV_RELATO_TECNICO=PEV_RELATO_TECNICO'
      'PEV_RSOCIAL_NOME=PEV_RSOCIAL_NOME'
      'PEV_FANTASIA_APELIDO=PEV_FANTASIA_APELIDO'
      'PEV_ENDERECO=PEV_ENDERECO'
      'PEV_NUMERO=PEV_NUMERO'
      'PEV_BAIRRO=PEV_BAIRRO'
      'PEV_CIDADE=PEV_CIDADE'
      'PEV_CNPJ_CPF=PEV_CNPJ_CPF'
      'PEV_IE_RG=PEV_IE_RG'
      'PEV_TELEFONE=PEV_TELEFONE'
      'PEV_UF=PEV_UF'
      'PEV_CEP=PEV_CEP'
      'PEV_DESCONTO_FORMA_PAG=PEV_DESCONTO_FORMA_PAG'
      'PEV_ACRESCIMO_FORMA_PAG=PEV_ACRESCIMO_FORMA_PAG'
      'PEV_INTERMEDIADOR=PEV_INTERMEDIADOR'
      'PEV_SETOR_MOV=PEV_SETOR_MOV'
      'PEV_DT_EMBALAGEM=PEV_DT_EMBALAGEM'
      'PEV_GERADO_NF=PEV_GERADO_NF'
      'PEV_COD_TECNICO=PEV_COD_TECNICO'
      'PEV_COMISSAO_TECNICO=PEV_COMISSAO_TECNICO'
      'PEV_VALOR_IRRF=PEV_VALOR_IRRF'
      'PEV_CONSIGNADO=PEV_CONSIGNADO'
      'PEV_SEPARADOR_DEPOSITO=PEV_SEPARADOR_DEPOSITO'
      'PEV_REPRESENTADA=PEV_REPRESENTADA'
      'PEV_COD_PED_REPRES=PEV_COD_PED_REPRES'
      'PEV_TIPO_COMISSAO=PEV_TIPO_COMISSAO'
      'TRANSP_EMPRESA=TRANSP_EMPRESA'
      'TRANSP_ID=TRANSP_ID'
      'TRANSP_RSOCIAL_NOME=TRANSP_RSOCIAL_NOME'
      'TRANSP_FANTASIA=TRANSP_FANTASIA'
      'TRANSP_CPF_CNPJ=TRANSP_CPF_CNPJ'
      'TRANSP_IE_RG=TRANSP_IE_RG'
      'TRANSP_DT_CADASTRO=TRANSP_DT_CADASTRO'
      'TRANSP_EMAIL=TRANSP_EMAIL'
      'TRANSP_ENDERECO=TRANSP_ENDERECO'
      'TRANSP_FAX=TRANSP_FAX'
      'TRANSP_CIDADE=TRANSP_CIDADE'
      'TRANSP_OBS=TRANSP_OBS'
      'TRANSP_TIPO_PESSOA=TRANSP_TIPO_PESSOA'
      'TRANSP_PLACA=TRANSP_PLACA'
      'TRANSP_STATUS=TRANSP_STATUS'
      'TRANSP_CEP=TRANSP_CEP'
      'TRANSP_NUMERO=TRANSP_NUMERO'
      'TRANSP_COMPLEMENTO=TRANSP_COMPLEMENTO'
      'TRANSP_BAIRRO=TRANSP_BAIRRO'
      'TRANSP_CONTATO=TRANSP_CONTATO'
      'TRANSP_TELEFONE=TRANSP_TELEFONE'
      'TRANSP_CELULAR=TRANSP_CELULAR'
      'TRANSP_PLACA_UF=TRANSP_PLACA_UF'
      'RECP_ID=RECP_ID'
      'CLI_EMPRESA=CLI_EMPRESA'
      'CLI_ID=CLI_ID'
      'CLI_TIPO_PESSOA=CLI_TIPO_PESSOA'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_FANTASIA_APELIDO=CLI_FANTASIA_APELIDO'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'CLI_IE_RG=CLI_IE_RG'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_COMPLEMENTO=CLI_COMPLEMENTO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_CIDADE=CLI_CIDADE'
      'CLI_CEP=CLI_CEP'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CLI_FAX=CLI_FAX'
      'CLI_CELULAR=CLI_CELULAR'
      'CLI_EMAIL=CLI_EMAIL'
      'CLI_CONTATO=CLI_CONTATO'
      'CLI_OBSERVACAO=CLI_OBSERVACAO'
      'CLI_DT_CADASTRO=CLI_DT_CADASTRO'
      'CLI_DT_NASCIMENTO=CLI_DT_NASCIMENTO'
      'CLI_STATUS=CLI_STATUS'
      'CLI_LIMITE_CREDITO=CLI_LIMITE_CREDITO'
      'CLI_NACIONALIDADE=CLI_NACIONALIDADE'
      'CLI_ESTADO_CIVIL=CLI_ESTADO_CIVIL'
      'CLI_PROFISSAO=CLI_PROFISSAO'
      'CLI_EDITADO=CLI_EDITADO'
      'CLI_PRAZO=CLI_PRAZO'
      'CLI_SALDO=CLI_SALDO'
      'CLI_COMPRADOR_AUTORIZADO_1=CLI_COMPRADOR_AUTORIZADO_1'
      'CLI_COMPRADOR_AUTORIZADO_2=CLI_COMPRADOR_AUTORIZADO_2'
      'CLI_TEL_COMP_AUTORIZADO_1=CLI_TEL_COMP_AUTORIZADO_1'
      'CLI_TEL_COMP_AUTORIZADO_2=CLI_TEL_COMP_AUTORIZADO_2'
      'CLI_ESP_PERCENTUAL_DESCONTO=CLI_ESP_PERCENTUAL_DESCONTO'
      'CLI_ESPECIAL=CLI_ESPECIAL'
      'CLI_FORMA_PGTO=CLI_FORMA_PGTO'
      'CLI_AJUSTE=CLI_AJUSTE'
      'CLI_VENDEDOR=CLI_VENDEDOR'
      'CLI_BLOQUEADO=CLI_BLOQUEADO'
      'CLI_AJUSTAR=CLI_AJUSTAR'
      'CLI_REGIME=CLI_REGIME'
      'CLI_FORMA_PAGTO_TABLET=CLI_FORMA_PAGTO_TABLET'
      'CLI_ALTERAR_FORMA_PAGTO=CLI_ALTERAR_FORMA_PAGTO'
      'CLI_TABELA_PRECO=CLI_TABELA_PRECO'
      'CLI_GRUPO=CLI_GRUPO'
      'CLI_NR_PARCELAS=CLI_NR_PARCELAS'
      'CLI_INTERVALO=CLI_INTERVALO'
      'CLI_REGIAO=CLI_REGIAO'
      'CLI_TIPO_TRIBUTACAO=CLI_TIPO_TRIBUTACAO'
      'CLI_GERAR_BOLETOS=CLI_GERAR_BOLETOS'
      'CLI_VCTO_BOLETO=CLI_VCTO_BOLETO'
      'CLI_PORCENTAGEM_MENSALIDADE=CLI_PORCENTAGEM_MENSALIDADE'
      'CLI_VALOR_MENSALIDADE=CLI_VALOR_MENSALIDADE'
      'CLI_DT_INICIO=CLI_DT_INICIO'
      'CLI_PERMITE_DESCONTO=CLI_PERMITE_DESCONTO'
      'CLI_COMISSAO_PREPOSTO=CLI_COMISSAO_PREPOSTO'
      'CLI_SELECIONADO=CLI_SELECIONADO'
      'CLI_PLANO_CONTAS=CLI_PLANO_CONTAS'
      'CLI_PRECO_VENDA_CUSTO=CLI_PRECO_VENDA_CUSTO'
      'CLI_MENSAGEM_ALERTA=CLI_MENSAGEM_ALERTA'
      'CLI_NOME_MAE=CLI_NOME_MAE'
      'CLI_GERAR_13=CLI_GERAR_13'
      'CLI_ENDERECO_ENTREGA=CLI_ENDERECO_ENTREGA'
      'CLI_ENDERECO_COBRANCA=CLI_ENDERECO_COBRANCA'
      'CLI_DIAS_CARENCIA=CLI_DIAS_CARENCIA'
      'CLI_SUPERVISOR=CLI_SUPERVISOR'
      'CLI_REDESPACHO=CLI_REDESPACHO'
      'CLI_TIPO_FRETE_RED=CLI_TIPO_FRETE_RED'
      'CLI_CONTRATO_RESPONSAVEL=CLI_CONTRATO_RESPONSAVEL'
      'CLI_CONTRATO_CPF=CLI_CONTRATO_CPF'
      'CLI_CONTRATO_CI=CLI_CONTRATO_CI'
      'CLI_CONTRATO=CLI_CONTRATO'
      'CLI_DT_CONTRATO=CLI_DT_CONTRATO'
      'CLI_CONVENIO=CLI_CONVENIO'
      'CLI_REDE=CLI_REDE'
      'CLI_TRABALHO_ENDERECO=CLI_TRABALHO_ENDERECO'
      'CLI_TRABALHO_NUMERO=CLI_TRABALHO_NUMERO'
      'CLI_TRABALHO_COMPLEMENTO=CLI_TRABALHO_COMPLEMENTO'
      'CLI_TRABALHO_BAIRRO=CLI_TRABALHO_BAIRRO'
      'CLI_TRABALHO_CEP=CLI_TRABALHO_CEP'
      'CLI_TRABALHO_RAZAO=CLI_TRABALHO_RAZAO'
      'CLI_TRABALHO_TELEFONE=CLI_TRABALHO_TELEFONE'
      'CLI_TRABALHO_CIDADE=CLI_TRABALHO_CIDADE'
      'CLI_TRABALHO_UF=CLI_TRABALHO_UF'
      'CLI_GERAR_FINANCEIRO=CLI_GERAR_FINANCEIRO'
      'CLI_REVENDA=CLI_REVENDA'
      'CLI_PREPOSTO=CLI_PREPOSTO'
      'VDR_RSOCIAL_NOME=VDR_RSOCIAL_NOME'
      'FPG_EMPRESA=FPG_EMPRESA'
      'FPG_ID=FPG_ID'
      'FPG_DESCRICAO=FPG_DESCRICAO'
      'FPG_DESCRICAO_RESUMIDA=FPG_DESCRICAO_RESUMIDA'
      'FPG_NR_PARCELAS=FPG_NR_PARCELAS'
      'FPG_ACRES_DESC=FPG_ACRES_DESC'
      'FPG_VALOR_ACRES_DESC=FPG_VALOR_ACRES_DESC'
      'FPG_STATUS=FPG_STATUS'
      'FPG_ENTRADA=FPG_ENTRADA'
      'FPG_ESPECIE_MOEDA=FPG_ESPECIE_MOEDA'
      'FPG_TAXA_CARTAO=FPG_TAXA_CARTAO'
      'FPG_AJUSTAR=FPG_AJUSTAR'
      'FPG_APLICAR_ACRES_DESC=FPG_APLICAR_ACRES_DESC'
      'FPG_EXPORTAR=FPG_EXPORTAR'
      'FPG_VALOR_MINIMO=FPG_VALOR_MINIMO'
      'FPG_NOTA_FISCAL=FPG_NOTA_FISCAL'
      'FPG_AJUSTE=FPG_AJUSTE'
      'FPG_APLICAR_DESPESA=FPG_APLICAR_DESPESA'
      'FPG_VALOR_DESPESA=FPG_VALOR_DESPESA'
      'FPG_VALOR_PEDIDO_DESPESA=FPG_VALOR_PEDIDO_DESPESA'
      'FPG_FORMA_PAGTO_NFE=FPG_FORMA_PAGTO_NFE'
      'FPG_USAR_NFCE=FPG_USAR_NFCE'
      'FPG_USAR_NFE=FPG_USAR_NFE'
      'FPG_PERMITIR_TROCO=FPG_PERMITIR_TROCO'
      'FPG_ORDEM=FPG_ORDEM'
      'FPG_IMPRIME_NO_PEDIDO=FPG_IMPRIME_NO_PEDIDO'
      'FPG_PLANO_CONTAS=FPG_PLANO_CONTAS'
      'FPG_EMITIR_FINALIZAR=FPG_EMITIR_FINALIZAR'
      'FPG_BANCO=FPG_BANCO'
      'FPG_BANCO_AGENCIA=FPG_BANCO_AGENCIA'
      'FPG_NUMERO_CONTA=FPG_NUMERO_CONTA'
      'FPG_USAR_AUTO=FPG_USAR_AUTO'
      'USU_NOME=USU_NOME'
      'END_ID=END_ID'
      'END_EMPRESA=END_EMPRESA'
      'END_CNPJ=END_CNPJ'
      'END_ENDERECO=END_ENDERECO'
      'END_NUMERO=END_NUMERO'
      'END_COMPLEMENTO=END_COMPLEMENTO'
      'END_BAIRRO=END_BAIRRO'
      'END_CIDADE=END_CIDADE'
      'END_CEP=END_CEP'
      'END_NOME_CID_COBRANCA=END_NOME_CID_COBRANCA'
      'END_EST_SIGLA_COBRANCA=END_EST_SIGLA_COBRANCA'
      'END_ID_1=END_ID_1'
      'END_EMPRESA_1=END_EMPRESA_1'
      'END_CNPJ_1=END_CNPJ_1'
      'END_ENDERECO_1=END_ENDERECO_1'
      'END_NUMERO_1=END_NUMERO_1'
      'END_COMPLEMENTO_1=END_COMPLEMENTO_1'
      'END_BAIRRO_1=END_BAIRRO_1'
      'END_CIDADE_1=END_CIDADE_1'
      'END_CEP_1=END_CEP_1'
      'END_NOME_CID_ENTREGA=END_NOME_CID_ENTREGA'
      'END_EST_SIGLA_ENTREGA=END_EST_SIGLA_ENTREGA'
      'COL_APELIDO=COL_APELIDO'
      'PEV_VALOR_ABERTO=PEV_VALOR_ABERTO'
      'PEV_VALOR_CREDITO=PEV_VALOR_CREDITO'
      'TBP_DESCRICAO=TBP_DESCRICAO'
      'REP_EMPRESA=REP_EMPRESA'
      'REP_ID=REP_ID'
      'REP_TIPO_PESSOA=REP_TIPO_PESSOA'
      'REP_RSOCIAL_NOME=REP_RSOCIAL_NOME'
      'REP_FANTASIA_APELIDO=REP_FANTASIA_APELIDO'
      'REP_CNPJ_CPF=REP_CNPJ_CPF'
      'REP_IE_RG=REP_IE_RG'
      'REP_ENDERECO=REP_ENDERECO'
      'REP_COMPLEMENTO=REP_COMPLEMENTO'
      'REP_NUMERO=REP_NUMERO'
      'REP_BAIRRO=REP_BAIRRO'
      'REP_CIDADE=REP_CIDADE'
      'REP_CEP=REP_CEP'
      'REP_TELEFONE=REP_TELEFONE'
      'REP_FAX=REP_FAX'
      'REP_CELULAR=REP_CELULAR'
      'REP_EMAIL=REP_EMAIL'
      'REP_CONTATO=REP_CONTATO'
      'REP_OBSERVACAO=REP_OBSERVACAO'
      'REP_DT_CADASTRO=REP_DT_CADASTRO'
      'REP_DT_INSTITUICAO=REP_DT_INSTITUICAO'
      'REP_STATUS=REP_STATUS'
      'REP_COMISSAO_FATURAMENTO=REP_COMISSAO_FATURAMENTO'
      'REP_COMISSAO_RECEBIMENTO=REP_COMISSAO_RECEBIMENTO'
      'REP_COMISSAO_IPI=REP_COMISSAO_IPI'
      'REP_PRAZO_ENTREGA=REP_PRAZO_ENTREGA'
      'REP_BANCO=REP_BANCO'
      'REP_AGENCIA=REP_AGENCIA'
      'REP_NUMERO_CONTA=REP_NUMERO_CONTA'
      'REP_TITULAR_CONTA=REP_TITULAR_CONTA'
      'REP_INSC_MUNICIPAL=REP_INSC_MUNICIPAL'
      'REP_TELEFONE2=REP_TELEFONE2'
      'REP_COMERCIALIZACAO=REP_COMERCIALIZACAO'
      'REP_PLANO_CONTAS=REP_PLANO_CONTAS')
    DataSet = fdqryImprime_Pedido_Mestre
    BCDToCurrency = False
    DataSetOptions = []
    Left = 304
    Top = 50
  end
  object frxDBPedidoItensImp: TfrxDBDataset
    UserName = 'frxDBDatasetPedidoItensImp'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEVI_EMPRESA=PEVI_EMPRESA'
      'PEVI_PEDIDO_VENDA=PEVI_PEDIDO_VENDA'
      'PEVI_SEQUENCIA=PEVI_SEQUENCIA'
      'PEVI_PRODUTO=PEVI_PRODUTO'
      'PEVI_QUANTIDADE=PEVI_QUANTIDADE'
      'PEVI_UN_VENDA=PEVI_UN_VENDA'
      'PEVI_VALOR_UNITARIO=PEVI_VALOR_UNITARIO'
      'PEVI_VALOR_DESCONTO=PEVI_VALOR_DESCONTO'
      'PEVI_VALOR_TOTAL=PEVI_VALOR_TOTAL'
      'PEVI_VALOR_ACRESCIMO=PEVI_VALOR_ACRESCIMO'
      'PEVI_VALOR_FRETE=PEVI_VALOR_FRETE'
      'PEVI_QTDE_ESTOQUE=PEVI_QTDE_ESTOQUE'
      'PEVI_GRADE=PEVI_GRADE'
      'PEVI_SUB_TOTAL=PEVI_SUB_TOTAL'
      'PEVI_VALOR_COMISSAO=PEVI_VALOR_COMISSAO'
      'PEVI_DESCRICAO=PEVI_DESCRICAO'
      'PEVI_DESCONTO=PEVI_DESCONTO'
      'PEVI_ACRESCIMO=PEVI_ACRESCIMO'
      'PEVI_COMISSAO=PEVI_COMISSAO'
      'PEVI_FRETE=PEVI_FRETE'
      'PEVI_FATOR_CONVERSAO=PEVI_FATOR_CONVERSAO'
      'PEVI_QTDE_CONVERSAO=PEVI_QTDE_CONVERSAO'
      'PEVI_TIPO_PRODUTO=PEVI_TIPO_PRODUTO'
      'PEVI_VALOR_UNITARIO_NF=PEVI_VALOR_UNITARIO_NF'
      'PEVI_VALOR_TOTAL_NF=PEVI_VALOR_TOTAL_NF'
      'PEVI_SELECIONADO=PEVI_SELECIONADO'
      'PEVI_DESC_RATEADO=PEVI_DESC_RATEADO'
      'PEVI_ACRESC_RATEADO=PEVI_ACRESC_RATEADO'
      'PEVI_TIPO_DESCONTO=PEVI_TIPO_DESCONTO'
      'PEVI_TIPO_ACRESCIMO=PEVI_TIPO_ACRESCIMO'
      'PEVI_METRAGEM=PEVI_METRAGEM'
      'PEVI_PESO_BRUTO=PEVI_PESO_BRUTO'
      'PEVI_PESO_LIQUIDO=PEVI_PESO_LIQUIDO'
      'PEVI_TABELA_PRECO=PEVI_TABELA_PRECO'
      'PEVI_TIPO_TABELA_PRECO=PEVI_TIPO_TABELA_PRECO'
      'PEVI_TABELA_PRECO_DESC_ACRE=PEVI_TABELA_PRECO_DESC_ACRE'
      'PEVI_QUANTIDADE_ENTREGUE=PEVI_QUANTIDADE_ENTREGUE'
      'PEVI_APLICA_DESCONTO=PEVI_APLICA_DESCONTO'
      'PEVI_OBSERVACAO=PEVI_OBSERVACAO'
      'PEVI_DESP_ACESSORIA=PEVI_DESP_ACESSORIA'
      'PEVI_UNITARIO_FLEX=PEVI_UNITARIO_FLEX'
      'PEVI_TOTAL_FLEX=PEVI_TOTAL_FLEX'
      'PEVI_SALDO_FLEX=PEVI_SALDO_FLEX'
      'PEVI_VALOR_DOLLAR_UN=PEVI_VALOR_DOLLAR_UN'
      'PEVI_VALOR_DOLLAR=PEVI_VALOR_DOLLAR'
      'PEVI_DOLLAR_ATUAL=PEVI_DOLLAR_ATUAL'
      'PEVI_TX_IMP=PEVI_TX_IMP'
      'PEVI_QUANTIDADE_ETIQUETA=PEVI_QUANTIDADE_ETIQUETA'
      'PEVI_QUANTIDADE_ETIQUETA_CX=PEVI_QUANTIDADE_ETIQUETA_CX'
      'PEVI_FATOR_VOLUME=PEVI_FATOR_VOLUME'
      'PEVI_VOLUME=PEVI_VOLUME'
      'PEVI_VOLUME_ITEM=PEVI_VOLUME_ITEM'
      'PEVI_LIMITE_DESCONTO=PEVI_LIMITE_DESCONTO'
      'PEVI_COMISSAO_SUPERVISOR=PEVI_COMISSAO_SUPERVISOR'
      'PEVI_VALOR_COMISSAO_SUPERVISOR=PEVI_VALOR_COMISSAO_SUPERVISOR'
      'PEVI_STATUS=PEVI_STATUS'
      'PEVI_COD_DIGITADO=PEVI_COD_DIGITADO'
      'PEVI_CUSTO=PEVI_CUSTO'
      'PEVI_DESCONTO_FORMA_PAG=PEVI_DESCONTO_FORMA_PAG'
      'PEVI_ACRESCIMO_FORMA_PAG=PEVI_ACRESCIMO_FORMA_PAG'
      'PEVI_RECALCULAR_DESC=PEVI_RECALCULAR_DESC'
      'PEVI_RECALCULAR_ACRE=PEVI_RECALCULAR_ACRE'
      'PEVI_VALOR_DESCONTO_FORMA=PEVI_VALOR_DESCONTO_FORMA'
      'PEVI_VALOR_ACRESCIMO_FORMA=PEVI_VALOR_ACRESCIMO_FORMA'
      'PEVI_SETOR_MOV=PEVI_SETOR_MOV'
      'PEVI_REFERENCIA=PEVI_REFERENCIA'
      'PEVI_VALOR_FRETE_RAT=PEVI_VALOR_FRETE_RAT'
      'PEVI_CONSGNADO_DEVOL=PEVI_CONSGNADO_DEVOL'
      'PEVI_VALOR_IPI=PEVI_VALOR_IPI'
      'PEVI_PERC_IPI=PEVI_PERC_IPI'
      'PEVI_VALOR_ST=PEVI_VALOR_ST'
      'PEVI_PERC_ST=PEVI_PERC_ST'
      'PMAR_DESCRICAO=PMAR_DESCRICAO'
      'PGRU_DESCRICAO=PGRU_DESCRICAO'
      'UN_DESCRICAO=UN_DESCRICAO'
      'PRD_EMPRESA=PRD_EMPRESA'
      'PRD_ID=PRD_ID'
      'PRD_STATUS=PRD_STATUS'
      'PRD_COD_BARRAS=PRD_COD_BARRAS'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PRD_GRUPO=PRD_GRUPO'
      'PRD_SUBGRUPO=PRD_SUBGRUPO'
      'PRD_MARCA=PRD_MARCA'
      'PRD_UN_COMPRA=PRD_UN_COMPRA'
      'PRD_PRECO_CUSTO=PRD_PRECO_CUSTO'
      'PRD_UN_VENDA=PRD_UN_VENDA'
      'PRD_LUCRO=PRD_LUCRO'
      'PRD_PRECO_VENDA=PRD_PRECO_VENDA'
      'PRD_FOTO=PRD_FOTO'
      'PRD_NCM=PRD_NCM'
      'PRD_LIGACAO=PRD_LIGACAO'
      'PRD_PESO_LIQUIDO=PRD_PESO_LIQUIDO'
      'PRD_PESO_BRUTO=PRD_PESO_BRUTO'
      'PRD_CONTROLA_ESTOQUE=PRD_CONTROLA_ESTOQUE'
      'PRD_ESTOQUE_MINIMO=PRD_ESTOQUE_MINIMO'
      'PRD_TIPO_PRODUTO=PRD_TIPO_PRODUTO'
      'PRD_LOCAL=PRD_LOCAL'
      'PRD_COMISSAO_PERC=PRD_COMISSAO_PERC'
      'PRD_CALCULA_COMISSAO=PRD_CALCULA_COMISSAO'
      'PRD_EDITADO=PRD_EDITADO'
      'PRD_APLICA_DESCONTO=PRD_APLICA_DESCONTO'
      'PRD_COD_FILIAL=PRD_COD_FILIAL'
      'PRD_COD_BARRAS_CAIXA=PRD_COD_BARRAS_CAIXA'
      'PRD_COD_ATACADO=PRD_COD_ATACADO'
      'PRD_PRECO_CUSTO_ARMOL=PRD_PRECO_CUSTO_ARMOL'
      'PRD_CAIXA_MASTER=PRD_CAIXA_MASTER'
      'PRD_QTDE_CAIXA=PRD_QTDE_CAIXA'
      'PRD_EXPORTAR=PRD_EXPORTAR'
      'PRD_QTDE_ARMOL=PRD_QTDE_ARMOL'
      'PRD_ESTOQUE_MINIMO_NF=PRD_ESTOQUE_MINIMO_NF'
      'PRD_DT_CADASTRO=PRD_DT_CADASTRO'
      'PRD_REFERENCIA=PRD_REFERENCIA'
      'PRD_DT_ULTIMO_LANCAMENTO=PRD_DT_ULTIMO_LANCAMENTO'
      'PRD_OBSERVACAO=PRD_OBSERVACAO'
      'PRD_CATALOGO=PRD_CATALOGO'
      'PRD_METRAGEM_CUBICA=PRD_METRAGEM_CUBICA'
      'PRD_DT_INI_PROM=PRD_DT_INI_PROM'
      'PRD_DT_FIM_PROM=PRD_DT_FIM_PROM'
      'PRD_VALOR_PROM=PRD_VALOR_PROM'
      'PRD_BALANCA_TECLA=PRD_BALANCA_TECLA'
      'PRD_BALANCA_VALIDADE=PRD_BALANCA_VALIDADE'
      'PRD_BALANCA_TIPO=PRD_BALANCA_TIPO'
      'PRD_BALANCA_CODIGO=PRD_BALANCA_CODIGO'
      'PRD_PRECO_TABLET=PRD_PRECO_TABLET'
      'PRD_PRECO_CUSTO_LIQ=PRD_PRECO_CUSTO_LIQ'
      'PRD_SELECIONADO=PRD_SELECIONADO'
      'PRD_FRACIONADO=PRD_FRACIONADO'
      'PRD_SITE_DESCRICAO=PRD_SITE_DESCRICAO'
      'PRD_SITE_ALTURA=PRD_SITE_ALTURA'
      'PRD_SITE_LARGURA=PRD_SITE_LARGURA'
      'PRD_SITE_COMPRIMENTO=PRD_SITE_COMPRIMENTO'
      'PRD_SITE_IMAGEM1=PRD_SITE_IMAGEM1'
      'PRD_SITE_IMAGEM2=PRD_SITE_IMAGEM2'
      'PRD_SITE_IMAGEM3=PRD_SITE_IMAGEM3'
      'PRD_APLICA_DESCONTO_TABLET=PRD_APLICA_DESCONTO_TABLET'
      'PRD_LOCAL_PREPARO=PRD_LOCAL_PREPARO'
      'PRD_ESTOQUE=PRD_ESTOQUE'
      'PRD_ESTOQUE_NF=PRD_ESTOQUE_NF'
      'PRD_SITE_UN_VENDA=PRD_SITE_UN_VENDA'
      'PRD_SITE_QTDE_CAIXA=PRD_SITE_QTDE_CAIXA'
      'PRD_SITE_PRECO_VENDA=PRD_SITE_PRECO_VENDA'
      'PRD_FATOR_VOLUME=PRD_FATOR_VOLUME'
      'PRD_VOLUME=PRD_VOLUME'
      'PRD_UTILIZAR_GRADE=PRD_UTILIZAR_GRADE'
      'PRD_CODIGO_CARDAPIO=PRD_CODIGO_CARDAPIO'
      'PRD_LIMITE_DESCONTO=PRD_LIMITE_DESCONTO'
      'PRD_CUSTO_PRATELEIRA=PRD_CUSTO_PRATELEIRA'
      'PRD_CODIGO_ANP=PRD_CODIGO_ANP'
      'PRD_PERCENTUAL_GLP=PRD_PERCENTUAL_GLP'
      'PRD_PERCENTUAL_GAS_NACIONAL=PRD_PERCENTUAL_GAS_NACIONAL'
      'PRD_PERCENTUAL_GAS_IMPORTADO=PRD_PERCENTUAL_GAS_IMPORTADO'
      'PRD_PRECO_KG_ICMS=PRD_PRECO_KG_ICMS'
      'PRD_KG_UNID_GLP=PRD_KG_UNID_GLP'
      'PRD_DESC_PROD_ANP=PRD_DESC_PROD_ANP'
      'PRD_CONGELADOR=PRD_CONGELADOR'
      'PRD_GELADEIRA=PRD_GELADEIRA'
      'PRD_FORNECEDOR=PRD_FORNECEDOR'
      'PRD_CUSTO1=PRD_CUSTO1'
      'PRD_CUSTO2=PRD_CUSTO2'
      'PRD_CUSTO3=PRD_CUSTO3'
      'PRD_PERC1=PRD_PERC1'
      'PRD_PERC2=PRD_PERC2'
      'PRD_STATUS_CIRCULACAO=PRD_STATUS_CIRCULACAO'
      'PRD_ESPECIAL=PRD_ESPECIAL'
      'PRD_PRECO_VENDA_ATACADO=PRD_PRECO_VENDA_ATACADO'
      'PRD_PRECO_VENDA_VAREJO=PRD_PRECO_VENDA_VAREJO'
      'PRD_PRECO_VENDA_SHOPPING=PRD_PRECO_VENDA_SHOPPING'
      'PRD_MEDICAMENTO=PRD_MEDICAMENTO'
      'PRD_PRECO_MAX_CONSUMIDOR=PRD_PRECO_MAX_CONSUMIDOR'
      'PRD_CODIGO_ANVISA=PRD_CODIGO_ANVISA'
      'PRD_RET=PRD_RET'
      'PRD_RET_BASE_CFINAL_FORA=PRD_RET_BASE_CFINAL_FORA'
      'PRD_RET_BASE_REVENDA_FORA=PRD_RET_BASE_REVENDA_FORA'
      'PRD_RET_BASE_CFINAL_DENTRO=PRD_RET_BASE_CFINAL_DENTRO'
      'PRD_RET_BASE_REVENDA_DENTRO=PRD_RET_BASE_REVENDA_DENTRO'
      'PRD_REPRESENTADA=PRD_REPRESENTADA'
      'PRD_DADOS_TECNICOS=PRD_DADOS_TECNICOS'
      'PRD_COMISSAO_FATURAMENTO=PRD_COMISSAO_FATURAMENTO'
      'PRD_COMISSAO_RECBTO=PRD_COMISSAO_RECBTO'
      'PRD_CODIGO=PRD_CODIGO'
      'PRD_PRODUTO_REPRESENTADA=PRD_PRODUTO_REPRESENTADA'
      'PRD_COD_BARRAS_1=PRD_COD_BARRAS_1')
    DataSet = fdqryImprime_Pedido_Detalhe
    BCDToCurrency = False
    DataSetOptions = []
    Left = 304
    Top = 102
  end
  object frxDBPedidoFinanceiroImp: TfrxDBDataset
    UserName = 'frxDBDatasetPedidoFinanceiroImp'
    CloseDataSource = False
    FieldAliases.Strings = (
      'REC_ID=REC_ID'
      'REC_EMPRESA=REC_EMPRESA'
      'REC_STATUS=REC_STATUS'
      'REC_CLIENTE=REC_CLIENTE'
      'REC_DT_EMISSAO=REC_DT_EMISSAO'
      'REC_DT_VENCIMENTO=REC_DT_VENCIMENTO'
      'REC_DOCUMENTO=REC_DOCUMENTO'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'VALOR_ABERTO=VALOR_ABERTO'
      'REC_VALOR=REC_VALOR'
      'REC_ORIGEM=REC_ORIGEM'
      'REC_VALOR_DESCONTO=REC_VALOR_DESCONTO'
      'REC_ID_ORIGEM=REC_ID_ORIGEM')
    DataSet = fdqryImprime_Pedido_Financeiro
    BCDToCurrency = False
    DataSetOptions = []
    Left = 304
    Top = 156
  end
end
