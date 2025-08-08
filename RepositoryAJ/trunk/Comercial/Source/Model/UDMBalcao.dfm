object DMBalcao: TDMBalcao
  OldCreateOrder = False
  Height = 435
  Width = 725
  object fdtrnsBalcao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 104
    Top = 56
  end
  object fdqryLISTA_BALCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBalcao
    SQL.Strings = (
      'select '
      '    tb_balcao.blc_empresa,'
      '    tb_balcao.blc_id,'
      '    tb_balcao.blc_status,'
      '    tb_balcao.blc_dt_emissao,'
      '    tb_balcao.blc_dt_lancamento,'
      '    tb_balcao.blc_cliente,'
      '    tb_balcao.blc_nota_fiscal,'
      '    tb_balcao.blc_pdv,'
      '    tb_balcao.blc_forma_pagto,'
      '    tb_balcao.blc_usuario,'
      '    tb_balcao.blc_valor_produtos,'
      '    tb_balcao.blc_valor_desconto,'
      '    tb_balcao.blc_valor_total,'
      '    tb_balcao.blc_valor_receber_avista,'
      '    tb_balcao.blc_valor_receber_aprazo,'
      '    tb_balcao.blc_valor_recebido_dinheiro,'
      '    tb_balcao.blc_valor_recebido_cheque,'
      '    tb_balcao.blc_valor_recebido_cartao,'
      '    tb_balcao.blc_valor_total_recebido,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_balcao'
      
        '   left outer join tb_cliente on (tb_balcao.blc_empresa = tb_cli' +
        'ente.cli_empresa) and (tb_balcao.blc_cliente = tb_cliente.cli_id' +
        ')'
      'where '
      '   ('
      '      (tb_balcao.blc_empresa = :blc_empresa)'
      '   )'
      'order by tb_balcao.blc_id desc')
    Left = 104
    Top = 136
    ParamData = <
      item
        Name = 'BLC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_BALCAOBLC_EMPRESA: TIntegerField
      FieldName = 'BLC_EMPRESA'
      Origin = 'BLC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BALCAOBLC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BLC_ID'
      Origin = 'BLC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BALCAOBLC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BLC_STATUS'
      Origin = 'BLC_STATUS'
      Size = 1
    end
    object fdqryLISTA_BALCAOBLC_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'BLC_DT_EMISSAO'
      Origin = 'BLC_DT_EMISSAO'
    end
    object fdqryLISTA_BALCAOBLC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BLC_DT_LANCAMENTO'
      Origin = 'BLC_DT_LANCAMENTO'
    end
    object fdqryLISTA_BALCAOBLC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'BLC_CLIENTE'
      Origin = 'BLC_CLIENTE'
    end
    object fdqryLISTA_BALCAOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BALCAOBLC_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'BLC_NOTA_FISCAL'
      Origin = 'BLC_NOTA_FISCAL'
    end
    object fdqryLISTA_BALCAOBLC_PDV: TIntegerField
      DisplayLabel = 'C'#243'digo PDV'
      FieldName = 'BLC_PDV'
      Origin = 'BLC_PDV'
    end
    object fdqryLISTA_BALCAOBLC_FORMA_PAGTO: TIntegerField
      FieldName = 'BLC_FORMA_PAGTO'
      Origin = 'BLC_FORMA_PAGTO'
    end
    object fdqryLISTA_BALCAOBLC_USUARIO: TIntegerField
      FieldName = 'BLC_USUARIO'
      Origin = 'BLC_USUARIO'
    end
    object fdqryLISTA_BALCAOBLC_VALOR_PRODUTOS: TBCDField
      FieldName = 'BLC_VALOR_PRODUTOS'
      Origin = 'BLC_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BALCAOBLC_VALOR_DESCONTO: TBCDField
      FieldName = 'BLC_VALOR_DESCONTO'
      Origin = 'BLC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BALCAOBLC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'BLC_VALOR_TOTAL'
      Origin = 'BLC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BALCAOBLC_VALOR_RECEBER_AVISTA: TBCDField
      FieldName = 'BLC_VALOR_RECEBER_AVISTA'
      Origin = 'BLC_VALOR_RECEBER_AVISTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BALCAOBLC_VALOR_RECEBER_APRAZO: TBCDField
      FieldName = 'BLC_VALOR_RECEBER_APRAZO'
      Origin = 'BLC_VALOR_RECEBER_APRAZO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BALCAOBLC_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'BLC_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'BLC_VALOR_RECEBIDO_DINHEIRO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BALCAOBLC_VALOR_RECEBIDO_CHEQUE: TBCDField
      FieldName = 'BLC_VALOR_RECEBIDO_CHEQUE'
      Origin = 'BLC_VALOR_RECEBIDO_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BALCAOBLC_VALOR_RECEBIDO_CARTAO: TBCDField
      FieldName = 'BLC_VALOR_RECEBIDO_CARTAO'
      Origin = 'BLC_VALOR_RECEBIDO_CARTAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BALCAOBLC_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'BLC_VALOR_TOTAL_RECEBIDO'
      Origin = 'BLC_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_BALCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBalcao
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_balcao.blc_empresa,'
      '    tb_balcao.blc_id,'
      '    tb_balcao.blc_status,'
      '    tb_balcao.blc_dt_emissao,'
      '    tb_balcao.blc_dt_lancamento,'
      '    tb_balcao.blc_natureza_operacao,'
      '    tb_balcao.blc_cliente,'
      '    tb_balcao.blc_nota_fiscal,'
      '    tb_balcao.blc_pdv,'
      '    tb_balcao.blc_forma_pagto,'
      '    tb_balcao.blc_usuario,'
      '    tb_balcao.blc_valor_produtos,'
      '    tb_balcao.blc_valor_desconto,'
      '    tb_balcao.blc_valor_total,'
      '    tb_balcao.blc_valor_receber_avista,'
      '    tb_balcao.blc_valor_receber_aprazo,'
      '    tb_balcao.blc_valor_recebido_dinheiro,'
      '    tb_balcao.blc_valor_recebido_cheque,'
      '    tb_balcao.blc_valor_recebido_cartao,'
      '    tb_balcao.blc_valor_total_recebido'
      'from tb_balcao'
      
        '   left outer join tb_cliente on (tb_balcao.blc_empresa = tb_cli' +
        'ente.cli_empresa) and (tb_balcao.blc_cliente = tb_cliente.cli_id' +
        ')'
      'where '
      '   ('
      '      (tb_balcao.blc_empresa = :blc_empresa)'
      '   and '
      '      (tb_balcao.blc_id = :blc_id)'
      '   )')
    Left = 288
    Top = 136
    ParamData = <
      item
        Name = 'BLC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BLC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BALCAOCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryTB_BALCAOBLC_EMPRESA: TIntegerField
      FieldName = 'BLC_EMPRESA'
      Origin = 'BLC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BALCAOBLC_ID: TIntegerField
      FieldName = 'BLC_ID'
      Origin = 'BLC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BALCAOBLC_STATUS: TStringField
      FieldName = 'BLC_STATUS'
      Origin = 'BLC_STATUS'
      Size = 1
    end
    object fdqryTB_BALCAOBLC_DT_EMISSAO: TDateField
      FieldName = 'BLC_DT_EMISSAO'
      Origin = 'BLC_DT_EMISSAO'
    end
    object fdqryTB_BALCAOBLC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BLC_DT_LANCAMENTO'
      Origin = 'BLC_DT_LANCAMENTO'
    end
    object fdqryTB_BALCAOBLC_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'BLC_NATUREZA_OPERACAO'
      Origin = 'BLC_NATUREZA_OPERACAO'
    end
    object fdqryTB_BALCAOBLC_CLIENTE: TIntegerField
      FieldName = 'BLC_CLIENTE'
      Origin = 'BLC_CLIENTE'
    end
    object fdqryTB_BALCAOBLC_NOTA_FISCAL: TIntegerField
      FieldName = 'BLC_NOTA_FISCAL'
      Origin = 'BLC_NOTA_FISCAL'
    end
    object fdqryTB_BALCAOBLC_PDV: TIntegerField
      FieldName = 'BLC_PDV'
      Origin = 'BLC_PDV'
    end
    object fdqryTB_BALCAOBLC_FORMA_PAGTO: TIntegerField
      FieldName = 'BLC_FORMA_PAGTO'
      Origin = 'BLC_FORMA_PAGTO'
    end
    object fdqryTB_BALCAOBLC_USUARIO: TIntegerField
      FieldName = 'BLC_USUARIO'
      Origin = 'BLC_USUARIO'
    end
    object fdqryTB_BALCAOBLC_VALOR_PRODUTOS: TBCDField
      FieldName = 'BLC_VALOR_PRODUTOS'
      Origin = 'BLC_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BALCAOBLC_VALOR_DESCONTO: TBCDField
      FieldName = 'BLC_VALOR_DESCONTO'
      Origin = 'BLC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BALCAOBLC_VALOR_TOTAL: TBCDField
      FieldName = 'BLC_VALOR_TOTAL'
      Origin = 'BLC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BALCAOBLC_VALOR_RECEBER_AVISTA: TBCDField
      FieldName = 'BLC_VALOR_RECEBER_AVISTA'
      Origin = 'BLC_VALOR_RECEBER_AVISTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BALCAOBLC_VALOR_RECEBER_APRAZO: TBCDField
      FieldName = 'BLC_VALOR_RECEBER_APRAZO'
      Origin = 'BLC_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BALCAOBLC_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'BLC_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'BLC_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BALCAOBLC_VALOR_RECEBIDO_CHEQUE: TBCDField
      FieldName = 'BLC_VALOR_RECEBIDO_CHEQUE'
      Origin = 'BLC_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BALCAOBLC_VALOR_RECEBIDO_CARTAO: TBCDField
      FieldName = 'BLC_VALOR_RECEBIDO_CARTAO'
      Origin = 'BLC_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BALCAOBLC_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'BLC_VALOR_TOTAL_RECEBIDO'
      Origin = 'BLC_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_BALCAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBalcao
    SQL.Strings = (
      'select '
      '    tb_balcao_item.blci_empresa,'
      '    tb_balcao_item.blci_balcao,'
      '    tb_balcao_item.blci_sequencia,'
      '    tb_balcao_item.blci_produto,'
      '    tb_balcao_item.blci_quantidade,'
      '    tb_balcao_item.blci_unidade,'
      '    tb_balcao_item.blci_valor_unitario,'
      '    tb_balcao_item.blci_valor_sub_total,'
      '    tb_balcao_item.blci_valor_desconto,'
      '    tb_balcao_item.blci_valor_total,'
      '    tb_produto.prd_cod_atacado,'
      '    tb_produto.prd_cod_barras,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_descricao_reduzida'
      'from tb_balcao_item'
      
        '   left outer join tb_produto on (tb_balcao_item.blci_empresa = ' +
        'tb_produto.prd_empresa) and (tb_balcao_item.blci_produto = tb_pr' +
        'oduto.prd_id)'
      'where '
      '   ('
      '      (tb_balcao_item.blci_empresa = :blci_empresa)'
      '   and '
      '      (tb_balcao_item.blci_balcao = :blci_balcao)'
      '   )'
      'order by tb_balcao_item.blci_sequencia ')
    Left = 104
    Top = 280
    ParamData = <
      item
        Name = 'BLCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BLCI_BALCAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BALCAO_ITEMBLCI_EMPRESA: TIntegerField
      FieldName = 'BLCI_EMPRESA'
      Origin = 'BLCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BALCAO_ITEMBLCI_BALCAO: TIntegerField
      FieldName = 'BLCI_BALCAO'
      Origin = 'BLCI_BALCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BALCAO_ITEMBLCI_SEQUENCIA: TIntegerField
      FieldName = 'BLCI_SEQUENCIA'
      Origin = 'BLCI_SEQUENCIA'
    end
    object fdqryLISTA_BALCAO_ITEMBLCI_PRODUTO: TIntegerField
      FieldName = 'BLCI_PRODUTO'
      Origin = 'BLCI_PRODUTO'
    end
    object fdqryLISTA_BALCAO_ITEMBLCI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'BLCI_QUANTIDADE'
      Origin = 'BLCI_QUANTIDADE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_BALCAO_ITEMBLCI_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'BLCI_UNIDADE'
      Origin = 'BLCI_UNIDADE'
      Size = 4
    end
    object fdqryLISTA_BALCAO_ITEMBLCI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'BLCI_VALOR_UNITARIO'
      Origin = 'BLCI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_BALCAO_ITEMBLCI_VALOR_SUB_TOTAL: TBCDField
      FieldName = 'BLCI_VALOR_SUB_TOTAL'
      Origin = 'BLCI_VALOR_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BALCAO_ITEMBLCI_VALOR_DESCONTO: TBCDField
      FieldName = 'BLCI_VALOR_DESCONTO'
      Origin = 'BLCI_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BALCAO_ITEMBLCI_VALOR_TOTAL: TBCDField
      FieldName = 'BLCI_VALOR_TOTAL'
      Origin = 'BLCI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BALCAO_ITEMPRD_COD_ATACADO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BALCAO_ITEMPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BALCAO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BALCAO_ITEMPRD_DESCRICAO_REDUZIDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO_REDUZIDA'
      Origin = 'PRD_DESCRICAO_REDUZIDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_BALCAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBalcao
    SQL.Strings = (
      'select '
      '    tb_balcao_item.blci_empresa,'
      '    tb_balcao_item.blci_balcao,'
      '    tb_balcao_item.blci_sequencia,'
      '    tb_balcao_item.blci_produto,'
      '    tb_balcao_item.blci_quantidade,'
      '    tb_balcao_item.blci_unidade,'
      '    tb_balcao_item.blci_valor_unitario,'
      '    tb_balcao_item.blci_valor_sub_total,'
      '    tb_balcao_item.blci_valor_desconto,'
      '    tb_balcao_item.blci_valor_total'
      'from tb_balcao_item'
      'where '
      '   ('
      '      (tb_balcao_item.blci_empresa = :blci_empresa)'
      '   and '
      '      (tb_balcao_item.blci_balcao = :blci_balcao)'
      '   and '
      '      (tb_balcao_item.blci_sequencia = :blci_sequencia)'
      '   )')
    Left = 288
    Top = 280
    ParamData = <
      item
        Name = 'BLCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BLCI_BALCAO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'BLCI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BALCAO_ITEMBLCI_EMPRESA: TIntegerField
      FieldName = 'BLCI_EMPRESA'
      Origin = 'BLCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BALCAO_ITEMBLCI_BALCAO: TIntegerField
      FieldName = 'BLCI_BALCAO'
      Origin = 'BLCI_BALCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BALCAO_ITEMBLCI_SEQUENCIA: TIntegerField
      FieldName = 'BLCI_SEQUENCIA'
      Origin = 'BLCI_SEQUENCIA'
    end
    object fdqryTB_BALCAO_ITEMBLCI_PRODUTO: TIntegerField
      FieldName = 'BLCI_PRODUTO'
      Origin = 'BLCI_PRODUTO'
    end
    object fdqryTB_BALCAO_ITEMBLCI_QUANTIDADE: TFMTBCDField
      FieldName = 'BLCI_QUANTIDADE'
      Origin = 'BLCI_QUANTIDADE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdqryTB_BALCAO_ITEMBLCI_UNIDADE: TStringField
      FieldName = 'BLCI_UNIDADE'
      Origin = 'BLCI_UNIDADE'
      Size = 4
    end
    object fdqryTB_BALCAO_ITEMBLCI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'BLCI_VALOR_UNITARIO'
      Origin = 'BLCI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 10
    end
    object fdqryTB_BALCAO_ITEMBLCI_VALOR_SUB_TOTAL: TBCDField
      FieldName = 'BLCI_VALOR_SUB_TOTAL'
      Origin = 'BLCI_VALOR_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BALCAO_ITEMBLCI_VALOR_DESCONTO: TBCDField
      FieldName = 'BLCI_VALOR_DESCONTO'
      Origin = 'BLCI_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BALCAO_ITEMBLCI_VALOR_TOTAL: TBCDField
      FieldName = 'BLCI_VALOR_TOTAL'
      Origin = 'BLCI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_BALCAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BALCAO
    Left = 104
    Top = 200
  end
  object dsTB_BALCAO: TDataSource
    DataSet = fdqryTB_BALCAO
    Left = 288
    Top = 200
  end
  object dsLISTA_BALCAO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BALCAO_ITEM
    Left = 104
    Top = 328
  end
  object dsTB_BALCAO_ITEM: TDataSource
    DataSet = fdqryTB_BALCAO_ITEM
    Left = 288
    Top = 328
  end
end
