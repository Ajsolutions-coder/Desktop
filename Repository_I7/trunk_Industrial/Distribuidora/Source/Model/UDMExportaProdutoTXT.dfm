object DMExportaProdutoTXT: TDMExportaProdutoTXT
  OldCreateOrder = False
  Height = 355
  Width = 637
  object fdtrnsExportaProdutoTXT: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 48
  end
  object fdqryLISTA_ExportaProdutoTXT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportaProdutoTXT
    SQL.Strings = (
      'select '
      '    tb_exporta_produto_txt.ptxt_empresa,'
      '    tb_exporta_produto_txt.ptxt_id,'
      '    tb_exporta_produto_txt.ptxt_usuario,'
      '    tb_exporta_produto_txt.ptxt_emissao,'
      '    tb_exporta_produto_txt.ptxt_hora'
      ''
      'from tb_exporta_produto_txt'
      ''
      'where '
      '   ('
      '      (tb_exporta_produto_txt.ptxt_empresa = :ptxt_empresa)'
      '   )'
      ''
      '   order by tb_exporta_produto_txt.ptxt_id desc')
    Left = 80
    Top = 112
    ParamData = <
      item
        Name = 'PTXT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_ExportaProdutoTXTPTXT_EMPRESA: TIntegerField
      FieldName = 'PTXT_EMPRESA'
      Origin = 'PTXT_EMPRESA'
      Required = True
    end
    object fdqryLISTA_ExportaProdutoTXTPTXT_ID: TIntegerField
      FieldName = 'PTXT_ID'
      Origin = 'PTXT_ID'
      Required = True
    end
    object fdqryLISTA_ExportaProdutoTXTPTXT_USUARIO: TIntegerField
      FieldName = 'PTXT_USUARIO'
      Origin = 'PTXT_USUARIO'
    end
    object fdqryLISTA_ExportaProdutoTXTPTXT_EMISSAO: TDateField
      FieldName = 'PTXT_EMISSAO'
      Origin = 'PTXT_EMISSAO'
    end
    object fdqryLISTA_ExportaProdutoTXTPTXT_HORA: TTimeField
      FieldName = 'PTXT_HORA'
      Origin = 'PTXT_HORA'
    end
  end
  object fdqryTB_EXPORTA_PRODUTO_TXT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsExportaProdutoTXT
    SQL.Strings = (
      'select '
      '    tb_exporta_produto_txt.ptxt_empresa,'
      '    tb_exporta_produto_txt.ptxt_id,'
      '    tb_exporta_produto_txt.ptxt_usuario,'
      '    tb_exporta_produto_txt.ptxt_emissao,'
      '    tb_exporta_produto_txt.ptxt_hora'
      ''
      'from tb_exporta_produto_txt'
      ''
      'where '
      '  '
      '   ('
      '      ((tb_exporta_produto_txt.ptxt_empresa = :ptxt_empresa))'
      '   and '
      '      (tb_exporta_produto_txt.ptxt_id = :ptxt_id)'
      '   )'
      ''
      '   order by tb_exporta_produto_txt.ptxt_id desc')
    Left = 280
    Top = 112
    ParamData = <
      item
        Name = 'PTXT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PTXT_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_EXPORTA_PRODUTO_TXTPTXT_EMPRESA: TIntegerField
      FieldName = 'PTXT_EMPRESA'
      Origin = 'PTXT_EMPRESA'
      Required = True
    end
    object fdqryTB_EXPORTA_PRODUTO_TXTPTXT_ID: TIntegerField
      FieldName = 'PTXT_ID'
      Origin = 'PTXT_ID'
      Required = True
    end
    object fdqryTB_EXPORTA_PRODUTO_TXTPTXT_USUARIO: TIntegerField
      FieldName = 'PTXT_USUARIO'
      Origin = 'PTXT_USUARIO'
    end
    object fdqryTB_EXPORTA_PRODUTO_TXTPTXT_EMISSAO: TDateField
      FieldName = 'PTXT_EMISSAO'
      Origin = 'PTXT_EMISSAO'
    end
    object fdqryTB_EXPORTA_PRODUTO_TXTPTXT_HORA: TTimeField
      FieldName = 'PTXT_HORA'
      Origin = 'PTXT_HORA'
    end
  end
  object dsLISTA_ExportaProdutoTXT: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ExportaProdutoTXT
    Left = 80
    Top = 172
  end
  object dsTB_EXPORTA_PRODUTO_TXT: TDataSource
    DataSet = fdqryTB_EXPORTA_PRODUTO_TXT
    Left = 280
    Top = 172
  end
end
