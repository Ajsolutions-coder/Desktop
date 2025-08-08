object Form1: TForm1
  Left = 436
  Top = 125
  Caption = 'Relat'#243'rios Personalizados do Cacique'
  ClientHeight = 453
  ClientWidth = 414
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Menu = MM_Principal
  OldCreateOrder = False
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 18
    Top = 52
    Width = 373
    Height = 136
    Caption = 'Componentes para os Relat'#243'rios '
    TabOrder = 0
    Visible = False
  end
  object MM_Principal: TMainMenu
    Left = 32
    Top = 8
  end
  object ActionManager1: TActionManager
    Left = 64
    Top = 8
    StyleName = 'XP Style'
    object GeradorRelatorio: TAction
      Caption = 'Gerador de Relat'#243'rios'
      OnExecute = GeradorRelatorioExecute
    end
    object Action1: TAction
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
    Left = 64
    Top = 72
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
    Left = 160
    Top = 72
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
    Left = 32
    Top = 108
  end
  object frxGIFExport1: TfrxGIFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Left = 64
    Top = 108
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
    Left = 128
    Top = 108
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
  object Cacique: TIBDatabase
    DatabaseName = ':C:\UNIDADE D\Cacique\db\cacique.GDB'
    Params.Strings = (
      'user_name=sysdba'
      'password=masterkey')
    LoginPrompt = False
    ServerType = 'IBServer'
    Left = 40
    Top = 224
  end
  object TR: TIBTransaction
    DefaultDatabase = Cacique
    Left = 72
    Top = 224
  end
  object cds_relatorio: TIBDataSet
    Database = Cacique
    Transaction = TR
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from RELATORIOARQUIVO'
      'where'
      '  CDARQUIVO = :OLD_CDARQUIVO')
    InsertSQL.Strings = (
      'insert into RELATORIOARQUIVO'
      '  (ARQUIVO, CDARQUIVO, CDPASTAMAE, DESCRICAO, NOME)'
      'values'
      '  (:ARQUIVO, :CDARQUIVO, :CDPASTAMAE, :DESCRICAO, :NOME)')
    RefreshSQL.Strings = (
      'Select '
      '  CDARQUIVO,'
      '  CDPASTAMAE,'
      '  NOME,'
      '  DESCRICAO,'
      '  ARQUIVO'
      'from RELATORIOARQUIVO '
      'where'
      '  CDARQUIVO = :CDARQUIVO')
    SelectSQL.Strings = (
      'select * from RELATORIOARQUIVO'
      'where CDARQUIVO = :arquivo')
    ModifySQL.Strings = (
      'update RELATORIOARQUIVO'
      'set'
      '  ARQUIVO = :ARQUIVO,'
      '  CDARQUIVO = :CDARQUIVO,'
      '  CDPASTAMAE = :CDPASTAMAE,'
      '  DESCRICAO = :DESCRICAO,'
      '  NOME = :NOME'
      'where'
      '  CDARQUIVO = :OLD_CDARQUIVO')
    ParamCheck = True
    UniDirectional = False
    Left = 104
    Top = 224
    object cds_relatorioCDARQUIVO: TIBStringField
      FieldName = 'CDARQUIVO'
      Origin = '"RELATORIOARQUIVO"."CDARQUIVO"'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cds_relatorioCDPASTAMAE: TIBStringField
      FieldName = 'CDPASTAMAE'
      Origin = '"RELATORIOARQUIVO"."CDPASTAMAE"'
    end
    object cds_relatorioNOME: TIBStringField
      FieldName = 'NOME'
      Origin = '"RELATORIOARQUIVO"."NOME"'
      Size = 60
    end
    object cds_relatorioDESCRICAO: TIBStringField
      FieldName = 'DESCRICAO'
      Origin = '"RELATORIOARQUIVO"."DESCRICAO"'
      Size = 150
    end
    object cds_relatorioARQUIVO: TBlobField
      FieldName = 'ARQUIVO'
      Origin = '"RELATORIOARQUIVO"."ARQUIVO"'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
  end
  object cds_relatoriocacique: TIBDataSet
    Database = Cacique
    Transaction = TR
    BufferChunks = 1000
    CachedUpdates = False
    DeleteSQL.Strings = (
      'delete from REPMAN_REPORTS'
      'where'
      '  ID = :OLD_ID')
    InsertSQL.Strings = (
      'insert into REPMAN_REPORTS'
      '  (ID, REPORT, REPORT_GROUP, REPORT_NAME, USER_FLAG)'
      'values'
      '  (:ID, :REPORT, :REPORT_GROUP, :REPORT_NAME, :USER_FLAG)')
    RefreshSQL.Strings = (
      'Select '
      '  REPORT_NAME,'
      '  REPORT,'
      '  REPORT_GROUP,'
      '  USER_FLAG,'
      '  ID'
      'from REPMAN_REPORTS '
      'where'
      '  ID = :ID')
    SelectSQL.Strings = (
      'select * from REPMAN_REPORTS'
      'where id = :arquivo')
    ModifySQL.Strings = (
      'update REPMAN_REPORTS'
      'set'
      '  ID = :ID,'
      '  REPORT = :REPORT,'
      '  REPORT_GROUP = :REPORT_GROUP,'
      '  REPORT_NAME = :REPORT_NAME,'
      '  USER_FLAG = :USER_FLAG'
      'where'
      '  ID = :OLD_ID')
    ParamCheck = True
    UniDirectional = False
    Left = 104
    Top = 264
    object cds_relatoriocaciqueREPORT_NAME: TIBStringField
      FieldName = 'REPORT_NAME'
      Origin = '"REPMAN_REPORTS"."REPORT_NAME"'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 100
    end
    object cds_relatoriocaciqueREPORT: TBlobField
      FieldName = 'REPORT'
      Origin = '"REPMAN_REPORTS"."REPORT"'
      ProviderFlags = [pfInUpdate]
      Size = 8
    end
    object cds_relatoriocaciqueREPORT_GROUP: TIntegerField
      FieldName = 'REPORT_GROUP'
      Origin = '"REPMAN_REPORTS"."REPORT_GROUP"'
    end
    object cds_relatoriocaciqueUSER_FLAG: TIntegerField
      FieldName = 'USER_FLAG'
      Origin = '"REPMAN_REPORTS"."USER_FLAG"'
    end
    object cds_relatoriocaciqueID: TIntegerField
      FieldName = 'ID'
      Origin = '"REPMAN_REPORTS"."ID"'
    end
  end
end
