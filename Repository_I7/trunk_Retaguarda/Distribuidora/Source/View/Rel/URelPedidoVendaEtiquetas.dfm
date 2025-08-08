inherited frmRelPedidoVendaEtiquetas: TfrmRelPedidoVendaEtiquetas
  Caption = 'Etiquetas Pedido de Venda'
  ClientHeight = 373
  ClientWidth = 469
  ExplicitWidth = 485
  ExplicitHeight = 412
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 313
    Width = 469
    ExplicitTop = 328
    ExplicitWidth = 473
    inherited btnCancelar: TBitBtn
      Left = 216
      ExplicitLeft = 216
    end
    inherited btnConfirmar: TBitBtn
      Left = 342
      OnClick = btnConfirmarClick
      ExplicitLeft = 342
    end
  end
  inherited pnlDados: TPanel
    Width = 469
    Height = 313
    ExplicitWidth = 473
    ExplicitHeight = 328
    inherited pgcManutencao: TPageControl
      Width = 469
      Height = 310
      ExplicitWidth = 469
      ExplicitHeight = 324
      inherited tsFiltros: TTabSheet
        ExplicitWidth = 461
        ExplicitHeight = 282
        inherited pnlFiltros: TPanel
          Width = 461
          Height = 296
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 461
          ExplicitHeight = 296
          object rgOpcoes: TRadioGroup
            AlignWithMargins = True
            Left = 8
            Top = 8
            Width = 445
            Height = 280
            Align = alClient
            Caption = '| Op'#231#245'es |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ItemIndex = 0
            Items.Strings = (
              'Etiquetas 1 Col 120x36mm Mod. 01 (Caixa)'
              'Etiquetas 2 Col 70x24mm Mod. 01'
              'Etiquetas 2 Col 70x24mm Mod. 02'
              'Etiquetas 1 Col 100x40mm Zebra (N'#186' Pedido, Volume, NF)'
              'Etiquetas 1 Col 100x40mm Zebra (Volume, NF)'
              
                'Etiquetas 1 Col 100x40mm Zebra por volume (N'#186' Pedido, Volume, NF' +
                ')'
              'Etiquetas 1 Col 100,7 x 30,7 mm  (Descri'#231#227'o Item)')
            ParentFont = False
            TabOrder = 0
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitWidth = 461
        ExplicitHeight = 282
        inherited pnlConfRDPrint: TPanel
          Width = 461
          Height = 296
          ExplicitWidth = 461
          ExplicitHeight = 296
          inherited chkZebrado: TCheckBox
            Top = 41
            ExplicitTop = 41
          end
          inherited chkRemalina: TCheckBox
            Top = 66
            ExplicitTop = 66
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  object frxEtiqueta: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42970.689604062500000000
    ReportOptions.LastChange = 44747.542094004630000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 392
    Top = 177
    Datasets = <>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = ''
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelEtiquetaPedidoVendaZebra100x40: TfrxReportPage
      PaperWidth = 100.000000000000000000
      PaperHeight = 40.000000000000000000
      PaperSize = 256
      LeftMargin = 2.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 2.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 120.944877010000000000
        Top = 18.897650000000000000
        Width = 362.834880000000000000
        Columns = 1
        ColumnWidth = 377.952755905512000000
        DataSet = DMPedidoVenda.frxdbdtstEtiqueta
        DataSetName = 'frxDBDatasetEtiqueta'
        RowCount = 0
        object frxDBDatasetEtiquetaCol01_Linha01: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 24.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha01'
          DataSet = DMPedidoVenda.frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha01"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha02: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 49.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha02'
          DataSet = DMPedidoVenda.frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha02"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha03: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 74.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha03'
          DataSet = DMPedidoVenda.frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha03"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha04: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 99.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha04'
          DataSet = DMPedidoVenda.frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha04"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 4.000000000000000000
          Top = 0.102350000000001000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataSet = DMPedidoVenda.frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
      end
    end
  end
  object frxEtiquetaMB: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42970.689604062500000000
    ReportOptions.LastChange = 44692.411354479170000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 392
    Top = 241
    Datasets = <>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = ''
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelEtqMBitem1007x307: TfrxReportPage
      PaperWidth = 100.000000000000000000
      PaperHeight = 37.000000000000000000
      PaperSize = 256
      LeftMargin = 2.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 2.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 120.944881890000000000
        Top = 18.897650000000000000
        Width = 362.834880000000000000
        Columns = 1
        ColumnWidth = 377.952755905512000000
        DataSet = DMPedidoVenda.frxdbdtstEtiqueta
        DataSetName = 'frxDBDatasetEtiqueta'
        RowCount = 0
        object frxDBDatasetEtiquetaCol01_Linha01: TfrxMemoView
          AllowVectorExport = True
          Left = 12.094488190000000000
          Top = 8.440939999999997000
          Width = 347.716760000000000000
          Height = 26.456710000000000000
          DataSet = DMPedidoVenda.frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha01"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha02: TfrxMemoView
          AllowVectorExport = True
          Left = 12.094488188976380000
          Top = 36.440940000000000000
          Width = 347.716760000000000000
          Height = 26.456710000000000000
          DataSet = DMPedidoVenda.frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha02"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha03: TfrxMemoView
          AllowVectorExport = True
          Left = 12.094488190000000000
          Top = 64.440940000000000000
          Width = 347.716760000000000000
          Height = 26.456710000000000000
          DataField = 'Col01_Linha03'
          DataSet = DMPedidoVenda.frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha03"]')
          ParentFont = False
        end
      end
    end
  end
end
