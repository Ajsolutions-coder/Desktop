object DMEtiqueta: TDMEtiqueta
  OldCreateOrder = False
  Height = 263
  Width = 638
  object fdtrnsEtiqueta: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_ETIQUETA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEtiqueta
    SQL.Strings = (
      'select '
      '    tb_etiquetas.etiq_empresa,'
      '    tb_etiquetas.etiq_id,'
      '    tb_etiquetas.etiq_produto,'
      '    tb_etiquetas.etiq_impressao,'
      '    tb_produto.prd_descricao,'
      '    tb_etiquetas.etiq_costureiro,'
      '    tb_costureiro.cost_nome,'
      '    tb_etiquetas.etiq_quantidade,'
      '    tb_etiquetas.etiq_pontos,'
      '    tb_etiquetas.etiq_emissao,'
      '    tb_etiquetas.etiq_qtde_recepcionada'
      ''
      'from tb_etiquetas'
      
        '   left outer join tb_produto on (tb_etiquetas.etiq_produto = tb' +
        '_produto.prd_id) and (tb_etiquetas.etiq_empresa = tb_produto.prd' +
        '_empresa)'
      
        '   left outer join tb_costureiro on (tb_etiquetas.etiq_costureir' +
        'o = tb_costureiro.cost_id) and (tb_etiquetas.etiq_empresa = tb_c' +
        'ostureiro.cost_empresa)'
      'where '
      '   ('
      '      (tb_etiquetas.etiq_empresa = :etiq_empresa)'
      '   )'
      'order by tb_etiquetas.etiq_id desc')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'ETIQ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_ETIQUETAETIQ_EMPRESA: TIntegerField
      FieldName = 'ETIQ_EMPRESA'
      Origin = 'ETIQ_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ETIQUETAETIQ_ID: TIntegerField
      Alignment = taCenter
      FieldName = 'ETIQ_ID'
      Origin = 'ETIQ_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ETIQUETAETIQ_PRODUTO: TIntegerField
      Alignment = taCenter
      FieldName = 'ETIQ_PRODUTO'
      Origin = 'ETIQ_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ETIQUETAETIQ_COSTUREIRO: TIntegerField
      Alignment = taCenter
      FieldName = 'ETIQ_COSTUREIRO'
      Origin = 'ETIQ_COSTUREIRO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ETIQUETAETIQ_QUANTIDADE: TIntegerField
      Alignment = taCenter
      FieldName = 'ETIQ_QUANTIDADE'
      Origin = 'ETIQ_QUANTIDADE'
      Required = True
    end
    object fdqryLISTA_ETIQUETAETIQ_PONTOS: TCurrencyField
      Alignment = taCenter
      FieldName = 'ETIQ_PONTOS'
      Origin = 'ETIQ_PONTOS'
      DisplayFormat = ',0.00'
      currency = False
    end
    object fdqryLISTA_ETIQUETAPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryLISTA_ETIQUETACOST_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COST_NOME'
      Origin = 'COST_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_ETIQUETAETIQ_EMISSAO: TDateField
      Alignment = taCenter
      FieldName = 'ETIQ_EMISSAO'
      Origin = 'ETIQ_EMISSAO'
    end
    object fdqryLISTA_ETIQUETAETIQ_IMPRESSAO: TStringField
      FieldName = 'ETIQ_IMPRESSAO'
      Origin = 'ETIQ_IMPRESSAO'
      Size = 1
    end
    object fdqryLISTA_ETIQUETAETIQ_QTDE_RECEPCIONADA: TIntegerField
      FieldName = 'ETIQ_QTDE_RECEPCIONADA'
      Origin = 'ETIQ_QTDE_RECEPCIONADA'
    end
  end
  object dsLISTA_ETIQUETA: TDataSource
    DataSet = fdqryLISTA_ETIQUETA
    Left = 80
    Top = 168
  end
  object fdqryTB_ETIQUETA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEtiqueta
    SQL.Strings = (
      'select '
      '    tb_etiquetas.etiq_empresa,'
      '    tb_etiquetas.etiq_id,'
      '    tb_etiquetas.etiq_produto,'
      '    tb_etiquetas.etiq_costureiro,'
      '    tb_etiquetas.etiq_quantidade,'
      '    tb_etiquetas.etiq_pontos,'
      '    tb_etiquetas.etiq_emissao, '
      '    tb_etiquetas.etiq_qtde_recepcionada       '
      ''
      'from tb_etiquetas'
      ''
      'where '
      '   ('
      '      tb_etiquetas.etiq_empresa = :etiq_empresa)'
      '   and '
      '      (tb_etiquetas.etiq_id = :etiq_id)'
      '  '
      'order by tb_etiquetas.etiq_id')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'ETIQ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ETIQ_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ETIQUETAETIQ_EMPRESA: TIntegerField
      FieldName = 'ETIQ_EMPRESA'
      Origin = 'ETIQ_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ETIQUETAETIQ_ID: TIntegerField
      Alignment = taCenter
      FieldName = 'ETIQ_ID'
      Origin = 'ETIQ_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ETIQUETAETIQ_PRODUTO: TIntegerField
      Alignment = taCenter
      FieldName = 'ETIQ_PRODUTO'
      Origin = 'ETIQ_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ETIQUETAETIQ_COSTUREIRO: TIntegerField
      FieldName = 'ETIQ_COSTUREIRO'
      Origin = 'ETIQ_COSTUREIRO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ETIQUETAETIQ_QUANTIDADE: TIntegerField
      FieldName = 'ETIQ_QUANTIDADE'
      Origin = 'ETIQ_QUANTIDADE'
      Required = True
    end
    object fdqryTB_ETIQUETAETIQ_PONTOS: TCurrencyField
      FieldName = 'ETIQ_PONTOS'
      Origin = 'ETIQ_PONTOS'
      currency = False
    end
    object fdqryTB_ETIQUETAETIQ_EMISSAO: TDateField
      FieldName = 'ETIQ_EMISSAO'
      Origin = 'ETIQ_EMISSAO'
    end
    object fdqryTB_ETIQUETAETIQ_QTDE_RECEPCIONADA: TIntegerField
      FieldName = 'ETIQ_QTDE_RECEPCIONADA'
      Origin = 'ETIQ_QTDE_RECEPCIONADA'
    end
  end
  object dsTB_ETIQUETA: TDataSource
    DataSet = fdqryTB_ETIQUETA
    Left = 224
    Top = 168
  end
  object ACBrETQ: TACBrETQ
    Unidade = etqMilimetros
    Porta = 'LPT1'
    Ativo = False
    Device.HandShake = hsRTS_CTS
    Device.HardFlow = True
    Left = 224
    Top = 42
  end
  object frxDBEtiquetas: TfrxDBDataset
    UserName = 'frxDBEtiquetas'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ETIQ_EMPRESA=ETIQ_EMPRESA'
      'ETIQ_ID=ETIQ_ID'
      'ETIQ_PRODUTO=ETIQ_PRODUTO'
      'ETIQ_COSTUREIRO=ETIQ_COSTUREIRO'
      'ETIQ_QUANTIDADE=ETIQ_QUANTIDADE'
      'ETIQ_PONTOS=ETIQ_PONTOS'
      'ETIQ_EMISSAO=ETIQ_EMISSAO'
      'ETIQ_IMPRESSAO=ETIQ_IMPRESSAO'
      'ETIQ_QTDE_RECEPCIONADA=ETIQ_QTDE_RECEPCIONADA'
      'COST_NOME=COST_NOME'
      'PRD_DESCRICAO=PRD_DESCRICAO')
    DataSet = fdqryRel_Etiquetas
    BCDToCurrency = False
    Left = 528
    Top = 8
  end
  object fdqryRel_Etiquetas: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEtiqueta
    SQL.Strings = (
      'select '
      '    tb_etiquetas.etiq_empresa,'
      '    tb_etiquetas.etiq_id,'
      '    tb_etiquetas.etiq_produto,'
      '    tb_etiquetas.etiq_costureiro,'
      '    tb_etiquetas.etiq_quantidade,'
      '    tb_etiquetas.etiq_pontos,'
      '    tb_etiquetas.etiq_emissao,'
      '    tb_etiquetas.etiq_impressao,'
      '    tb_etiquetas.etiq_qtde_recepcionada,'
      '    tb_costureiro.cost_nome,'
      '    tb_produto.prd_descricao'
      'from tb_etiquetas'
      
        '   left outer join tb_costureiro on (tb_etiquetas.etiq_empresa =' +
        ' tb_costureiro.cost_empresa) and (tb_etiquetas.etiq_costureiro =' +
        ' tb_costureiro.cost_id)'
      
        '   left outer join tb_produto on (tb_etiquetas.etiq_empresa = tb' +
        '_produto.prd_empresa) and (tb_etiquetas.etiq_produto = tb_produt' +
        'o.prd_id)'
      'where '
      '   ('
      
        '      (tb_etiquetas.etiq_emissao between :data_inicial and :data' +
        '_final)'
      '   )')
    Left = 528
    Top = 120
    ParamData = <
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRel_EtiquetasETIQ_EMPRESA: TIntegerField
      FieldName = 'ETIQ_EMPRESA'
      Origin = 'ETIQ_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_EtiquetasETIQ_ID: TIntegerField
      FieldName = 'ETIQ_ID'
      Origin = 'ETIQ_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_EtiquetasETIQ_PRODUTO: TIntegerField
      FieldName = 'ETIQ_PRODUTO'
      Origin = 'ETIQ_PRODUTO'
      Required = True
    end
    object fdqryRel_EtiquetasETIQ_COSTUREIRO: TIntegerField
      FieldName = 'ETIQ_COSTUREIRO'
      Origin = 'ETIQ_COSTUREIRO'
    end
    object fdqryRel_EtiquetasETIQ_QUANTIDADE: TIntegerField
      FieldName = 'ETIQ_QUANTIDADE'
      Origin = 'ETIQ_QUANTIDADE'
      Required = True
    end
    object fdqryRel_EtiquetasETIQ_PONTOS: TCurrencyField
      FieldName = 'ETIQ_PONTOS'
      Origin = 'ETIQ_PONTOS'
      DisplayFormat = ',0.00'
      currency = False
    end
    object fdqryRel_EtiquetasETIQ_EMISSAO: TDateField
      FieldName = 'ETIQ_EMISSAO'
      Origin = 'ETIQ_EMISSAO'
    end
    object fdqryRel_EtiquetasETIQ_IMPRESSAO: TStringField
      FieldName = 'ETIQ_IMPRESSAO'
      Origin = 'ETIQ_IMPRESSAO'
      Size = 1
    end
    object fdqryRel_EtiquetasETIQ_QTDE_RECEPCIONADA: TIntegerField
      FieldName = 'ETIQ_QTDE_RECEPCIONADA'
      Origin = 'ETIQ_QTDE_RECEPCIONADA'
    end
    object fdqryRel_EtiquetasCOST_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COST_NOME'
      Origin = 'COST_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryRel_EtiquetasPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
  end
  object dsRel_Etiquetas: TDataSource
    DataSet = fdqryRel_Etiquetas
    Left = 528
    Top = 176
  end
  object frxEtiquetas: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43547.661954189800000000
    ReportOptions.LastChange = 43551.727838506940000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 528
    Top = 64
    Datasets = <
      item
        DataSet = frxDBEtiquetas
        DataSetName = 'frxDBEtiquetas'
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelEtiquetasCostureiros: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 143.401660240000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 15.118120000000000000
          Top = 10.779530000000000000
          Width = 306.141930000000000000
          Height = 71.811070000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '    RELAT'#211'RIO'
            '     ETIQUETAS '
            'DE COSTUREIROS')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Align = baBottom
          Top = 116.944960000000000000
          Width = 718.110236220000000000
          Height = 26.456700240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 0.779530000000000000
          Top = 122.708720000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'N'#218'M.:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 63.827149050000000000
          Top = 122.708720000000000000
          Width = 188.316636190000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 308.378170000000000000
          Top = 122.708720000000000000
          Width = 102.047310000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'COSTUREIRO:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 556.165740000000000000
          Top = 122.708720000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'QTDE:')
          ParentFont = False
        end
        object Memo89: TfrxMemoView
          Left = 483.661720000000000000
          Top = 122.708720000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'TOTAL:')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 615.283860000000000000
          Top = 122.708720000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'REC:')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 662.976810000000000000
          Top = 122.708720000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'RESTA:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 343.937230000000000000
          Top = 7.559060000000000000
          Width = 359.055118110000000000
          Height = 78.590587800000000000
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo7: TfrxMemoView
          Left = 468.527830000000000000
          Top = 94.724490000000000000
          Width = 241.889920000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo8: TfrxMemoView
          Left = 0.779530000000000000
          Top = 94.724490000000000000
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
        end
        object Memo9: TfrxMemoView
          Left = 167.078850000000000000
          Top = 94.724490000000000000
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
        object Memo10: TfrxMemoView
          Left = 68.149660000000000000
          Top = 94.724490000000000000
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
        object Memo11: TfrxMemoView
          Left = 204.874150000000000000
          Top = 94.724490000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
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
        object Memo22: TfrxMemoView
          Left = 410.630180000000000000
          Top = 122.708720000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'PONTOS:')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 404.409710000000000000
        Width = 718.110700000000000000
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 20.897650000000000000
        Top = 272.126160000000000000
        Width = 718.110700000000000000
        DataSet = frxDBEtiquetas
        DataSetName = 'frxDBEtiquetas'
        RowCount = 0
        object frxDBDataset1ETIQ_ID: TfrxMemoView
          Left = 0.118120000000000000
          Top = 2.000000000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DataField = 'ETIQ_ID'
          DataSet = frxDBEtiquetas
          DataSetName = 'frxDBEtiquetas'
          DisplayFormat.DecimalSeparator = '0'
          DisplayFormat.FormatStr = '000000'
          DisplayFormat.Kind = fkNumeric
          Memo.UTF8W = (
            '[frxDBEtiquetas."ETIQ_ID"]')
        end
        object frxDBDataset1ETIQ_PRODUTO: TfrxMemoView
          Left = 63.827149050000000000
          Top = 2.000000000000000000
          Width = 241.889920000000000000
          Height = 18.897650000000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxDBEtiquetas
          DataSetName = 'frxDBEtiquetas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBEtiquetas."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object frxDBDataset1ETIQ_PONTOS: TfrxMemoView
          Left = 491.220780000000000000
          Top = 2.000000000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataSet = frxDBEtiquetas
          DataSetName = 'frxDBEtiquetas'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<frxDBEtiquetas."ETIQ_PONTOS"> * <frxDBEtiquetas."ETIQ_QTDE_REC' +
              'EPCIONADA">]')
          ParentFont = False
        end
        object frxDBDataset1ETIQ_COSTUREIRO: TfrxMemoView
          Left = 308.378170000000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'COST_NOME'
          DataSet = frxDBEtiquetas
          DataSetName = 'frxDBEtiquetas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBEtiquetas."COST_NOME"]')
          ParentFont = False
        end
        object frxDBDataset1ETIQ_QUANTIDADE: TfrxMemoView
          Left = 552.165740000000000000
          Top = 2.000000000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DataField = 'ETIQ_QUANTIDADE'
          DataSet = frxDBEtiquetas
          DataSetName = 'frxDBEtiquetas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBEtiquetas."ETIQ_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 612.386210000000000000
          Top = 2.000000000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DataField = 'ETIQ_QTDE_RECEPCIONADA'
          DataSet = frxDBEtiquetas
          DataSetName = 'frxDBEtiquetas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBEtiquetas."ETIQ_QTDE_RECEPCIONADA"]')
          ParentFont = False
        end
        object rpRestante: TfrxMemoView
          Left = 670.197280000000000000
          Top = 2.000000000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DataSet = frxDBEtiquetas
          DataSetName = 'frxDBEtiquetas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<frxDBEtiquetas."ETIQ_QUANTIDADE"> - <frxDBEtiquetas."ETIQ_QTDE' +
              '_RECEPCIONADA">]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 425.748300000000000000
          Top = 2.000000000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DataSet = frxDBEtiquetas
          DataSetName = 'frxDBEtiquetas'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBEtiquetas."ETIQ_PONTOS"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 26.456710000000000000
        Top = 222.992270000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBEtiquetas."ETIQ_EMISSAO"'
        object Memo6: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            'EMISS'#195'O: [<frxDBEtiquetas."ETIQ_EMISSAO">]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 26.456710000000000000
        Top = 317.480520000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 552.165740000000000000
          Top = 5.000000000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBEtiquetas."ETIQ_QUANTIDADE">,MasterData1)]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 333.850650000000000000
          Top = 5.000000000000000000
          Width = 162.519790000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            'Total Geral do Dia ..........:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 612.386210000000000000
          Top = 5.000000000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBEtiquetas."ETIQ_QTDE_RECEPCIONADA">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 670.197280000000000000
          Top = 5.000000000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBEtiquetas."ETIQ_QUANTIDADE"> - <frxDBEtiquetas."ETIQ_' +
              'QTDE_RECEPCIONADA">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 498.779840000000000000
          Top = 5.000000000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBEtiquetas."ETIQ_PONTOS"> * <frxDBEtiquetas."ETIQ_QTDE' +
              '_RECEPCIONADA">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
end
