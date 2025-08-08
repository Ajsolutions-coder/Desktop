inherited frmRelPedidoVendaEtiquetas: TfrmRelPedidoVendaEtiquetas
  Caption = 'Etiquetas Pedido de Venda'
  ClientHeight = 294
  ClientWidth = 473
  ExplicitWidth = 479
  ExplicitHeight = 323
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 248
    Width = 473
    ExplicitTop = 248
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
    Width = 473
    Height = 248
    ExplicitWidth = 473
    ExplicitHeight = 248
    inherited pgcManutencao: TPageControl
      Width = 469
      Height = 244
      ExplicitWidth = 469
      ExplicitHeight = 244
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 461
        ExplicitHeight = 216
        inherited pnlFiltros: TPanel
          Width = 461
          Height = 216
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitWidth = 461
          ExplicitHeight = 216
          object rgOpcoes: TRadioGroup
            AlignWithMargins = True
            Left = 8
            Top = 8
            Width = 445
            Height = 200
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
              'Etiquetas 1 Col 100x40mm Zebra (Volume, NF)')
            ParentFont = False
            TabOrder = 0
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 461
        ExplicitHeight = 216
        inherited pnlConfRDPrint: TPanel
          Width = 461
          Height = 216
          ExplicitWidth = 461
          ExplicitHeight = 216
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
  inherited RDprint: TRDprint
    Margens.Top = 0
    Margens.Bottom = 0
    Acentuacao = SemAcento
    Impressora = Epson
    TamanhoQteLinhas = 6
    TamanhoQteColunas = 80
    OnNewPage = RDprintNewPage
    Left = 312
    Top = 40
  end
  object fdmEtiquetas: TFDMemTable
    Active = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 392
    Top = 57
    object fdqryEtiquetasCol01_Linha01: TStringField
      FieldName = 'Col01_Linha01'
      Size = 255
    end
    object fdqryEtiquetasCol01_Linha02: TStringField
      FieldName = 'Col01_Linha02'
      Size = 255
    end
    object fdqryEtiquetasCol01_Linha03: TStringField
      FieldName = 'Col01_Linha03'
      Size = 255
    end
    object fdqryEtiquetasCol01_Linha04: TStringField
      FieldName = 'Col01_Linha04'
      Size = 255
    end
    object fdqryEtiquetasCol02_Linha01: TStringField
      FieldName = 'Col02_Linha01'
      Size = 255
    end
    object fdqryEtiquetasCol02_Linha02: TStringField
      FieldName = 'Col02_Linha02'
      Size = 255
    end
    object fdqryEtiquetasCol02_Linha03: TStringField
      FieldName = 'Col02_Linha03'
      Size = 255
    end
    object fdqryEtiquetasCol02_Linha04: TStringField
      FieldName = 'Col02_Linha04'
      Size = 255
    end
  end
  object frxdbdtstEtiqueta: TfrxDBDataset
    UserName = 'frxDBDatasetEtiqueta'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Col01_Linha01=Col01_Linha01'
      'Col01_Linha02=Col01_Linha02'
      'Col01_Linha03=Col01_Linha03'
      'Col01_Linha04=Col01_Linha04'
      'Col02_Linha01=Col02_Linha01'
      'Col02_Linha02=Col02_Linha02'
      'Col02_Linha03=Col02_Linha03'
      'Col02_Linha04=Col02_Linha04')
    DataSet = fdmEtiquetas
    BCDToCurrency = False
    Left = 392
    Top = 113
  end
  object frxEtiqueta: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42970.689604062500000000
    ReportOptions.LastChange = 42971.372330324080000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 392
    Top = 177
    Datasets = <
      item
        DataSet = frxdbdtstEtiqueta
        DataSetName = 'frxDBDatasetEtiqueta'
      end>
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
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 120.944877010000000000
        Top = 18.897650000000000000
        Width = 362.834880000000000000
        Columns = 1
        ColumnWidth = 377.952755905512000000
        DataSet = frxdbdtstEtiqueta
        DataSetName = 'frxDBDatasetEtiqueta'
        RowCount = 0
        object frxDBDatasetEtiquetaCol01_Linha01: TfrxMemoView
          Left = 4.000000000000000000
          Top = 24.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha01'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha01"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha02: TfrxMemoView
          Left = 4.000000000000000000
          Top = 49.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha02'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha02"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha03: TfrxMemoView
          Left = 4.000000000000000000
          Top = 74.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha03'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha03"]')
          ParentFont = False
        end
        object frxDBDatasetEtiquetaCol01_Linha04: TfrxMemoView
          Left = 4.000000000000000000
          Top = 99.000000000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'Col01_Linha04'
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetEtiqueta."Col01_Linha04"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 4.000000000000000000
          Top = 0.102350000000001300
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstEtiqueta
          DataSetName = 'frxDBDatasetEtiqueta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
      end
    end
  end
end
