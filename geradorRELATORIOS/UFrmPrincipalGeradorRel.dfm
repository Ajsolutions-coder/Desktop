object FrmPrincipalGeradorRel: TFrmPrincipalGeradorRel
  Left = 436
  Top = 125
  BorderStyle = bsSingle
  Caption = 'Relat'#243'rios Personalizados'
  ClientHeight = 463
  ClientWidth = 621
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Menu = MM_Principal
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ActionManager1: TActionManager
    ActionBars = <
      item
      end
      item
      end
      item
        Items = <
          item
            Items = <
              item
                Action = GeradorRelatorio
                Caption = '&Gerador de Relat'#243'rios'
              end
              item
                Action = Action1
              end>
            Caption = '&Relat'#243'rios Personalizados'
          end>
      end
      item
      end
      item
        Items = <
          item
            Items = <
              item
                Action = GeradorRelatorio
                Caption = '&Gerador de Relat'#243'rios'
              end
              item
                Action = Action1
              end>
            Caption = '&Relat'#243'rios Personalizados'
          end>
      end>
    Left = 528
    Top = 128
    StyleName = 'XP Style'
    object GeradorRelatorio: TAction
      Category = 'Relat'#243'rios Personalizados'
      Caption = 'Gerador de Relat'#243'rios'
      OnExecute = GeradorRelatorioExecute
    end
    object Action1: TAction
      Category = 'Relat'#243'rios Personalizados'
      Caption = '&Sair'
      OnExecute = Action1Execute
    end
  end
  object frxBMPExport1: TfrxBMPExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Left = 32
    Top = 72
  end
  object frxJPEGExport1: TfrxJPEGExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Left = 368
    Top = 176
  end
  object frxTIFFExport1: TfrxTIFFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Left = 96
    Top = 72
  end
  object frxRTFExport1: TfrxRTFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    PictureType = gpPNG
    Wysiwyg = True
    Creator = 'Vision'
    SuppressPageHeadersFooters = False
    HeaderFooterMode = hfText
    AutoSize = False
    Left = 128
    Top = 72
  end
  object frxSimpleTextExport1: TfrxSimpleTextExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Frames = False
    EmptyLines = False
    OEMCodepage = False
    DeleteEmptyColumns = True
    Left = 40
    Top = 200
  end
  object frxHTMLExport1: TfrxHTMLExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    FixedWidth = True
    Background = False
    Centered = False
    EmptyLines = True
    Print = False
    PictureType = gpPNG
    Left = 192
    Top = 72
  end
  object frxPDFExport1: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    PrintOptimized = False
    Outline = False
    Background = False
    HTMLTags = True
    Quality = 95
    Transparency = False
    Author = 'Vision'
    Subject = 'Sisgem PDF'
    Creator = 'Vision'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    Left = 288
    Top = 72
  end
  object frxCSVExport1: TfrxCSVExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Separator = ';'
    OEMCodepage = False
    UTF8 = False
    NoSysSymbols = True
    ForcedQuotes = False
    Left = 104
    Top = 148
  end
  object frxGIFExport1: TfrxGIFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Left = 144
    Top = 188
  end
  object frxDotMatrixExport1: TfrxDotMatrixExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    EscModel = 0
    GraphicFrames = False
    SaveToFile = False
    UseIniSettings = True
    Left = 232
    Top = 156
  end
  object frxPreview: TfrxReport
    Version = '5.4.6'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbNavigator, pbExportQuick]
    PreviewOptions.ThumbnailVisible = True
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 39025.537419340290000000
    ReportOptions.LastChange = 39025.537419340290000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 32
    Top = 148
    Datasets = <>
    Variables = <
      item
        Name = ' Vari'#225'veis'
        Value = Null
      end
      item
        Name = 'ID'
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
    end
  end
  object fdtrnsRel: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 40
    Top = 296
  end
  object fdqry_relatorio: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRel
    SQL.Strings = (
      'select * from RELATORIOARQUIVO'
      'where CDARQUIVO = :arquivo')
    Left = 168
    Top = 296
    ParamData = <
      item
        Name = 'ARQUIVO'
        DataType = ftString
        ParamType = ptInput
        Size = 20
        Value = Null
      end>
    object fdqry_relatorioCDARQUIVO: TStringField
      FieldName = 'CDARQUIVO'
      Origin = 'CDARQUIVO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry_relatorioCDPASTAMAE: TStringField
      FieldName = 'CDPASTAMAE'
      Origin = 'CDPASTAMAE'
    end
    object fdqry_relatorioNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 60
    end
    object fdqry_relatorioDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      Size = 150
    end
    object fdqry_relatorioARQUIVO: TBlobField
      FieldName = 'ARQUIVO'
      Origin = 'ARQUIVO'
    end
  end
  object FDStanStorageBinLink1: TFDStanStorageBinLink
    Left = 200
    Top = 240
  end
  object frxFDComponents1: TfrxFDComponents
    DefaultDatabase = DMBase.fdconBase
    Left = 320
    Top = 320
  end
  object MM_Principal: TMainMenu
    Left = 296
    Top = 232
  end
end
