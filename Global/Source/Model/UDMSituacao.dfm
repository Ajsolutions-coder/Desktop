object DMSituacao: TDMSituacao
  Height = 530
  Width = 991
  object fdtrnsSituacao: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryTB_SITUACAO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSituacao
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_situacao.*'
      'from tb_situacao'
      'where '
      '   ('
      '      (tb_situacao.sit_id = :sit_id)'
      '   )')
    Left = 96
    Top = 104
    ParamData = <
      item
        Name = 'SIT_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_SITUACAOSIT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'SIT_ID'
      Origin = 'SIT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SITUACAOSIT_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'SIT_EMPRESA'
      Origin = 'SIT_EMPRESA'
    end
    object fdqryTB_SITUACAOSIT_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'SIT_DESCRICAO'
      Origin = 'SIT_DESCRICAO'
      Size = 100
    end
    object fdqryTB_SITUACAOSIT_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'SIT_STATUS'
      Origin = 'SIT_STATUS'
      Size = 1
    end
    object fdqryTB_SITUACAOSIT_COR: TStringField
      DisplayLabel = 'Cor'
      FieldName = 'SIT_COR'
      Origin = 'SIT_COR'
    end
    object fdqryTB_SITUACAOSIT_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'SIT_OBSERVACAO'
      Origin = 'SIT_OBSERVACAO'
    end
    object fdqryTB_SITUACAOSIT_ARQUIVO_IMP: TStringField
      DisplayLabel = 'Impress'#227'o'
      FieldName = 'SIT_ARQUIVO_IMP'
      Origin = 'SIT_ARQUIVO_IMP'
    end
    object fdqryTB_SITUACAOSIT_WHATSUP: TStringField
      DisplayLabel = 'Enviar msg whatsapp cliente'
      FieldName = 'SIT_WHATSUP'
      Origin = 'SIT_WHATSUP'
      Size = 1
    end
    object fdqryTB_SITUACAOSIT_PEDIDO_COMPRA: TStringField
      FieldName = 'SIT_PEDIDO_COMPRA'
      Origin = 'SIT_PEDIDO_COMPRA'
      Size = 1
    end
  end
  object dsTB_SITUACAO: TDataSource
    DataSet = fdqryTB_SITUACAO
    Left = 96
    Top = 152
  end
  object fdqryPESQUISA_SITUACAO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSituacao
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_situacao.sit_id,'
      '    tb_situacao.sit_empresa,'
      '    tb_situacao.sit_descricao,'
      '    tb_situacao.sit_status,'
      '    tb_situacao.sit_cor,'
      '    tb_situacao.sit_usar_op,'
      '    tb_situacao.sit_usar_os,'
      '    tb_situacao.sit_almoxarifado,'
      '    tb_situacao.sit_pedido_compra,'
      '    tb_situacao.sit_observacao,'
      '    tb_situacao.sit_arquivo_imp,'
      '    relatorioarquivo.nome'
      'from tb_situacao'
      
        '   left outer join relatorioarquivo on (tb_situacao.sit_arquivo_' +
        'imp = relatorioarquivo.cdarquivo)'
      'order by tb_situacao.sit_descricao')
    Left = 368
    Top = 104
    object fdqryPESQUISA_SITUACAOSIT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'SIT_ID'
      Origin = 'SIT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_SITUACAOSIT_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'SIT_DESCRICAO'
      Origin = 'SIT_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_SITUACAOSIT_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'SIT_STATUS'
      Origin = 'SIT_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_SITUACAOSIT_COR: TStringField
      DisplayLabel = 'Cor'
      FieldName = 'SIT_COR'
      Origin = 'SIT_COR'
    end
    object fdqryPESQUISA_SITUACAOSIT_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'SIT_OBSERVACAO'
      Origin = 'SIT_OBSERVACAO'
    end
    object fdqryPESQUISA_SITUACAONOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Impress'#227'o'
      FieldName = 'NOME'
      Origin = 'NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqryPESQUISA_SITUACAOSIT_ARQUIVO_IMP: TStringField
      DisplayLabel = 'Impress'#227'o'
      FieldName = 'SIT_ARQUIVO_IMP'
      Origin = 'SIT_ARQUIVO_IMP'
    end
    object fdqryPESQUISA_SITUACAOSIT_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'SIT_EMPRESA'
      Origin = 'SIT_EMPRESA'
      Visible = False
    end
    object fdqryPESQUISA_SITUACAOSIT_PEDIDO_COMPRA: TStringField
      DisplayLabel = 'Usar PC'
      FieldName = 'SIT_PEDIDO_COMPRA'
      Origin = 'SIT_PEDIDO_COMPRA'
      Size = 1
    end
  end
  object dsPESQUISA_SITUACAO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_SITUACAO
    Left = 368
    Top = 152
  end
  object fdqryLISTA_SITUACAO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSituacao
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_situacao.*,'
      '    relatorioarquivo.nome'
      'from tb_situacao'
      
        '   left outer join relatorioarquivo on (tb_situacao.sit_arquivo_' +
        'imp = relatorioarquivo.cdarquivo)'
      'order by tb_situacao.sit_descricao')
    Left = 224
    Top = 104
    object fdqryLISTA_SITUACAOSIT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'SIT_ID'
      Origin = 'SIT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SITUACAOSIT_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'SIT_EMPRESA'
      Origin = 'SIT_EMPRESA'
    end
    object fdqryLISTA_SITUACAOSIT_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'SIT_DESCRICAO'
      Origin = 'SIT_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_SITUACAOSIT_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'SIT_STATUS'
      Origin = 'SIT_STATUS'
      Size = 1
    end
    object fdqryLISTA_SITUACAOSIT_COR: TStringField
      DisplayLabel = 'Cor'
      FieldName = 'SIT_COR'
      Origin = 'SIT_COR'
    end
    object fdqryLISTA_SITUACAOSIT_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'SIT_OBSERVACAO'
      Origin = 'SIT_OBSERVACAO'
    end
    object fdqryLISTA_SITUACAOSIT_ARQUIVO_IMP: TStringField
      DisplayLabel = 'Impress'#227'o'
      FieldName = 'SIT_ARQUIVO_IMP'
      Origin = 'SIT_ARQUIVO_IMP'
    end
    object fdqryLISTA_SITUACAONOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Impress'#227'o'
      FieldName = 'NOME'
      Origin = 'NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqryLISTA_SITUACAOSIT_WHATSUP: TStringField
      DisplayLabel = 'Enviar msg whatsapp cliente'
      FieldName = 'SIT_WHATSUP'
      Origin = 'SIT_WHATSUP'
      Size = 1
    end
    object fdqryLISTA_SITUACAOSIT_PEDIDO_COMPRA: TStringField
      DisplayLabel = 'Utilizar em Pedido de Compra'
      FieldName = 'SIT_PEDIDO_COMPRA'
      Origin = 'SIT_PEDIDO_COMPRA'
      Size = 1
    end
  end
  object dsLISTA_SITUACAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_SITUACAO
    Left = 224
    Top = 152
  end
end
