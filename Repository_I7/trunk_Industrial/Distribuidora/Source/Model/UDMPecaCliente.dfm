object DMPecaCliente: TDMPecaCliente
  OldCreateOrder = False
  Height = 315
  Width = 689
  object fdtrnsPecas: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 32
  end
  object fdqryTB_PECA_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPecas
    SQL.Strings = (
      'select '
      '    tb_peca_cliente.pca_empresa,'
      '    tb_peca_cliente.pca_id,'
      '    tb_peca_cliente.pca_sequencia,'
      '    tb_peca_cliente.pca_status,'
      '    tb_peca_cliente.pca_produto,'
      '    tb_peca_cliente.pca_cliente,'
      '    tb_peca_cliente.pca_descricao,'
      '    tb_peca_cliente.pca_numero_serie,'
      '    tb_peca_cliente.pca_qte_ocorrencias,'
      '    tb_peca_cliente.pca_numero_max,'
      '    tb_peca_cliente.pca_dt_primeira_oc,'
      '    tb_peca_cliente.pca_dt_ult_oc,'
      '    tb_peca_cliente.pca_observacao'
      'from tb_peca_cliente'
      'where '
      '   ('
      '      (tb_peca_cliente.pca_empresa = :pca_empresa)'
      '   and '
      '      (tb_peca_cliente.pca_id = :pca_id)'
      '   )')
    Left = 96
    Top = 104
    ParamData = <
      item
        Name = 'PCA_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PECA_CLIENTEPCA_EMPRESA: TIntegerField
      FieldName = 'PCA_EMPRESA'
      Origin = 'PCA_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PECA_CLIENTEPCA_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PCA_ID'
      Origin = 'PCA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PECA_CLIENTEPCA_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PCA_SEQUENCIA'
      Origin = 'PCA_SEQUENCIA'
    end
    object fdqryTB_PECA_CLIENTEPCA_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PCA_STATUS'
      Origin = 'PCA_STATUS'
      Size = 1
    end
    object fdqryTB_PECA_CLIENTEPCA_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PCA_PRODUTO'
      Origin = 'PCA_PRODUTO'
    end
    object fdqryTB_PECA_CLIENTEPCA_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PCA_CLIENTE'
      Origin = 'PCA_CLIENTE'
    end
    object fdqryTB_PECA_CLIENTEPCA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PCA_DESCRICAO'
      Origin = 'PCA_DESCRICAO'
      Size = 100
    end
    object fdqryTB_PECA_CLIENTEPCA_NUMERO_SERIE: TStringField
      DisplayLabel = 'N'#250'mero S'#233'rie'
      FieldName = 'PCA_NUMERO_SERIE'
      Origin = 'PCA_NUMERO_SERIE'
      Size = 50
    end
    object fdqryTB_PECA_CLIENTEPCA_QTE_OCORRENCIAS: TIntegerField
      DisplayLabel = 'Qtde Ocorr'#234'ncias'
      FieldName = 'PCA_QTE_OCORRENCIAS'
      Origin = 'PCA_QTE_OCORRENCIAS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_PECA_CLIENTEPCA_NUMERO_MAX: TIntegerField
      DisplayLabel = 'M'#225'ximo Ocorr'#234'ncias'
      FieldName = 'PCA_NUMERO_MAX'
      Origin = 'PCA_NUMERO_MAX'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_PECA_CLIENTEPCA_DT_PRIMEIRA_OC: TDateField
      DisplayLabel = 'Primeira Ocorr'#234'ncia'
      FieldName = 'PCA_DT_PRIMEIRA_OC'
      Origin = 'PCA_DT_PRIMEIRA_OC'
    end
    object fdqryTB_PECA_CLIENTEPCA_DT_ULT_OC: TDateField
      DisplayLabel = #218'ltima Ocorr'#234'ncia'
      FieldName = 'PCA_DT_ULT_OC'
      Origin = 'PCA_DT_ULT_OC'
    end
    object fdqryTB_PECA_CLIENTEPCA_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PCA_OBSERVACAO'
      Origin = 'PCA_OBSERVACAO'
      Size = 2000
    end
  end
  object fdqryLISTA_PECA_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPecas
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_produto.prd_descricao,'
      '    tb_peca_cliente.pca_empresa,'
      '    tb_peca_cliente.pca_id,'
      '    tb_peca_cliente.pca_sequencia,'
      '    tb_peca_cliente.pca_status,'
      '    tb_peca_cliente.pca_produto,'
      '    tb_peca_cliente.pca_cliente,'
      '    tb_peca_cliente.pca_descricao,'
      '    tb_peca_cliente.pca_numero_serie,'
      '    tb_peca_cliente.pca_qte_ocorrencias,'
      '    tb_peca_cliente.pca_numero_max,'
      '    tb_peca_cliente.pca_dt_primeira_oc,'
      '    tb_peca_cliente.pca_dt_ult_oc'
      'from tb_peca_cliente'
      
        '   left outer join tb_produto on (tb_peca_cliente.pca_empresa = ' +
        'tb_produto.prd_empresa) and (tb_peca_cliente.pca_produto = tb_pr' +
        'oduto.prd_id)'
      
        '   left outer join tb_cliente on (tb_peca_cliente.pca_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_peca_cliente.pca_cliente = tb_cl' +
        'iente.cli_id)'
      'where '
      '   ('
      '      (tb_peca_cliente.pca_empresa = :pca_empresa)'
      '   )'
      
        'order by tb_cliente.cli_rsocial_nome, tb_peca_cliente.pca_sequen' +
        'cia')
    Left = 256
    Top = 104
    ParamData = <
      item
        Name = 'PCA_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PECA_CLIENTEPCA_EMPRESA: TIntegerField
      FieldName = 'PCA_EMPRESA'
      Origin = 'PCA_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PECA_CLIENTEPCA_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PCA_ID'
      Origin = 'PCA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PECA_CLIENTEPCA_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PCA_SEQUENCIA'
      Origin = 'PCA_SEQUENCIA'
    end
    object fdqryLISTA_PECA_CLIENTEPCA_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PCA_STATUS'
      Origin = 'PCA_STATUS'
      Size = 1
    end
    object fdqryLISTA_PECA_CLIENTEPCA_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PCA_PRODUTO'
      Origin = 'PCA_PRODUTO'
    end
    object fdqryLISTA_PECA_CLIENTEPCA_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PCA_CLIENTE'
      Origin = 'PCA_CLIENTE'
    end
    object fdqryLISTA_PECA_CLIENTEPCA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PCA_DESCRICAO'
      Origin = 'PCA_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PECA_CLIENTEPCA_NUMERO_SERIE: TStringField
      DisplayLabel = 'N'#250'mero S'#233'rie'
      FieldName = 'PCA_NUMERO_SERIE'
      Origin = 'PCA_NUMERO_SERIE'
      Size = 50
    end
    object fdqryLISTA_PECA_CLIENTEPCA_QTE_OCORRENCIAS: TIntegerField
      DisplayLabel = 'Qtde Ocorr'#234'ncias'
      FieldName = 'PCA_QTE_OCORRENCIAS'
      Origin = 'PCA_QTE_OCORRENCIAS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PECA_CLIENTEPCA_NUMERO_MAX: TIntegerField
      DisplayLabel = 'M'#225'ximo Ocorr'#234'ncias'
      FieldName = 'PCA_NUMERO_MAX'
      Origin = 'PCA_NUMERO_MAX'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PECA_CLIENTEPCA_DT_PRIMEIRA_OC: TDateField
      DisplayLabel = 'Primeira Ocorr'#234'ncia'
      FieldName = 'PCA_DT_PRIMEIRA_OC'
      Origin = 'PCA_DT_PRIMEIRA_OC'
    end
    object fdqryLISTA_PECA_CLIENTEPCA_DT_ULT_OC: TDateField
      DisplayLabel = #218'ltima Ocorr'#234'ncia'
      FieldName = 'PCA_DT_ULT_OC'
      Origin = 'PCA_DT_ULT_OC'
    end
    object fdqryLISTA_PECA_CLIENTECLI_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_PECA_CLIENTEPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
  end
  object dsTB_PECA_CLIENTE: TDataSource
    DataSet = fdqryTB_PECA_CLIENTE
    Left = 96
    Top = 160
  end
  object dsLISTA_PECA_CLIENTE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PECA_CLIENTE
    Left = 256
    Top = 160
  end
  object fdqryPESQUISAR_PECA_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPecas
    SQL.Strings = (
      'select '
      '    tb_peca_cliente.pca_empresa,'
      '    tb_peca_cliente.pca_id,'
      '    tb_peca_cliente.pca_sequencia,'
      '    tb_peca_cliente.pca_status,'
      '    tb_peca_cliente.pca_produto,'
      '    tb_peca_cliente.pca_cliente,'
      '    tb_peca_cliente.pca_descricao,'
      '    tb_peca_cliente.pca_numero_serie,'
      '    tb_peca_cliente.pca_qte_ocorrencias,'
      '    tb_peca_cliente.pca_numero_max,'
      '    tb_peca_cliente.pca_dt_primeira_oc,'
      '    tb_peca_cliente.pca_dt_ult_oc'
      'from tb_peca_cliente'
      'where '
      '   ('
      '      (tb_peca_cliente.pca_empresa = :pca_empresa)'
      '     and '
      '      (tb_peca_cliente.pca_status <> '#39'I'#39')'
      '     and'
      '      (tb_peca_cliente.pca_cliente = :pca_cliente)'
      '     and '
      '      (tb_peca_cliente.pca_produto = :pca_produto)'
      '   )'
      'order by tb_peca_cliente.pca_sequencia')
    Left = 424
    Top = 104
    ParamData = <
      item
        Name = 'PCA_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCA_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PCA_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISAR_PECA_CLIENTEPCA_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PCA_ID'
      Origin = 'PCA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISAR_PECA_CLIENTEPCA_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PCA_SEQUENCIA'
      Origin = 'PCA_SEQUENCIA'
    end
    object fdqryPESQUISAR_PECA_CLIENTEPCA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 40
      FieldName = 'PCA_DESCRICAO'
      Origin = 'PCA_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISAR_PECA_CLIENTEPCA_NUMERO_SERIE: TStringField
      DisplayLabel = 'Nr S'#233'rie'
      DisplayWidth = 20
      FieldName = 'PCA_NUMERO_SERIE'
      Origin = 'PCA_NUMERO_SERIE'
      Size = 50
    end
    object fdqryPESQUISAR_PECA_CLIENTEPCA_QTE_OCORRENCIAS: TIntegerField
      DisplayLabel = 'Qtde'
      DisplayWidth = 7
      FieldName = 'PCA_QTE_OCORRENCIAS'
      Origin = 'PCA_QTE_OCORRENCIAS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryPESQUISAR_PECA_CLIENTEPCA_NUMERO_MAX: TIntegerField
      DisplayLabel = 'Nr.M'#225'x.'
      DisplayWidth = 7
      FieldName = 'PCA_NUMERO_MAX'
      Origin = 'PCA_NUMERO_MAX'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryPESQUISAR_PECA_CLIENTEPCA_DT_PRIMEIRA_OC: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt.Primeira'
      FieldName = 'PCA_DT_PRIMEIRA_OC'
      Origin = 'PCA_DT_PRIMEIRA_OC'
    end
    object fdqryPESQUISAR_PECA_CLIENTEPCA_DT_ULT_OC: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt.'#218'ltima'
      FieldName = 'PCA_DT_ULT_OC'
      Origin = 'PCA_DT_ULT_OC'
    end
    object fdqryPESQUISAR_PECA_CLIENTEPCA_EMPRESA: TIntegerField
      FieldName = 'PCA_EMPRESA'
      Origin = 'PCA_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsPESQUISAR_PECA_CLIENTE: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISAR_PECA_CLIENTE
    Left = 424
    Top = 160
  end
end
