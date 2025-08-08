object DMCatalogo: TDMCatalogo
  OldCreateOrder = False
  Height = 433
  Width = 917
  object fdtrnsCatalogo: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 32
  end
  object fdqryLISTA_CATALOGO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCatalogo
    SQL.Strings = (
      'select '
      '    tb_catalogo.cat_empresa,'
      '    tb_catalogo.cat_id,'
      '    tb_catalogo.cat_descricao,'
      '    tb_catalogo.cat_dt_lancamento,'
      '    tb_catalogo.cat_usuario,'
      '    tb_catalogo.cat_status'
      'from tb_catalogo'
      'where '
      '   ('
      '      (tb_catalogo.cat_empresa = :cat_empresa)'
      '   )')
    Left = 80
    Top = 112
    ParamData = <
      item
        Name = 'CAT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CATALOGOCAT_EMPRESA: TIntegerField
      FieldName = 'CAT_EMPRESA'
      Origin = 'CAT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CATALOGOCAT_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CAT_STATUS'
      Origin = 'CAT_STATUS'
      Size = 1
    end
    object fdqryLISTA_CATALOGOCAT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CAT_ID'
      Origin = 'CAT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CATALOGOCAT_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CAT_DESCRICAO'
      Origin = 'CAT_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_CATALOGOCAT_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hora Lan'#231'amento'
      FieldName = 'CAT_DT_LANCAMENTO'
      Origin = 'CAT_DT_LANCAMENTO'
    end
    object fdqryLISTA_CATALOGOCAT_USUARIO: TIntegerField
      DisplayLabel = 'Usuario'
      FieldName = 'CAT_USUARIO'
      Origin = 'CAT_USUARIO'
    end
  end
  object fdqryTB_CATALOGO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCatalogo
    SQL.Strings = (
      'select '
      '    tb_catalogo.cat_empresa,'
      '    tb_catalogo.cat_id,'
      '    tb_catalogo.cat_descricao,'
      '    tb_catalogo.cat_dt_lancamento,'
      '    tb_catalogo.cat_usuario,'
      '    tb_catalogo.cat_status'
      'from tb_catalogo'
      'where '
      '   ('
      '      (tb_catalogo.cat_empresa = :cat_empresa)'
      '    and'
      '      (tb_catalogo.cat_id = :cat_id)'
      '   )')
    Left = 232
    Top = 112
    ParamData = <
      item
        Name = 'CAT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CAT_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CATALOGOCAT_EMPRESA: TIntegerField
      FieldName = 'CAT_EMPRESA'
      Origin = 'CAT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CATALOGOCAT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CAT_ID'
      Origin = 'CAT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CATALOGOCAT_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CAT_DESCRICAO'
      Origin = 'CAT_DESCRICAO'
      Size = 100
    end
    object fdqryTB_CATALOGOCAT_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hora Lan'#231'amento'
      FieldName = 'CAT_DT_LANCAMENTO'
      Origin = 'CAT_DT_LANCAMENTO'
    end
    object fdqryTB_CATALOGOCAT_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CAT_USUARIO'
      Origin = 'CAT_USUARIO'
    end
    object fdqryTB_CATALOGOCAT_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CAT_STATUS'
      Origin = 'CAT_STATUS'
      Size = 1
    end
  end
  object fdqryLISTA_CATALOGO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCatalogo
    SQL.Strings = (
      'select '
      '    tb_catalogo_item.cati_sequencia,'
      '    tb_catalogo_item.cati_produto,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_cod_atacado,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_catalogo_item.cati_empresa,'
      '    tb_catalogo_item.cati_catalogo,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e (tb_catalogo_item.cati_empresa, tb_catalogo_item.cati_produto,' +
        ' current_date) ) as estoque_produto'
      'from tb_catalogo_item'
      
        '   left outer join tb_produto on (tb_catalogo_item.cati_empresa ' +
        '= tb_produto.prd_empresa) and (tb_catalogo_item.cati_produto = t' +
        'b_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      'where '
      '   ('
      '      (tb_catalogo_item.cati_empresa = :cati_empresa)'
      '   and '
      '      (tb_catalogo_item.cati_catalogo = :cati_catalogo)'
      '   )'
      'order by tb_catalogo_item.cati_sequencia desc')
    Left = 80
    Top = 240
    ParamData = <
      item
        Name = 'CATI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CATI_CATALOGO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CATALOGO_ITEMCATI_EMPRESA: TIntegerField
      FieldName = 'CATI_EMPRESA'
      Origin = 'CATI_EMPRESA'
    end
    object fdqryLISTA_CATALOGO_ITEMCATI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequ'#234'ncia'
      FieldName = 'CATI_SEQUENCIA'
      Origin = 'CATI_SEQUENCIA'
    end
    object fdqryLISTA_CATALOGO_ITEMCATI_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'digo Produto'
      FieldName = 'CATI_PRODUTO'
      Origin = 'CATI_PRODUTO'
    end
    object fdqryLISTA_CATALOGO_ITEMPRD_COD_ATACADO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Atacado'
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CATALOGO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CATALOGO_ITEMPRD_ESTOQUE_MINIMO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'M'#237'nimo'
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_CATALOGO_ITEMPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grupo'
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CATALOGO_ITEMPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Marca'
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CATALOGO_ITEMCATI_CATALOGO: TIntegerField
      DisplayLabel = 'Catalogo'
      FieldName = 'CATI_CATALOGO'
      Origin = 'CATI_CATALOGO'
    end
    object fdqryLISTA_CATALOGO_ITEMESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_CATALOGO_ITEMPRD_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object dsLISTA_CATALOGO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CATALOGO
    Left = 80
    Top = 168
  end
  object dsTB_CATALOGO: TDataSource
    DataSet = fdqryTB_CATALOGO
    Left = 232
    Top = 168
  end
  object dsLISTA_CATALOGO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CATALOGO_ITEM
    Left = 80
    Top = 296
  end
  object frxrprtCatalogo: TfrxReport
    Version = '5.2.3'
    ParentReport = 'RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 41976.727347870400000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;                        '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 448
    Top = 144
    Datasets = <
      item
        DataSet = frxdbdtstRel_Catalogo
        DataSetName = 'frxdbdtstRel_Catalogo'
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
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Width = 2.000000000000000000
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 86.929190000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo6: TfrxMemoView
          Left = 393.070663540000000000
          Top = 34.236215590000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 393.070663540000000000
          Top = 60.692906060000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          Top = 34.236240000000000000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          Top = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          Left = 151.960730000000000000
          Top = 64.252053940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Date: TfrxMemoView
          Left = 65.031540000000000000
          Top = 64.252053940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Time: TfrxMemoView
          Left = 194.315090000000000000
          Top = 64.252010000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 393.512060000000000000
          Top = 8.118120000000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 128.504020000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Top = 1.133858270000000000
          Width = 75.590563390000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '  C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 81.149535510000000000
          Top = 1.000000000000000000
          Width = 328.818939130000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o Produto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 414.637787950000000000
          Top = 1.000000000000000000
          Width = 120.944960000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Marca')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 539.362229130000000000
          Top = 1.000000000000000000
          Width = 26.456692910000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Un')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 715.126470000000000000
          Top = 1.000000000000000000
          Width = 37.795300000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Armol')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 570.213050000000000000
          Top = 1.000000000000000000
          Width = 45.354360000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'M'#237'nimo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 619.346940000000000000
          Top = 1.000000000000000000
          Width = 49.133890000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Estoque')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 670.906000000000000000
          Top = 1.000000000000000000
          Width = 41.574830000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Master')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 211.653680000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Catalogo
        DataSetName = 'frxdbdtstRel_Catalogo'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPRD_COD_ATACADO: TfrxMemoView
          Top = 1.133858270000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'PRD_COD_ATACADO'
          DataSet = frxdbdtstRel_Catalogo
          DataSetName = 'frxdbdtstRel_Catalogo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxdbdtstRel_Catalogo."PRD_COD_ATACADO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPRD_DESCRICAO: TfrxMemoView
          Left = 81.370130000000000000
          Top = 1.133858270000000000
          Width = 328.819110000000000000
          Height = 15.118110240000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxdbdtstRel_Catalogo
          DataSetName = 'frxdbdtstRel_Catalogo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Catalogo."PRD_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPMAR_DESCRICAO: TfrxMemoView
          Left = 414.748300000000000000
          Top = 1.133858270000000000
          Width = 120.944881890000000000
          Height = 15.118110236220500000
          DataField = 'PMAR_DESCRICAO'
          DataSet = frxdbdtstRel_Catalogo
          DataSetName = 'frxdbdtstRel_Catalogo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxdbdtstRel_Catalogo."PMAR_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPRD_UN_VENDA: TfrxMemoView
          Left = 535.559055120000000000
          Top = 1.133858270000000000
          Width = 26.456710000000000000
          Height = 15.118110240000000000
          DataField = 'PRD_UN_VENDA'
          DataSet = frxdbdtstRel_Catalogo
          DataSetName = 'frxdbdtstRel_Catalogo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Catalogo."PRD_UN_VENDA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPRD_ESTOQUE_MINIMO: TfrxMemoView
          Left = 570.330708660000000000
          Top = 1.133858270000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataField = 'PRD_ESTOQUE_MINIMO'
          DataSet = frxdbdtstRel_Catalogo
          DataSetName = 'frxdbdtstRel_Catalogo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Catalogo."PRD_ESTOQUE_MINIMO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoESTOQUE_PRODUTO: TfrxMemoView
          Left = 619.464566930000000000
          Top = 1.133858270000000000
          Width = 49.133858270000000000
          Height = 15.118110240000000000
          DataField = 'ESTOQUE_PRODUTO'
          DataSet = frxdbdtstRel_Catalogo
          DataSetName = 'frxdbdtstRel_Catalogo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Catalogo."ESTOQUE_PRODUTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPRD_QTDE_ARMOL: TfrxMemoView
          Left = 715.086614170000000000
          Top = 1.133858270000000000
          Width = 37.795275590000000000
          Height = 15.118110240000000000
          DataField = 'PRD_QTDE_ARMOL'
          DataSet = frxdbdtstRel_Catalogo
          DataSetName = 'frxdbdtstRel_Catalogo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Catalogo."PRD_QTDE_ARMOL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxdbdtstRel_CatalogoPRD_CAIXA_MASTER: TfrxMemoView
          Left = 670.866141730000000000
          Top = 1.133858270000000000
          Width = 41.574803150000000000
          Height = 15.118110240000000000
          DataField = 'PRD_CAIXA_MASTER'
          DataSet = frxdbdtstRel_Catalogo
          DataSetName = 'frxdbdtstRel_Catalogo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxdbdtstRel_Catalogo."PRD_CAIXA_MASTER"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 26.456710000000000000
        Top = 291.023810000000000000
        Width = 755.906000000000000000
        object Memo3: TfrxMemoView
          Align = baWidth
          Width = 755.906000000000000000
          Frame.Typ = [ftTop]
          Frame.Width = 2.000000000000000000
        end
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
    end
  end
  object fdqryRel_Catalogo: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCatalogo
    SQL.Strings = (
      'select '
      '    tb_catalogo_item.cati_empresa,'
      '    tb_catalogo_item.cati_produto,'
      
        '    coalesce (tb_produto.prd_cod_atacado, tb_produto.prd_id) as ' +
        'prd_cod_atacado,'
      '    tb_produto.prd_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_qtde_caixa,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_produto.prd_caixa_master,'
      '    tb_produto.prd_qtde_armol,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e (tb_catalogo_item.cati_empresa, tb_catalogo_item.cati_produto,' +
        ' current_date) ) as estoque_produto'
      'from tb_catalogo_item'
      
        '   left outer join tb_produto on (tb_catalogo_item.cati_empresa ' +
        '= tb_produto.prd_empresa) and (tb_catalogo_item.cati_produto = t' +
        'b_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      'where '
      '   ('
      '      (tb_catalogo_item.cati_empresa = :cati_empresa)'
      '   and '
      '      (tb_catalogo_item.cati_catalogo = :cati_catalogo)'
      '   )'
      'order by tb_prod_marca.pmar_descricao, tb_produto.prd_descricao ')
    Left = 448
    Top = 40
    ParamData = <
      item
        Name = 'CATI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CATI_CATALOGO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRel_CatalogoCATI_EMPRESA: TIntegerField
      FieldName = 'CATI_EMPRESA'
      Origin = 'CATI_EMPRESA'
    end
    object fdqryRel_CatalogoCATI_PRODUTO: TIntegerField
      FieldName = 'CATI_PRODUTO'
      Origin = 'CATI_PRODUTO'
    end
    object fdqryRel_CatalogoPRD_COD_ATACADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_CatalogoPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_CatalogoPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_CatalogoPRD_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryRel_CatalogoPRD_QTDE_CAIXA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_QTDE_CAIXA'
      Origin = 'PRD_QTDE_CAIXA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_CatalogoPRD_CAIXA_MASTER: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_CatalogoPRD_QTDE_ARMOL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_QTDE_ARMOL'
      Origin = 'PRD_QTDE_ARMOL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_CatalogoESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryRel_CatalogoPRD_ESTOQUE_MINIMO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object frxdbdtstRel_Catalogo: TfrxDBDataset
    UserName = 'frxdbdtstRel_Catalogo'
    CloseDataSource = False
    FieldAliases.Strings = (
      '-CATI_EMPRESA=CATI_EMPRESA'
      '-CATI_PRODUTO=CATI_PRODUTO'
      'PRD_COD_ATACADO=PRD_COD_ATACADO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PMAR_DESCRICAO=PMAR_DESCRICAO'
      'PRD_UN_VENDA=PRD_UN_VENDA'
      'PRD_QTDE_CAIXA=PRD_QTDE_CAIXA'
      'PRD_CAIXA_MASTER=PRD_CAIXA_MASTER'
      'PRD_QTDE_ARMOL=PRD_QTDE_ARMOL'
      'ESTOQUE_PRODUTO=ESTOQUE_PRODUTO'
      'PRD_ESTOQUE_MINIMO=PRD_ESTOQUE_MINIMO')
    DataSet = fdqryRel_Catalogo
    BCDToCurrency = False
    Left = 448
    Top = 88
  end
  object fdqryPESQUISA_CATALOGO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCatalogo
    SQL.Strings = (
      'select '
      '    tb_catalogo.cat_empresa,'
      '    tb_catalogo.cat_id,'
      '    tb_catalogo.cat_descricao,'
      '    tb_catalogo.cat_dt_lancamento,'
      '    tb_catalogo.cat_usuario,'
      '    tb_catalogo.cat_status'
      'from tb_catalogo'
      'where '
      '   ('
      '      (tb_catalogo.cat_empresa = :cat_empresa)'
      '    and'
      '      (tb_catalogo.cat_status = '#39'A'#39')'
      '   )')
    Left = 240
    Top = 240
    ParamData = <
      item
        Name = 'CAT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_CATALOGOCAT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CAT_ID'
      Origin = 'CAT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CATALOGOCAT_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 40
      FieldName = 'CAT_DESCRICAO'
      Origin = 'CAT_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_CATALOGOCAT_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      DisplayWidth = 30
      FieldName = 'CAT_DT_LANCAMENTO'
      Origin = 'CAT_DT_LANCAMENTO'
    end
    object fdqryPESQUISA_CATALOGOCAT_EMPRESA: TIntegerField
      FieldName = 'CAT_EMPRESA'
      Origin = 'CAT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsPESQUISA_CATALOGO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CATALOGO
    Left = 240
    Top = 296
  end
  object fdqryIMPORTAR_CATALOGO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCatalogo
    SQL.Strings = (
      'select '
      '    tb_catalogo_item.cati_empresa,'
      '    tb_catalogo_item.cati_sequencia,'
      '    tb_catalogo_item.cati_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_produto.prd_qtde_armol,'
      '    tb_produto.prd_caixa_master,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_grupo,'
      '    tb_produto.prd_tipo_produto,'
      '    tb_produto.prd_referencia,'
      '    tb_produto.prd_marca,'
      '    tb_produto.prd_preco_custo_armol,'
      '    tb_produto.prd_un_compra,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e (tb_catalogo_item.cati_empresa, tb_catalogo_item.cati_produto,' +
        ' current_date) ) as estoque_produto'
      'from tb_catalogo_item'
      
        '   left outer join tb_produto on (tb_catalogo_item.cati_empresa ' +
        '= tb_produto.prd_empresa) and (tb_catalogo_item.cati_produto = t' +
        'b_produto.prd_id)'
      'where '
      '   ('
      '      (tb_catalogo_item.cati_empresa = :cati_empresa)'
      '   and '
      '      (tb_catalogo_item.cati_catalogo = :cati_catalogo)'
      '   and '
      '      (tb_produto.prd_status <> '#39'I'#39')'
      '   )'
      'order by tb_catalogo_item.cati_sequencia')
    Left = 232
    Top = 32
    ParamData = <
      item
        Name = 'CATI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CATI_CATALOGO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPORTAR_CATALOGO_ITEMCATI_EMPRESA: TIntegerField
      FieldName = 'CATI_EMPRESA'
      Origin = 'CATI_EMPRESA'
    end
    object fdqryIMPORTAR_CATALOGO_ITEMCATI_SEQUENCIA: TIntegerField
      FieldName = 'CATI_SEQUENCIA'
      Origin = 'CATI_SEQUENCIA'
    end
    object fdqryIMPORTAR_CATALOGO_ITEMCATI_PRODUTO: TIntegerField
      FieldName = 'CATI_PRODUTO'
      Origin = 'CATI_PRODUTO'
    end
    object fdqryIMPORTAR_CATALOGO_ITEMPRD_ESTOQUE_MINIMO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPORTAR_CATALOGO_ITEMPRD_PRECO_CUSTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryIMPORTAR_CATALOGO_ITEMPRD_PRECO_CUSTO_ARMOL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_CUSTO_ARMOL'
      Origin = 'PRD_PRECO_CUSTO_ARMOL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryIMPORTAR_CATALOGO_ITEMPRD_UN_COMPRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryIMPORTAR_CATALOGO_ITEMESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryIMPORTAR_CATALOGO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPORTAR_CATALOGO_ITEMPRD_GRUPO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPORTAR_CATALOGO_ITEMPRD_MARCA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_MARCA'
      Origin = 'PRD_MARCA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPORTAR_CATALOGO_ITEMPRD_QTDE_ARMOL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_QTDE_ARMOL'
      Origin = 'PRD_QTDE_ARMOL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_CATALOGO_ITEMPRD_CAIXA_MASTER: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_CATALOGO_ITEMPRD_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Poduto'
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryIMPORTAR_CATALOGO_ITEMPRD_REFERENCIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryREL_CATALOGO_ARMOL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCatalogo
    SQL.Strings = (
      'select '
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_grupo,'
      '    tb_produto.prd_marca,'
      '    tb_produto.prd_cod_filial,'
      
        '    coalesce(tb_produto.prd_cod_atacado,tb_produto.prd_id) as pr' +
        'd_cod_atacado,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_qtde_caixa,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_preco_custo_armol,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_caixa_master,'
      '    tb_produto.prd_un_compra,'
      '    tb_produto.prd_qtde_armol,'
      '    tb_produto.prd_exportar,'
      '    tb_produto.prd_ncm,'
      '    tb_produto.prd_referencia,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as' +
        ' estoque_produto,'
      '    (select first 1'
      '            tb_produto_movimento.prdm_quantidade'
      '       from tb_produto_movimento'
      '       where (tb_produto_movimento.prdm_empresa = :prd_empresa)'
      '        and  (tb_produto_movimento.prdm_tipo = '#39'ENT'#39')'
      
        '        and  (tb_produto_movimento.prdm_produto = tb_produto.prd' +
        '_id)'
      '     order by tb_produto_movimento.prdm_dt_movimento desc,'
      '              tb_produto_movimento.prdm_sequencia desc),'
      '     (select first 1'
      '            tb_produto_movimento.prdm_dt_movimento'
      '       from tb_produto_movimento'
      '       where (tb_produto_movimento.prdm_empresa = :prd_empresa)'
      '        and  (tb_produto_movimento.prdm_tipo = '#39'ENT'#39')'
      
        '        and  (tb_produto_movimento.prdm_produto = tb_produto.prd' +
        '_id)'
      '     order by tb_produto_movimento.prdm_dt_movimento desc,'
      '              tb_produto_movimento.prdm_sequencia desc),'
      '     (select first 1'
      '            tb_produto_movimento.prdm_dt_movimento'
      '       from tb_produto_movimento'
      '       where (tb_produto_movimento.prdm_empresa = :prd_empresa)'
      '        and (tb_produto_movimento.prdm_tipo = '#39'ACE'#39')'
      
        '        and (tb_produto_movimento.prdm_origem_movimento = '#39'CADAS' +
        'TRO'#39')'
      
        '        and (tb_produto_movimento.prdm_produto = tb_produto.prd_' +
        'id)'
      '     order by tb_produto_movimento.prdm_dt_movimento desc,'
      
        '              tb_produto_movimento.prdm_sequencia desc) as prd_d' +
        't_balanco'
      'from tb_catalogo_item'
      
        '   left outer join tb_produto on (tb_catalogo_item.cati_empresa ' +
        '= tb_produto.prd_empresa) and (tb_catalogo_item.cati_produto = t' +
        'b_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      'where'
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '      and'
      '      (tb_produto.prd_exportar = '#39'N'#39')'
      '      and'
      '      (tb_produto.prd_id in (select'
      
        '                                    tb_produto_movimento.prdm_pr' +
        'oduto'
      '                               from tb_produto_movimento'
      
        '                               where (tb_produto_movimento.prdm_' +
        'empresa = :prd_empresa)'
      
        '                                and  (tb_produto_movimento.prdm_' +
        'tipo = '#39'ENT'#39')'
      
        '                                and  (tb_produto_movimento.prdm_' +
        'dt_movimento = :data)'
      
        '                             order by tb_produto_movimento.prdm_' +
        'dt_movimento desc,'
      
        '                                      tb_produto_movimento.prdm_' +
        'sequencia desc)'
      '       )'
      '   '
      'order by tb_prod_marca.pmar_descricao, tb_produto.prd_descricao ')
    Left = 712
    Top = 24
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryREL_CATALOGO_ARMOLPGRU_DESCRICAO: TStringField
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryREL_CATALOGO_ARMOLPMAR_DESCRICAO: TStringField
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      Size = 100
    end
    object fdqryREL_CATALOGO_ARMOLPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
    end
    object fdqryREL_CATALOGO_ARMOLPRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryREL_CATALOGO_ARMOLPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
    end
    object fdqryREL_CATALOGO_ARMOLPRD_MARCA: TIntegerField
      FieldName = 'PRD_MARCA'
      Origin = 'PRD_MARCA'
    end
    object fdqryREL_CATALOGO_ARMOLPRD_COD_FILIAL: TStringField
      FieldName = 'PRD_COD_FILIAL'
      Origin = 'PRD_COD_FILIAL'
    end
    object fdqryREL_CATALOGO_ARMOLPRD_COD_ATACADO: TStringField
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
    end
    object fdqryREL_CATALOGO_ARMOLPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryREL_CATALOGO_ARMOLPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryREL_CATALOGO_ARMOLPRD_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_QTDE_CAIXA'
      Origin = 'PRD_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CATALOGO_ARMOLPRD_ESTOQUE_MINIMO: TIntegerField
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
    end
    object fdqryREL_CATALOGO_ARMOLPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryREL_CATALOGO_ARMOLPRD_PRECO_CUSTO_ARMOL: TBCDField
      FieldName = 'PRD_PRECO_CUSTO_ARMOL'
      Origin = 'PRD_PRECO_CUSTO_ARMOL'
      Precision = 18
    end
    object fdqryREL_CATALOGO_ARMOLPRD_LUCRO: TBCDField
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CATALOGO_ARMOLPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      Precision = 18
    end
    object fdqryREL_CATALOGO_ARMOLPRD_CAIXA_MASTER: TBCDField
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CATALOGO_ARMOLPRD_UN_COMPRA: TStringField
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      Size = 3
    end
    object fdqryREL_CATALOGO_ARMOLPRD_QTDE_ARMOL: TBCDField
      FieldName = 'PRD_QTDE_ARMOL'
      Origin = 'PRD_QTDE_ARMOL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CATALOGO_ARMOLPRD_EXPORTAR: TStringField
      FieldName = 'PRD_EXPORTAR'
      Origin = 'PRD_EXPORTAR'
      Size = 1
    end
    object fdqryREL_CATALOGO_ARMOLPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryREL_CATALOGO_ARMOLPRD_REFERENCIA: TStringField
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
    end
    object fdqryREL_CATALOGO_ARMOLESTOQUE_PRODUTO: TBCDField
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      Precision = 18
    end
    object fdqryREL_CATALOGO_ARMOLPRDM_QUANTIDADE: TBCDField
      FieldName = 'PRDM_QUANTIDADE'
      Origin = 'PRDM_QUANTIDADE'
      Precision = 18
    end
    object fdqryREL_CATALOGO_ARMOLPRDM_DT_MOVIMENTO: TDateField
      FieldName = 'PRDM_DT_MOVIMENTO'
      Origin = 'PRDM_DT_MOVIMENTO'
    end
    object fdqryREL_CATALOGO_ARMOLPRD_DT_BALANCO: TDateField
      FieldName = 'PRD_DT_BALANCO'
      Origin = 'PRD_DT_BALANCO'
    end
  end
  object frxdbdtstREL_CATALOGO_ARMOL: TfrxDBDataset
    UserName = 'frxDBDatasetREL_CATALOGO_ARMOL'
    CloseDataSource = False
    DataSet = fdqryREL_CATALOGO_ARMOL
    BCDToCurrency = False
    Left = 712
    Top = 80
  end
  object frxrprtREL_CATALOGO_ARMOL: TfrxReport
    Version = '5.2.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.400000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41969.670991215300000000
    ReportOptions.LastChange = 42173.461921342590000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   Memo1.Color := $00EBEBEB'
      '  else'
      '   Memo1.Color := clWhite;  '
      'end;'
      ''
      'procedure mmCodProdutoOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '   if (<frxDBDatasetREL_CATALOGO_ARMOL."PRD_ESTOQUE_MINIMO"> > <' +
        'frxDBDatasetREL_CATALOGO_ARMOL."ESTOQUE_PRODUTO">) Then'
      '   begin                            '
      '     mmCodProduto.Font.Color := clRed;'
      '     mmCodProduto.Font.Style := fsBold;         '
      '     mmCodAtacado.Font.Color := clRed;'
      '     mmCodAtacado.Font.Style := fsBold;         '
      '     mmGrupo.Font.Color := clRed;'
      '     mmGrupo.Font.Style := fsBold;         '
      '     mmDescricao.Font.Color := clRed;'
      '     mmDescricao.Font.Style := fsBold;         '
      '     mmMarca.Font.Color := clRed;'
      '     mmMarca.Font.Style := fsBold;         '
      '     mmUnCompra.Font.Color := clRed;'
      '     mmUnCompra.Font.Style := fsBold;         '
      '     mmEmbalagem.Font.Color := clRed;'
      '     mmEmbalagem.Font.Style := fsBold;         '
      '     mmMinimo.Font.Color := clRed;'
      '     mmMinimo.Font.Style := fsBold;         '
      '     mmEstoque.Font.Color := clRed;'
      '     mmEstoque.Font.Style := fsBold;         '
      '     mmCustoArmol.Font.Color := clRed;'
      '     mmCustoArmol.Font.Style := fsBold;         '
      '     mmCustoReal.Font.Color := clRed;'
      '     mmCustoReal.Font.Style := fsBold;         '
      '     mmLucro.Font.Color := clRed;'
      '     mmLucro.Font.Style := fsBold;         '
      '     mmPrecoVenda.Font.Color := clRed;'
      '     mmPrecoVenda.Font.Style := fsBold;         '
      '     mmBalanco.Font.Color := clRed;'
      '     mmBalanco.Font.Style := fsBold;         '
      '     mmUltEntrada.Font.Color := clRed;'
      '     mmUltEntrada.Font.Style := fsBold;         '
      '     mmQtdeEntrada.Font.Color := clRed;'
      '     mmQtdeEntrada.Font.Style := fsBold;         '
      '     mmUnVenda.Font.Color := clRed;'
      '     mmUnVenda.Font.Style := fsBold;         '
      '     mmQtdeArmol.Font.Color := clRed;'
      '     mmQtdeArmol.Font.Style := fsBold;         '
      '     mmMaster.Font.Color := clRed;'
      '     mmMaster.Font.Style := fsBold;         '
      '   end              '
      '   else'
      '   begin                '
      '     mmCodProduto.Font.Color := clBlack;'
      '     mmCodProduto.Font.Style := 0;         '
      '     mmCodAtacado.Font.Color := clBlack;'
      '     mmCodAtacado.Font.Style := 0;         '
      '     mmGrupo.Font.Color := clBlack;'
      '     mmGrupo.Font.Style := 0;         '
      '     mmDescricao.Font.Color := clBlack;'
      '     mmDescricao.Font.Style := 0;         '
      '     mmMarca.Font.Color := clBlack;'
      '     mmMarca.Font.Style := 0;         '
      '     mmUnCompra.Font.Color := clBlack;'
      '     mmUnCompra.Font.Style := 0;         '
      '     mmEmbalagem.Font.Color := clBlack;'
      '     mmEmbalagem.Font.Style := 0;         '
      '     mmMinimo.Font.Color := clBlack;'
      '     mmMinimo.Font.Style := 0;         '
      '     mmEstoque.Font.Color := clBlack;'
      '     mmEstoque.Font.Style := 0;         '
      '     mmCustoArmol.Font.Color := clBlack;'
      '     mmCustoArmol.Font.Style := 0;         '
      '     mmCustoReal.Font.Color := clBlack;'
      '     mmCustoReal.Font.Style := 0;         '
      '     mmLucro.Font.Color := clBlack;'
      '     mmLucro.Font.Style := 0;         '
      '     mmPrecoVenda.Font.Color := clBlack;'
      '     mmPrecoVenda.Font.Style := 0;         '
      '     mmBalanco.Font.Color := clBlack;'
      '     mmBalanco.Font.Style := 0;         '
      '     mmUltEntrada.Font.Color := clBlack;'
      '     mmUltEntrada.Font.Style := 0;         '
      '     mmQtdeEntrada.Font.Color := clBlack;'
      '     mmQtdeEntrada.Font.Style := 0;         '
      '     mmUnVenda.Font.Color := clBlack;'
      '     mmUnVenda.Font.Style := 0;         '
      '     mmQtdeArmol.Font.Color := clBlack;'
      '     mmQtdeArmol.Font.Style := 0;         '
      '     mmMaster.Font.Color := clBlack;'
      '     mmMaster.Font.Style := 0;         '
      '   end             '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 712
    Top = 136
    Datasets = <
      item
        DataSet = frxdbdtstREL_CATALOGO_ARMOL
        DataSetName = 'frxDBDatasetREL_CATALOGO_ARMOL'
      end>
    Variables = <
      item
        Name = ' Vari'#225'veis Externas'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltro'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ColumnHeader1: TfrxColumnHeader
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 132.283550000000000000
        Width = 1084.725110000000000000
        object MmoTituloColuna: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Width = 49.133853390000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 51.590600000000000000
          Width = 49.133858270000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Filial 02')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 103.181200000000000000
          Width = 56.692950000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Grupo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 162.755905510000000000
          Width = 279.685049130000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o Produto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 444.976377950000000000
          Width = 71.811070000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Marca')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 514.566929130000000000
          Width = 18.897632910000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Un')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 952.811690000000000000
          Width = 37.795300000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Armol')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 534.803149610000000000
          Width = 22.677180000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Emb.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 560.433520000000000000
          Width = 30.236240000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'M'#237'nimo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 593.567410000000000000
          Width = 30.236240000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Estoque')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 625.480830000000000000
          Width = 37.795300000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C.Armol')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 666.173780000000000000
          Width = 37.795275590000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C.Real')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 705.622047240000000000
          Width = 37.795300000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Markup')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 745.780150000000000000
          Width = 37.795300000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Venda')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 836.898270000000000000
          Width = 49.133890000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Ult.Ent')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 888.032160000000000000
          Width = 41.574830000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            #218'lt.Qte')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 992.591220000000000000
          Width = 41.574830000000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Master')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 1035.929810000000000000
          Width = 49.133865590000000000
          Height = 18.897637800000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Qte Ped')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 785.567410000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Balan'#231'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 931.425790000000000000
          Width = 18.897650000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Un')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 211.653680000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_CATALOGO_ARMOL
        DataSetName = 'frxDBDatasetREL_CATALOGO_ARMOL'
        RowCount = 0
        object Memo1: TfrxMemoView
          Align = baClient
          Width = 1084.725110000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmCodProduto: TfrxMemoView
          Top = 2.000000000000000000
          Width = 49.133853390000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'mmCodProdutoOnBeforePrint'
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRD_COD_ATACADO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmCodAtacado: TfrxMemoView
          Left = 51.590600000000000000
          Top = 2.000000000000000000
          Width = 49.133858270000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRD_COD_FILIAL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmGrupo: TfrxMemoView
          Left = 103.188976380000000000
          Top = 2.000000000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PGRU_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmDescricao: TfrxMemoView
          Left = 162.755905510000000000
          Top = 2.000000000000000000
          Width = 279.685049130000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRD_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmUnVenda: TfrxMemoView
          Left = 514.566929130000000000
          Top = 2.000000000000000000
          Width = 18.897632910000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRD_UN_VENDA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmEmbalagem: TfrxMemoView
          Left = 534.803149610000000000
          Top = 2.000000000000000000
          Width = 22.677160470000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRD_QTDE_CAIXA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmMinimo: TfrxMemoView
          Left = 560.433520000000000000
          Top = 2.000000000000000000
          Width = 30.236210710000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRD_ESTOQUE_MINIMO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmCustoArmol: TfrxMemoView
          Left = 625.756340000000000000
          Top = 2.000000000000000000
          Width = 37.795270710000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRD_PRECO_CUSTO_ARMOL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmCustoReal: TfrxMemoView
          Left = 666.267716540000000000
          Top = 2.000000000000000000
          Width = 37.795275590000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRD_PRECO_CUSTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmLucro: TfrxMemoView
          Left = 705.622047240000000000
          Top = 2.000000000000000000
          Width = 37.795270710000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRD_LUCRO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmPrecoVenda: TfrxMemoView
          Left = 745.755905510000000000
          Top = 2.000000000000000000
          Width = 37.795273150000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRD_PRECO_VENDA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmUltEntrada: TfrxMemoView
          Left = 836.898270000000000000
          Top = 2.000000000000000000
          Width = 49.133858270000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRDM_DT_MOVIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmQtdeEntrada: TfrxMemoView
          Left = 887.976377950000000000
          Top = 2.000000000000000000
          Width = 41.574803150000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRDM_QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmMaster: TfrxMemoView
          Left = 992.440944880000000000
          Top = 2.000000000000000000
          Width = 41.574803150000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRD_CAIXA_MASTER"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmQtdeArmol: TfrxMemoView
          Left = 952.905511810000000000
          Top = 2.000000000000000000
          Width = 37.795275590000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRD_QTDE_ARMOL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmEstoque: TfrxMemoView
          Left = 593.574803150000000000
          Top = 2.000000000000000000
          Width = 30.236208270000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."ESTOQUE_PRODUTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmMarca: TfrxMemoView
          Left = 444.976377950000000000
          Top = 2.000000000000000000
          Width = 71.811023620000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PMAR_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmUnCompra: TfrxMemoView
          Left = 931.528140000000000000
          Top = 2.000000000000000000
          Width = 18.897637800000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_CATALOGO_ARMOL
          DataSetName = 'frxDBDatasetREL_CATALOGO_ARMOL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRD_UN_COMPRA"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmBalanco: TfrxMemoView
          Left = 785.567441730000000000
          Top = 2.000000000000000000
          Width = 49.133858270000000000
          Height = 15.118110240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL."PRD_DT_BALANCO"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 90.708720000000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo3: TfrxMemoView
          Left = 709.551183540000000000
          Top = 13.779530000000000000
          Width = 370.393940000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'MINAS RIO COMERCIO E DISTRIBUIDORA LTDA')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 709.551183540000000000
          Top = 43.574830000000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'RODOVIA MGT 265KM')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 709.551183540000000000
          Top = 69.811026060000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'UB'#193', MG   365100-000   (32)3539-0950')
          ParentFont = False
        end
        object vTituloRelatorio: TfrxMemoView
          Left = 2.779530000000000000
          Top = 1.779530000000000000
          Width = 699.213050000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          Left = 2.779530000000000000
          Top = 43.574830000000000000
          Width = 699.213050000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltro]')
          ParentFont = False
          WordWrap = False
        end
        object Memo7: TfrxMemoView
          Left = 2.779530000000000000
          Top = 66.031540000000000000
          Width = 71.811070000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo26: TfrxMemoView
          Left = 180.417440000000000000
          Top = 66.031583940000000000
          Width = 45.354360000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo27: TfrxMemoView
          Left = 316.480520000000000000
          Top = 66.031583940000000000
          Width = 60.472480000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Pag'#237'na: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Page: TfrxMemoView
          Left = 378.953000000000000000
          Top = 66.031583940000000000
          Width = 60.472480000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Page]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Date: TfrxMemoView
          Left = 74.590600000000000000
          Top = 66.031583940000000000
          Width = 79.370130000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Time: TfrxMemoView
          Left = 229.551330000000000000
          Top = 66.031540000000000000
          Width = 64.252010000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
      end
    end
  end
  object fdqryPESQUISA_CATALOGO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCatalogo
    SQL.Strings = (
      'select '
      '    tb_catalogo.cat_id,'
      '    tb_catalogo.cat_descricao'
      'from tb_catalogo_item'
      
        '   left outer join tb_catalogo on (tb_catalogo_item.cati_empresa' +
        ' = tb_catalogo.cat_empresa) and (tb_catalogo_item.cati_catalogo ' +
        '= tb_catalogo.cat_id)'
      'where '
      '   ('
      '      (tb_catalogo_item.cati_empresa = :cati_empresa)'
      '   and '
      '      (tb_catalogo_item.cati_produto = :cati_produto)'
      '   )')
    Left = 408
    Top = 240
    ParamData = <
      item
        Name = 'CATI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CATI_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_CATALOGO_ITEMCAT_ID: TIntegerField
      FieldName = 'CAT_ID'
      Origin = 'CAT_ID'
    end
    object fdqryPESQUISA_CATALOGO_ITEMCAT_DESCRICAO: TStringField
      FieldName = 'CAT_DESCRICAO'
      Origin = 'CAT_DESCRICAO'
      Size = 100
    end
  end
  object dsPESQUISA_CATALAGO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CATALOGO_ITEM
    Left = 416
    Top = 304
  end
  object fdqryREL_CATALOGO_ARMOL_HISTORICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCatalogo
    SQL.Strings = (
      'select '
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_catalogo_item.cati_empresa,'
      '    tb_catalogo_item.cati_produto,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_grupo,'
      '    tb_produto.prd_marca,'
      '    tb_produto.prd_cod_filial,'
      
        '    coalesce(tb_produto.prd_cod_atacado,tb_produto.prd_id) as pr' +
        'd_cod_atacado,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_qtde_caixa,'
      '    tb_produto.prd_estoque_minimo,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_preco_custo_armol,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_caixa_master,'
      '    tb_produto.prd_un_compra,'
      '    tb_produto.prd_qtde_armol,'
      '    tb_produto.prd_exportar,'
      '    tb_produto.prd_ncm,'
      '    tb_produto.prd_referencia,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e(tb_catalogo_item.cati_empresa, tb_catalogo_item.cati_produto, ' +
        'current_date)) as estoque_produto,'
      '    (select'
      '          extract(month from tb_pdv.pdv_data) as pdv_mes1'
      '       from tb_pdv_item'
      
        '          left outer join tb_pdv on (tb_pdv_item.pdv_item_empres' +
        'a = tb_pdv.pdv_empresa) and (tb_pdv_item.pdv_item_venda_id = tb_' +
        'pdv.pdv_id)'
      '       where'
      '          ('
      '             (tb_pdv_item.pdv_item_empresa = :prd_empresa)'
      '           and'
      '             (tb_pdv.pdv_status <> '#39'C'#39')'
      '           and'
      '             (tb_pdv.pdv_data between :dt_ini1 and :dt_fim1)'
      '           and'
      '             (tb_pdv_item.pdv_item_produto = tb_produto.prd_id)'
      '          ) group by pdv_mes1) as pdv_mes1,'
      '    (select'
      '          sum(tb_pdv_item.pdv_item_prod_qtd)'
      '       from tb_pdv_item'
      
        '          left outer join tb_pdv on (tb_pdv_item.pdv_item_empres' +
        'a = tb_pdv.pdv_empresa) and (tb_pdv_item.pdv_item_venda_id = tb_' +
        'pdv.pdv_id)'
      '       where'
      '          ('
      '             (tb_pdv_item.pdv_item_empresa = :prd_empresa)'
      '           and'
      '             (tb_pdv.pdv_status <> '#39'C'#39')'
      '           and'
      '             (tb_pdv.pdv_data between :dt_ini1 and :dt_fim1)'
      '           and'
      '             (tb_pdv_item.pdv_item_produto = tb_produto.prd_id)'
      '          )) as pdv_qtde_mes1,'
      '    (select'
      '          extract(month from tb_pdv.pdv_data) as pdv_mes2'
      '       from tb_pdv_item'
      
        '          left outer join tb_pdv on (tb_pdv_item.pdv_item_empres' +
        'a = tb_pdv.pdv_empresa) and (tb_pdv_item.pdv_item_venda_id = tb_' +
        'pdv.pdv_id)'
      '       where'
      '          ('
      '             (tb_pdv_item.pdv_item_empresa = :prd_empresa)'
      '           and'
      '             (tb_pdv.pdv_status <> '#39'C'#39')'
      '           and'
      '             (tb_pdv.pdv_data between :dt_ini2 and :dt_fim2)'
      '           and'
      '             (tb_pdv_item.pdv_item_produto = tb_produto.prd_id)'
      '          ) group by pdv_mes2) as pdv_mes2,'
      '    (select'
      '          sum(tb_pdv_item.pdv_item_prod_qtd)'
      '       from tb_pdv_item'
      
        '          left outer join tb_pdv on (tb_pdv_item.pdv_item_empres' +
        'a = tb_pdv.pdv_empresa) and (tb_pdv_item.pdv_item_venda_id = tb_' +
        'pdv.pdv_id)'
      '       where'
      '          ('
      '             (tb_pdv_item.pdv_item_empresa = :prd_empresa)'
      '           and'
      '             (tb_pdv.pdv_status <> '#39'C'#39')'
      '           and'
      '             (tb_pdv.pdv_data between :dt_ini2 and :dt_fim2)'
      '           and'
      '             (tb_pdv_item.pdv_item_produto = tb_produto.prd_id)'
      '          )) as pdv_qtde_mes2,'
      ''
      '    (select'
      '          extract(month from tb_pdv.pdv_data) as pdv_mes3'
      '       from tb_pdv_item'
      
        '          left outer join tb_pdv on (tb_pdv_item.pdv_item_empres' +
        'a = tb_pdv.pdv_empresa) and (tb_pdv_item.pdv_item_venda_id = tb_' +
        'pdv.pdv_id)'
      '       where'
      '          ('
      '             (tb_pdv_item.pdv_item_empresa = :prd_empresa)'
      '           and'
      '             (tb_pdv.pdv_status <> '#39'C'#39')'
      '           and'
      '             (tb_pdv.pdv_data between :dt_ini3 and :dt_fim3)'
      '           and'
      '             (tb_pdv_item.pdv_item_produto = tb_produto.prd_id)'
      '          ) group by pdv_mes3) as pdv_mes3,'
      '    (select'
      '          sum(tb_pdv_item.pdv_item_prod_qtd)'
      '       from tb_pdv_item'
      
        '          left outer join tb_pdv on (tb_pdv_item.pdv_item_empres' +
        'a = tb_pdv.pdv_empresa) and (tb_pdv_item.pdv_item_venda_id = tb_' +
        'pdv.pdv_id)'
      '       where'
      '          ('
      '             (tb_pdv_item.pdv_item_empresa = :prd_empresa)'
      '           and'
      '             (tb_pdv.pdv_status <> '#39'C'#39')'
      '           and'
      '             (tb_pdv.pdv_data between :dt_ini3 and :dt_fim3)'
      '           and'
      '             (tb_pdv_item.pdv_item_produto = tb_produto.prd_id)'
      '          )) as pdv_qtde_mes3,'
      '    (select first 1'
      '            tb_produto_movimento.prdm_quantidade'
      '       from tb_produto_movimento'
      '       where (tb_produto_movimento.prdm_empresa = :prd_empresa)'
      '        and  (tb_produto_movimento.prdm_tipo = '#39'ENT'#39')'
      
        '        and  (tb_produto_movimento.prdm_produto = tb_produto.prd' +
        '_id)'
      '     order by tb_produto_movimento.prdm_dt_movimento desc,'
      '              tb_produto_movimento.prdm_sequencia desc),'
      '     (select first 1'
      '            tb_produto_movimento.prdm_dt_movimento'
      '       from tb_produto_movimento'
      '       where (tb_produto_movimento.prdm_empresa = :prd_empresa)'
      '        and  (tb_produto_movimento.prdm_tipo = '#39'ENT'#39')'
      
        '        and  (tb_produto_movimento.prdm_produto = tb_produto.prd' +
        '_id)'
      '     order by tb_produto_movimento.prdm_dt_movimento desc,'
      '              tb_produto_movimento.prdm_sequencia desc),'
      '    (select'
      '        Sum(tb_pedido_compra_item.pdci_quantidade)'
      '     from tb_pedido_compra_item'
      
        '        left outer join tb_pedido_compra on (tb_pedido_compra_it' +
        'em.pdci_empresa = tb_pedido_compra.pdc_empresa) and (tb_pedido_c' +
        'ompra_item.pdci_pedido_compra = tb_pedido_compra.pdc_id)'
      '     where'
      '        ('
      '           (tb_pedido_compra_item.pdci_empresa = :prd_empresa)'
      '        and'
      '           ((tb_pedido_compra_item.pdci_status = '#39'A'#39'))'
      '        and'
      
        '           (tb_pedido_compra.pdc_dt_emissao between :dt_ini1 and' +
        ' :dt_fim3)'
      '        and'
      
        '           (tb_pedido_compra_item.pdci_produto = tb_produto.prd_' +
        'id)'
      '        )'
      '     ) as qtde_compra,'
      '     (select first 1'
      '         tb_produto_movimento.prdm_dt_movimento'
      '      from tb_produto_movimento'
      '      where'
      '            (tb_produto_movimento.prdm_empresa = :prd_empresa)'
      '         and'
      '            (tb_produto_movimento.prdm_tipo = '#39'ACE'#39')'
      '         and'
      
        '            (tb_produto_movimento.prdm_origem_movimento = '#39'CADAS' +
        'TRO'#39')'
      '         and'
      
        '            (tb_produto_movimento.prdm_produto = tb_produto.prd_' +
        'id)'
      
        '     order by tb_produto_movimento.prdm_dt_movimento desc, tb_pr' +
        'oduto_movimento.prdm_sequencia desc) as prd_dt_balanco'
      'from tb_catalogo_item'
      
        '   left outer join tb_produto on (tb_catalogo_item.cati_empresa ' +
        '= tb_produto.prd_empresa) and (tb_catalogo_item.cati_produto = t' +
        'b_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      'where'
      '      (tb_catalogo_item.cati_empresa = :prd_empresa)'
      '   and'
      '      (tb_catalogo_item.cati_catalogo = :cati_catalogo)'
      '   and'
      '      (tb_produto.prd_status = '#39'A'#39')'
      '   and'
      '      not (tb_produto.prd_id in (select'
      '                                   tb_catalogo_item.cati_produto'
      '                                 from tb_catalogo_item'
      '                                 where'
      
        '                                     (tb_catalogo_item.cati_empr' +
        'esa = :prd_empresa)'
      '                                     and'
      
        '                                     (tb_catalogo_item.cati_prod' +
        'uto = tb_produto.prd_id))'
      '        )'
      ''
      'order by tb_prod_marca.pmar_descricao, tb_produto.prd_descricao ')
    Left = 712
    Top = 200
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INI1'
        DataType = ftTimeStamp
        ParamType = ptInput
      end
      item
        Name = 'DT_FIM1'
        DataType = ftTimeStamp
        ParamType = ptInput
      end
      item
        Name = 'DT_INI2'
        DataType = ftTimeStamp
        ParamType = ptInput
      end
      item
        Name = 'DT_FIM2'
        DataType = ftTimeStamp
        ParamType = ptInput
      end
      item
        Name = 'DT_INI3'
        DataType = ftTimeStamp
        ParamType = ptInput
      end
      item
        Name = 'DT_FIM3'
        DataType = ftTimeStamp
        ParamType = ptInput
      end
      item
        Name = 'CATI_CATALOGO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPGRU_DESCRICAO: TStringField
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPMAR_DESCRICAO: TStringField
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      Size = 100
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_MARCA: TIntegerField
      FieldName = 'PRD_MARCA'
      Origin = 'PRD_MARCA'
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_COD_FILIAL: TStringField
      FieldName = 'PRD_COD_FILIAL'
      Origin = 'PRD_COD_FILIAL'
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_COD_ATACADO: TStringField
      FieldName = 'PRD_COD_ATACADO'
      Origin = 'PRD_COD_ATACADO'
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_QTDE_CAIXA'
      Origin = 'PRD_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_ESTOQUE_MINIMO: TIntegerField
      FieldName = 'PRD_ESTOQUE_MINIMO'
      Origin = 'PRD_ESTOQUE_MINIMO'
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_PRECO_CUSTO_ARMOL: TBCDField
      FieldName = 'PRD_PRECO_CUSTO_ARMOL'
      Origin = 'PRD_PRECO_CUSTO_ARMOL'
      Precision = 18
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_LUCRO: TBCDField
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      Precision = 18
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_CAIXA_MASTER: TBCDField
      FieldName = 'PRD_CAIXA_MASTER'
      Origin = 'PRD_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_UN_COMPRA: TStringField
      FieldName = 'PRD_UN_COMPRA'
      Origin = 'PRD_UN_COMPRA'
      Size = 3
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_QTDE_ARMOL: TBCDField
      FieldName = 'PRD_QTDE_ARMOL'
      Origin = 'PRD_QTDE_ARMOL'
      Precision = 18
      Size = 2
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_EXPORTAR: TStringField
      FieldName = 'PRD_EXPORTAR'
      Origin = 'PRD_EXPORTAR'
      Size = 1
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_REFERENCIA: TStringField
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOESTOQUE_PRODUTO: TBCDField
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      Precision = 18
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPDV_MES1: TSmallintField
      FieldName = 'PDV_MES1'
      Origin = 'PDV_MES1'
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPDV_QTDE_MES1: TBCDField
      FieldName = 'PDV_QTDE_MES1'
      Origin = 'PDV_QTDE_MES1'
      Precision = 18
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPDV_MES2: TSmallintField
      FieldName = 'PDV_MES2'
      Origin = 'PDV_MES2'
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPDV_QTDE_MES2: TBCDField
      FieldName = 'PDV_QTDE_MES2'
      Origin = 'PDV_QTDE_MES2'
      Precision = 18
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPDV_MES3: TSmallintField
      FieldName = 'PDV_MES3'
      Origin = 'PDV_MES3'
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPDV_QTDE_MES3: TBCDField
      FieldName = 'PDV_QTDE_MES3'
      Origin = 'PDV_QTDE_MES3'
      Precision = 18
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRDM_QUANTIDADE: TBCDField
      FieldName = 'PRDM_QUANTIDADE'
      Origin = 'PRDM_QUANTIDADE'
      Precision = 18
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRDM_DT_MOVIMENTO: TDateField
      FieldName = 'PRDM_DT_MOVIMENTO'
      Origin = 'PRDM_DT_MOVIMENTO'
      DisplayFormat = 'dd/mm/yy'
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOQTDE_COMPRA: TFMTBCDField
      FieldName = 'QTDE_COMPRA'
      Origin = 'QTDE_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryREL_CATALOGO_ARMOL_HISTORICOPRD_DT_BALANCO: TDateField
      FieldName = 'PRD_DT_BALANCO'
      Origin = 'PRD_DT_BALANCO'
      DisplayFormat = 'dd/mm/yy'
    end
  end
  object frxdbdtstREL_CATALOGO_ARMOL_HISTORICO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PGRU_DESCRICAO=PGRU_DESCRICAO'
      'PMAR_DESCRICAO=PMAR_DESCRICAO'
      'PRD_ID=PRD_ID'
      'PRD_STATUS=PRD_STATUS'
      'PRD_GRUPO=PRD_GRUPO'
      'PRD_MARCA=PRD_MARCA'
      'PRD_COD_FILIAL=PRD_COD_FILIAL'
      'PRD_COD_ATACADO=PRD_COD_ATACADO'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PRD_UN_VENDA=PRD_UN_VENDA'
      'PRD_QTDE_CAIXA=PRD_QTDE_CAIXA'
      'PRD_ESTOQUE_MINIMO=PRD_ESTOQUE_MINIMO'
      'PRD_PRECO_CUSTO=PRD_PRECO_CUSTO'
      'PRD_PRECO_CUSTO_ARMOL=PRD_PRECO_CUSTO_ARMOL'
      'PRD_LUCRO=PRD_LUCRO'
      'PRD_PRECO_VENDA=PRD_PRECO_VENDA'
      'PRD_CAIXA_MASTER=PRD_CAIXA_MASTER'
      'PRD_UN_COMPRA=PRD_UN_COMPRA'
      'PRD_QTDE_ARMOL=PRD_QTDE_ARMOL'
      'PRD_EXPORTAR=PRD_EXPORTAR'
      'PRD_NCM=PRD_NCM'
      'PRD_REFERENCIA=PRD_REFERENCIA'
      'ESTOQUE_PRODUTO=ESTOQUE_PRODUTO'
      'PDV_MES1=PDV_MES1'
      'PDV_QTDE_MES1=PDV_QTDE_MES1'
      'PDV_MES2=PDV_MES2'
      'PDV_QTDE_MES2=PDV_QTDE_MES2'
      'PDV_MES3=PDV_MES3'
      'PDV_QTDE_MES3=PDV_QTDE_MES3'
      'PRDM_QUANTIDADE=PRDM_QUANTIDADE'
      'PRDM_DT_MOVIMENTO=PRDM_DT_MOVIMENTO'
      'QTDE_COMPRA=QTDE_COMPRA'
      'PRD_DT_BALANCO=PRD_DT_BALANCO')
    DataSet = fdqryREL_CATALOGO_ARMOL_HISTORICO
    BCDToCurrency = False
    Left = 712
    Top = 256
  end
  object frxrprtREL_CATALOGO_ARMOL_HISTORICO: TfrxReport
    Version = '5.2.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.250000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41969.670991215300000000
    ReportOptions.LastChange = 42203.348986875000000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      '  vQtdeMes3, vQtdeMes2, vQtdeMes1: String;'
      '  vMesReferente, vAnoReferente: integer;'
      '  vMesTitulo: array [0..12] of String;'
      '    '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '   vQtdeMes3 := '#39'0'#39';              '
      '   vQtdeMes2 := '#39'0'#39';  '
      '   vQtdeMes1 := '#39'0'#39';'
      
        '   vQtdeMes1 := <frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PDV_Q' +
        'TDE_MES1">;'
      
        '   vQtdeMes2 := <frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PDV_Q' +
        'TDE_MES2">;'
      
        '   vQtdeMes3 := <frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PDV_Q' +
        'TDE_MES3">;    '
      'end;'
      '    '
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  vQtdeMes3 := '#39#39';              '
      '  vQtdeMes2 := '#39#39';  '
      '  vQtdeMes1 := '#39#39';  '
      'end;'
      ''
      'procedure Memo29OnBeforePrint(Sender: TfrxComponent);'
      'begin        '
      '   mmQtdeMes3.Text := vQtdeMes3;              '
      '   mmQtdeMes2.Text := vQtdeMes2;          '
      '   mmQtdeMes1.Text := vQtdeMes1;'
      ''
      '   //if (<vQualPreco> = '#39'V'#39') Then'
      
        '   //  mmCustoArmol.Text  := <frxDBDatasetREL_CATALOGO_ARMOL_HIS' +
        'TORICO."PRD_PRECO_VENDA">'
      '   //else'
      
        '   //  mmCustoArmol.Text  := <frxDBDatasetREL_CATALOGO_ARMOL_HIS' +
        'TORICO."PRD_PRECO_CUSTO_ARMOL">;'
      '  '
      
        '   if (<frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRD_ESTOQUE_MI' +
        'NIMO"> > <frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."ESTOQUE_PROD' +
        'UTO">) Then'
      '   begin'
      '     mmCodProduto.Font.Color := clBlack;                    '
      '     mmCodProduto.Font.Style := fsBold;'
      '     mmGrupo.Font.Color := clBlack;'
      '     mmGrupo.Font.Style := fsBold;         '
      '     mmDescricao.Font.Color := clBlack;'
      '     mmDescricao.Font.Style := fsBold;         '
      '     mmMarca.Font.Color := clBlack;'
      '     mmMarca.Font.Style := fsBold;         '
      '     mmUnCompra.Font.Color := clBlack;'
      '     mmUnCompra.Font.Style := fsBold;         '
      '     mmEmbalagem.Font.Color := clBlack;'
      '     mmEmbalagem.Font.Style := fsBold;         '
      '     mmMinimo.Font.Color := clBlack;'
      '     mmMinimo.Font.Style := fsBold;         '
      '     mmEstoque.Font.Color := clBlack;'
      '     mmEstoque.Font.Style := fsBold;         '
      '     mmCustoArmol.Font.Color := clBlack;'
      '     mmCustoArmol.Font.Style := fsBold;'
      '     mmCustoReal.Font.Color := clBlack;'
      '     mmCustoReal.Font.Style := fsBold;         '
      '     mmMarkup.Font.Color := clBlack;'
      '     mmMarkup.Font.Style := fsBold;'
      '     mmVenda.Font.Color := clBlack;'
      '     mmVenda.Font.Style := fsBold;         '
      '     mmQtdeMes3.Font.Color := clBlack;'
      '     mmQtdeMes3.Font.Style := fsBold;         '
      '     mmQtdeMes2.Font.Color := clBlack;'
      '     mmQtdeMes2.Font.Style := fsBold;         '
      '     mmQtdeMes1.Font.Color := clBlack;'
      '     mmQtdeMes1.Font.Style := fsBold;         '
      '     mmQtdePendente.Font.Color := clBlack;'
      '     mmQtdePendente.Font.Style := fsBold;'
      '     mmBalanco.Font.Color := clBlack;'
      '     mmBalanco.Font.Style := fsBold;         '
      '     mmUltEntrada.Font.Color := clBlack;'
      '     mmUltEntrada.Font.Style := fsBold;         '
      '     mmQtdeEntrada.Font.Color := clBlack;'
      '     mmQtdeEntrada.Font.Style := fsBold;         '
      '     mmUnVenda.Font.Color := clBlack;'
      '     mmUnVenda.Font.Style := fsBold;         '
      '     mmQtdeArmol.Font.Color := clBlack;'
      '     mmQtdeArmol.Font.Style := fsBold;         '
      '     mmMaster.Font.Color := clBlack;'
      '     mmMaster.Font.Style := fsBold;         '
      '   end              '
      '   else'
      '   begin                '
      '     mmCodProduto.Font.Color := clBlack;'
      '     mmCodProduto.Font.Style := 0;         '
      '     mmGrupo.Font.Color := clBlack;'
      '     mmGrupo.Font.Style := 0;         '
      '     mmDescricao.Font.Color := clBlack;'
      '     mmDescricao.Font.Style := 0;         '
      '     mmMarca.Font.Color := clBlack;'
      '     mmMarca.Font.Style := 0;         '
      '     mmUnCompra.Font.Color := clBlack;'
      '     mmUnCompra.Font.Style := 0;         '
      '     mmEmbalagem.Font.Color := clBlack;'
      '     mmEmbalagem.Font.Style := 0;         '
      '     mmMinimo.Font.Color := clBlack;'
      '     mmMinimo.Font.Style := 0;         '
      '     mmEstoque.Font.Color := clBlack;'
      '     mmEstoque.Font.Style := 0;         '
      '     mmCustoArmol.Font.Color := clBlack;'
      '     mmCustoArmol.Font.Style := 0;'
      '     mmCustoReal.Font.Color := clBlack;'
      '     mmCustoReal.Font.Style := 0;'
      '     mmMarkup.Font.Color := clBlack;'
      '     mmMarkup.Font.Style := 0;'
      '     mmVenda.Font.Color := clBlack;'
      '     mmVenda.Font.Style := 0;         '
      '     mmQtdeMes3.Font.Color := clBlack;'
      '     mmQtdeMes3.Font.Style := 0;         '
      '     mmQtdeMes2.Font.Color := clBlack;'
      '     mmQtdeMes2.Font.Style := 0;         '
      '     mmQtdeMes1.Font.Color := clBlack;'
      '     mmQtdeMes1.Font.Style := 0;         '
      '     mmQtdePendente.Font.Color := clBlack;'
      '     mmQtdePendente.Font.Style := 0;'
      '     mmBalanco.Font.Color := clBlack;'
      '     mmBalanco.Font.Style := 0;         '
      '     mmUltEntrada.Font.Color := clBlack;'
      '     mmUltEntrada.Font.Style := 0;         '
      '     mmQtdeEntrada.Font.Color := clBlack;'
      '     mmQtdeEntrada.Font.Style := 0;         '
      '     mmUnVenda.Font.Color := clBlack;'
      '     mmUnVenda.Font.Style := 0;         '
      '     mmQtdeArmol.Font.Color := clBlack;'
      '     mmQtdeArmol.Font.Style := 0;         '
      '     mmMaster.Font.Color := clBlack;'
      '     mmMaster.Font.Style := 0;         '
      '   end             '
      'end;'
      ''
      
        'procedure frxDBDatasetREL_CATALOGO_ARMOL_HISTORICOPRD_IDOnBefore' +
        'Print(Sender: TfrxComponent);'
      'begin'
      ''
      'end;'
      ''
      'procedure Memo8OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '   if (<vQualPreco> = '#39'V'#39') Then'
      
        '     mmTituloPreco.Text := '#39'Venda'#39'                              ' +
        '                                       '
      '   else'
      
        '     mmTituloPreco.Text := '#39'C. Armol'#39';                          ' +
        '                                   '
      
        '   vMesReferente := <vDataReferencia>;                          ' +
        '                   '
      '   vTitulo1.Text := '#39'Qtde '#39' + vMesTitulo[vMesReferente - 2];'
      '   vTitulo2.Text := '#39'Qtde '#39' + vMesTitulo[vMesReferente - 1];'
      '   vTitulo3.Text := '#39'Qtde '#39' + vMesTitulo[vMesReferente];'
      'end;'
      ''
      'begin'
      '  vMesTitulo[1] := '#39'Jan'#39';'
      '  vMesTitulo[2] := '#39'Fev'#39';'
      '  vMesTitulo[3] := '#39'Mar'#39';'
      '  vMesTitulo[4] := '#39'Abr'#39';'
      '  vMesTitulo[5] := '#39'Mai'#39';'
      '  vMesTitulo[6] := '#39'Jun'#39';'
      '  vMesTitulo[7] := '#39'Jul'#39';'
      '  vMesTitulo[8] := '#39'Ago'#39';'
      '  vMesTitulo[9] := '#39'Set'#39';'
      '  vMesTitulo[10] := '#39'Out'#39';'
      '  vMesTitulo[11] := '#39'Nov'#39';'
      '  vMesTitulo[12] := '#39'Dez'#39';         '
      'end.')
    Left = 712
    Top = 312
    Datasets = <
      item
        DataSet = frxdbdtstREL_CATALOGO_ARMOL_HISTORICO
        DataSetName = 'frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO'
      end>
    Variables = <
      item
        Name = ' Vari'#225'veis Externas'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltro'
        Value = Null
      end
      item
        Name = 'vDataReferencia'
        Value = Null
      end
      item
        Name = 'vMes3'
        Value = Null
      end
      item
        Name = 'vMes2'
        Value = Null
      end
      item
        Name = 'vMes1'
        Value = Null
      end
      item
        Name = 'vAnoReferente'
        Value = Null
      end
      item
        Name = 'vQualPreco'
        Value = ''
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      Orientation = poLandscape
      PaperWidth = 335.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 256
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ColumnHeader1: TfrxColumnHeader
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 117.165430000000000000
        Width = 1228.347250000000000000
        object Memo8: TfrxMemoView
          Width = 54.803149610000000000
          Height = 18.897640240000000000
          OnBeforePrint = 'Memo8OnBeforePrint'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 55.267716540000000000
          Width = 60.472480000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Grupo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 115.960629920000000000
          Width = 310.677165354331000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o Produto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 427.086614170000000000
          Width = 74.834645669291300000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Marca')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 501.905511810000000000
          Width = 18.897630470000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Un')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 1127.330708660000000000
          Width = 30.236240000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Armol')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 521.141732280000000000
          Width = 30.236240000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Emb.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 551.165354330000000000
          Width = 37.795275590000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'M'#237'nimo')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 589.118110240000000000
          Width = 37.795275590551200000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Estoque')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTituloPreco: TfrxMemoView
          Left = 626.645669290000000000
          Width = 48.000000000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C. Armol')
          ParentFont = False
          VAlign = vaCenter
        end
        object vTitulo1: TfrxMemoView
          Left = 819.204724410000000000
          Width = 41.574793390000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'vMes1')
          ParentFont = False
          VAlign = vaCenter
        end
        object vTitulo2: TfrxMemoView
          Left = 861.000000000000000000
          Width = 41.574803150000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'vMes2')
          ParentFont = False
          VAlign = vaCenter
        end
        object VTitulo3: TfrxMemoView
          Left = 902.795275590000000000
          Width = 41.574803150000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'vMes3')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 1025.724409450000000000
          Width = 41.574803150000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Ult.Ent')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 1066.858294570000000000
          Width = 41.574830000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            #218'lt.Qte')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 1157.685039370000000000
          Width = 34.015770000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Master')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 1192.063136140000000000
          Width = 35.905502050000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Qte Ped')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 943.590551180000000000
          Width = 41.574830000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Pendente')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 1108.433070870000000000
          Width = 18.897637800000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Un')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 984.645669290000000000
          Width = 41.574830000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Balan'#231'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 674.535870000000000000
          Width = 48.000000000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C. Real')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 722.669760000000000000
          Width = 48.000000000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Markup')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 771.024120000000000000
          Width = 48.000000000000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Pr. Venda')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 241.889920000000000000
        Visible = False
        Width = 1228.347250000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_CATALOGO_ARMOL_HISTORICO
        DataSetName = 'frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO'
        RowCount = 0
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 76.346456690000000000
        Top = 18.897650000000000000
        Width = 1228.347250000000000000
        object Memo5: TfrxMemoView
          Left = 808.062948190000000000
          Top = 56.811026060000000000
          Width = 419.527830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina: [<Page>]')
          ParentFont = False
        end
        object vTituloRelatorio: TfrxMemoView
          Width = 1227.590778190000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          Top = 37.795275590000000000
          Width = 1227.590778190000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltro]')
          ParentFont = False
          WordWrap = False
        end
        object Memo7: TfrxMemoView
          Top = 56.811026060000000000
          Width = 808.062948190000000000
          Height = 18.897637800000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Microsoft Tai Le'
          Font.Style = []
          Memo.UTF8W = (
            
              'Emiss'#227'o:  [<Date>]          Hora: [<Time>]          P'#225'gina: [<Pa' +
              'ge>]')
          ParentFont = False
          VAlign = vaBottom
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 196.535560000000000000
        Visible = False
        Width = 1228.347250000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRD_ID"'
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 18.897637800000000000
        Top = 283.464750000000000000
        Width = 1228.347250000000000000
        object mmCodProduto: TfrxMemoView
          Width = 54.803149610000000000
          Height = 18.897640240000000000
          OnBeforePrint = 'Memo29OnBeforePrint'
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRD_COD_ATACADO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmGrupo: TfrxMemoView
          Left = 55.267716540000000000
          Width = 60.472480000000000000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PGRU_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmDescricao: TfrxMemoView
          Left = 115.960629920000000000
          Width = 310.677165354331000000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRD_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmUnCompra: TfrxMemoView
          Left = 501.905511810000000000
          Width = 18.897630470000000000
          Height = 18.897640240000000000
          DataSet = frxdbdtstREL_CATALOGO_ARMOL
          DataSetName = 'frxDBDatasetREL_CATALOGO_ARMOL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRD_UN_VENDA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmEmbalagem: TfrxMemoView
          Left = 521.141751810000000000
          Width = 30.236220470000000000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRD_QTDE_CAIXA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmMinimo: TfrxMemoView
          Left = 551.165354330000000000
          Width = 37.795275590000000000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRD_ESTOQUE_MINIMO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmCustoArmol: TfrxMemoView
          Left = 626.645669290000000000
          Width = 48.000000000000000000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRD_PRECO_CUSTO_ARMOL' +
              '"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmQtdeMes1: TfrxMemoView
          Left = 819.204724410000000000
          Width = 41.574803150000000000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmQtdeMes2: TfrxMemoView
          Left = 861.000000000000000000
          Width = 41.574803150000000000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmQtdeMes3: TfrxMemoView
          Left = 902.795275590000000000
          Width = 41.574803150000000000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmUltEntrada: TfrxMemoView
          Left = 1025.724409450000000000
          Width = 41.574803150000000000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRDM_DT_MOVIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmQtdeEntrada: TfrxMemoView
          Left = 1066.858294570000000000
          Width = 41.574803150000000000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRDM_QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmMaster: TfrxMemoView
          Left = 1157.685039370000000000
          Width = 34.015743150000000000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRD_CAIXA_MASTER"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmQtdeArmol: TfrxMemoView
          Left = 1127.330708660000000000
          Width = 30.236215590000000000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRD_QTDE_ARMOL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmEstoque: TfrxMemoView
          Left = 589.118110240000000000
          Width = 37.795275590000000000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."ESTOQUE_PRODUTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmMarca: TfrxMemoView
          Left = 427.086614170000000000
          Width = 74.834645669291300000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PMAR_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmUnVenda: TfrxMemoView
          Left = 1108.433070870000000000
          Width = 18.897637800000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_CATALOGO_ARMOL
          DataSetName = 'frxDBDatasetREL_CATALOGO_ARMOL'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRD_UN_COMPRA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmQtdePendente: TfrxMemoView
          Left = 943.590551180000000000
          Width = 41.574798270000000000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."QTDE_COMPRA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Left = 1192.063136140000000000
          Width = 35.905502050000000000
          Height = 18.897640240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmBalanco: TfrxMemoView
          Left = 984.645669290000000000
          Width = 41.574803150000000000
          Height = 18.897640240000000000
          DataSet = FrmRelProdutosArmol.frxdbdtst1
          DataSetName = 'frxDBDatasetProdutoArmol'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRD_DT_BALANCO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmCustoReal: TfrxMemoView
          Left = 674.535870000000000000
          Width = 48.000000000000000000
          Height = 18.897640240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRD_PRECO_CUSTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmMarkup: TfrxMemoView
          Left = 722.669760000000000000
          Width = 48.000000000000000000
          Height = 18.897640240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRD_LUCRO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object mmVenda: TfrxMemoView
          Left = 771.024120000000000000
          Width = 48.000000000000000000
          Height = 18.897640240000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Times New Roman'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_CATALOGO_ARMOL_HISTORICO."PRD_PRECO_VENDA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
end
