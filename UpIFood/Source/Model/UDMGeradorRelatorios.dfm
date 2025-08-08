object DMGeradorRelatorios: TDMGeradorRelatorios
  OldCreateOrder = False
  Height = 368
  Width = 646
  object frxBMPExport1: TfrxBMPExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Left = 32
    Top = 8
  end
  object frxJPEGExport1: TfrxJPEGExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Left = 464
    Top = 8
  end
  object frxTIFFExport1: TfrxTIFFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Left = 112
    Top = 8
  end
  object frxRTFExport1: TfrxRTFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    PictureType = gpPNG
    OpenAfterExport = False
    Wysiwyg = True
    Creator = 'Vision'
    SuppressPageHeadersFooters = False
    HeaderFooterMode = hfText
    AutoSize = False
    Left = 200
    Top = 8
  end
  object frxSimpleTextExport1: TfrxSimpleTextExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Frames = False
    EmptyLines = False
    OEMCodepage = False
    OpenAfterExport = False
    DeleteEmptyColumns = True
    Left = 288
    Top = 64
  end
  object frxHTMLExport1: TfrxHTMLExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    OpenAfterExport = False
    FixedWidth = True
    Background = False
    Centered = False
    EmptyLines = True
    Print = False
    PictureType = gpPNG
    Left = 280
    Top = 8
  end
  object frxPDFExport1: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    OpenAfterExport = False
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
    PDFStandard = psNone
    PDFVersion = pv17
    Left = 376
    Top = 8
  end
  object frxCSVExport1: TfrxCSVExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Separator = ';'
    OEMCodepage = False
    UTF8 = False
    OpenAfterExport = False
    NoSysSymbols = True
    ForcedQuotes = False
    Left = 128
    Top = 60
  end
  object frxGIFExport1: TfrxGIFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Left = 208
    Top = 60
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
    Left = 32
    Top = 60
  end
  object frxFDComponents1: TfrxFDComponents
    DefaultDatabase = DMBase.fdconBase
    Left = 328
    Top = 192
  end
  object fdqry_relatorio: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'select * from RELATORIOARQUIVO'
      'where CDARQUIVO = :arquivo')
    Left = 432
    Top = 128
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
  object fdqry_relatorios: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      
        'select RELATORIOARQUIVO.*, relatoriopasta.nome as nome_pasta fro' +
        'm RELATORIOARQUIVO'
      
        'left outer join relatoriopasta on (relatorioarquivo.cdpastamae =' +
        ' relatoriopasta.cdpasta)'
      'where RELATORIOARQUIVO.CDPASTAMAE = :pastamae'
      'order by NOME')
    Left = 336
    Top = 128
    ParamData = <
      item
        Name = 'PASTAMAE'
        DataType = ftString
        ParamType = ptInput
        Size = 20
        Value = Null
      end>
    object fdqry_relatoriosCDARQUIVO: TStringField
      FieldName = 'CDARQUIVO'
      Origin = 'CDARQUIVO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry_relatoriosCDPASTAMAE: TStringField
      FieldName = 'CDPASTAMAE'
      Origin = 'CDPASTAMAE'
    end
    object fdqry_relatoriosNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Size = 60
    end
    object fdqry_relatoriosDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      Size = 150
    end
    object fdqry_relatoriosARQUIVO: TBlobField
      FieldName = 'ARQUIVO'
      Origin = 'ARQUIVO'
    end
    object fdqry_relatoriosNOME_PASTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOME_PASTA'
      Origin = 'NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
  end
  object fdqry_ultimotagpasta: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'select MAX(CDPASTA) as MAIORPASTA'
      'from RELATORIOPASTA where '
      'CDPASTAMAE = :pasta')
    Left = 232
    Top = 128
    ParamData = <
      item
        Name = 'PASTA'
        DataType = ftString
        ParamType = ptInput
        Size = 20
        Value = Null
      end>
    object fdqry_ultimotagpastaMAIORPASTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MAIORPASTA'
      Origin = 'MAIORPASTA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqry_ultimotagrel: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMBase.fdtrnsBase
    SQL.Strings = (
      'select MAX(CDARQUIVO) as MAIORPASTA'
      'from RELATORIOARQUIVO where '
      'CDPASTAMAE = :pasta')
    Left = 128
    Top = 128
    ParamData = <
      item
        Name = 'PASTA'
        DataType = ftString
        ParamType = ptInput
        Size = 20
        Value = Null
      end>
    object fdqry_ultimotagrelMAIORPASTA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MAIORPASTA'
      Origin = 'MAIORPASTA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object frxPreview: TfrxReport
    Version = '6.5'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43930.684822557880000000
    ReportOptions.LastChange = 43930.684822557880000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 432
    Top = 200
    Datasets = <>
    Variables = <>
    Style = <>
  end
end
