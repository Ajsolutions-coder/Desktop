object DMCotacao: TDMCotacao
  Height = 550
  Width = 897
  object fdtrnsCotacao: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 88
    Top = 40
  end
  object fdqryTB_COTACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select '
      '    tb_cotacao.*'
      'from tb_cotacao'
      'where '
      '   ('
      '      (tb_cotacao.cot_empresa = :cot_empresa)'
      '    and'
      '      (tb_cotacao.cot_id = :cot_id)'
      '   )'
      'order by tb_cotacao.cot_id desc')
    Left = 112
    Top = 120
    ParamData = <
      item
        Name = 'COT_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'COT_ID'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_COTACAOCOT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COT_ID'
      Origin = 'COT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COTACAOCOT_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'COT_EMPRESA'
      Origin = 'COT_EMPRESA'
    end
    object fdqryTB_COTACAOCOT_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'COT_DT_EMISSAO'
      Origin = 'COT_DT_EMISSAO'
    end
    object fdqryTB_COTACAOCOT_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'COT_DT_LANCAMENTO'
      Origin = 'COT_DT_LANCAMENTO'
    end
    object fdqryTB_COTACAOCOT_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'COT_USUARIO'
      Origin = 'COT_USUARIO'
    end
    object fdqryTB_COTACAOCOT_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'COT_STATUS'
      Origin = 'COT_STATUS'
      Size = 1
    end
    object fdqryTB_COTACAOCOT_VALOR_CUSTO: TBCDField
      DisplayLabel = 'Valor Custo'
      FieldName = 'COT_VALOR_CUSTO'
      Origin = 'COT_VALOR_CUSTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_COTACAOCOT_DT_LIMITE: TDateField
      DisplayLabel = 'Dt. Limite'
      FieldName = 'COT_DT_LIMITE'
      Origin = 'COT_DT_LIMITE'
    end
    object fdqryTB_COTACAOCOT_DT_FECHAMENTO: TDateField
      DisplayLabel = 'Dt. Fechamento'
      FieldName = 'COT_DT_FECHAMENTO'
      Origin = 'COT_DT_FECHAMENTO'
    end
    object fdqryTB_COTACAOCOT_VALOR_PEDIDO: TBCDField
      DisplayLabel = 'Valor Pedido'
      FieldName = 'COT_VALOR_PEDIDO'
      Origin = 'COT_VALOR_PEDIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_COTACAOCOT_QTDE_PRODUTOS: TIntegerField
      DisplayLabel = 'Qtde Produtos'
      FieldName = 'COT_QTDE_PRODUTOS'
      Origin = 'COT_QTDE_PRODUTOS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_COTACAOCOT_QTDE_PROPOSTAS: TIntegerField
      DisplayLabel = 'Qtde Propostas'
      FieldName = 'COT_QTDE_PROPOSTAS'
      Origin = 'COT_QTDE_PROPOSTAS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
  end
  object dsTB_COTACAO: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_COTACAO
    Left = 112
    Top = 167
  end
  object dsLISTA_COTACAO: TDataSource
    DataSet = fdqryLISTA_COTACAO
    Left = 256
    Top = 167
  end
  object fdqryLISTA_COTACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select '
      '    tb_cotacao.*'
      'from tb_cotacao'
      'where'
      '    (tb_cotacao.cot_empresa = :cot_empresa)'
      '  and'
      '    (tb_cotacao.cot_status <> '#39'C'#39')'
      'order by tb_cotacao.cot_id desc')
    Left = 256
    Top = 120
    ParamData = <
      item
        Name = 'COT_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_COTACAOCOT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COT_ID'
      Origin = 'COT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COTACAOCOT_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'COT_EMPRESA'
      Origin = 'COT_EMPRESA'
    end
    object fdqryLISTA_COTACAOCOT_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'COT_DT_EMISSAO'
      Origin = 'COT_DT_EMISSAO'
    end
    object fdqryLISTA_COTACAOCOT_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'COT_USUARIO'
      Origin = 'COT_USUARIO'
    end
    object fdqryLISTA_COTACAOCOT_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'COT_STATUS'
      Origin = 'COT_STATUS'
      Size = 1
    end
    object fdqryLISTA_COTACAOCOT_VALOR_CUSTO: TBCDField
      DisplayLabel = 'Valor Custo'
      FieldName = 'COT_VALOR_CUSTO'
      Origin = 'COT_VALOR_CUSTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_COTACAOCOT_DT_LIMITE: TDateField
      DisplayLabel = 'Dt. Limite'
      FieldName = 'COT_DT_LIMITE'
      Origin = 'COT_DT_LIMITE'
    end
    object fdqryLISTA_COTACAOCOT_VALOR_PEDIDO: TBCDField
      DisplayLabel = 'Valor Pedido'
      FieldName = 'COT_VALOR_PEDIDO'
      Origin = 'COT_VALOR_PEDIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_COTACAOCOT_QTDE_PRODUTOS: TIntegerField
      DisplayLabel = 'Qtde Produtos'
      FieldName = 'COT_QTDE_PRODUTOS'
      Origin = 'COT_QTDE_PRODUTOS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_COTACAOCOT_QTDE_PROPOSTAS: TIntegerField
      DisplayLabel = 'Qtde Propostas'
      FieldName = 'COT_QTDE_PROPOSTAS'
      Origin = 'COT_QTDE_PROPOSTAS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_COTACAOCOT_DT_FECHAMENTO: TDateField
      DisplayLabel = 'Dt. Fechamento'
      FieldName = 'COT_DT_FECHAMENTO'
      Origin = 'COT_DT_FECHAMENTO'
    end
    object fdqryLISTA_COTACAOCOT_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'COT_DT_LANCAMENTO'
      Origin = 'COT_DT_LANCAMENTO'
    end
  end
  object fdqryLISTA_COTACAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'with propostas as ('
      '  select'
      '    tb_cotacao_proposta.cotp_cotacao,'
      '    tb_cotacao_proposta.cotp_item,'
      '    count(tb_cotacao_proposta.cotp_id) as qtde'
      '  from tb_cotacao_proposta'
      '  where'
      '  tb_cotacao_proposta.cotp_cotacao = :coti_cotacao'
      '  group by 1, 2'
      ')'
      ''
      ''
      'select '
      '    iif((tb_cotacao_item.coti_status = '#39'A'#39'),'
      
        '    case when (coalesce(tb_cotacao_proposta.cotp_id, 0) > 0) the' +
        'n '#39'E'#39
      '         when (propostas.qtde > 0) then '#39'P'#39
      '         else tb_cotacao_item.coti_status'
      '    end, tb_cotacao_item.coti_status) as status,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras'
      
        '        where  (tb_prod_codigo_barras.prdc_produto = tb_produto.' +
        'prd_id)'
      '           order by prdc_principal desc'
      '    ) as prd_cod_barras,'
      '    propostas.qtde,'
      '    tb_cotacao_item.*,'
      '    tb_fornecedor.for_rsocial_nome as pes_rsocial_nome,'
      '    cast(tb_produto.prd_id as varchar(20)) as prd_codigo,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_produto.prd_referencia'
      'from tb_cotacao_item'
      
        '   left outer join tb_produto on (tb_cotacao_item.coti_empresa =' +
        ' tb_produto.prd_empresa) and (tb_cotacao_item.coti_produto = tb_' +
        'produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_prod_marca.pmar_empresa ' +
        ' = tb_produto.prd_empresa) and (tb_prod_marca.pmar_id  = tb_prod' +
        'uto.prd_marca)'
      
        '   left outer join tb_fornecedor on (tb_cotacao_item.coti_empres' +
        'a = tb_fornecedor.for_empresa) and (tb_cotacao_item.coti_fornece' +
        'dor = tb_fornecedor.for_id)'
      
        '   left outer join propostas on (tb_cotacao_item.coti_id = propo' +
        'stas.cotp_item)'
      
        '   left outer join tb_cotacao_proposta on (tb_cotacao_item.coti_' +
        'id = tb_cotacao_proposta.cotp_item)'
      
        '                                      and (tb_cotacao_proposta.c' +
        'otp_vencedor = '#39'S'#39')'
      ''
      'where '
      '   ('
      '      (tb_cotacao_item.coti_empresa = :coti_empresa)'
      '    and'
      '      (tb_cotacao_item.coti_cotacao = :coti_cotacao)'
      '   )'
      'order by tb_cotacao_item.coti_descricao')
    Left = 552
    Top = 120
    ParamData = <
      item
        Name = 'COTI_COTACAO'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COTI_EMPRESA'
        ParamType = ptInput
      end>
    object fdqryLISTA_COTACAO_ITEMCOTI_ID: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'COTI_ID'
      Origin = 'COTI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'COTI_EMPRESA'
      Origin = 'COTI_EMPRESA'
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_COTACAO: TIntegerField
      DisplayLabel = 'Cota'#231#227'o'
      FieldName = 'COTI_COTACAO'
      Origin = 'COTI_COTACAO'
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'COTI_PRODUTO'
      Origin = 'COTI_PRODUTO'
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'COTI_DESCRICAO'
      Origin = 'COTI_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_UN: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'COTI_UN'
      Origin = 'COTI_UN'
      Size = 6
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'COTI_QUANTIDADE'
      Origin = 'COTI_QUANTIDADE'
      DisplayFormat = ',0.000###'
      EditFormat = ',0.000###'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_VALOR_UNITARIO_ATUAL: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Compra'
      FieldName = 'COTI_VALOR_UNITARIO_ATUAL'
      Origin = 'COTI_VALOR_UNITARIO_ATUAL'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_VALOR_TOTAL_ATUAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'COTI_VALOR_TOTAL_ATUAL'
      Origin = 'COTI_VALOR_TOTAL_ATUAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'COTI_STATUS'
      Origin = 'COTI_STATUS'
      Size = 1
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_DT_LIMITE: TDateField
      DisplayLabel = 'Dt. Limite'
      FieldName = 'COTI_DT_LIMITE'
      Origin = 'COTI_DT_LIMITE'
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_UNITARIO_MAX: TFMTBCDField
      DisplayLabel = 'Unit'#225'rio M'#225'ximo'
      FieldName = 'COTI_UNITARIO_MAX'
      Origin = 'COTI_UNITARIO_MAX'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'COTI_FORNECEDOR'
      Origin = 'COTI_FORNECEDOR'
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_UNITARIO_VENCEDOR: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Vencedor'
      FieldName = 'COTI_UNITARIO_VENCEDOR'
      Origin = 'COTI_UNITARIO_VENCEDOR'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_QUANTIDADE_VENC: TFMTBCDField
      DisplayLabel = 'Qtde Vencedora'
      FieldName = 'COTI_QUANTIDADE_VENC'
      Origin = 'COTI_QUANTIDADE_VENC'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_TOTAL_VENC: TBCDField
      DisplayLabel = 'Total Vencedor'
      FieldName = 'COTI_TOTAL_VENC'
      Origin = 'COTI_TOTAL_VENC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_DT_ENTREGA: TDateField
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'COTI_DT_ENTREGA'
      Origin = 'COTI_DT_ENTREGA'
    end
    object fdqryLISTA_COTACAO_ITEMPES_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Fornecedor'
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_COTACAO_ITEMPRD_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_COTACAO_ITEMPRD_REFERENCIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_COTACAO_ITEMSTATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Origin = 'STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_OBSERVACAO: TStringField
      FieldName = 'COTI_OBSERVACAO'
      Origin = 'COTI_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_COTACAO_ITEMCOTI_ESTOQUE: TFMTBCDField
      FieldName = 'COTI_ESTOQUE'
      Origin = 'COTI_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_COTACAO_ITEMQTDE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Propostas'
      FieldName = 'QTDE'
      Origin = 'QTDE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_COTACAO_ITEMPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Marca'
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_COTACAO_ITEMPRD_COD_BARRAS: TStringField
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
  end
  object fdqryTB_COTACAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select '
      '    tb_cotacao_item.*'
      'from tb_cotacao_item'
      'where '
      '   ('
      '      (tb_cotacao_item.coti_empresa = :coti_empresa)'
      '   and'
      '      (tb_cotacao_item.coti_cotacao = :coti_cotacao)'
      '   and '
      '      (tb_cotacao_item.coti_id = :coti_id)'
      '   )')
    Left = 408
    Top = 120
    ParamData = <
      item
        Name = 'COTI_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'COTI_COTACAO'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COTI_ID'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_COTACAO_ITEMCOTI_ID: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'COTI_ID'
      Origin = 'COTI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COTACAO_ITEMCOTI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'COTI_EMPRESA'
      Origin = 'COTI_EMPRESA'
    end
    object fdqryTB_COTACAO_ITEMCOTI_COTACAO: TIntegerField
      DisplayLabel = 'Cota'#231#227'o'
      FieldName = 'COTI_COTACAO'
      Origin = 'COTI_COTACAO'
    end
    object fdqryTB_COTACAO_ITEMCOTI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'COTI_PRODUTO'
      Origin = 'COTI_PRODUTO'
    end
    object fdqryTB_COTACAO_ITEMCOTI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'COTI_DESCRICAO'
      Origin = 'COTI_DESCRICAO'
      Size = 100
    end
    object fdqryTB_COTACAO_ITEMCOTI_UN: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'COTI_UN'
      Origin = 'COTI_UN'
      Size = 6
    end
    object fdqryTB_COTACAO_ITEMCOTI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'COTI_QUANTIDADE'
      Origin = 'COTI_QUANTIDADE'
      DisplayFormat = ',0.000###'
      EditFormat = ',0.000###'
      Precision = 18
      Size = 6
    end
    object fdqryTB_COTACAO_ITEMCOTI_VALOR_UNITARIO_ATUAL: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Compra Atual'
      FieldName = 'COTI_VALOR_UNITARIO_ATUAL'
      Origin = 'COTI_VALOR_UNITARIO_ATUAL'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryTB_COTACAO_ITEMCOTI_VALOR_TOTAL_ATUAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'COTI_VALOR_TOTAL_ATUAL'
      Origin = 'COTI_VALOR_TOTAL_ATUAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_COTACAO_ITEMCOTI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'COTI_STATUS'
      Origin = 'COTI_STATUS'
      Size = 1
    end
    object fdqryTB_COTACAO_ITEMCOTI_DT_LIMITE: TDateField
      DisplayLabel = 'Dt. Limite'
      FieldName = 'COTI_DT_LIMITE'
      Origin = 'COTI_DT_LIMITE'
    end
    object fdqryTB_COTACAO_ITEMCOTI_UNITARIO_MAX: TFMTBCDField
      DisplayLabel = 'Unit'#225'rio M'#225'ximo'
      FieldName = 'COTI_UNITARIO_MAX'
      Origin = 'COTI_UNITARIO_MAX'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryTB_COTACAO_ITEMCOTI_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'COTI_FORNECEDOR'
      Origin = 'COTI_FORNECEDOR'
    end
    object fdqryTB_COTACAO_ITEMCOTI_UNITARIO_VENCEDOR: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Vencedor'
      FieldName = 'COTI_UNITARIO_VENCEDOR'
      Origin = 'COTI_UNITARIO_VENCEDOR'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryTB_COTACAO_ITEMCOTI_QUANTIDADE_VENC: TFMTBCDField
      DisplayLabel = 'Qtde Vencedora'
      FieldName = 'COTI_QUANTIDADE_VENC'
      Origin = 'COTI_QUANTIDADE_VENC'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_COTACAO_ITEMCOTI_TOTAL_VENC: TBCDField
      DisplayLabel = 'Total Vencedor'
      FieldName = 'COTI_TOTAL_VENC'
      Origin = 'COTI_TOTAL_VENC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_COTACAO_ITEMCOTI_DT_ENTREGA: TDateField
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'COTI_DT_ENTREGA'
      Origin = 'COTI_DT_ENTREGA'
    end
    object fdqryTB_COTACAO_ITEMCOTI_OBSERVACAO: TStringField
      FieldName = 'COTI_OBSERVACAO'
      Origin = 'COTI_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_COTACAO_ITEMCOTI_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Estoque'
      FieldName = 'COTI_ESTOQUE'
      Origin = 'COTI_ESTOQUE'
      DisplayFormat = ',0.000###'
      EditFormat = ',0.000###'
      Precision = 18
      Size = 6
    end
  end
  object dsTB_COTACAO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_COTACAO_ITEM
    Left = 409
    Top = 168
  end
  object dsLISTA_COTACAO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_COTACAO_ITEM
    Left = 553
    Top = 168
  end
  object fdqryTB_COTACAO_PROPOSTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select '
      '    tb_cotacao_proposta.*'
      'from tb_cotacao_proposta'
      'where '
      '   ('
      '      (tb_cotacao_proposta.cotp_cotacao = :cotp_cotacao)'
      '   and '
      '      (tb_cotacao_proposta.cotp_id = :cotp_id)'
      '   )')
    Left = 112
    Top = 248
    ParamData = <
      item
        Name = 'COTP_COTACAO'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COTP_ID'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_COTACAO_PROPOSTACOTP_ID: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'COTP_ID'
      Origin = 'COTP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_COTACAO: TIntegerField
      DisplayLabel = 'Cota'#231#227'o'
      FieldName = 'COTP_COTACAO'
      Origin = 'COTP_COTACAO'
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_ITEM: TIntegerField
      DisplayLabel = 'Item'
      FieldName = 'COTP_ITEM'
      Origin = 'COTP_ITEM'
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'COTP_PRODUTO'
      Origin = 'COTP_PRODUTO'
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'COTP_FORNECEDOR'
      Origin = 'COTP_FORNECEDOR'
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_VALOR_UNIT_CONVERTIDO: TFMTBCDField
      DisplayLabel = 'Valor por Unidade'
      FieldName = 'COTP_VALOR_UNIT_CONVERTIDO'
      Origin = 'COTP_VALOR_UNIT_CONVERTIDO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Proposta'
      FieldName = 'COTP_VALOR_UNITARIO'
      Origin = 'COTP_VALOR_UNITARIO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Total Proposta'
      FieldName = 'COTP_VALOR_TOTAL'
      Origin = 'COTP_VALOR_TOTAL'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 2
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde Proposta'
      FieldName = 'COTP_QUANTIDADE'
      Origin = 'COTP_QUANTIDADE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_UN: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'COTP_UN'
      Origin = 'COTP_UN'
      Size = 6
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'COTP_FATOR_CONVERSAO'
      Origin = 'COTP_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'COTP_QTDE_CONVERSAO'
      Origin = 'COTP_QTDE_CONVERSAO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'COTP_OBSERVACAO'
      Origin = 'COTP_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_PRAZO_PAGTO: TIntegerField
      DisplayLabel = 'Prazo Pagamento'
      FieldName = 'COTP_PRAZO_PAGTO'
      Origin = 'COTP_PRAZO_PAGTO'
      DisplayFormat = '0'
      EditFormat = '0'
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_VENCEDOR: TStringField
      DisplayLabel = 'Vencedor'
      FieldName = 'COTP_VENCEDOR'
      Origin = 'COTP_VENCEDOR'
      Size = 1
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_DIAS_ENTREGAR: TIntegerField
      DisplayLabel = 'Dias Entregar'
      FieldName = 'COTP_DIAS_ENTREGAR'
      Origin = 'COTP_DIAS_ENTREGAR'
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_TOTAL_PONTOS: TBCDField
      DisplayLabel = 'Total Pontos'
      FieldName = 'COTP_TOTAL_PONTOS'
      Origin = 'COTP_TOTAL_PONTOS'
      DisplayFormat = ',0.####'
      EditFormat = ',0.####'
      Precision = 18
    end
    object fdqryTB_COTACAO_PROPOSTACOTP_QTDE_CONVERTIDO: TFMTBCDField
      DisplayLabel = 'Qtde Convertido'
      FieldName = 'COTP_QTDE_CONVERTIDO'
      Origin = 'COTP_QTDE_CONVERTIDO'
      DisplayFormat = ',0.000###'
      EditFormat = ',0.000###'
      Precision = 18
      Size = 6
    end
  end
  object dsTB_COTACAO_PROPOSTA: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_COTACAO_PROPOSTA
    Left = 112
    Top = 296
  end
  object fdqryLISTA_FORNECEDORES: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select '
      '    tb_cotacao_proposta.cotp_fornecedor,'
      
        '    iif((Trim(coalesce(tb_fornecedor.for_fantasia_apelido, '#39#39')) ' +
        '<> '#39#39'),'
      '        tb_fornecedor.for_fantasia_apelido,'
      '        tb_fornecedor.for_rsocial_nome) as nome,'
      '    count(tb_cotacao_proposta.cotp_id) as qtde,'
      
        '    count(iif(tb_cotacao_proposta.cotp_vencedor = '#39'S'#39', 1, null))' +
        '  as qtde_vencedor,'
      '    sum(tb_cotacao_proposta.cotp_valor_total) as valor_total'
      'from tb_cotacao_proposta'
      
        '   left outer join tb_fornecedor on (tb_fornecedor.for_empresa =' +
        ' :for_empresa) and (tb_cotacao_proposta.cotp_fornecedor = tb_for' +
        'necedor.for_id)'
      'where '
      '   ('
      '      (tb_cotacao_proposta.cotp_cotacao = :cotp_cotacao)'
      '   )'
      'group by 1, 2'
      'order by 2')
    Left = 112
    Top = 360
    ParamData = <
      item
        Name = 'FOR_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'COTP_COTACAO'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_FORNECEDORESCOTP_FORNECEDOR: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COTP_FORNECEDOR'
      Origin = 'COTP_FORNECEDOR'
    end
    object fdqryLISTA_FORNECEDORESNOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Fornecedor'
      FieldName = 'NOME'
      Origin = 'NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_FORNECEDORESQTDE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde propostas'
      FieldName = 'QTDE'
      Origin = 'QTDE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_FORNECEDORESQTDE_VENCEDOR: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde Vendedoras'
      FieldName = 'QTDE_VENCEDOR'
      Origin = 'QTDE_VENCEDOR'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_FORNECEDORESVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_FORNECEDORES: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FORNECEDORES
    Left = 112
    Top = 424
  end
  object fdqryLISTA_PEDIDO_COMPRA: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select'
      '    tb_fornecedor.for_rsocial_nome as pes_rsocial_nome,'
      '    tb_fornecedor.for_email as pes_email,'
      '    tb_pedido_compra.*'
      'from tb_pedido_compra'
      
        '   left outer join tb_fornecedor on (tb_pedido_compra.pdc_empres' +
        'a = tb_fornecedor.for_empresa) and (tb_pedido_compra.pdc_fornece' +
        'dor = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pedido_compra.pdc_empresa = :pdc_empresa)'
      '    and'
      '      (tb_pedido_compra.pdc_cotacao = :pdc_cotacao)'
      '   )'
      'order by tb_fornecedor.for_rsocial_nome')
    Left = 720
    Top = 128
    ParamData = <
      item
        Name = 'PDC_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'PDC_COTACAO'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PEDIDO_COMPRAPDC_EMPRESA: TIntegerField
      FieldName = 'PDC_EMPRESA'
      Origin = 'PDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PDC_ID'
      Origin = 'PDC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PDC_DT_EMISSAO'
      Origin = 'PDC_DT_EMISSAO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora lan'#231'amento'
      FieldName = 'PDC_DT_LANCAMENTO'
      Origin = 'PDC_DT_LANCAMENTO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PDC_STATUS'
      Origin = 'PDC_STATUS'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PDC_USUARIO'
      Origin = 'PDC_USUARIO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_DT_ENVIO: TDateField
      DisplayLabel = 'Dt. Envio'
      FieldName = 'PDC_DT_ENVIO'
      Origin = 'PDC_DT_ENVIO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_DT_RECEBIMENTO: TDateField
      DisplayLabel = 'Dt. Recebimento'
      FieldName = 'PDC_DT_RECEBIMENTO'
      Origin = 'PDC_DT_RECEBIMENTO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PDC_FORNECEDOR'
      Origin = 'PDC_FORNECEDOR'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PDC_VALOR_DESCONTO'
      Origin = 'PDC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_FRETE: TBCDField
      DisplayLabel = 'Valor Frete'
      FieldName = 'PDC_VALOR_FRETE'
      Origin = 'PDC_VALOR_FRETE'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_DESPESAS: TBCDField
      DisplayLabel = 'Valor Despesas'
      FieldName = 'PDC_VALOR_DESPESAS'
      Origin = 'PDC_VALOR_DESPESAS'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'PDC_VALOR_IPI'
      Origin = 'PDC_VALOR_IPI'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_NUMERO_NOTA: TIntegerField
      DisplayLabel = 'N'#250'mero NF'
      DisplayWidth = 12
      FieldName = 'PDC_NUMERO_NOTA'
      Origin = 'PDC_NUMERO_NOTA'
      DisplayFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_COMPRAPES_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Nome Fornecedor'
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_PEDIDO: TBCDField
      DisplayLabel = 'Valor Pedido'
      FieldName = 'PDC_VALOR_PEDIDO'
      Origin = 'PDC_VALOR_PEDIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_ENVIADO_EMAIL: TStringField
      DisplayLabel = 'Enviado Email'
      FieldName = 'PDC_ENVIADO_EMAIL'
      Origin = 'PDC_ENVIADO_EMAIL'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_TIPO_FRETE: TStringField
      DisplayLabel = 'Tipo Frete'
      FieldName = 'PDC_TIPO_FRETE'
      Origin = 'PDC_TIPO_FRETE'
      Size = 3
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_RESPONSAVEL_PEDIDO: TStringField
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'PDC_RESPONSAVEL_PEDIDO'
      Origin = 'PDC_RESPONSAVEL_PEDIDO'
      Size = 50
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PDC_OBSERVACAO'
      Origin = 'PDC_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_DT_ENTREGA: TDateField
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'PDC_DT_ENTREGA'
      Origin = 'PDC_DT_ENTREGA'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_PEDIDO_FORN: TStringField
      DisplayLabel = 'Pedido Fornecedor'
      FieldName = 'PDC_PEDIDO_FORN'
      Origin = 'PDC_PEDIDO_FORN'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PDC_PESO_BRUTO'
      Origin = 'PDC_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PDC_PESO_LIQUIDO'
      Origin = 'PDC_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Mt. C'#250'bica'
      FieldName = 'PDC_METRAGEM_CUBICA'
      Origin = 'PDC_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VOLUME: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'PDC_VOLUME'
      Origin = 'PDC_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_VALOR_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Recebido'
      FieldName = 'PDC_VALOR_RECEBIDO'
      Origin = 'PDC_VALOR_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_COMPRAPDC_COTACAO: TIntegerField
      DisplayLabel = 'Cota'#231#227'o'
      FieldName = 'PDC_COTACAO'
      Origin = 'PDC_COTACAO'
    end
    object fdqryLISTA_PEDIDO_COMPRAPES_EMAIL: TStringField
      FieldName = 'PES_EMAIL'
      Origin = 'PES_EMAIL'
      Size = 50
    end
  end
  object dsLISTA_PEDIDO_COMPRA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PEDIDO_COMPRA
    Left = 720
    Top = 176
  end
  object fdqryTB_COTACAO_FORNECEDOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select '
      '    tb_cotacao_fornecedor.*'
      'from tb_cotacao_fornecedor'
      'where '
      '   ('
      '      (tb_cotacao_fornecedor.cotf_empresa = :cotf_empresa)'
      '  and'
      '      (tb_cotacao_fornecedor.cotf_cotacao = :cotf_cotacao)'
      '  and'
      '      (tb_cotacao_fornecedor.cotf_id = :cotf_id)'
      '   )')
    Left = 720
    Top = 256
    ParamData = <
      item
        Name = 'COTF_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'COTF_COTACAO'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COTF_ID'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_COTACAO_FORNECEDORCOTF_ID: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'COTF_ID'
      Origin = 'COTF_ID'
      Required = True
    end
    object fdqryTB_COTACAO_FORNECEDORCOTF_EMPRESA: TIntegerField
      FieldName = 'COTF_EMPRESA'
      Origin = 'COTF_EMPRESA'
    end
    object fdqryTB_COTACAO_FORNECEDORCOTF_COTACAO: TIntegerField
      DisplayLabel = 'Cota'#231#227'o'
      FieldName = 'COTF_COTACAO'
      Origin = 'COTF_COTACAO'
    end
    object fdqryTB_COTACAO_FORNECEDORCOTF_FORNECEDOR: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COTF_FORNECEDOR'
      Origin = 'COTF_FORNECEDOR'
    end
    object fdqryTB_COTACAO_FORNECEDORCOTF_EMAIL: TStringField
      DisplayLabel = 'E-mail'
      FieldName = 'COTF_EMAIL'
      Origin = 'COTF_EMAIL'
      Size = 1000
    end
    object fdqryTB_COTACAO_FORNECEDORCOTF_CAMINHO_PLANILHA: TStringField
      DisplayLabel = 'Planilha Cota'#231#227'o'
      FieldName = 'COTF_CAMINHO_PLANILHA'
      Origin = 'COTF_CAMINHO_PLANILHA'
      Size = 255
    end
    object fdqryTB_COTACAO_FORNECEDORCOTF_CAMINHO_PROPOSTA: TStringField
      DisplayLabel = 'Planilha Proposta'
      FieldName = 'COTF_CAMINHO_PROPOSTA'
      Origin = 'COTF_CAMINHO_PROPOSTA'
      Size = 255
    end
    object fdqryTB_COTACAO_FORNECEDORCOTF_RESPONSAVEL: TStringField
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'COTF_RESPONSAVEL'
      Origin = 'COTF_RESPONSAVEL'
      Size = 100
    end
    object fdqryTB_COTACAO_FORNECEDORCOTF_PRAZO_PAGTO: TIntegerField
      DisplayLabel = 'Prazo Entrega'
      FieldName = 'COTF_PRAZO_PAGTO'
      Origin = 'COTF_PRAZO_PAGTO'
    end
    object fdqryTB_COTACAO_FORNECEDORCOTF_DIAS_ENTREGA: TIntegerField
      DisplayLabel = 'Dias Entrega'
      FieldName = 'COTF_DIAS_ENTREGA'
      Origin = 'COTF_DIAS_ENTREGA'
    end
    object fdqryTB_COTACAO_FORNECEDORCOTF_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'COTF_TELEFONE'
      Origin = 'COTF_TELEFONE'
    end
  end
  object dsTB_COTACAO_FORNECEDOR: TDataSource
    DataSet = fdqryTB_COTACAO_FORNECEDOR
    Left = 720
    Top = 304
  end
  object fdqryLISTA_COTACAO_FORNECEDOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select '
      '    tb_cotacao_fornecedor.*,'
      '    tb_fornecedor.for_fantasia_apelido as pes_fantasia_apelido,'
      '    tb_fornecedor.for_rsocial_nome as pes_rsocial_nome'
      'from tb_cotacao_fornecedor'
      
        '   inner join tb_fornecedor on (tb_fornecedor.for_empresa = tb_c' +
        'otacao_fornecedor.cotf_empresa) AND (tb_fornecedor.for_id = tb_c' +
        'otacao_fornecedor.cotf_fornecedor)'
      'where '
      '   ('
      '      (tb_cotacao_fornecedor.cotf_empresa = :cotf_empresa)'
      '    and'
      '      (tb_cotacao_fornecedor.cotf_cotacao = :cotf_cotacao)'
      '   )'
      'order by tb_fornecedor.for_rsocial_nome')
    Left = 528
    Top = 256
    ParamData = <
      item
        Name = 'COTF_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'COTF_COTACAO'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_COTACAO_FORNECEDORCOTF_ID: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'COTF_ID'
      Origin = 'COTF_ID'
      Required = True
    end
    object fdqryLISTA_COTACAO_FORNECEDORCOTF_EMPRESA: TIntegerField
      FieldName = 'COTF_EMPRESA'
      Origin = 'COTF_EMPRESA'
    end
    object fdqryLISTA_COTACAO_FORNECEDORCOTF_COTACAO: TIntegerField
      DisplayLabel = 'Cota'#231#227'o'
      FieldName = 'COTF_COTACAO'
      Origin = 'COTF_COTACAO'
    end
    object fdqryLISTA_COTACAO_FORNECEDORCOTF_FORNECEDOR: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COTF_FORNECEDOR'
      Origin = 'COTF_FORNECEDOR'
    end
    object fdqryLISTA_COTACAO_FORNECEDORCOTF_EMAIL: TStringField
      DisplayLabel = 'E-mail'
      FieldName = 'COTF_EMAIL'
      Origin = 'COTF_EMAIL'
      Size = 1000
    end
    object fdqryLISTA_COTACAO_FORNECEDORCOTF_CAMINHO_PLANILHA: TStringField
      DisplayLabel = 'Planilha Cota'#231#227'o'
      FieldName = 'COTF_CAMINHO_PLANILHA'
      Origin = 'COTF_CAMINHO_PLANILHA'
      Size = 255
    end
    object fdqryLISTA_COTACAO_FORNECEDORCOTF_CAMINHO_PROPOSTA: TStringField
      DisplayLabel = 'Planilha Proposta'
      FieldName = 'COTF_CAMINHO_PROPOSTA'
      Origin = 'COTF_CAMINHO_PROPOSTA'
      Size = 255
    end
    object fdqryLISTA_COTACAO_FORNECEDORCOTF_RESPONSAVEL: TStringField
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'COTF_RESPONSAVEL'
      Origin = 'COTF_RESPONSAVEL'
      Size = 100
    end
    object fdqryLISTA_COTACAO_FORNECEDORCOTF_PRAZO_PAGTO: TIntegerField
      DisplayLabel = 'Prazo Entrega'
      FieldName = 'COTF_PRAZO_PAGTO'
      Origin = 'COTF_PRAZO_PAGTO'
    end
    object fdqryLISTA_COTACAO_FORNECEDORCOTF_DIAS_ENTREGA: TIntegerField
      DisplayLabel = 'Dias Entrega'
      FieldName = 'COTF_DIAS_ENTREGA'
      Origin = 'COTF_DIAS_ENTREGA'
    end
    object fdqryLISTA_COTACAO_FORNECEDORCOTF_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'COTF_TELEFONE'
      Origin = 'COTF_TELEFONE'
    end
    object fdqryLISTA_COTACAO_FORNECEDORPES_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Fantasia / Apelido'
      FieldName = 'PES_FANTASIA_APELIDO'
      Origin = 'PES_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryLISTA_COTACAO_FORNECEDORPES_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_COTACAO_FORNECEDORCOTF_EMAIL_ENVIADO: TStringField
      DisplayLabel = 'E-mail Enviado'
      FieldName = 'COTF_EMAIL_ENVIADO'
      Origin = 'COTF_EMAIL_ENVIADO'
      Size = 1
    end
    object fdqryLISTA_COTACAO_FORNECEDORCOTF_WHATS_APP: TStringField
      DisplayLabel = 'Whatsapp Enviado'
      FieldName = 'COTF_WHATS_APP'
      Origin = 'COTF_WHATS_APP'
      Size = 1
    end
  end
  object dsLISTA_COTACAO_FORNECEDOR: TDataSource
    DataSet = fdqryLISTA_COTACAO_FORNECEDOR
    Left = 528
    Top = 304
  end
  object fdqryTB_COTACAO_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select '
      '    tb_cotacao_conf.*'
      'from tb_cotacao_conf'
      'where '
      '   ('
      '      (tb_cotacao_conf.cotc_empresa = :cotc_empresa)'
      '   )')
    Left = 536
    Top = 368
    ParamData = <
      item
        Name = 'COTC_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_COTACAO_CONFCOTC_ID: TIntegerField
      FieldName = 'COTC_ID'
      Origin = 'COTC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_COTACAO_CONFCOTC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'COTC_EMPRESA'
      Origin = 'COTC_EMPRESA'
    end
    object fdqryTB_COTACAO_CONFCOTC_DIAS_LIMITE: TIntegerField
      DisplayLabel = 'Dias Limite'
      FieldName = 'COTC_DIAS_LIMITE'
      Origin = 'COTC_DIAS_LIMITE'
    end
    object fdqryTB_COTACAO_CONFCOTC_DIRETORIO_PLANILHAS: TStringField
      DisplayLabel = 'Diret'#243'rio Planilhas Cota'#231#245'es'
      FieldName = 'COTC_DIRETORIO_PLANILHAS'
      Origin = 'COTC_DIRETORIO_PLANILHAS'
      Size = 255
    end
    object fdqryTB_COTACAO_CONFCOTC_DIRETORIO_PROPOSTAS: TStringField
      DisplayLabel = 'Diret'#243'rio Planilhas Propostas'
      FieldName = 'COTC_DIRETORIO_PROPOSTAS'
      Origin = 'COTC_DIRETORIO_PROPOSTAS'
      Size = 255
    end
    object fdqryTB_COTACAO_CONFCOTC_OPCAO_PADRAO: TIntegerField
      DisplayLabel = 'Op'#231#227'o Padr'#227'o Escolha'
      FieldName = 'COTC_OPCAO_PADRAO'
      Origin = 'COTC_OPCAO_PADRAO'
    end
    object fdqryTB_COTACAO_CONFCOTC_ASSUNTO: TStringField
      DisplayLabel = 'Assunto E-mail'
      FieldName = 'COTC_ASSUNTO'
      Origin = 'COTC_ASSUNTO'
      Size = 100
    end
    object fdqryTB_COTACAO_CONFCOTC_MESNAGEM: TBlobField
      DisplayLabel = 'Mensagem e-mail'
      FieldName = 'COTC_MESNAGEM'
      Origin = 'COTC_MESNAGEM'
    end
  end
  object dsTB_COTACAO_CONF: TDataSource
    DataSet = fdqryTB_COTACAO_CONF
    Left = 537
    Top = 416
  end
  object fdqryLISTA_COTACAO_PROPOSTA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select '
      
        '    ROW_NUMBER() OVER(ORDER BY tb_cotacao_proposta.cotp_total_po' +
        'ntos, tb_cotacao_proposta.cotp_valor_unit_convertido, tb_cotacao' +
        '_proposta.cotp_dias_entregar) AS SEQUENCIA, '
      '    tb_cotacao_proposta.*,'
      '    tb_fornecedor.for_rsocial_nome as pes_rsocial_nome,'
      '    cast(tb_produto.prd_id as varchar(20)) as prd_codigo,'
      '    tb_cotacao_item.coti_descricao'
      'from tb_cotacao_proposta'
      
        '   left outer join tb_produto on (tb_produto.prd_empresa = :prd_' +
        'empresa) and (tb_cotacao_proposta.cotp_produto = tb_produto.prd_' +
        'id)'
      
        '   left outer join tb_fornecedor on (tb_fornecedor.for_empresa =' +
        ' :prd_empresa) and (tb_cotacao_proposta.cotp_fornecedor = tb_for' +
        'necedor.for_id)'
      
        '   left outer join tb_cotacao_item on (tb_cotacao_proposta.cotp_' +
        'item = tb_cotacao_item.coti_id)'
      'where '
      '   ('
      '      (tb_cotacao_proposta.cotp_cotacao = :cotp_cotacao)'
      '    and'
      '      (tb_cotacao_proposta.cotp_item = :cotp_item)'
      '   )'
      'order by '
      
        '         iif(coalesce(tb_cotacao_proposta.cotp_vencedor, '#39'N'#39') = ' +
        #39'S'#39', 0, 1), '
      '         tb_cotacao_proposta.cotp_total_pontos, '
      '         tb_cotacao_proposta.cotp_valor_unit_convertido, '
      '         tb_cotacao_proposta.cotp_dias_entregar')
    Left = 312
    Top = 256
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'COTP_COTACAO'
        DataType = ftLargeint
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'COTP_ITEM'
        DataType = ftLargeint
        ParamType = ptInput
        Value = 3
      end>
    object fdqryLISTA_COTACAO_PROPOSTASEQUENCIA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Coloca'#231#227'o'
      FieldName = 'SEQUENCIA'
      Origin = 'SEQUENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_ID: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'COTP_ID'
      Origin = 'COTP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_COTACAO: TIntegerField
      DisplayLabel = 'Cota'#231#227'o'
      FieldName = 'COTP_COTACAO'
      Origin = 'COTP_COTACAO'
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_ITEM: TIntegerField
      DisplayLabel = 'Item'
      FieldName = 'COTP_ITEM'
      Origin = 'COTP_ITEM'
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'COTP_PRODUTO'
      Origin = 'COTP_PRODUTO'
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'COTP_FORNECEDOR'
      Origin = 'COTP_FORNECEDOR'
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_VALOR_UNIT_CONVERTIDO: TFMTBCDField
      DisplayLabel = 'Valor por Unidade'
      FieldName = 'COTP_VALOR_UNIT_CONVERTIDO'
      Origin = 'COTP_VALOR_UNIT_CONVERTIDO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Proposta'
      FieldName = 'COTP_VALOR_UNITARIO'
      Origin = 'COTP_VALOR_UNITARIO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Total Proposta'
      FieldName = 'COTP_VALOR_TOTAL'
      Origin = 'COTP_VALOR_TOTAL'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde Proposta'
      FieldName = 'COTP_QUANTIDADE'
      Origin = 'COTP_QUANTIDADE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_UN: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'COTP_UN'
      Origin = 'COTP_UN'
      Size = 6
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'COTP_FATOR_CONVERSAO'
      Origin = 'COTP_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'COTP_QTDE_CONVERSAO'
      Origin = 'COTP_QTDE_CONVERSAO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_COTACAO_PROPOSTAPES_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Fornecedor'
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_COTACAO_PROPOSTAPRD_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTI_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'COTI_DESCRICAO'
      Origin = 'COTI_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'COTP_OBSERVACAO'
      Origin = 'COTP_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_QTDE_CONVERTIDO: TFMTBCDField
      DisplayLabel = 'Qtde Convertida'
      FieldName = 'COTP_QTDE_CONVERTIDO'
      Origin = 'COTP_QTDE_CONVERTIDO'
      DisplayFormat = ',0.000###'
      EditFormat = ',0.000###'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_PRAZO_PAGTO: TIntegerField
      DisplayLabel = 'Prazo Pagamento'
      FieldName = 'COTP_PRAZO_PAGTO'
      Origin = 'COTP_PRAZO_PAGTO'
      DisplayFormat = '0'
      EditFormat = '0'
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_VENCEDOR: TStringField
      DisplayLabel = 'Vencedor'
      FieldName = 'COTP_VENCEDOR'
      Origin = 'COTP_VENCEDOR'
      Size = 1
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_DIAS_ENTREGAR: TIntegerField
      DisplayLabel = 'Dias Entregar'
      FieldName = 'COTP_DIAS_ENTREGAR'
      Origin = 'COTP_DIAS_ENTREGAR'
    end
    object fdqryLISTA_COTACAO_PROPOSTACOTP_TOTAL_PONTOS: TBCDField
      DisplayLabel = 'Total Pontos'
      FieldName = 'COTP_TOTAL_PONTOS'
      Origin = 'COTP_TOTAL_PONTOS'
      DisplayFormat = ',0.####'
      EditFormat = ',0.####'
      Precision = 18
    end
  end
  object dsLISTA_COTACAO_PROPOSTA: TDataSource
    DataSet = fdqryLISTA_COTACAO_PROPOSTA
    Left = 312
    Top = 304
  end
  object fdqryLISTA_PROPOSTAS_FORN: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCotacao
    SQL.Strings = (
      'select '
      
        '    ROW_NUMBER() OVER(ORDER BY tb_cotacao_proposta.cotp_total_po' +
        'ntos, tb_cotacao_proposta.cotp_valor_unit_convertido, tb_cotacao' +
        '_proposta.cotp_dias_entregar) AS SEQUENCIA, '
      '    tb_cotacao_proposta.*,'
      '    cast(tb_produto.prd_id as varchar(20)) as prd_codigo,'
      '    tb_cotacao_item.*'
      'from tb_cotacao_proposta'
      
        '   left outer join tb_produto on (tb_produto.prd_empresa = :prd_' +
        'empresa) and (tb_cotacao_proposta.cotp_produto = tb_produto.prd_' +
        'id)'
      
        '   left outer join tb_cotacao_item on (tb_cotacao_item.coti_empr' +
        'esa = :prd_empresa) and (tb_cotacao_proposta.cotp_item = tb_cota' +
        'cao_item.coti_id)'
      'where '
      '   ('
      '      (tb_cotacao_proposta.cotp_cotacao = :cotp_cotacao)'
      '    and'
      '      (tb_cotacao_proposta.cotp_fornecedor = :cotp_fornecedor)'
      '   )'
      'order by '
      
        '         iif(coalesce(tb_cotacao_proposta.cotp_vencedor, '#39'N'#39') = ' +
        #39'S'#39', 0, 1), '
      '         tb_cotacao_proposta.cotp_total_pontos, '
      '         tb_cotacao_proposta.cotp_valor_unit_convertido, '
      '         tb_cotacao_proposta.cotp_dias_entregar')
    Left = 320
    Top = 368
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'COTP_COTACAO'
        DataType = ftLargeint
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'COTP_FORNECEDOR'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryLISTA_PROPOSTAS_FORNSEQUENCIA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Coloca'#231#227'o'
      FieldName = 'SEQUENCIA'
      Origin = 'SEQUENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_ID: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'COTP_ID'
      Origin = 'COTP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_COTACAO: TIntegerField
      DisplayLabel = 'Cota'#231#227'o'
      FieldName = 'COTP_COTACAO'
      Origin = 'COTP_COTACAO'
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_ITEM: TIntegerField
      DisplayLabel = 'Item'
      FieldName = 'COTP_ITEM'
      Origin = 'COTP_ITEM'
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'COTP_PRODUTO'
      Origin = 'COTP_PRODUTO'
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'COTP_FORNECEDOR'
      Origin = 'COTP_FORNECEDOR'
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_VALOR_UNIT_CONVERTIDO: TFMTBCDField
      DisplayLabel = 'Valor por Unidade'
      FieldName = 'COTP_VALOR_UNIT_CONVERTIDO'
      Origin = 'COTP_VALOR_UNIT_CONVERTIDO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Proposta'
      FieldName = 'COTP_VALOR_UNITARIO'
      Origin = 'COTP_VALOR_UNITARIO'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Total Proposta'
      FieldName = 'COTP_VALOR_TOTAL'
      Origin = 'COTP_VALOR_TOTAL'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde Proposta'
      FieldName = 'COTP_QUANTIDADE'
      Origin = 'COTP_QUANTIDADE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_UN: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'COTP_UN'
      Origin = 'COTP_UN'
      Size = 6
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'COTP_FATOR_CONVERSAO'
      Origin = 'COTP_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'COTP_QTDE_CONVERSAO'
      Origin = 'COTP_QTDE_CONVERSAO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_PROPOSTAS_FORNPRD_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'COTP_OBSERVACAO'
      Origin = 'COTP_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_QTDE_CONVERTIDO: TFMTBCDField
      DisplayLabel = 'Qtde Convertida'
      FieldName = 'COTP_QTDE_CONVERTIDO'
      Origin = 'COTP_QTDE_CONVERTIDO'
      DisplayFormat = ',0.000###'
      EditFormat = ',0.000###'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_PRAZO_PAGTO: TIntegerField
      DisplayLabel = 'Prazo Pagamento'
      FieldName = 'COTP_PRAZO_PAGTO'
      Origin = 'COTP_PRAZO_PAGTO'
      DisplayFormat = '0'
      EditFormat = '0'
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_VENCEDOR: TStringField
      DisplayLabel = 'Vencedor'
      FieldName = 'COTP_VENCEDOR'
      Origin = 'COTP_VENCEDOR'
      Size = 1
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_DIAS_ENTREGAR: TIntegerField
      DisplayLabel = 'Dias Entregar'
      FieldName = 'COTP_DIAS_ENTREGAR'
      Origin = 'COTP_DIAS_ENTREGAR'
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTP_TOTAL_PONTOS: TBCDField
      DisplayLabel = 'Total Pontos'
      FieldName = 'COTP_TOTAL_PONTOS'
      Origin = 'COTP_TOTAL_PONTOS'
      DisplayFormat = ',0.####'
      EditFormat = ',0.####'
      Precision = 18
    end
    object fdqryLISTA_PROPOSTAS_FORNIntegerField: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'COTI_ID'
      Origin = 'COTI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROPOSTAS_FORNIntegerField2: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'COTI_EMPRESA'
      Origin = 'COTI_EMPRESA'
    end
    object fdqryLISTA_PROPOSTAS_FORNIntegerField3: TIntegerField
      DisplayLabel = 'Cota'#231#227'o'
      FieldName = 'COTI_COTACAO'
      Origin = 'COTI_COTACAO'
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'COTI_DESCRICAO'
      Origin = 'COTI_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTI_UN: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'COTI_UN'
      Origin = 'COTI_UN'
      Size = 6
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'COTI_QUANTIDADE'
      Origin = 'COTI_QUANTIDADE'
      DisplayFormat = ',0.000###'
      EditFormat = ',0.000###'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTI_VALOR_UNITARIO_ATUAL: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Compra Atual'
      FieldName = 'COTI_VALOR_UNITARIO_ATUAL'
      Origin = 'COTI_VALOR_UNITARIO_ATUAL'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTI_VALOR_TOTAL_ATUAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'COTI_VALOR_TOTAL_ATUAL'
      Origin = 'COTI_VALOR_TOTAL_ATUAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'COTI_STATUS'
      Origin = 'COTI_STATUS'
      Size = 1
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTI_DT_LIMITE: TDateField
      DisplayLabel = 'Dt. Limite'
      FieldName = 'COTI_DT_LIMITE'
      Origin = 'COTI_DT_LIMITE'
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTI_UNITARIO_MAX: TFMTBCDField
      DisplayLabel = 'Unit'#225'rio M'#225'ximo'
      FieldName = 'COTI_UNITARIO_MAX'
      Origin = 'COTI_UNITARIO_MAX'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTI_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'COTI_FORNECEDOR'
      Origin = 'COTI_FORNECEDOR'
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTI_UNITARIO_VENCEDOR: TFMTBCDField
      DisplayLabel = 'Pre'#231'o Vencedor'
      FieldName = 'COTI_UNITARIO_VENCEDOR'
      Origin = 'COTI_UNITARIO_VENCEDOR'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTI_QUANTIDADE_VENC: TFMTBCDField
      DisplayLabel = 'Qtde Vencedora'
      FieldName = 'COTI_QUANTIDADE_VENC'
      Origin = 'COTI_QUANTIDADE_VENC'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTI_TOTAL_VENC: TBCDField
      DisplayLabel = 'Total Vencedor'
      FieldName = 'COTI_TOTAL_VENC'
      Origin = 'COTI_TOTAL_VENC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTI_DT_ENTREGA: TDateField
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'COTI_DT_ENTREGA'
      Origin = 'COTI_DT_ENTREGA'
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTI_OBSERVACAO: TStringField
      FieldName = 'COTI_OBSERVACAO'
      Origin = 'COTI_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_PROPOSTAS_FORNCOTI_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Estoque'
      FieldName = 'COTI_ESTOQUE'
      Origin = 'COTI_ESTOQUE'
      DisplayFormat = ',0.000###'
      EditFormat = ',0.000###'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_PROPOSTAS_FORNIntegerField4: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'COTI_PRODUTO'
      Origin = 'COTI_PRODUTO'
    end
  end
  object dsLISTA_PROPOSTAS_FORN: TDataSource
    DataSet = fdqryLISTA_PROPOSTAS_FORN
    Left = 320
    Top = 416
  end
end
