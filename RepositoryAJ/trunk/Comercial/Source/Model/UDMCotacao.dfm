object DMCotacao: TDMCotacao
  OldCreateOrder = False
  Height = 504
  Width = 1098
  object fdtrnsCotacao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 24
  end
  object fdqryLISTA_COTACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select '
      '    tb_cotacao.cot_empresa,'
      '    tb_cotacao.cot_id,'
      '    tb_cotacao.cot_status,'
      '    tb_cotacao.cot_dt_abertura,'
      '    tb_cotacao.cot_hora_abertura,'
      '    tb_cotacao.cot_dt_fechamento,'
      '    tb_cotacao.cot_hora_fechamento,'
      '    tb_cotacao.cot_dt_lancamento,'
      '    tb_cotacao.cot_dt_encerramento,'
      '    tb_cotacao.cot_hora_encerramento,'
      '    tb_cotacao.cot_usuario,'
      '    tb_cotacao.cot_dt_cancelamento,'
      '    tb_cotacao.cot_hora_cancelamento'
      'from tb_cotacao'
      'where '
      '   ('
      '      (tb_cotacao.cot_empresa = :cot_empresa)'
      '   )'
      'order by tb_cotacao.cot_id desc')
    Left = 88
    Top = 88
    ParamData = <
      item
        Name = 'COT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_COTACAOCOT_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'COT_EMPRESA'
      Origin = 'COT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COTACAOCOT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COT_ID'
      Origin = 'COT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COTACAOCOT_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'COT_STATUS'
      Origin = 'COT_STATUS'
      Size = 1
    end
    object fdqryLISTA_COTACAOCOT_DT_ABERTURA: TDateField
      DisplayLabel = 'Data de Abertura'
      FieldName = 'COT_DT_ABERTURA'
      Origin = 'COT_DT_ABERTURA'
    end
    object fdqryLISTA_COTACAOCOT_HORA_ABERTURA: TTimeField
      DisplayLabel = 'Hora de Abertura'
      FieldName = 'COT_HORA_ABERTURA'
      Origin = 'COT_HORA_ABERTURA'
    end
    object fdqryLISTA_COTACAOCOT_DT_FECHAMENTO: TDateField
      DisplayLabel = 'Data de Fechamento'
      FieldName = 'COT_DT_FECHAMENTO'
      Origin = 'COT_DT_FECHAMENTO'
    end
    object fdqryLISTA_COTACAOCOT_HORA_FECHAMENTO: TTimeField
      DisplayLabel = 'Hora de Fechamento'
      FieldName = 'COT_HORA_FECHAMENTO'
      Origin = 'COT_HORA_FECHAMENTO'
    end
    object fdqryLISTA_COTACAOCOT_DT_LANCAMENTO: TDateField
      DisplayLabel = 'Data de Lan'#231'amento'
      FieldName = 'COT_DT_LANCAMENTO'
      Origin = 'COT_DT_LANCAMENTO'
    end
    object fdqryLISTA_COTACAOCOT_DT_ENCERRAMENTO: TDateField
      DisplayLabel = 'Data de Encerramento'
      FieldName = 'COT_DT_ENCERRAMENTO'
      Origin = 'COT_DT_ENCERRAMENTO'
    end
    object fdqryLISTA_COTACAOCOT_HORA_ENCERRAMENTO: TTimeField
      DisplayLabel = 'Hora de Encerramento'
      FieldName = 'COT_HORA_ENCERRAMENTO'
      Origin = 'COT_HORA_ENCERRAMENTO'
    end
    object fdqryLISTA_COTACAOCOT_USUARIO: TIntegerField
      DisplayLabel = 'C'#243'd. Usu'#225'rio'
      FieldName = 'COT_USUARIO'
      Origin = 'COT_USUARIO'
    end
    object fdqryLISTA_COTACAOCOT_DT_CANCELAMENTO: TDateField
      DisplayLabel = 'Data de Cancelamento'
      FieldName = 'COT_DT_CANCELAMENTO'
      Origin = 'COT_DT_CANCELAMENTO'
    end
    object fdqryLISTA_COTACAOCOT_HORA_CANCELAMENTO: TTimeField
      DisplayLabel = 'Hora de Cancelamento'
      FieldName = 'COT_HORA_CANCELAMENTO'
      Origin = 'COT_HORA_CANCELAMENTO'
    end
  end
  object dsLISTA_COTACAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_COTACAO
    Left = 88
    Top = 137
  end
  object fdqryTB_COTACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select '
      '    tb_cotacao.cot_empresa,'
      '    tb_cotacao.cot_id,'
      '    tb_cotacao.cot_status,'
      '    tb_cotacao.cot_dt_abertura,'
      '    tb_cotacao.cot_hora_abertura,'
      '    tb_cotacao.cot_dt_fechamento,'
      '    tb_cotacao.cot_hora_fechamento,'
      '    tb_cotacao.cot_dt_lancamento,'
      '    tb_cotacao.cot_dt_encerramento,'
      '    tb_cotacao.cot_hora_encerramento,'
      '    tb_cotacao.cot_usuario,'
      '    tb_cotacao.cot_dt_cancelamento,'
      '    tb_cotacao.cot_hora_cancelamento'
      'from tb_cotacao'
      'where '
      '   ('
      '      (tb_cotacao.cot_empresa = :cot_empresa)'
      '   and '
      '      (tb_cotacao.cot_id = :cot_id)'
      '   )')
    Left = 243
    Top = 88
    ParamData = <
      item
        Name = 'COT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COT_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_COTACAOCOT_EMPRESA: TIntegerField
      FieldName = 'COT_EMPRESA'
      Origin = 'COT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COTACAOCOT_ID: TIntegerField
      FieldName = 'COT_ID'
      Origin = 'COT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COTACAOCOT_STATUS: TStringField
      FieldName = 'COT_STATUS'
      Origin = 'COT_STATUS'
      Size = 1
    end
    object fdqryTB_COTACAOCOT_DT_ABERTURA: TDateField
      FieldName = 'COT_DT_ABERTURA'
      Origin = 'COT_DT_ABERTURA'
    end
    object fdqryTB_COTACAOCOT_HORA_ABERTURA: TTimeField
      FieldName = 'COT_HORA_ABERTURA'
      Origin = 'COT_HORA_ABERTURA'
    end
    object fdqryTB_COTACAOCOT_DT_FECHAMENTO: TDateField
      FieldName = 'COT_DT_FECHAMENTO'
      Origin = 'COT_DT_FECHAMENTO'
    end
    object fdqryTB_COTACAOCOT_HORA_FECHAMENTO: TTimeField
      FieldName = 'COT_HORA_FECHAMENTO'
      Origin = 'COT_HORA_FECHAMENTO'
    end
    object fdqryTB_COTACAOCOT_DT_LANCAMENTO: TDateField
      FieldName = 'COT_DT_LANCAMENTO'
      Origin = 'COT_DT_LANCAMENTO'
    end
    object fdqryTB_COTACAOCOT_DT_ENCERRAMENTO: TDateField
      FieldName = 'COT_DT_ENCERRAMENTO'
      Origin = 'COT_DT_ENCERRAMENTO'
    end
    object fdqryTB_COTACAOCOT_HORA_ENCERRAMENTO: TTimeField
      FieldName = 'COT_HORA_ENCERRAMENTO'
      Origin = 'COT_HORA_ENCERRAMENTO'
    end
    object fdqryTB_COTACAOCOT_USUARIO: TIntegerField
      FieldName = 'COT_USUARIO'
      Origin = 'COT_USUARIO'
    end
    object fdqryTB_COTACAOCOT_DT_CANCELAMENTO: TDateField
      FieldName = 'COT_DT_CANCELAMENTO'
      Origin = 'COT_DT_CANCELAMENTO'
    end
    object fdqryTB_COTACAOCOT_HORA_CANCELAMENTO: TTimeField
      FieldName = 'COT_HORA_CANCELAMENTO'
      Origin = 'COT_HORA_CANCELAMENTO'
    end
  end
  object dsTB_COTACAO: TDataSource
    DataSet = fdqryTB_COTACAO
    Left = 243
    Top = 137
  end
  object fdqryLISTA_COTACAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select '
      '    tb_cotacao_item.coti_empresa,'
      '    tb_cotacao_item.coti_cotacao,'
      '    tb_cotacao_item.coti_sequencia,'
      '    tb_cotacao_item.coti_produto,'
      '    tb_cotacao_item.coti_produto_descricao,'
      '    tb_cotacao_item.coti_unidade_compra,'
      '    tb_cotacao_item.coti_quantidade,'
      '    tb_cotacao_item.coti_status,'
      '    tb_produto.prd_descricao'
      'from tb_cotacao_item'
      
        '   left outer join tb_produto on (tb_cotacao_item.coti_empresa =' +
        ' tb_produto.prd_empresa) and (tb_cotacao_item.coti_produto = tb_' +
        'produto.prd_id)'
      'where '
      '   ('
      '      (tb_cotacao_item.coti_empresa = :coti_empresa)'
      '   and '
      '      (tb_cotacao_item.coti_cotacao = :coti_cotacao)'
      '   )'
      'order by tb_cotacao_item.coti_sequencia desc')
    Left = 88
    Top = 184
    ParamData = <
      item
        Name = 'COTI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COTI_COTACAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_COTACAO_ITEMCOTI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'COTI_EMPRESA'
      Origin = 'COTI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_COTACAO: TIntegerField
      DisplayLabel = 'C'#243'd. Cota'#231#227'o'
      FieldName = 'COTI_COTACAO'
      Origin = 'COTI_COTACAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequencial'
      FieldName = 'COTI_SEQUENCIA'
      Origin = 'COTI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_PRODUTO_DESCRICAO: TStringField
      FieldName = 'COTI_PRODUTO_DESCRICAO'
      Origin = 'COTI_PRODUTO_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_COTACAO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'COTI_PRODUTO'
      Origin = 'COTI_PRODUTO'
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_UNIDADE_COMPRA: TStringField
      DisplayLabel = 'Un. Compra'
      FieldName = 'COTI_UNIDADE_COMPRA'
      Origin = 'COTI_UNIDADE_COMPRA'
      Size = 3
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_QUANTIDADE: TIntegerField
      DisplayLabel = 'Quantidade'
      FieldName = 'COTI_QUANTIDADE'
      Origin = 'COTI_QUANTIDADE'
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'COTI_STATUS'
      Origin = 'COTI_STATUS'
      Size = 1
    end
  end
  object dsLISTA_COTACAO_ITEM: TDataSource
    DataSet = fdqryLISTA_COTACAO_ITEM
    Left = 88
    Top = 232
  end
  object fdqryTB_COTACAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select '
      '    tb_cotacao_item.coti_empresa,'
      '    tb_cotacao_item.coti_cotacao,'
      '    tb_cotacao_item.coti_sequencia,'
      '    tb_cotacao_item.coti_produto,'
      '    tb_cotacao_item.coti_produto_descricao,'
      '    tb_cotacao_item.coti_unidade_compra,'
      '    tb_cotacao_item.coti_quantidade,'
      '    tb_cotacao_item.coti_status,'
      '    tb_produto.prd_descricao'
      'from tb_cotacao_item'
      
        '   left outer join tb_produto on (tb_cotacao_item.coti_empresa =' +
        ' tb_produto.prd_empresa) and (tb_cotacao_item.coti_produto = tb_' +
        'produto.prd_id)'
      'where '
      '   ('
      '      (tb_cotacao_item.coti_empresa = :coti_empresa)'
      '   and '
      '      (tb_cotacao_item.coti_cotacao = :coti_cotacao)'
      '   and '
      '      (tb_cotacao_item.coti_sequencia = :coti_sequencia)'
      '   )')
    Left = 243
    Top = 184
    ParamData = <
      item
        Name = 'COTI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COTI_COTACAO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'COTI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_COTACAO_ITEMCOTI_EMPRESA: TIntegerField
      FieldName = 'COTI_EMPRESA'
      Origin = 'COTI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COTACAO_ITEMCOTI_COTACAO: TIntegerField
      FieldName = 'COTI_COTACAO'
      Origin = 'COTI_COTACAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COTACAO_ITEMCOTI_SEQUENCIA: TIntegerField
      FieldName = 'COTI_SEQUENCIA'
      Origin = 'COTI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COTACAO_ITEMCOTI_PRODUTO: TIntegerField
      FieldName = 'COTI_PRODUTO'
      Origin = 'COTI_PRODUTO'
    end
    object fdqryTB_COTACAO_ITEMCOTI_PRODUTO_DESCRICAO: TStringField
      FieldName = 'COTI_PRODUTO_DESCRICAO'
      Origin = 'COTI_PRODUTO_DESCRICAO'
      Size = 100
    end
    object fdqryTB_COTACAO_ITEMCOTI_UNIDADE_COMPRA: TStringField
      FieldName = 'COTI_UNIDADE_COMPRA'
      Origin = 'COTI_UNIDADE_COMPRA'
      Size = 3
    end
    object fdqryTB_COTACAO_ITEMCOTI_QUANTIDADE: TIntegerField
      FieldName = 'COTI_QUANTIDADE'
      Origin = 'COTI_QUANTIDADE'
    end
    object fdqryTB_COTACAO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryTB_COTACAO_ITEMCOTI_STATUS: TStringField
      FieldName = 'COTI_STATUS'
      Origin = 'COTI_STATUS'
      Size = 1
    end
  end
  object dsTB_COTACAO_ITEM: TDataSource
    DataSet = fdqryTB_COTACAO_ITEM
    Left = 243
    Top = 232
  end
  object fdqryPESQUISA_COTACAO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_dt_emissao,'
      
        '   (tb_pedido_venda.pev_cliente || '#39' - '#39' || tb_cliente.cli_rsoci' +
        'al_nome) as pev_cliente,'
      '    tb_pedido_venda.pev_valor_total,'
      '    case tb_pedido_venda.pev_status when '#39'A'#39' then '#39'ABERTO'#39
      '                                    when '#39'F'#39' then '#39'FATURADO'#39
      '    end as pev_status,  '
      
        '    (tb_cidade.cid_nome || '#39' - '#39' || tb_estado.est_sigla) as pev_' +
        'Cidade,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_pedido_venda.pev_volume         '
      'from tb_pedido_venda'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)'
      'where'
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_status <> '#39'C'#39')'
      '   )'
      'order by tb_pedido_venda.pev_id desc')
    Left = 394
    Top = 88
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_COTACAOPEV_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status Pedido'
      DisplayWidth = 13
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryPESQUISA_COTACAOPEV_ID: TIntegerField
      DisplayLabel = 'C'#243'd. Pedido'
      DisplayWidth = 12
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_COTACAOPEV_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      DisplayWidth = 12
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryPESQUISA_COTACAOPEV_CLIENTE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cliente'
      DisplayWidth = 72
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 114
    end
    object fdqryPESQUISA_COTACAOPEV_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Pedido'
      DisplayWidth = 15
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_COTACAOPEV_CIDADE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      DisplayWidth = 35
      FieldName = 'PEV_CIDADE'
      Origin = 'PEV_CIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 85
    end
    object fdqryPESQUISA_COTACAOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      DisplayWidth = 25
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_COTACAOPEV_VOLUME: TIntegerField
      DisplayLabel = 'Volume(s)'
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
    end
  end
  object dsPESQUISA_COTACAO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_COTACAO
    Left = 394
    Top = 137
  end
  object fdqryCOTACAO_FECHAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '    tb_cotacao_lancamento.cotl_empresa,'
      '    tb_cotacao_lancamento.cotl_id,'
      '    tb_cotacao_lancamento.cotl_cotacao,'
      '    tb_cotacao_lancamento.cotl_fornecedor,'
      '    tb_cotacao_lancamento.cotl_produto,'
      '    tb_cotacao_lancamento.cotl_produto_descricao,'
      '    tb_cotacao_lancamento.cotl_produto_unidade,'
      '    tb_cotacao_lancamento.cotl_preco_digitado,'
      '    tb_cotacao_lancamento.cotl_item_vencedor,'
      '    tb_cotacao_lancamento.cotl_posicao,'
      '    tb_cotacao_lancamento.cotl_quantidade,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_cotacao_lancamento'
      
        '   left outer join tb_cotacao on (tb_cotacao_lancamento.cotl_emp' +
        'resa = tb_cotacao.cot_empresa) and (tb_cotacao_lancamento.cotl_c' +
        'otacao = tb_cotacao.cot_id)'
      
        '   left outer join tb_fornecedor on (tb_cotacao_lancamento.cotl_' +
        'empresa = tb_fornecedor.for_empresa) and (tb_cotacao_lancamento.' +
        'cotl_fornecedor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_cotacao_lancamento.cotl_empresa = :cotl_empresa)'
      '   and '
      '      (tb_cotacao_lancamento.cotl_cotacao = :cotl_cotacao)'
      '   )'
      'order by tb_fornecedor.for_rsocial_nome,'
      '         tb_cotacao_lancamento.cotl_produto_descricao,'
      '         tb_cotacao_lancamento.cotl_preco_digitado')
    Left = 571
    Top = 88
    ParamData = <
      item
        Name = 'COTL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'COTL_COTACAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryCOTACAO_FECHAMENTOCOTL_EMPRESA: TIntegerField
      FieldName = 'COTL_EMPRESA'
      Origin = 'COTL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryCOTACAO_FECHAMENTOCOTL_ID: TIntegerField
      FieldName = 'COTL_ID'
      Origin = 'COTL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryCOTACAO_FECHAMENTOCOTL_COTACAO: TIntegerField
      FieldName = 'COTL_COTACAO'
      Origin = 'COTL_COTACAO'
      Required = True
    end
    object fdqryCOTACAO_FECHAMENTOCOTL_FORNECEDOR: TIntegerField
      FieldName = 'COTL_FORNECEDOR'
      Origin = 'COTL_FORNECEDOR'
      Required = True
    end
    object fdqryCOTACAO_FECHAMENTOCOTL_PRODUTO: TIntegerField
      FieldName = 'COTL_PRODUTO'
      Origin = 'COTL_PRODUTO'
      Required = True
    end
    object fdqryCOTACAO_FECHAMENTOCOTL_PRODUTO_DESCRICAO: TStringField
      FieldName = 'COTL_PRODUTO_DESCRICAO'
      Origin = 'COTL_PRODUTO_DESCRICAO'
      Size = 100
    end
    object fdqryCOTACAO_FECHAMENTOCOTL_PRODUTO_UNIDADE: TStringField
      FieldName = 'COTL_PRODUTO_UNIDADE'
      Origin = 'COTL_PRODUTO_UNIDADE'
      Size = 3
    end
    object fdqryCOTACAO_FECHAMENTOCOTL_PRECO_DIGITADO: TBCDField
      FieldName = 'COTL_PRECO_DIGITADO'
      Origin = 'COTL_PRECO_DIGITADO'
      Precision = 18
    end
    object fdqryCOTACAO_FECHAMENTOCOTL_ITEM_VENCEDOR: TStringField
      FieldName = 'COTL_ITEM_VENCEDOR'
      Origin = 'COTL_ITEM_VENCEDOR'
      Size = 1
    end
    object fdqryCOTACAO_FECHAMENTOCOTL_POSICAO: TIntegerField
      FieldName = 'COTL_POSICAO'
      Origin = 'COTL_POSICAO'
    end
    object fdqryCOTACAO_FECHAMENTOCOTL_QUANTIDADE: TIntegerField
      FieldName = 'COTL_QUANTIDADE'
      Origin = 'COTL_QUANTIDADE'
    end
    object fdqryCOTACAO_FECHAMENTOFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryCOTACAO_FORNECEDOR: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_cotacao_lancamento.cotl_fornecedor,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_cotacao_lancamento'
      
        '   left outer join tb_fornecedor on (tb_cotacao_lancamento.cotl_' +
        'empresa = tb_fornecedor.for_empresa) and (tb_cotacao_lancamento.' +
        'cotl_fornecedor = tb_fornecedor.for_id)'
      'where'
      '   ('
      '      (tb_cotacao_lancamento.cotl_empresa = :cotl_empresa)'
      '   and '
      '      (tb_cotacao_lancamento.cotl_cotacao = :cotl_cotacao)'
      '   )'
      'group by tb_cotacao_lancamento.cotl_fornecedor,'
      '         tb_fornecedor.for_rsocial_nome'
      ''
      'order by tb_fornecedor.for_rsocial_nome')
    Left = 571
    Top = 137
    ParamData = <
      item
        Name = 'COTL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'COTL_COTACAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryCOTACAO_FORNECEDORCOTL_FORNECEDOR: TIntegerField
      FieldName = 'COTL_FORNECEDOR'
      Origin = 'COTL_FORNECEDOR'
      Required = True
    end
    object fdqryCOTACAO_FORNECEDORFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryCOTACAO_ITENS: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '    tb_cotacao_lancamento.cotl_produto,'
      '    tb_cotacao_lancamento.cotl_produto_descricao,'
      '    tb_cotacao_lancamento.cotl_produto_unidade,'
      '    tb_cotacao_lancamento.cotl_quantidade'
      'from tb_cotacao_lancamento'
      'where'
      '   ('
      '      (tb_cotacao_lancamento.cotl_empresa = :cotl_empresa)'
      '   and '
      '      (tb_cotacao_lancamento.cotl_cotacao = :cotl_cotacao)'
      '   )'
      ''
      'group by tb_cotacao_lancamento.cotl_produto,'
      '         tb_cotacao_lancamento.cotl_produto_descricao,'
      '         tb_cotacao_lancamento.cotl_produto_unidade,'
      '         tb_cotacao_lancamento.cotl_quantidade'
      ''
      'order by tb_cotacao_lancamento.cotl_produto_descricao')
    Left = 571
    Top = 184
    ParamData = <
      item
        Name = 'COTL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'COTL_COTACAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryCOTACAO_ITENSCOTL_PRODUTO: TIntegerField
      FieldName = 'COTL_PRODUTO'
      Origin = 'COTL_PRODUTO'
      Required = True
    end
    object fdqryCOTACAO_ITENSCOTL_PRODUTO_DESCRICAO: TStringField
      FieldName = 'COTL_PRODUTO_DESCRICAO'
      Origin = 'COTL_PRODUTO_DESCRICAO'
      Size = 100
    end
    object fdqryCOTACAO_ITENSCOTL_PRODUTO_UNIDADE: TStringField
      FieldName = 'COTL_PRODUTO_UNIDADE'
      Origin = 'COTL_PRODUTO_UNIDADE'
      Size = 3
    end
    object fdqryCOTACAO_ITENSCOTL_QUANTIDADE: TIntegerField
      FieldName = 'COTL_QUANTIDADE'
      Origin = 'COTL_QUANTIDADE'
    end
  end
  object fdqryREL_GANHADORES: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '    tb_cotacao_lancamento.cotl_empresa,'
      '    tb_cotacao_lancamento.cotl_id,'
      '    tb_cotacao_lancamento.cotl_cotacao,'
      '    tb_cotacao_lancamento.cotl_fornecedor,'
      '    tb_cotacao_lancamento.cotl_produto,'
      '    tb_cotacao_lancamento.cotl_produto_descricao,'
      '    tb_cotacao_lancamento.cotl_produto_unidade,'
      '    tb_cotacao_lancamento.cotl_preco_digitado,'
      '    tb_cotacao_lancamento.cotl_item_vencedor,'
      '    tb_cotacao_lancamento.cotl_posicao,'
      '    tb_cotacao_lancamento.cotl_quantidade,'
      '    tb_fornecedor.for_rsocial_nome'
      'from tb_cotacao_lancamento'
      
        '   left outer join tb_cotacao on (tb_cotacao_lancamento.cotl_emp' +
        'resa = tb_cotacao.cot_empresa) and (tb_cotacao_lancamento.cotl_c' +
        'otacao = tb_cotacao.cot_id)'
      
        '   left outer join tb_fornecedor on (tb_cotacao_lancamento.cotl_' +
        'empresa = tb_fornecedor.for_empresa) and (tb_cotacao_lancamento.' +
        'cotl_fornecedor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_cotacao_lancamento.cotl_empresa = :cotl_empresa)'
      '   and '
      '      (tb_cotacao_lancamento.cotl_cotacao = :cotl_cotacao)'
      '   and '
      '      (tb_cotacao_lancamento.cotl_fornecedor = :cotl_fornecedor)'
      '   and '
      '      (tb_cotacao_lancamento.cotl_posicao = '#39'1'#39')'
      '   )'
      'order by tb_cotacao_lancamento.cotl_produto_descricao'
      '         ')
    Left = 731
    Top = 88
    ParamData = <
      item
        Name = 'COTL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'COTL_COTACAO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'COTL_FORNECEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqry2: TIntegerField
      FieldName = 'COTL_EMPRESA'
      Origin = 'COTL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry3: TIntegerField
      FieldName = 'COTL_ID'
      Origin = 'COTL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry4: TIntegerField
      FieldName = 'COTL_COTACAO'
      Origin = 'COTL_COTACAO'
      Required = True
    end
    object fdqry5: TIntegerField
      FieldName = 'COTL_FORNECEDOR'
      Origin = 'COTL_FORNECEDOR'
      Required = True
    end
    object fdqry6: TIntegerField
      FieldName = 'COTL_PRODUTO'
      Origin = 'COTL_PRODUTO'
      Required = True
    end
    object fdqry7: TStringField
      FieldName = 'COTL_PRODUTO_DESCRICAO'
      Origin = 'COTL_PRODUTO_DESCRICAO'
      Size = 100
    end
    object fdqry8: TStringField
      FieldName = 'COTL_PRODUTO_UNIDADE'
      Origin = 'COTL_PRODUTO_UNIDADE'
      Size = 3
    end
    object fdqry9: TBCDField
      FieldName = 'COTL_PRECO_DIGITADO'
      Origin = 'COTL_PRECO_DIGITADO'
      Precision = 18
    end
    object fdqryREL_GANHADORES0: TStringField
      FieldName = 'COTL_ITEM_VENCEDOR'
      Origin = 'COTL_ITEM_VENCEDOR'
      Size = 1
    end
    object fdqryREL_GANHADORES1: TIntegerField
      FieldName = 'COTL_POSICAO'
      Origin = 'COTL_POSICAO'
    end
    object fdqryREL_GANHADORES2: TIntegerField
      FieldName = 'COTL_QUANTIDADE'
      Origin = 'COTL_QUANTIDADE'
    end
    object fdqryREL_GANHADORES3: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object frxdbdtstREL_GANHADORES: TfrxDBDataset
    UserName = 'frxDBDatasetREL_GANHADORES'
    CloseDataSource = False
    FieldAliases.Strings = (
      'COTL_EMPRESA=COTL_EMPRESA'
      'COTL_ID=COTL_ID'
      'COTL_COTACAO=COTL_COTACAO'
      'COTL_FORNECEDOR=COTL_FORNECEDOR'
      'COTL_PRODUTO=COTL_PRODUTO'
      'COTL_PRODUTO_DESCRICAO=COTL_PRODUTO_DESCRICAO'
      'COTL_PRODUTO_UNIDADE=COTL_PRODUTO_UNIDADE'
      'COTL_PRECO_DIGITADO=COTL_PRECO_DIGITADO'
      'COTL_ITEM_VENCEDOR=COTL_ITEM_VENCEDOR'
      'COTL_POSICAO=COTL_POSICAO'
      'COTL_QUANTIDADE=COTL_QUANTIDADE'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME')
    DataSet = fdqryREL_GANHADORES
    BCDToCurrency = False
    Left = 731
    Top = 137
  end
  object frxREL_GANHADORES: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43032.425588171300000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmLinha.Color := $00EBEBEB'
      '  else'
      '   mmLinha.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 728
    Top = 184
    Datasets = <
      item
        DataSet = frxdbdtstREL_GANHADORES
        DataSetName = 'frxDBDatasetREL_GANHADORES'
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
        Name = 'vDescFiltros'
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
    object RelCotacaoGanhadores: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 1.000000000000000000
      RightMargin = 1.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 89.267780000000000000
        Top = 18.897650000000000000
        Width = 786.142240000000000000
        object Memo14: TfrxMemoView
          Align = baBottom
          Top = 70.370130000000000000
          Width = 786.142240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Align = baBottom
          Top = 72.259905984252010000
          Width = 56.692913390000000000
          Height = 17.007874015748000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '  C'#243'digo')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Align = baBottom
          Left = 59.149535510000000000
          Top = 72.259905980000000000
          Width = 466.771651100000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o Produto')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 1.000000000000000000
          Top = 1.000000000000000000
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Relat'#243'rio Cota'#231#227'o Ganhadores')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          Left = 1.000000000000000000
          Top = 29.126005000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 384.512060000000000000
          Top = 1.338590000000000000
          Width = 400.630180000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Align = baBottom
          Left = 528.000000000000000000
          Top = 72.259905980000000000
          Width = 34.015770000000010000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Unid.')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Align = baBottom
          Left = 563.764240870000000000
          Top = 72.259905980000000000
          Width = 71.811070000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 1.000000000000000000
          Top = 50.102350000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            
              'Empresa: [ <frxDBDatasetREL_GANHADORES."COTL_FORNECEDOR">] - [<f' +
              'rxDBDatasetREL_GANHADORES."FOR_RSOCIAL_NOME">]')
          ParentFont = False
          WordWrap = False
        end
        object Memo3: TfrxMemoView
          Align = baBottom
          Left = 638.000000000000000000
          Top = 72.259905980000000000
          Width = 71.811070000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Unit'#225'rio')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Align = baBottom
          Left = 712.000000000000000000
          Top = 72.259905980000000000
          Width = 71.811070000000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Item')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Align = baWidth
          Left = 783.811070000000000000
          Top = 55.102350000000000000
          Width = 2.331170000000043000
          Height = 18.897650000000000000
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897637795275590000
        Top = 170.078850000000000000
        Width = 786.142240000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_GANHADORES
        DataSetName = 'frxDBDatasetREL_GANHADORES'
        RowCount = 0
        object mmLinha: TfrxMemoView
          Align = baClient
          Width = 786.142240000000000000
          Height = 18.897637795275590000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
        end
        object frxdbdtstRel_CatalogoPRD_COD_ATACADO: TfrxMemoView
          Left = 2.000000000000000000
          Top = 1.000000000000000000
          Width = 56.692950000000010000
          Height = 17.007874015748030000
          DataField = 'COTL_PRODUTO'
          DataSet = frxdbdtstREL_GANHADORES
          DataSetName = 'frxDBDatasetREL_GANHADORES'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_GANHADORES."COTL_PRODUTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPRD_DESCRICAO: TfrxMemoView
          Left = 61.149535510000000000
          Top = 1.000000000000000000
          Width = 466.905541100000000000
          Height = 17.007874015748030000
          DataField = 'COTL_PRODUTO_DESCRICAO'
          DataSet = frxdbdtstREL_GANHADORES
          DataSetName = 'frxDBDatasetREL_GANHADORES'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_GANHADORES."COTL_PRODUTO_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 528.000000000000000000
          Top = 1.000000000000000000
          Width = 34.015770000000010000
          Height = 17.007874015748030000
          DataField = 'COTL_PRODUTO_UNIDADE'
          DataSet = frxdbdtstREL_GANHADORES
          DataSetName = 'frxDBDatasetREL_GANHADORES'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_GANHADORES."COTL_PRODUTO_UNIDADE"]')
          ParentFont = False
          WordWrap = False
        end
        object frxDBDatasetREL_GANHADORESCOTL_QUANTIDADE: TfrxMemoView
          Left = 563.764240870000000000
          Top = 1.000000000000000000
          Width = 71.811070000000000000
          Height = 17.007874015748030000
          DataField = 'COTL_QUANTIDADE'
          DataSet = frxdbdtstREL_GANHADORES
          DataSetName = 'frxDBDatasetREL_GANHADORES'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_GANHADORES."COTL_QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
        end
        object frxDBDatasetREL_GANHADORESCOTL_PRECO_DIGITADO: TfrxMemoView
          Left = 638.000000000000000000
          Top = 1.000000000000000000
          Width = 71.811070000000000000
          Height = 17.007874015748030000
          DataField = 'COTL_PRECO_DIGITADO'
          DataSet = frxdbdtstREL_GANHADORES
          DataSetName = 'frxDBDatasetREL_GANHADORES'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_GANHADORES."COTL_PRECO_DIGITADO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo7: TfrxMemoView
          Left = 712.000000000000000000
          Top = 1.000000000000000000
          Width = 71.811070000000000000
          Height = 17.007874020000000000
          DataSet = frxdbdtstREL_GANHADORES
          DataSetName = 'frxDBDatasetREL_GANHADORES'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<frxDBDatasetREL_GANHADORES."COTL_QUANTIDADE"> * <frxDBDatasetR' +
              'EL_GANHADORES."COTL_PRECO_DIGITADO">]')
          ParentFont = False
          WordWrap = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 74.787401570000000000
        Top = 294.803340000000000000
        Width = 786.142240000000000000
        object Memo4: TfrxMemoView
          Align = baBottom
          Top = 55.889763770000000000
          Width = 786.142240000000000000
          Height = 18.897637800000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          WordWrap = False
        end
        object Memo5: TfrxMemoView
          Align = baBottom
          Left = 555.551640000000000000
          Top = 55.889763774724400000
          Width = 230.590600000000000000
          Height = 18.897637795275600000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
          WordWrap = False
        end
        object Memo2: TfrxMemoView
          Align = baWidth
          Top = 32.653369999999990000
          Width = 786.142240000000000000
          Height = 20.440940000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'Assinatura representante')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 249.448980000000000000
        Width = 786.142240000000000000
        object Memo13: TfrxMemoView
          Left = 592.322820000000000000
          Top = 0.653369999999995400
          Width = 117.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total do Pedido:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 712.000000000000000000
          Top = 0.653369999999995400
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_GANHADORES
          DataSetName = 'frxDBDatasetREL_GANHADORES'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetREL_GANHADORES."COTL_QUANTIDADE"> * <frxDBData' +
              'setREL_GANHADORES."COTL_PRECO_DIGITADO">,MasterData1)]')
          ParentFont = False
          WordWrap = False
        end
      end
    end
  end
end
