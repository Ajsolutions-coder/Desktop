object DMApto: TDMApto
  Height = 474
  Width = 861
  object fdtrnsApto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 76
    Top = 32
  end
  object fdqryLISTA_APTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsApto
    SQL.Strings = (
      'select'
      '    ap.ap_empresa,'
      '    ap.ap_id,'
      '    ap.ap_descricao,'
      '    ap.ap_tipo_ap,'
      '    ap.ap_valor_diaria,'
      '    ap.ap_ramal,'
      '    ap.ap_status,'
      '    ap.ap_ocupacao,'
      '    ap.ap_bloco,  '
      '    coalesce(tap.tap_descricao, '#39#39') as tap_descricao,'
      '    coalesce(tap.tap_abrev, '#39#39')      as tap_abrev,'
      '    coalesce(bap.bap_descricao, '#39#39') as bloco_descricao'
      'from tb_apartamento ap'
      ''
      'left join tb_tipo_ap tap'
      '       on tap.tap_empresa = ap.ap_empresa'
      '      and tap.tap_id      = ap.ap_tipo_ap'
      ''
      'left join tb_bloco_apto bap'
      '       on bap.bap_empresa = ap.ap_empresa'
      '      and bap.bap_bloco   = ap.ap_bloco'
      ''
      'where ap.ap_empresa = :ap_empresa'
      ''
      'order by ap.ap_id;')
    Left = 76
    Top = 104
    ParamData = <
      item
        Name = 'AP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_APTOAP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'AP_ID'
      Origin = 'AP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_APTOAP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'AP_DESCRICAO'
      Origin = 'AP_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_APTOAP_TIPO_AP: TIntegerField
      DisplayLabel = 'Tipo'
      FieldName = 'AP_TIPO_AP'
      Origin = 'AP_TIPO_AP'
    end
    object fdqryLISTA_APTOAP_VALOR_DIARIA: TBCDField
      DisplayLabel = 'Valor Di'#225'ria'
      FieldName = 'AP_VALOR_DIARIA'
      Origin = 'AP_VALOR_DIARIA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_APTOAP_RAMAL: TStringField
      DisplayLabel = 'Ramal'
      FieldName = 'AP_RAMAL'
      Origin = 'AP_RAMAL'
      Size = 10
    end
    object fdqryLISTA_APTOTAP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Apto'
      FieldName = 'TAP_DESCRICAO'
      Origin = 'TAP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_APTOTAP_ABREV: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Abreviatura'
      FieldName = 'TAP_ABREV'
      Origin = 'TAP_ABREV'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_APTOAP_STATUS: TStringField
      FieldName = 'AP_STATUS'
      Origin = 'AP_STATUS'
      Size = 1
    end
    object fdqryLISTA_APTOAP_OCUPACAO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Ocupa'#231#227'o'
      FieldName = 'AP_OCUPACAO'
      Origin = 'AP_OCUPACAO'
    end
    object fdqryLISTA_APTOAP_BLOCO: TIntegerField
      DisplayLabel = 'Bloco'
      FieldName = 'AP_BLOCO'
      Origin = 'AP_BLOCO'
    end
    object fdqryLISTA_APTOBLOCO_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Bloco Descri'#231#227'o'
      FieldName = 'BLOCO_DESCRICAO'
      Origin = 'BLOCO_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
  end
  object fdqryTB_APTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsApto
    SQL.Strings = (
      ' select *'
      ' from tb_apartamento'
      ' where'
      '     (tb_apartamento.ap_empresa = :ap_empresa)'
      '   and'
      '     (tb_apartamento.ap_id = :ap_id)')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'AP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_APTOAP_EMPRESA: TIntegerField
      FieldName = 'AP_EMPRESA'
      Origin = 'AP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_APTOAP_ID: TIntegerField
      FieldName = 'AP_ID'
      Origin = 'AP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_APTOAP_DESCRICAO: TStringField
      FieldName = 'AP_DESCRICAO'
      Origin = 'AP_DESCRICAO'
      Size = 100
    end
    object fdqryTB_APTOAP_TIPO_AP: TIntegerField
      FieldName = 'AP_TIPO_AP'
      Origin = 'AP_TIPO_AP'
    end
    object fdqryTB_APTOAP_VALOR_DIARIA: TBCDField
      FieldName = 'AP_VALOR_DIARIA'
      Origin = 'AP_VALOR_DIARIA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_APTOAP_RAMAL: TStringField
      FieldName = 'AP_RAMAL'
      Origin = 'AP_RAMAL'
      Size = 10
    end
    object fdqryTB_APTOAP_DETALHES: TBlobField
      FieldName = 'AP_DETALHES'
      Origin = 'AP_DETALHES'
    end
    object fdqryTB_APTOAP_STATUS: TStringField
      FieldName = 'AP_STATUS'
      Origin = 'AP_STATUS'
      Size = 1
    end
    object fdqryTB_APTOAP_OCUPACAO: TIntegerField
      Alignment = taCenter
      FieldName = 'AP_OCUPACAO'
      Origin = 'AP_OCUPACAO'
    end
    object fdqryTB_APTOAP_NUMERO: TStringField
      FieldName = 'AP_NUMERO'
      Origin = 'AP_NUMERO'
      Size = 10
    end
    object fdqryTB_APTOAP_BLOCO: TIntegerField
      FieldName = 'AP_BLOCO'
      Origin = 'AP_BLOCO'
    end
  end
  object dsLISTA_APTO: TDataSource
    DataSet = fdqryLISTA_APTO
    Left = 76
    Top = 162
  end
  object dsTB_APTO: TDataSource
    DataSet = fdqryTB_APTO
    Left = 224
    Top = 162
  end
  object dsPESQUISA_APARTAMENTO: TDataSource
    DataSet = fdqryPESQUISA_APTO
    Left = 372
    Top = 162
  end
  object fdqryPESQUISA_APTO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '    ap.ap_empresa,'
      '    ap.ap_id,'
      '    ap.ap_descricao,'
      '    ap.ap_valor_diaria,'
      '    ap.ap_ramal,'
      '    ap.ap_tipo_ap,'
      '    ap.ap_bloco,'
      '    tap.tap_descricao,'
      '    tap.tap_abrev'
      'from tb_apartamento ap'
      'left join tb_tipo_ap tap'
      '       on tap.tap_empresa = ap.ap_empresa'
      '      and tap.tap_id      = ap.ap_tipo_ap'
      'where ap.ap_empresa = :ap_empresa'
      'order by ap.ap_descricao;')
    Left = 372
    Top = 104
    ParamData = <
      item
        Name = 'AP_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryPESQUISA_APTOAP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'AP_ID'
      Origin = 'AP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_APTOAP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 50
      FieldName = 'AP_DESCRICAO'
      Origin = 'AP_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_APTOAP_VALOR_DIARIA: TBCDField
      DisplayLabel = 'Valor Di'#225'ria'
      DisplayWidth = 13
      FieldName = 'AP_VALOR_DIARIA'
      Origin = 'AP_VALOR_DIARIA'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_APTOAP_RAMAL: TStringField
      DisplayLabel = 'Ramal'
      DisplayWidth = 6
      FieldName = 'AP_RAMAL'
      Origin = 'AP_RAMAL'
      Size = 10
    end
    object fdqryPESQUISA_APTOAP_TIPO_AP: TIntegerField
      DisplayLabel = 'Tipo'
      DisplayWidth = 6
      FieldName = 'AP_TIPO_AP'
      Origin = 'AP_TIPO_AP'
    end
    object fdqryPESQUISA_APTOTAP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Apto'
      DisplayWidth = 30
      FieldName = 'TAP_DESCRICAO'
      Origin = 'TAP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_APTOTAP_ABREV: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Abreviatura'
      DisplayWidth = 15
      FieldName = 'TAP_ABREV'
      Origin = 'TAP_ABREV'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPESQUISA_APTOAP_BLOCO: TIntegerField
      FieldName = 'AP_BLOCO'
      Origin = 'AP_BLOCO'
      Visible = False
    end
  end
  object fdqryREL_MANUTENCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsApto
    SQL.Strings = (
      ' select'
      '    tb_apartamento.ap_empresa,'
      '    tb_apartamento.ap_id,'
      '    tb_apartamento.ap_descricao,'
      '    tb_apartamento.ap_tipo_ap,'
      '    tb_apartamento.ap_valor_diaria,'
      '    tb_apartamento.ap_ramal,'
      '    tb_apartamento.ap_status,'
      '    tb_tipo_ap.tap_descricao,'
      '    tb_tipo_ap.tap_abrev'
      ' from tb_apartamento'
      
        '    left outer join tb_tipo_ap on (tb_apartamento.ap_empresa = t' +
        'b_tipo_ap.tap_empresa) and (tb_apartamento.ap_tipo_ap = tb_tipo_' +
        'ap.tap_id)'
      ' where'
      '     (tb_apartamento.ap_empresa = :ap_empresa)'
      '   and'
      '     (tb_apartamento.ap_status = '#39'M'#39') '
      'order by tb_apartamento.ap_id')
    Left = 532
    Top = 104
    ParamData = <
      item
        Name = 'AP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_MANUTENCAOAP_EMPRESA: TIntegerField
      FieldName = 'AP_EMPRESA'
      Origin = 'AP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_MANUTENCAOAP_ID: TIntegerField
      FieldName = 'AP_ID'
      Origin = 'AP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_MANUTENCAOAP_DESCRICAO: TStringField
      FieldName = 'AP_DESCRICAO'
      Origin = 'AP_DESCRICAO'
      Size = 100
    end
    object fdqryREL_MANUTENCAOAP_TIPO_AP: TIntegerField
      FieldName = 'AP_TIPO_AP'
      Origin = 'AP_TIPO_AP'
    end
    object fdqryREL_MANUTENCAOAP_VALOR_DIARIA: TBCDField
      FieldName = 'AP_VALOR_DIARIA'
      Origin = 'AP_VALOR_DIARIA'
      Precision = 18
      Size = 2
    end
    object fdqryREL_MANUTENCAOAP_RAMAL: TStringField
      FieldName = 'AP_RAMAL'
      Origin = 'AP_RAMAL'
      Size = 10
    end
    object fdqryREL_MANUTENCAOAP_STATUS: TStringField
      FieldName = 'AP_STATUS'
      Origin = 'AP_STATUS'
      Size = 1
    end
    object fdqryREL_MANUTENCAOTAP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TAP_DESCRICAO'
      Origin = 'TAP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_MANUTENCAOTAP_ABREV: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TAP_ABREV'
      Origin = 'TAP_ABREV'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object frxdbREL_MANUTENCAO: TfrxDBDataset
    UserName = 'frxDBDatasetRelManutencao'
    CloseDataSource = False
    FieldAliases.Strings = (
      'AP_EMPRESA=AP_EMPRESA'
      'AP_ID=AP_ID'
      'AP_DESCRICAO=AP_DESCRICAO'
      'AP_TIPO_AP=AP_TIPO_AP'
      'AP_VALOR_DIARIA=AP_VALOR_DIARIA'
      'AP_RAMAL=AP_RAMAL'
      'AP_STATUS=AP_STATUS'
      'TAP_DESCRICAO=TAP_DESCRICAO'
      'TAP_ABREV=TAP_ABREV')
    DataSet = fdqryREL_MANUTENCAO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 537
    Top = 156
  end
  object frxREL_MANUTENCAO: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43454.412171655080000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 537
    Top = 204
    Datasets = <
      item
        DataSet = frxdbREL_MANUTENCAO
        DataSetName = 'frxDBDatasetRelManutencao'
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
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelListagemReserva: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.897650000000000000
        Top = 177.637910000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbREL_MANUTENCAO
        DataSetName = 'frxDBDatasetRelManutencao'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 3.889610000000000000
          Width = 39.488250000000000000
          Height = 15.118120000000000000
          DataField = 'AP_ID'
          DataSet = frxdbREL_MANUTENCAO
          DataSetName = 'frxDBDatasetRelManutencao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRelManutencao."AP_ID"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 43.000000000000000000
          Top = 3.889610000000000000
          Width = 543.488250000000000000
          Height = 15.118120000000000000
          DataSet = frxdbREL_MANUTENCAO
          DataSetName = 'frxDBDatasetRelManutencao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRelManutencao."AP_DESCRICAO"] - [frxDBDatasetRelMan' +
              'utencao."TAP_DESCRICAO"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 23.456710000000000000
        Top = 260.787570000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 664.000000000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 99.504020000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 75.826840000000000000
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
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 3.779530000000000000
          Width = 494.173470000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 37.015770000000000000
          Width = 491.338900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 58.031540000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 153.519790000000000000
          Top = 58.031583940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 66.590600000000000000
          Top = 58.031583940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 498.630167800000000000
          Top = 3.779530000000000000
          Width = 253.228278110000000000
          Height = 51.677167800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 58.031540000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 79.606370000000000000
          Width = 39.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Apto')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 43.000000000000000000
          Top = 80.102350000000000000
          Width = 543.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o Apto')
          ParentFont = False
        end
      end
    end
  end
  object fdqryLISTA_TABELA_APTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsApto
    SQL.Strings = (
      'select '
      '    tb_tabela_preco_apto.tpa_empresa,'
      '    tb_tabela_preco_apto.tpa_apto,'
      '    tb_tabela_preco_apto.tpa_sequencial,'
      '    tb_tabela_preco_apto.tpa_qtde_hospedes,'
      '    tb_tabela_preco_apto.tpa_valor'
      'from tb_tabela_preco_apto'
      'where '
      '   ('
      '      (tb_tabela_preco_apto.tpa_empresa = :tpa_empresa)'
      '   and '
      '      (tb_tabela_preco_apto.tpa_apto = :tpa_apto)'
      '   )'
      'order by tb_tabela_preco_apto.tpa_qtde_hospedes ')
    Left = 75
    Top = 224
    ParamData = <
      item
        Name = 'TPA_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'TPA_APTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_TABELA_APTOTPA_EMPRESA: TIntegerField
      FieldName = 'TPA_EMPRESA'
      Origin = 'TPA_EMPRESA'
      Required = True
      Visible = False
    end
    object fdqryLISTA_TABELA_APTOTPA_APTO: TIntegerField
      FieldName = 'TPA_APTO'
      Origin = 'TPA_APTO'
      Required = True
      Visible = False
    end
    object fdqryLISTA_TABELA_APTOTPA_SEQUENCIAL: TIntegerField
      Alignment = taCenter
      FieldName = 'TPA_SEQUENCIAL'
      Origin = 'TPA_SEQUENCIAL'
      Required = True
      Visible = False
    end
    object fdqryLISTA_TABELA_APTOTPA_QTDE_HOSPEDES: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Qtde H'#243'sp.'
      FieldName = 'TPA_QTDE_HOSPEDES'
      Origin = 'TPA_QTDE_HOSPEDES'
    end
    object fdqryLISTA_TABELA_APTOTPA_VALOR: TBCDField
      DisplayLabel = 'Valor Di'#225'ria'
      FieldName = 'TPA_VALOR'
      Origin = 'TPA_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_TABELA_APTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_TABELA_APTO
    Left = 75
    Top = 280
  end
end
