object DMAuditoriaTablet: TDMAuditoriaTablet
  OldCreateOrder = False
  Height = 392
  Width = 906
  object fdtrnsAuditoriaTablet: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_AUDITORIA_TABLET: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAuditoriaTablet
    SQL.Strings = (
      'select '
      '    tb_auditoria_tablet.aut_empresa,'
      '    tb_auditoria_tablet.aut_id,'
      '    tb_auditoria_tablet.aut_dt_sincronimo,'
      '    tb_auditoria_tablet.aut_vendedor,'
      '    tb_auditoria_tablet.aut_status,'
      '    tb_auditoria_tablet.aut_mensagem,'
      '    tb_vendedor.vdr_fantasia_apelido'
      'from tb_auditoria_tablet'
      
        '   left outer join tb_vendedor on (tb_auditoria_tablet.aut_empre' +
        'sa = tb_vendedor.vdr_empresa) and (tb_auditoria_tablet.aut_vende' +
        'dor = tb_vendedor.vdr_id)'
      'where '
      '   ('
      '      (tb_vendedor.vdr_empresa = :vdr_empresa)'
      '   )')
    Left = 80
    Top = 96
    ParamData = <
      item
        Name = 'VDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_AUDITORIA_TABLETAUT_EMPRESA: TIntegerField
      FieldName = 'AUT_EMPRESA'
      Origin = 'AUT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_AUDITORIA_TABLETAUT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'AUT_ID'
      Origin = 'AUT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_AUDITORIA_TABLETAUT_DT_SINCRONIMO: TSQLTimeStampField
      DisplayLabel = 'Dt. Sincronismo'
      FieldName = 'AUT_DT_SINCRONIMO'
      Origin = 'AUT_DT_SINCRONIMO'
    end
    object fdqryLISTA_AUDITORIA_TABLETAUT_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'AUT_VENDEDOR'
      Origin = 'AUT_VENDEDOR'
    end
    object fdqryLISTA_AUDITORIA_TABLETAUT_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'AUT_STATUS'
      Origin = 'AUT_STATUS'
      Size = 10
    end
    object fdqryLISTA_AUDITORIA_TABLETAUT_MENSAGEM: TStringField
      DisplayLabel = 'Mensagem'
      FieldName = 'AUT_MENSAGEM'
      Origin = 'AUT_MENSAGEM'
      Size = 255
    end
    object fdqryLISTA_AUDITORIA_TABLETVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_AUDITORIA_TABLET: TDataSource
    DataSet = fdqryLISTA_AUDITORIA_TABLET
    Left = 80
    Top = 152
  end
end
