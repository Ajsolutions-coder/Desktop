object DMPerda: TDMPerda
  OldCreateOrder = False
  Height = 345
  Width = 410
  object fdtrnsPerda: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 32
  end
  object fdqryLISTA_PERDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPerda
    SQL.Strings = (
      'select '
      '    tb_perda.prd_empresa,'
      '    tb_perda.prd_id,'
      '    tb_perda.prd_produto,'
      '    tb_perda.prd_dt_emissao,'
      '    tb_perda.prd_dt_lancamento,'
      '    tb_perda.prd_tipo,'
      '    tb_perda.prd_status,'
      '    tb_perda.prd_quantidade,'
      '    tb_perda.prd_usuario,'
      '    tb_perda.prd_observacao,'
      '    tb_perda.prd_valor_unitario,'
      '    tb_perda.prd_valor_total,'
      '    tb_produto.prd_descricao'
      'from tb_produto'
      
        '   right outer join tb_perda on (tb_produto.prd_empresa = tb_per' +
        'da.prd_empresa) and (tb_produto.prd_id = tb_perda.prd_produto)'
      'where '
      '   ('
      '      (tb_perda.prd_empresa = :prd_empresa)'
      '   )'
      'order by tb_perda.prd_id desc')
    Left = 72
    Top = 96
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PERDAPRD_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PERDAPRD_ID: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PERDAPRD_PRODUTO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'PRD_PRODUTO'
      Origin = 'PRD_PRODUTO'
    end
    object fdqryLISTA_PERDAPRD_DT_EMISSAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PRD_DT_EMISSAO'
      Origin = 'PRD_DT_EMISSAO'
    end
    object fdqryLISTA_PERDAPRD_DT_LANCAMENTO: TSQLTimeStampField
      Alignment = taCenter
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'PRD_DT_LANCAMENTO'
      Origin = 'PRD_DT_LANCAMENTO'
    end
    object fdqryLISTA_PERDAPRD_TIPO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo'
      FieldName = 'PRD_TIPO'
      Origin = 'PRD_TIPO'
      Size = 1
    end
    object fdqryLISTA_PERDAPRD_STATUS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryLISTA_PERDAPRD_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRD_QUANTIDADE'
      Origin = 'PRD_QUANTIDADE'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PERDAPRD_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PRD_USUARIO'
      Origin = 'PRD_USUARIO'
    end
    object fdqryLISTA_PERDAPRD_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PRD_OBSERVACAO'
      Origin = 'PRD_OBSERVACAO'
    end
    object fdqryLISTA_PERDAPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PERDAPRD_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'PRD_VALOR_UNITARIO'
      Origin = 'PRD_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PERDAPRD_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PRD_VALOR_TOTAL'
      Origin = 'PRD_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object fdqryTB_PERDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPerda
    SQL.Strings = (
      'select '
      '    tb_perda.prd_empresa,'
      '    tb_perda.prd_id,'
      '    tb_perda.prd_produto,'
      '    tb_perda.prd_dt_emissao,'
      '    tb_perda.prd_dt_lancamento,'
      '    tb_perda.prd_tipo,'
      '    tb_perda.prd_status,'
      '    tb_perda.prd_quantidade,'
      '    tb_perda.prd_valor_unitario,'
      '    tb_perda.prd_valor_total,'
      '    tb_perda.prd_usuario,'
      '    tb_perda.prd_observacao'
      'from tb_perda'
      'where '
      '   ('
      '      (tb_perda.prd_empresa = :prd_empresa)'
      '   and'
      '      (tb_perda.prd_id = :prd_id)'
      '   )')
    Left = 192
    Top = 96
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRD_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PERDAPRD_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PERDAPRD_ID: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PERDAPRD_PRODUTO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'PRD_PRODUTO'
      Origin = 'PRD_PRODUTO'
    end
    object fdqryTB_PERDAPRD_DT_EMISSAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PRD_DT_EMISSAO'
      Origin = 'PRD_DT_EMISSAO'
    end
    object fdqryTB_PERDAPRD_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'PRD_DT_LANCAMENTO'
      Origin = 'PRD_DT_LANCAMENTO'
    end
    object fdqryTB_PERDAPRD_TIPO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo'
      FieldName = 'PRD_TIPO'
      Origin = 'PRD_TIPO'
      Size = 1
    end
    object fdqryTB_PERDAPRD_STATUS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryTB_PERDAPRD_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRD_QUANTIDADE'
      Origin = 'PRD_QUANTIDADE'
      Precision = 18
    end
    object fdqryTB_PERDAPRD_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PRD_USUARIO'
      Origin = 'PRD_USUARIO'
    end
    object fdqryTB_PERDAPRD_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PRD_OBSERVACAO'
      Origin = 'PRD_OBSERVACAO'
    end
    object fdqryTB_PERDAPRD_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'PRD_VALOR_UNITARIO'
      Origin = 'PRD_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_PERDAPRD_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PRD_VALOR_TOTAL'
      Origin = 'PRD_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsLISTA_PERDA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PERDA
    Left = 72
    Top = 168
  end
  object dsTB_PERDA: TDataSource
    DataSet = fdqryTB_PERDA
    Left = 192
    Top = 168
  end
  object fdqryRELATORIO_PERDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPerda
    SQL.Strings = (
      'select '
      '    tb_perda.prd_empresa,'
      '    tb_perda.prd_id,'
      '    tb_perda.prd_produto,'
      '    tb_perda.prd_dt_emissao,'
      '    tb_perda.prd_dt_lancamento,'
      '    case tb_perda.prd_tipo when '#39'Q'#39' then '#39'QUEBRA'#39
      '                           when '#39'U'#39' then '#39'USO CONSUMO'#39
      '    end as prd_tipo,'
      '    case tb_perda.prd_status when '#39'A'#39' then '#39'ABERTO'#39
      '                             when '#39'C'#39' then '#39'CANCELADO'#39
      '                             when '#39'F'#39' then '#39'FATURADO'#39
      '    end as prd_status,'
      '    tb_perda.prd_quantidade,'
      '    tb_perda.prd_usuario,'
      '    tb_perda.prd_observacao,'
      '    tb_produto.prd_descricao,'
      '    tb_usuario.usu_nome'
      'from tb_perda'
      
        '   left outer join tb_produto on (tb_perda.prd_empresa = tb_prod' +
        'uto.prd_empresa) and (tb_perda.prd_produto = tb_produto.prd_id)'
      
        '   left outer join tb_usuario on (tb_perda.prd_usuario = tb_usua' +
        'rio.usu_id)'
      'where '
      '   ('
      '      (tb_perda.prd_empresa = :prd_empresa)'
      '   )'
      'order by tb_perda.prd_id desc')
    Left = 304
    Top = 30
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRELATORIO_PERDAPRD_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRELATORIO_PERDAPRD_ID: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRELATORIO_PERDAPRD_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'PRD_PRODUTO'
      Origin = 'PRD_PRODUTO'
    end
    object fdqryRELATORIO_PERDAPRD_DT_EMISSAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PRD_DT_EMISSAO'
      Origin = 'PRD_DT_EMISSAO'
    end
    object fdqryRELATORIO_PERDAPRD_DT_LANCAMENTO: TSQLTimeStampField
      Alignment = taCenter
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'PRD_DT_LANCAMENTO'
      Origin = 'PRD_DT_LANCAMENTO'
    end
    object fdqryRELATORIO_PERDAPRD_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRD_QUANTIDADE'
      Origin = 'PRD_QUANTIDADE'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryRELATORIO_PERDAPRD_USUARIO: TIntegerField
      DisplayLabel = 'C'#243'd. Usu'#225'rio'
      FieldName = 'PRD_USUARIO'
      Origin = 'PRD_USUARIO'
    end
    object fdqryRELATORIO_PERDAPRD_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PRD_OBSERVACAO'
      Origin = 'PRD_OBSERVACAO'
    end
    object fdqryRELATORIO_PERDAPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRELATORIO_PERDAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryRELATORIO_PERDAPRD_TIPO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'PRD_TIPO'
      Origin = 'PRD_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 11
    end
    object fdqryRELATORIO_PERDAPRD_STATUS: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
  end
  object frxdbdtstPERDA: TfrxDBDataset
    UserName = 'frxDBDatasetPERDA'
    CloseDataSource = False
    DataSet = fdqryRELATORIO_PERDA
    BCDToCurrency = False
    Left = 304
    Top = 96
  end
  object frxrprtPERDA: TfrxReport
    Version = '4.15'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42031.694908564800000000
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
    Left = 304
    Top = 168
    Datasets = <
      item
        DataSet = frxdbdtstPERDA
        DataSetName = 'frxDBDatasetPERDA'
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
      end
      item
        Name = 'vPeriodoFiltro'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Color = clBlack
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header'
        Color = clBlack
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Group header'
        Color = 52479
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Data'
        Color = clNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Name = 'Group footer'
        Color = clNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header line'
        Color = clNone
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
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 151.181200000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstPERDA
        DataSetName = 'frxDBDatasetPERDA'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object frxDBDatasetPERDAPRD_DT_EMISSAO: TfrxMemoView
          Left = 1.779530000000000000
          Top = 2.000000000000000000
          Width = 68.031496060000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'PRD_DT_EMISSAO'
          DataSet = frxdbdtstPERDA
          DataSetName = 'frxDBDatasetPERDA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPERDA."PRD_DT_EMISSAO"]')
          ParentFont = False
        end
        object frxDBDatasetPERDAPRD_ID: TfrxMemoView
          Left = 74.472480000000000000
          Top = 2.000000000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'PRD_ID'
          DataSet = frxdbdtstPERDA
          DataSetName = 'frxDBDatasetPERDA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPERDA."PRD_ID"]')
          ParentFont = False
        end
        object frxDBDatasetPERDAPRD_PRODUTO: TfrxMemoView
          Left = 131.063080000000000000
          Top = 2.000000000000000000
          Width = 68.031505830000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'PRD_PRODUTO'
          DataSet = frxdbdtstPERDA
          DataSetName = 'frxDBDatasetPERDA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPERDA."PRD_PRODUTO"]')
          ParentFont = False
        end
        object frxDBDatasetPERDAPRD_DESCRICAO: TfrxMemoView
          Left = 202.992270000000000000
          Top = 2.000000000000000000
          Width = 393.071120000000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'PRD_DESCRICAO'
          DataSet = frxdbdtstPERDA
          DataSetName = 'frxDBDatasetPERDA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPERDA."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object frxDBDatasetPERDAPRD_STATUS: TfrxMemoView
          Left = 682.590910000000000000
          Top = 1.779530000000000000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'PRD_STATUS'
          DataSet = frxdbdtstPERDA
          DataSetName = 'frxDBDatasetPERDA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPERDA."PRD_STATUS"]')
          ParentFont = False
        end
        object frxDBDatasetPERDAPRD_TIPO: TfrxMemoView
          Left = 774.299630000000000000
          Top = 1.779530000000000000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'PRD_TIPO'
          DataSet = frxdbdtstPERDA
          DataSetName = 'frxDBDatasetPERDA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPERDA."PRD_TIPO"]')
          ParentFont = False
        end
        object frxDBDatasetPERDAPRD_QUANTIDADE: TfrxMemoView
          Left = 599.811380000000000000
          Top = 1.661410000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'PRD_QUANTIDADE'
          DataSet = frxdbdtstPERDA
          DataSetName = 'frxDBDatasetPERDA'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPERDA."PRD_QUANTIDADE"]')
          ParentFont = False
        end
        object frxDBDatasetPERDAUSU_NOME: TfrxMemoView
          Left = 913.512370000000000000
          Top = 2.000000000000000000
          Width = 128.504020000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataSet = frxdbdtstPERDA
          DataSetName = 'frxDBDatasetPERDA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetPERDA."USU_NOME"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 26.456710000000000000
        Top = 230.551330000000000000
        Width = 1046.929810000000000000
        object Memo3: TfrxMemoView
          Align = baWidth
          Width = 1046.929810000000000000
          ShowHint = False
          Frame.Typ = [ftTop]
          Frame.Width = 2.000000000000000000
        end
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          ShowHint = False
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 971.339210000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          ShowHint = False
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object Header1: TfrxHeader
        Height = 109.606370000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 2.220470000000000000
          Top = 85.826840000000000000
          Width = 1043.150280000000000000
          Height = 22.677180000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 612.850193540000000000
          Top = 35.015745590000000000
          Width = 430.866420000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 612.850193540000000000
          Top = 64.251966060000000000
          Width = 430.866420000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779530000000000000
          Width = 563.149970000000000000
          Height = 30.236240000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 3.779530000000000000
          Top = 64.251966060000000000
          Width = 563.149970000000000000
          Height = 18.897650000000000000
          ShowHint = False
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
        object Memo18: TfrxMemoView
          Left = 612.850637800000000000
          Top = 7.779530000000000000
          Width = 430.866188110000000000
          Height = 18.897637800000000000
          ShowHint = False
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo2: TfrxMemoView
          Left = 1.779530000000000000
          Top = 89.606370000000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Emiss'#227'o')
          ParentFont = False
        end
        object vPeriodoFiltro: TfrxMemoView
          Left = 3.779530000000000000
          Top = 35.015745590000000000
          Width = 563.149970000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vPeriodoFiltro]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 74.472514170000000000
          Top = 89.606370000000000000
          Width = 52.913385830000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 131.063080000000000000
          Top = 89.606370000000000000
          Width = 68.031540000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Produto')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 202.992270000000000000
          Top = 89.606370000000000000
          Width = 120.944960000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o Produto')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 599.811380000000000000
          Top = 89.606370000000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 682.590910000000000000
          Top = 89.606370000000000000
          Width = 86.929133860000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status Perda')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 774.299630000000000000
          Top = 89.606370000000000000
          Width = 136.062992130000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo Perda')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 913.512370000000000000
          Top = 89.606370000000000000
          Width = 128.503937010000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Lan'#231'ado por')
          ParentFont = False
        end
      end
    end
  end
end
