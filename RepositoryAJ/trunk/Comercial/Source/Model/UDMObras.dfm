object DMObras: TDMObras
  OldCreateOrder = False
  Height = 366
  Width = 944
  object fdtrnsObras: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_OBRAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsObras
    SQL.Strings = (
      'select '
      '    tb_obras.obr_empresa,'
      '    tb_obras.obr_id,'
      '    tb_obras.obr_descricao,'
      '    tb_obras.obr_cliente,    '
      '    tb_obras.obr_contato01,'
      '    tb_obras.obr_contato02,'
      '    tb_obras.obr_endereco,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_obras'
      
        '   left outer join tb_cliente on (tb_obras.obr_empresa = tb_clie' +
        'nte.cli_empresa) and (tb_obras.obr_cliente = tb_cliente.cli_id)'
      ' where'
      
        '   (tb_obras.obr_empresa =:obr_empresa) order by tb_obras.obr_id' +
        ' desc')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'OBR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_OBRASOBR_EMPRESA: TIntegerField
      FieldName = 'OBR_EMPRESA'
      Origin = 'OBR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_OBRASOBR_ID: TIntegerField
      FieldName = 'OBR_ID'
      Origin = 'OBR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_OBRASOBR_DESCRICAO: TStringField
      FieldName = 'OBR_DESCRICAO'
      Origin = 'OBR_DESCRICAO'
      Size = 255
    end
    object fdqryLISTA_OBRASOBR_CLIENTE: TIntegerField
      FieldName = 'OBR_CLIENTE'
      Origin = 'OBR_CLIENTE'
    end
    object fdqryLISTA_OBRASOBR_CONTATO01: TStringField
      FieldName = 'OBR_CONTATO01'
      Origin = 'OBR_CONTATO01'
      Size = 30
    end
    object fdqryLISTA_OBRASOBR_CONTATO02: TStringField
      FieldName = 'OBR_CONTATO02'
      Origin = 'OBR_CONTATO02'
      Size = 30
    end
    object fdqryLISTA_OBRASOBR_ENDERECO: TStringField
      FieldName = 'OBR_ENDERECO'
      Origin = 'OBR_ENDERECO'
      Size = 80
    end
    object fdqryLISTA_OBRASCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_OBRAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsObras
    SQL.Strings = (
      'select '
      '    tb_obras.obr_empresa,'
      '    tb_obras.obr_id,'
      '    tb_obras.obr_descricao,'
      '    tb_obras.obr_cliente,    '
      '    tb_obras.obr_contato01,'
      '    tb_obras.obr_contato02,'
      '    tb_obras.obr_endereco'
      'from tb_obras'
      'where '
      '   ('
      '      (tb_obras.obr_empresa = :obr_empresa)'
      '   and '
      '      (tb_obras.obr_id = :obr_id)'
      '   )')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'OBR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OBR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_OBRASOBR_EMPRESA: TIntegerField
      FieldName = 'OBR_EMPRESA'
      Origin = 'OBR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_OBRASOBR_ID: TIntegerField
      FieldName = 'OBR_ID'
      Origin = 'OBR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_OBRASOBR_DESCRICAO: TStringField
      FieldName = 'OBR_DESCRICAO'
      Origin = 'OBR_DESCRICAO'
      Size = 255
    end
    object fdqryTB_OBRASOBR_CLIENTE: TIntegerField
      FieldName = 'OBR_CLIENTE'
      Origin = 'OBR_CLIENTE'
    end
    object fdqryTB_OBRASOBR_CONTATO01: TStringField
      FieldName = 'OBR_CONTATO01'
      Origin = 'OBR_CONTATO01'
      Size = 30
    end
    object fdqryTB_OBRASOBR_CONTATO02: TStringField
      FieldName = 'OBR_CONTATO02'
      Origin = 'OBR_CONTATO02'
      Size = 30
    end
    object fdqryTB_OBRASOBR_ENDERECO: TStringField
      FieldName = 'OBR_ENDERECO'
      Origin = 'OBR_ENDERECO'
      Size = 80
    end
  end
  object dsLISTA_OBRAS: TDataSource
    DataSet = fdqryLISTA_OBRAS
    Left = 80
    Top = 168
  end
  object dsTB_OBRAS: TDataSource
    DataSet = fdqryTB_OBRAS
    Left = 224
    Top = 168
  end
  object fdqryPESQUISA_OBRA: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_obras.obr_empresa,'
      '    tb_obras.obr_id,'
      '    tb_obras.obr_descricao,'
      '    tb_obras.obr_cliente,'
      '    tb_obras.obr_obraitens,'
      '    tb_obras.obr_contato01,'
      '    tb_obras.obr_contato02,'
      '    tb_obras.obr_endereco'
      ''
      'from tb_obras'
      'where '
      '   ('
      '     (tb_obras.obr_empresa = :obr_empresa)      '
      ''
      '   )'
      '')
    Left = 362
    Top = 105
    ParamData = <
      item
        Name = 'OBR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_OBRAOBR_ID: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 7
      FieldName = 'OBR_ID'
      Origin = 'OBR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_OBRAOBR_ENDERECO: TStringField
      DisplayLabel = 'Obra / Endere'#231'o'
      DisplayWidth = 60
      FieldName = 'OBR_ENDERECO'
      Origin = 'OBR_ENDERECO'
      Size = 80
    end
    object fdqryPESQUISA_OBRAOBR_CLIENTE: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Cliente'
      DisplayWidth = 7
      FieldName = 'OBR_CLIENTE'
      Origin = 'OBR_CLIENTE'
    end
    object fdqryPESQUISA_OBRAOBR_CONTATO01: TStringField
      DisplayLabel = 'Contato 01'
      DisplayWidth = 30
      FieldName = 'OBR_CONTATO01'
      Origin = 'OBR_CONTATO01'
      Size = 30
    end
    object fdqryPESQUISA_OBRAOBR_CONTATO02: TStringField
      DisplayLabel = 'Contato 02'
      DisplayWidth = 30
      FieldName = 'OBR_CONTATO02'
      Origin = 'OBR_CONTATO02'
      Size = 30
    end
  end
  object dsPESQUISA_OBRA: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_OBRA
    Left = 362
    Top = 171
  end
  object fdqryREL_OBRAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsObras
    SQL.Strings = (
      'select '
      '    tb_obras.obr_empresa,'
      '    tb_obras.obr_id,'
      '    tb_obras.obr_descricao,'
      '    tb_obras.obr_cliente,'
      '    tb_obras.obr_obraitens,'
      '    tb_obras.obr_contato01,'
      '    tb_obras.obr_contato02,'
      '    tb_obras.obr_endereco,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_obras'
      
        '   left outer join tb_cliente on (tb_obras.obr_empresa = tb_clie' +
        'nte.cli_empresa) and (tb_obras.obr_cliente = tb_cliente.cli_id)'
      ' where'
      '   (tb_obras.obr_empresa =:obr_empresa)'
      ' order by tb_obras.obr_descricao')
    Left = 680
    Top = 80
    ParamData = <
      item
        Name = 'OBR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryREL_OBRASOBR_EMPRESA: TIntegerField
      FieldName = 'OBR_EMPRESA'
      Origin = 'OBR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_OBRASOBR_ID: TIntegerField
      FieldName = 'OBR_ID'
      Origin = 'OBR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_OBRASOBR_DESCRICAO: TStringField
      FieldName = 'OBR_DESCRICAO'
      Origin = 'OBR_DESCRICAO'
      Size = 255
    end
    object fdqryREL_OBRASOBR_CLIENTE: TIntegerField
      FieldName = 'OBR_CLIENTE'
      Origin = 'OBR_CLIENTE'
    end
    object fdqryREL_OBRASOBR_OBRAITENS: TIntegerField
      FieldName = 'OBR_OBRAITENS'
      Origin = 'OBR_OBRAITENS'
    end
    object fdqryREL_OBRASOBR_CONTATO01: TStringField
      FieldName = 'OBR_CONTATO01'
      Origin = 'OBR_CONTATO01'
      Size = 30
    end
    object fdqryREL_OBRASOBR_CONTATO02: TStringField
      FieldName = 'OBR_CONTATO02'
      Origin = 'OBR_CONTATO02'
      Size = 30
    end
    object fdqryREL_OBRASOBR_ENDERECO: TStringField
      FieldName = 'OBR_ENDERECO'
      Origin = 'OBR_ENDERECO'
      Size = 80
    end
    object fdqryREL_OBRASCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object frxdbdtstITENS_COMPRADOS: TfrxDBDataset
    UserName = 'frxDBDatasetREL_OBRAS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OBR_EMPRESA=OBR_EMPRESA'
      'OBR_ID=OBR_ID'
      'OBR_DESCRICAO=OBR_DESCRICAO'
      'OBR_CLIENTE=OBR_CLIENTE'
      'OBR_OBRAITENS=OBR_OBRAITENS'
      'OBR_CONTATO01=OBR_CONTATO01'
      'OBR_CONTATO02=OBR_CONTATO02'
      'OBR_ENDERECO=OBR_ENDERECO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME')
    DataSet = fdqryREL_OBRAS
    BCDToCurrency = False
    Left = 681
    Top = 135
  end
  object frxREL_OBRAS: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43487.373169502320000000
    ReportOptions.LastChange = 43487.373169502320000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 680
    Top = 200
    Datasets = <
      item
        DataSet = frxdbdtstITENS_COMPRADOS
        DataSetName = 'frxDBDatasetREL_OBRAS'
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vDescPeriodo'
        Value = ''
      end
      item
        Name = 'vNomeEmpresa'
        Value = ''
      end
      item
        Name = 'vDescFiltros'
        Value = ''
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 114.897654880000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo23: TfrxMemoView
          Width = 374.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Listagem Positiva'#231#227'o de Clientes')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 3.779530000000000000
          Top = 30.236239999999990000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescPeriodo]')
          ParentFont = False
          WordWrap = False
        end
        object Memo28: TfrxMemoView
          Left = 3.779530000000000000
          Top = 73.252010000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo29: TfrxMemoView
          Left = 155.740260000000000000
          Top = 73.252053940000000000
          Width = 124.724490000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo38: TfrxMemoView
          Left = 391.850650000000000000
          Width = 359.055350000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 3.779530000000000000
          Top = 51.133890000000010000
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
        object Memo12: TfrxMemoView
          Left = 1.779530000000000000
          Top = 94.488188976378000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 2.731910950000000000
          Top = 95.874145120000000000
          Width = 49.133850940000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 54.385454260000000000
          Top = 95.874145120000000000
          Width = 434.473408100000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'Memo14OnBeforePrint'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cidade')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 493.803030950000000000
          Top = 95.874145120000000000
          Width = 71.473717140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Clientes Ativos')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 675.370130950000000000
          Top = 95.874145120000000000
          Width = 79.032777140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Faturado')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 567.017625240000000000
          Top = 95.874145120000000000
          Width = 63.914657140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Atendidos')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 634.401980000000000000
          Top = 95.874145120000000000
          Width = 37.457947140000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '(%)')
          ParentFont = False
        end
      end
    end
  end
end
