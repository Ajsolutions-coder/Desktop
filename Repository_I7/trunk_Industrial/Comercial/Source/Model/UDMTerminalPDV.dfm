object DMTerminalPDV: TDMTerminalPDV
  OldCreateOrder = False
  Height = 255
  Width = 506
  object fdtrnsTerminalPDV: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 24
  end
  object fdqryLISTA_TERMINA_PDV: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTerminalPDV
    SQL.Strings = (
      'select '
      '    tb_terminal_pdv.tpdv_empresa,'
      '    tb_terminal_pdv.tpdv_id,'
      '    tb_terminal_pdv.tpdv_nome,'
      '    tb_terminal_pdv.tpdv_ip,'
      '    tb_terminal_pdv.tpdv_caminho,'
      '    tb_terminal_pdv.tpdv_status_sincronizacao'
      'from tb_terminal_pdv'
      'where '
      '   ('
      '      (tb_terminal_pdv.tpdv_empresa = :tpdv_empresa)'
      '   )'
      'order by tb_terminal_pdv.tpdv_id ')
    Left = 88
    Top = 96
    ParamData = <
      item
        Name = 'TPDV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_TERMINA_PDVTPDV_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'TPDV_EMPRESA'
      Origin = 'TPDV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TERMINA_PDVTPDV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TPDV_ID'
      Origin = 'TPDV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TERMINA_PDVTPDV_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'TPDV_NOME'
      Origin = 'TPDV_NOME'
      Size = 50
    end
    object fdqryLISTA_TERMINA_PDVTPDV_IP: TStringField
      DisplayLabel = 'Ip'
      FieldName = 'TPDV_IP'
      Origin = 'TPDV_IP'
    end
    object fdqryLISTA_TERMINA_PDVTPDV_CAMINHO: TStringField
      DisplayLabel = 'Caminho'
      FieldName = 'TPDV_CAMINHO'
      Origin = 'TPDV_CAMINHO'
      Size = 50
    end
    object fdqryLISTA_TERMINA_PDVTPDV_STATUS_SINCRONIZACAO: TStringField
      DisplayLabel = 'Status'
      FieldName = 'TPDV_STATUS_SINCRONIZACAO'
      Origin = 'TPDV_STATUS_SINCRONIZACAO'
      Size = 1
    end
  end
  object fdqryTB_TERMINAL_PDV: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTerminalPDV
    SQL.Strings = (
      'select '
      '    tb_terminal_pdv.tpdv_empresa,'
      '    tb_terminal_pdv.tpdv_id,'
      '    tb_terminal_pdv.tpdv_nome,'
      '    tb_terminal_pdv.tpdv_ip,'
      '    tb_terminal_pdv.tpdv_caminho,'
      '    tb_terminal_pdv.tpdv_status_sincronizacao'
      'from tb_terminal_pdv'
      'where '
      '   ('
      '      (tb_terminal_pdv.tpdv_empresa = :tpdv_empresa)'
      '   and '
      '      (tb_terminal_pdv.tpdv_id = :tpdv_id)'
      '   )'
      'order by tb_terminal_pdv.tpdv_id desc')
    Left = 232
    Top = 96
    ParamData = <
      item
        Name = 'TPDV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TPDV_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_TERMINAL_PDVTPDV_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'TPDV_EMPRESA'
      Origin = 'TPDV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TERMINAL_PDVTPDV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TPDV_ID'
      Origin = 'TPDV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TERMINAL_PDVTPDV_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'TPDV_NOME'
      Origin = 'TPDV_NOME'
      Size = 50
    end
    object fdqryTB_TERMINAL_PDVTPDV_IP: TStringField
      DisplayLabel = 'IP'
      FieldName = 'TPDV_IP'
      Origin = 'TPDV_IP'
    end
    object fdqryTB_TERMINAL_PDVTPDV_CAMINHO: TStringField
      DisplayLabel = 'Caminho'
      FieldName = 'TPDV_CAMINHO'
      Origin = 'TPDV_CAMINHO'
      Size = 50
    end
    object fdqryTB_TERMINAL_PDVTPDV_STATUS_SINCRONIZACAO: TStringField
      FieldName = 'TPDV_STATUS_SINCRONIZACAO'
      Origin = 'TPDV_STATUS_SINCRONIZACAO'
      Size = 1
    end
  end
  object dsLISTA_TERMINAL_PDV: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_TERMINA_PDV
    Left = 88
    Top = 156
  end
  object dsTB_TERMINAL_PDV: TDataSource
    DataSet = fdqryTB_TERMINAL_PDV
    Left = 232
    Top = 160
  end
end
