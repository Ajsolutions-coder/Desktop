object DMExportaClienteTXT: TDMExportaClienteTXT
  OldCreateOrder = False
  Height = 314
  Width = 500
  object fdtrnsExportaClienteTXT: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 48
  end
  object fdqryLISTA_ExportaClienteTXT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportaClienteTXT
    SQL.Strings = (
      'select '
      '    tb_exporta_cliente_txt.ctxt_empresa,'
      '    tb_exporta_cliente_txt.ctxt_id,'
      '    tb_exporta_cliente_txt.ctxt_usuario,'
      '    tb_exporta_cliente_txt.ctxt_emissao,'
      '    tb_exporta_cliente_txt.ctxt_hora'
      ''
      'from tb_exporta_cliente_txt'
      ''
      'where '
      '   ('
      '      (tb_exporta_cliente_txt.ctxt_empresa = :ctxt_empresa)'
      '   )'
      ''
      '   order by tb_exporta_cliente_txt.ctxt_id desc')
    Left = 80
    Top = 112
    ParamData = <
      item
        Name = 'CTXT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_ExportaClienteTXTCTXT_EMPRESA: TIntegerField
      FieldName = 'CTXT_EMPRESA'
      Origin = 'CTXT_EMPRESA'
      Required = True
    end
    object fdqryLISTA_ExportaClienteTXTCTXT_ID: TIntegerField
      FieldName = 'CTXT_ID'
      Origin = 'CTXT_ID'
      Required = True
    end
    object fdqryLISTA_ExportaClienteTXTCTXT_USUARIO: TIntegerField
      FieldName = 'CTXT_USUARIO'
      Origin = 'CTXT_USUARIO'
    end
    object fdqryLISTA_ExportaClienteTXTCTXT_EMISSAO: TDateField
      FieldName = 'CTXT_EMISSAO'
      Origin = 'CTXT_EMISSAO'
    end
    object fdqryLISTA_ExportaClienteTXTCTXT_HORA: TTimeField
      FieldName = 'CTXT_HORA'
      Origin = 'CTXT_HORA'
    end
  end
  object fdqryTB_EXPORTA_CLIENTE_TXT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportaClienteTXT
    SQL.Strings = (
      'select '
      '    tb_exporta_cliente_txt.ctxt_empresa,'
      '    tb_exporta_cliente_txt.ctxt_id,'
      '    tb_exporta_cliente_txt.ctxt_usuario,'
      '    tb_exporta_cliente_txt.ctxt_emissao,'
      '    tb_exporta_cliente_txt.ctxt_hora'
      ''
      'from tb_exporta_cliente_txt'
      ''
      'where '
      '  '
      '   ('
      '      (tb_exporta_cliente_txt.ctxt_empresa = :ctxt_empresa)'
      '   and '
      '      (tb_exporta_cliente_txt.ctxt_id = :ctxt_id)'
      '   )'
      ''
      '   order by tb_exporta_cliente_txt.ctxt_id desc')
    Left = 280
    Top = 112
    ParamData = <
      item
        Name = 'CTXT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CTXT_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_EXPORTA_CLIENTE_TXTCTXT_EMPRESA: TIntegerField
      FieldName = 'CTXT_EMPRESA'
      Origin = 'CTXT_EMPRESA'
      Required = True
    end
    object fdqryTB_EXPORTA_CLIENTE_TXTCTXT_ID: TIntegerField
      FieldName = 'CTXT_ID'
      Origin = 'CTXT_ID'
      Required = True
    end
    object fdqryTB_EXPORTA_CLIENTE_TXTCTXT_USUARIO: TIntegerField
      FieldName = 'CTXT_USUARIO'
      Origin = 'CTXT_USUARIO'
    end
    object fdqryTB_EXPORTA_CLIENTE_TXTCTXT_EMISSAO: TDateField
      FieldName = 'CTXT_EMISSAO'
      Origin = 'CTXT_EMISSAO'
    end
    object fdqryTB_EXPORTA_CLIENTE_TXTCTXT_HORA: TTimeField
      FieldName = 'CTXT_HORA'
      Origin = 'CTXT_HORA'
    end
  end
  object dsLISTA_ExportaClienteTXT: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ExportaClienteTXT
    Left = 80
    Top = 172
  end
  object dsTB_EXPORTA_CLIENTE_TXT: TDataSource
    DataSet = fdqryTB_EXPORTA_CLIENTE_TXT
    Left = 280
    Top = 172
  end
end
