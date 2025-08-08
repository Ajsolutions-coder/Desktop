inherited frmRelFaturamentoPisCofins: TfrmRelFaturamentoPisCofins
  Caption = 'Relat'#243'rio Faturamento de PIS e COFINS'
  ClientHeight = 164
  ClientWidth = 362
  ExplicitWidth = 378
  ExplicitHeight = 203
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 104
    Width = 362
    ExplicitTop = 123
    ExplicitWidth = 368
    inherited btnCancelar: TBitBtn
      Left = 110
      ExplicitLeft = 110
    end
    inherited btnConfirmar: TBitBtn
      Left = 235
      OnClick = btnConfirmarClick
      ExplicitLeft = 235
    end
  end
  inherited pnlDados: TPanel
    Width = 362
    Height = 104
    ExplicitWidth = 368
    ExplicitHeight = 123
    inherited pgcManutencao: TPageControl
      Width = 360
      Height = 104
      ExplicitWidth = 364
      ExplicitHeight = 119
      inherited tsFiltros: TTabSheet
        ExplicitWidth = 352
        ExplicitHeight = 76
        inherited pnlFiltros: TPanel
          Width = 356
          Height = 91
          ExplicitWidth = 356
          ExplicitHeight = 91
          object pnl3: TPanel
            Left = 2
            Top = 2
            Width = 352
            Height = 87
            Align = alClient
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpPeriodo: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 236
              Height = 73
              Align = alLeft
              Caption = '| Per'#237'odo da consulta |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 0
              object lbl3: TLabel
                Left = 11
                Top = 26
                Width = 53
                Height = 13
                Caption = 'Data Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl4: TLabel
                Left = 122
                Top = 26
                Width = 48
                Height = 13
                Caption = 'Data Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtDataInicial: TJvDateEdit
                Left = 10
                Top = 41
                Width = 105
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 0
              end
              object edtDataFinal: TJvDateEdit
                Left = 121
                Top = 41
                Width = 105
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 1
              end
            end
            object grp1: TGroupBox
              AlignWithMargins = True
              Left = 249
              Top = 7
              Width = 96
              Height = 73
              Align = alRight
              Anchors = [akLeft, akTop, akBottom]
              Caption = '| Op'#231#245'es |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object chkEntrada: TCheckBox
                Left = 10
                Top = 17
                Width = 74
                Height = 16
                Caption = 'Entrada'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
              end
              object chkSaida: TCheckBox
                Left = 10
                Top = 35
                Width = 74
                Height = 16
                Caption = 'Sa'#237'das'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
              end
              object chkCupom: TCheckBox
                Left = 10
                Top = 52
                Width = 74
                Height = 16
                Caption = 'Cupons'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitWidth = 352
        ExplicitHeight = 76
        inherited pnlConfRDPrint: TPanel
          Width = 356
          Height = 91
          ExplicitWidth = 356
          ExplicitHeight = 91
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  object fdmFaturamento: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'FAT_TIPO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'FAT_CST'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'FAT_CFOP'
        DataType = ftString
        Size = 5
      end
      item
        Name = 'FAT_VLR_TOTAL'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'FAT_BASE_ICMS'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'FAT_VLR_ICMS'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'FAT_BASE_ST'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'FAT_VLR_ST'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'FAT_VLR_PIS'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'FAT_VLR_COFINS'
        DataType = ftCurrency
        Precision = 19
      end>
    IndexDefs = <
      item
        Name = 'fdmFaturamentoIndex1'
        Options = [ixCaseInsensitive]
      end>
    Indexes = <
      item
        Active = True
        Name = 'fdmFaturamentoIndex1'
        Options = [soNoCase]
      end>
    IndexFieldNames = 'FAT_TIPO;FAT_CST;FAT_CFOP'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 47
    Top = 120
    object fdqryFaturamentoFAT_TIPO: TStringField
      FieldName = 'FAT_TIPO'
    end
    object fdqryFaturamentoFAT_CST: TStringField
      DisplayWidth = 100
      FieldName = 'FAT_CST'
      Size = 100
    end
    object fdqryFaturamentoFAT_CFOP: TStringField
      FieldName = 'FAT_CFOP'
      Size = 5
    end
    object fdqryFaturamentoFAT_VLR_TOTAL: TCurrencyField
      FieldName = 'FAT_VLR_TOTAL'
    end
    object fdqryFaturamentoFAT_BASE_ICMS: TCurrencyField
      FieldName = 'FAT_BASE_ICMS'
    end
    object fdqryFaturamentoFAT_VLR_ICMS: TCurrencyField
      FieldName = 'FAT_VLR_ICMS'
    end
    object fdqryFaturamentoFAT_BASE_ST: TCurrencyField
      FieldName = 'FAT_BASE_ST'
    end
    object fdqryFaturamentoFAT_VLR_ST: TCurrencyField
      FieldName = 'FAT_VLR_ST'
    end
    object fdqryFaturamentoFAT_VLR_PIS: TCurrencyField
      FieldName = 'FAT_VLR_PIS'
    end
    object fdqryFaturamentoFAT_VLR_COFINS: TCurrencyField
      FieldName = 'FAT_VLR_COFINS'
    end
  end
  object frxdbdtstFaturamento: TfrxDBDataset
    UserName = 'frxDBDatasetFaturamento'
    CloseDataSource = False
    FieldAliases.Strings = (
      'FAT_TIPO=FAT_TIPO'
      'FAT_CST=FAT_CST'
      'FAT_CFOP=FAT_CFOP'
      'FAT_VLR_TOTAL=FAT_VLR_TOTAL'
      'FAT_BASE_ICMS=FAT_BASE_ICMS'
      'FAT_VLR_ICMS=FAT_VLR_ICMS'
      'FAT_BASE_ST=FAT_BASE_ST'
      'FAT_VLR_ST=FAT_VLR_ST'
      'FAT_VLR_PIS=FAT_VLR_PIS'
      'FAT_VLR_COFINS=FAT_VLR_COFINS')
    DataSet = fdmFaturamento
    BCDToCurrency = False
    DataSetOptions = []
    Left = 47
    Top = 32
  end
  object frxFaturamento: TfrxReport
    Version = '2022.1.3'
    ParentReport = 'Repositorio\Minas Rio\Source\View\Rel\RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42016.732355763900000000
    ReportOptions.LastChange = 43747.437412233800000000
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
    Left = 47
    Top = 80
    Datasets = <
      item
        DataSet = frxdbdtstFaturamento
        DataSetName = 'frxDBDatasetFaturamento'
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
    object RelFaturamentoPISCofins: TfrxReportPage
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
        Height = 18.897637795275600000
        Top = 264.567100000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstFaturamento
        DataSetName = 'frxDBDatasetFaturamento'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637795275600000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetFaturamentoFAT_CFOP: TfrxMemoView
          AllowVectorExport = True
          Left = 141.000000000000000000
          Top = 2.000000000000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataField = 'FAT_CFOP'
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetFaturamento."FAT_CFOP"]')
          ParentFont = False
        end
        object frxDBDatasetFaturamentoFAT_VLR_TOTAL: TfrxMemoView
          AllowVectorExport = True
          Left = 185.333282070000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataField = 'FAT_VLR_TOTAL'
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFaturamento."FAT_VLR_TOTAL"]')
          ParentFont = False
        end
        object frxDBDatasetFaturamentoFAT_BASE_ICMS: TfrxMemoView
          AllowVectorExport = True
          Left = 268.023449690000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataField = 'FAT_BASE_ICMS'
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFaturamento."FAT_BASE_ICMS"]')
          ParentFont = False
        end
        object frxDBDatasetFaturamentoFAT_VLR_ICMS: TfrxMemoView
          AllowVectorExport = True
          Left = 350.333282070000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataField = 'FAT_VLR_ICMS'
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFaturamento."FAT_VLR_ICMS"]')
          ParentFont = False
        end
        object frxDBDatasetFaturamentoFAT_BASE_ST: TfrxMemoView
          AllowVectorExport = True
          Left = 431.047567790000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataField = 'FAT_BASE_ST'
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFaturamento."FAT_BASE_ST"]')
          ParentFont = False
        end
        object frxDBDatasetFaturamentoFAT_VLR_ST: TfrxMemoView
          AllowVectorExport = True
          Left = 512.761904760000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataField = 'FAT_VLR_ST'
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFaturamento."FAT_VLR_ST"]')
          ParentFont = False
        end
        object frxDBDatasetFaturamentoFAT_VLR_PIS: TfrxMemoView
          AllowVectorExport = True
          Left = 594.238095240000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataField = 'FAT_VLR_PIS'
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFaturamento."FAT_VLR_PIS"]')
          ParentFont = False
        end
        object frxDBDatasetFaturamentoFAT_VLR_COFINS: TfrxMemoView
          AllowVectorExport = True
          Left = 675.095238100000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataField = 'FAT_VLR_COFINS'
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetFaturamento."FAT_VLR_COFINS"]')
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
        Height = 18.897632910000000000
        Top = 427.086890000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000010000
          Width = 419.527830000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.889763780000010000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 30.236240000000000000
        Top = 166.299320000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBDatasetFaturamento."FAT_TIPO">'
        object frxDBPOSITIVACAOPEV_QUEBRA: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 30.236240000000000000
          DataSet = DMCliente.frxdbdtstREL_POSITIVACAO
          DataSetName = 'frxDBPOSITIVACAO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 13434879
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetFaturamento."FAT_TIPO"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBDatasetFaturamento."FAT_CST">'
        object Memo3: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          DataSet = DMCliente.frxdbdtstREL_POSITIVACAO
          DataSetName = 'frxDBPOSITIVACAO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = 16774348
          Memo.UTF8W = (
            '[frxDBDatasetFaturamento."FAT_CST"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 306.141930000000000000
        Width = 755.906000000000000000
        object Memo13: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 115.238095230000000000
          Top = 1.889763780000010000
          Width = 67.289115720000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 185.333282070000000000
          Top = 1.889763779527584000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetFaturamento."FAT_VLR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 268.023449690000000000
          Top = 1.889763779527584000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetFaturamento."FAT_BASE_ICMS">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 350.333282070000000000
          Top = 1.889763779527584000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetFaturamento."FAT_VLR_ICMS">,MasterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 431.047567790000000000
          Top = 1.889763779527584000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetFaturamento."FAT_BASE_ST">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 512.761904760000000000
          Top = 1.889763779527584000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetFaturamento."FAT_VLR_ST">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 594.238095240000000000
          Top = 1.889763779527584000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetFaturamento."FAT_VLR_PIS">,MasterData1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 675.095238100000000000
          Top = 1.889763779527584000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetFaturamento."FAT_VLR_COFINS">,MasterData1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 88.440944880000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 69.543294880000000000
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
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Top = 1.019789519999989000
          Width = 396.850650000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Listagem Faturamento de PIS e COFINS')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Top = 31.256029520000000000
          Width = 374.173470000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Top = 53.271799520000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: [Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 151.960730000000000000
          Top = 53.271843460000000000
          Width = 124.724490000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: [Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 397.347558090000000000
          Top = 1.019789519999989000
          Width = 359.055350000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 141.000000000000000000
          Top = 72.854050470000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'CFOP')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 185.333333330000000000
          Top = 72.720189760000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 268.023500950000000000
          Top = 72.854050470000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Base ICMS')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 512.761904760000000000
          Top = 72.854050470000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor ST')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 350.333333330000000000
          Top = 72.999071900000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor ICMS')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 431.047619050000000000
          Top = 72.999071900000000000
          Width = 79.370078740000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Base ST')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 594.238095240000000000
          Top = 72.598330000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor PIS')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 675.095238100000000000
          Top = 72.598330000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor COFINS')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 347.716760000000000000
        Width = 755.906000000000000000
        object Memo14: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 107.619047620000000000
          Top = 1.889763780000010000
          Width = 74.908163340000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 185.333282080000000000
          Top = 1.889763780000010000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetFaturamento."FAT_VLR_TOTAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 268.023449700000000000
          Top = 1.889763779527584000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetFaturamento."FAT_BASE_ICMS">,MasterData1)]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 350.333282080000000000
          Top = 1.889763779527584000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetFaturamento."FAT_VLR_ICMS">,MasterData1)]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 431.047567800000000000
          Top = 1.889763779527584000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetFaturamento."FAT_BASE_ST">,MasterData1)]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 512.761904770000000000
          Top = 1.889763779527584000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetFaturamento."FAT_VLR_ST">,MasterData1)]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 594.238095250000000000
          Top = 1.889763779527584000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetFaturamento."FAT_VLR_PIS">,MasterData1)]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 675.095238110000000000
          Top = 1.889763779527584000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstFaturamento
          DataSetName = 'frxDBDatasetFaturamento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetFaturamento."FAT_VLR_COFINS">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
end
