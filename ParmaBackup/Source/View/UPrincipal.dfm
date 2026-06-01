object frmPrincipal: TfrmPrincipal
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  ClientHeight = 596
  ClientWidth = 807
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMinimized
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object pnlTopo: TPanel
    Left = 0
    Top = 0
    Width = 807
    Height = 54
    Align = alTop
    Caption = 'Parma Backup'
    Color = clCream
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -24
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
  end
  object pnlPage: TPanel
    Left = 0
    Top = 54
    Width = 807
    Height = 522
    Align = alClient
    TabOrder = 1
    object pgcBackup: TcxPageControl
      AlignWithMargins = True
      Left = 4
      Top = 74
      Width = 799
      Height = 398
      Align = alClient
      TabOrder = 0
      Properties.ActivePage = tsBackup
      Properties.CustomButtons.Buttons = <>
      OnChange = pgcBackupChange
      ClientRectBottom = 394
      ClientRectLeft = 4
      ClientRectRight = 795
      ClientRectTop = 24
      object tsBackup: TcxTabSheet
        Caption = 'Backup'
        ImageIndex = 0
        object pnlBackup: TPanel
          Left = 0
          Top = 0
          Width = 791
          Height = 370
          Align = alClient
          ParentBackground = False
          TabOrder = 0
          object pnlProgresso: TPanel
            Left = 1
            Top = 1
            Width = 401
            Height = 368
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object mmoBackup: TMemo
              Left = 0
              Top = 0
              Width = 401
              Height = 327
              Align = alClient
              ScrollBars = ssVertical
              TabOrder = 0
            end
            object pnlStatusProgresso: TPanel
              Left = 0
              Top = 327
              Width = 401
              Height = 41
              Align = alBottom
              TabOrder = 1
              object pbStatus: TcxProgressBar
                Left = 1
                Top = 1
                Align = alClient
                Properties.OverloadBeginColor = clBlue
                Properties.OverloadEndColor = clBlue
                Properties.PeakColor = clBlue
                Properties.SolidTextColor = True
                TabOrder = 0
                Width = 399
              end
            end
          end
          object pnlDados: TPanel
            Left = 402
            Top = 1
            Width = 386
            Height = 368
            Align = alLeft
            BevelOuter = bvNone
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            object chtDestino: TDBChart
              AlignWithMargins = True
              Left = 6
              Top = 123
              Width = 374
              Height = 239
              MarginBottom = 0
              MarginLeft = 0
              MarginRight = 0
              MarginTop = 0
              ScrollMouseButton = mbLeft
              Title.Text.Strings = (
                'TDBChart')
              Chart3DPercent = 14
              Emboss.Direction = sdCenter
              Legend.Alignment = laBottom
              Legend.DrawBehind = True
              Legend.FontSeriesColor = True
              Legend.TextStyle = ltsValue
              Legend.Title.Visible = False
              Legend.TopPos = 5
              Panning.MouseWheel = pmwNone
              View3DOptions.Elevation = 288
              View3DOptions.FontZoom = 50
              View3DOptions.Orthogonal = False
              View3DOptions.Perspective = 0
              View3DOptions.Rotation = 360
              View3DOptions.Zoom = 170
              View3DOptions.ZoomText = ztNo
              Zoom.Animated = True
              Zoom.FullRepaint = True
              Zoom.History = True
              Zoom.KeepAspectRatio = True
              Zoom.MouseButton = mbRight
              Zoom.Pen.Visible = False
              Zoom.UpLeftZooms = True
              Align = alClient
              BevelOuter = bvNone
              TabOrder = 0
              ExplicitLeft = 3
              ExplicitTop = 127
              ExplicitWidth = 380
              ExplicitHeight = 195
              DefaultCanvas = 'TGDIPlusCanvas'
              ColorPaletteIndex = 13
              object graPizza: TPieSeries
                DataSource = fdmGrafico
                XLabelsSource = 'GRA_LABELS'
                XValues.Order = loAscending
                YValues.Name = 'Pie'
                YValues.Order = loNone
                YValues.ValueSource = 'GRA_PIE'
                Frame.InnerBrush.BackColor = clRed
                Frame.InnerBrush.Gradient.EndColor = clGray
                Frame.InnerBrush.Gradient.MidColor = clWhite
                Frame.InnerBrush.Gradient.StartColor = 4210752
                Frame.InnerBrush.Gradient.Visible = True
                Frame.MiddleBrush.BackColor = clYellow
                Frame.MiddleBrush.Gradient.EndColor = 8553090
                Frame.MiddleBrush.Gradient.MidColor = clWhite
                Frame.MiddleBrush.Gradient.StartColor = clGray
                Frame.MiddleBrush.Gradient.Visible = True
                Frame.OuterBrush.BackColor = clGreen
                Frame.OuterBrush.Gradient.EndColor = 4210752
                Frame.OuterBrush.Gradient.MidColor = clWhite
                Frame.OuterBrush.Gradient.StartColor = clSilver
                Frame.OuterBrush.Gradient.Visible = True
                Frame.Width = 4
                Bevel.Bright = -255
                OtherSlice.Legend.Visible = False
                Data = {
                  04020000000000000000004E40FF05000000557361646F0000000000004440FF
                  050000004C69767265}
              end
            end
            object cxgrdAuditoria: TcxGrid
              Left = 3
              Top = 3
              Width = 380
              Height = 117
              Align = alTop
              BevelInner = bvNone
              BevelOuter = bvNone
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              object cxgrdbtblvwView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                DataController.DataSource = DMBackup.dsLISTA_AUDITORIA
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'CLI_STATUS'
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Clique aqui para definir filtro'
                FilterRow.ApplyChanges = fracImmediately
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsSelection.HideSelection = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxStyle1
                Styles.ContentEven = cxstyl1
                object cxgrdbclmnView1AUD_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'AUD_ID'
                  Visible = False
                end
                object cxgrdbclmnView1AUD_DATA: TcxGridDBColumn
                  DataBinding.FieldName = 'AUD_DATA'
                  PropertiesClassName = 'TcxDateEditProperties'
                  Properties.AssignedValues.DisplayFormat = True
                  Properties.AssignedValues.EditFormat = True
                  Visible = False
                end
                object cxgrdbclmnView1AUD_HORA: TcxGridDBColumn
                  DataBinding.FieldName = 'AUD_HORA'
                  PropertiesClassName = 'TcxDateEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = 'HH:MM'
                  Properties.EditFormat = 'HH:MM'
                  HeaderAlignmentHorz = taCenter
                  Width = 108
                end
                object cxgrdbclmnView1AUD_REALIZADO: TcxGridDBColumn
                  DataBinding.FieldName = 'AUD_REALIZADO'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = ilImagens
                  Properties.Items = <
                    item
                      Description = 'REALIZADO'
                      ImageIndex = 6
                      Value = 'S'
                    end
                    item
                      Description = 'FALHOU'
                      ImageIndex = 7
                      Value = 'N'
                    end>
                  Properties.ShowDescriptions = False
                  HeaderAlignmentHorz = taCenter
                  Width = 80
                end
                object cxgrdbclmnView1AUD_UPLOAD: TcxGridDBColumn
                  DataBinding.FieldName = 'AUD_UPLOAD'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = ilImagens
                  Properties.Items = <
                    item
                      Description = 'REALIZADO'
                      ImageIndex = 6
                      Value = 'S'
                    end
                    item
                      Description = 'FALHOU'
                      ImageIndex = 7
                      Value = 'N'
                    end>
                  Properties.ShowDescriptions = False
                  HeaderAlignmentHorz = taCenter
                  Width = 80
                end
                object cxgrdbclmnView1AUD_EMAIL: TcxGridDBColumn
                  DataBinding.FieldName = 'AUD_EMAIL'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = ilImagens
                  Properties.Items = <
                    item
                      Description = 'REALIZADO'
                      ImageIndex = 6
                      Value = 'S'
                    end
                    item
                      Description = 'FALHOU'
                      ImageIndex = 7
                      Value = 'N'
                    end>
                  Properties.ShowDescriptions = False
                  HeaderAlignmentHorz = taCenter
                  Width = 80
                end
                object cxgrdbclmnView1AUD_CAMINHO_BACKUP: TcxGridDBColumn
                  DataBinding.FieldName = 'AUD_CAMINHO_BACKUP'
                  Visible = False
                end
                object cxgrdbclmnReenviar: TcxGridDBColumn
                  Caption = 'Reenviar'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 60
                end
              end
              object cxgrdlvlLevel1: TcxGridLevel
                GridView = cxgrdbtblvwView1
              end
            end
          end
        end
      end
      object tsRestore: TcxTabSheet
        Caption = 'Restore'
        ImageIndex = 1
        object pnlRestore: TPanel
          Left = 0
          Top = 0
          Width = 791
          Height = 370
          Align = alClient
          ParentBackground = False
          TabOrder = 0
          object Panel1: TPanel
            Left = 1
            Top = 1
            Width = 401
            Height = 368
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object mmoRestore: TMemo
              Left = 0
              Top = 0
              Width = 401
              Height = 368
              Align = alClient
              BorderStyle = bsNone
              ScrollBars = ssVertical
              TabOrder = 0
            end
          end
          object pnlDadosRestore: TPanel
            Left = 402
            Top = 1
            Width = 388
            Height = 368
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object grpArquivoRestore: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 382
              Height = 54
              Align = alTop
              Caption = '| Arquivo Backup |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                382
                54)
              object edtBackupRestaurado: TcxTextEdit
                Left = 10
                Top = 23
                Anchors = [akLeft, akTop, akRight]
                ParentFont = False
                Properties.AutoSelect = False
                Properties.CharCase = ecUpperCase
                Properties.HideSelection = False
                Properties.ReadOnly = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 0
                Width = 342
              end
              object btnArqBackup: TBitBtn
                Left = 352
                Top = 23
                Width = 26
                Height = 22
                Anchors = [akTop, akRight]
                Glyph.Data = {
                  36030000424D3603000000000000360000002800000010000000100000000100
                  18000000000000030000120B0000120B00000000000000000000FF00FF078DBE
                  078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078D
                  BE078DBEFF00FFFF00FF078DBE25A1D172C7E785D7FA66CDF965CDF965CDF965
                  CDF965CDF865CDF965CDF866CEF939ADD8078DBEFF00FFFF00FF078DBE4CBCE7
                  39A8D1A0E2FB6FD4FA6FD4F96ED4FA6FD4F96FD4FA6FD4FA6FD4FA6ED4F93EB1
                  D984D7EB078DBEFF00FF078DBE72D6FA078DBEAEEAFC79DCFB79DCFB79DCFB79
                  DCFB79DCFB7ADCFB79DCFA79DCFA44B5D9AEF1F9078DBEFF00FF078DBE79DDFB
                  1899C79ADFF392E7FB84E4FB83E4FC83E4FC84E4FC83E4FC83E4FB84E5FC48B9
                  DAB3F4F9078DBEFF00FF078DBE82E3FC43B7DC65C3E0ACF0FD8DEBFC8DEBFC8D
                  EBFD8DEBFD8DEBFC8DEBFD0C85184CBBDAB6F7F96DCAE0078DBE078DBE8AEAFC
                  77DCF3229CC6FDFFFFC8F7FEC9F7FEC9F7FEC9F7FEC8F7FE0C85183CBC5D0C85
                  18DEF9FBD6F6F9078DBE078DBE93F0FE93F0FD1697C5078DBE078DBE078DBE07
                  8DBE078DBE0C851852D97F62ED9741C4650C8518078DBE078DBE078DBE9BF5FE
                  9AF6FE9AF6FE9BF5FD9BF6FE9AF6FE9BF5FE0C851846CE6C59E48858E18861EB
                  9440C1650C8518FF00FF078DBEFEFEFEA0FBFFA0FBFEA0FBFEA1FAFEA1FBFE0C
                  85180C85180C85180C851856E18447CD6E0C85180C85180C8518FF00FF078DBE
                  FEFEFEA5FEFFA5FEFFA5FEFF078CB643B7DC43B7DC43B7DC0C85184EDD7936BA
                  540C8518FF00FFFF00FFFF00FFFF00FF078DBE078DBE078DBE078DBEFF00FFFF
                  00FFFF00FFFF00FF0C851840D0650C8518FF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C85182AB7432DBA490C85
                  18FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FF0C851821B5380C8518FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF0C85180C85180C85180C8518FF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C85180C85180C
                  85180C8518FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                TabOrder = 1
                OnClick = btnArqBackupClick
              end
            end
            object grpBancoRestaurado: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 63
              Width = 382
              Height = 54
              Align = alTop
              Caption = '| Diret'#243'rio Restore |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              DesignSize = (
                382
                54)
              object edtBancoRestaurado: TcxTextEdit
                Left = 10
                Top = 23
                Anchors = [akLeft, akTop, akRight]
                ParentFont = False
                Properties.AutoSelect = False
                Properties.CharCase = ecUpperCase
                Properties.HideSelection = False
                Properties.ReadOnly = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 0
                Width = 342
              end
              object btnArqRestore: TBitBtn
                Left = 352
                Top = 23
                Width = 26
                Height = 22
                Anchors = [akTop, akRight]
                Glyph.Data = {
                  36030000424D3603000000000000360000002800000010000000100000000100
                  18000000000000030000120B0000120B00000000000000000000FF00FF078DBE
                  078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078DBE078D
                  BE078DBEFF00FFFF00FF078DBE25A1D172C7E785D7FA66CDF965CDF965CDF965
                  CDF965CDF865CDF965CDF866CEF939ADD8078DBEFF00FFFF00FF078DBE4CBCE7
                  39A8D1A0E2FB6FD4FA6FD4F96ED4FA6FD4F96FD4FA6FD4FA6FD4FA6ED4F93EB1
                  D984D7EB078DBEFF00FF078DBE72D6FA078DBEAEEAFC79DCFB79DCFB79DCFB79
                  DCFB79DCFB7ADCFB79DCFA79DCFA44B5D9AEF1F9078DBEFF00FF078DBE79DDFB
                  1899C79ADFF392E7FB84E4FB83E4FC83E4FC84E4FC83E4FC83E4FB84E5FC48B9
                  DAB3F4F9078DBEFF00FF078DBE82E3FC43B7DC65C3E0ACF0FD8DEBFC8DEBFC8D
                  EBFD8DEBFD8DEBFC8DEBFD0C85184CBBDAB6F7F96DCAE0078DBE078DBE8AEAFC
                  77DCF3229CC6FDFFFFC8F7FEC9F7FEC9F7FEC9F7FEC8F7FE0C85183CBC5D0C85
                  18DEF9FBD6F6F9078DBE078DBE93F0FE93F0FD1697C5078DBE078DBE078DBE07
                  8DBE078DBE0C851852D97F62ED9741C4650C8518078DBE078DBE078DBE9BF5FE
                  9AF6FE9AF6FE9BF5FD9BF6FE9AF6FE9BF5FE0C851846CE6C59E48858E18861EB
                  9440C1650C8518FF00FF078DBEFEFEFEA0FBFFA0FBFEA0FBFEA1FAFEA1FBFE0C
                  85180C85180C85180C851856E18447CD6E0C85180C85180C8518FF00FF078DBE
                  FEFEFEA5FEFFA5FEFFA5FEFF078CB643B7DC43B7DC43B7DC0C85184EDD7936BA
                  540C8518FF00FFFF00FFFF00FFFF00FF078DBE078DBE078DBE078DBEFF00FFFF
                  00FFFF00FFFF00FF0C851840D0650C8518FF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C85182AB7432DBA490C85
                  18FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FF0C851821B5380C8518FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF0C85180C85180C85180C8518FF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C85180C85180C
                  85180C8518FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                TabOrder = 1
                OnClick = btnArqRestoreClick
              end
            end
          end
        end
      end
      object tsArquivos: TcxTabSheet
        Caption = 'Arquivos'
        ImageIndex = 3
        object pnlArquivo: TPanel
          Left = 0
          Top = 0
          Width = 791
          Height = 370
          Align = alClient
          ParentBackground = False
          TabOrder = 0
        end
      end
      object tsArquivosBucket: TcxTabSheet
        Caption = 'Arquivos Cloud'
        ImageIndex = 4
        object pnlArquivoCloud: TPanel
          Left = 0
          Top = 0
          Width = 791
          Height = 370
          Align = alClient
          ParentBackground = False
          TabOrder = 0
          object cxgrdListaArquivoCloud: TcxGrid
            AlignWithMargins = True
            Left = 4
            Top = 4
            Width = 783
            Height = 321
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdbtblvw4: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = dsListaArqCloud
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'PRDG_GRADE'
                end>
              DataController.Summary.SummaryGroups = <>
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.HideSelection = True
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxStyle1
              Styles.ContentEven = cxstyl1
              object cxgrdbclmncxgrdbtblvw4LAC_NOME_ARQUIVO: TcxGridDBColumn
                Caption = 'Nome do Arquivo'
                DataBinding.FieldName = 'LAC_NOME_ARQUIVO'
                Width = 506
              end
              object cxgrdbclmncxgrdbtblvw4LAC_TAMANHO: TcxGridDBColumn
                Caption = 'Tamanho'
                DataBinding.FieldName = 'LAC_TAMANHO'
                Width = 100
              end
              object cxgrdbclmncxgrdbtblvw4LAC_DATA: TcxGridDBColumn
                Caption = 'Data Modifica'#231#227'o'
                DataBinding.FieldName = 'LAC_DATA'
                Width = 123
              end
            end
            object cxgrdlvl5: TcxGridLevel
              GridView = cxgrdbtblvw4
            end
          end
          object pnlControlesItens: TPanel
            Left = 1
            Top = 328
            Width = 789
            Height = 41
            Align = alBottom
            Caption = 'pnlControlesItens'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 1
            object btnExcluirItem: TBitBtn
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 133
              Height = 33
              Align = alLeft
              Caption = 'Excluir [F10]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                B60D0000424DB60D000000000000360000002800000030000000180000000100
                180000000000800D0000C40E0000C40E00000000000000000000000000000000
                00000000000000000000000001151F023A5703507805618D066794076A9B096D
                9A096A96066392045B8803496D022C4100020400000000000000000000000000
                00000000000000000000000000000000000000001F1F1F5959597C7C7C8D8D8D
                9191919595959494949292929090908989896D6D6D4141410303030000000000
                0000000000000000000000000000000000000000000000040602496F086B9718
                8EB618A6CF0DB4E60EBAEE28C7F446D1F766D7F360CAE62FA4CC0D7FAF056B9C
                055F8B011C280000000000000000000000000000000000000000000000000606
                06717171939393A3A3A3AEAEAEB4B4B4B8B8B8C1C1C1C8C8C8CCCCCCC5C5C5AF
                AFAF9D9D9D9595958B8B8B282828000000000000000000000000000000000000
                000000000000024F751F8BAF5BE3F04EEFFF2DE1FF10CFFF10CBFF2CD4FF4FDE
                FF79EBFF7DE6FB49C5E91CA3D40286C10274AA05608B00020400000000000000
                0000000000000000000000000000757575A2A2A2CFCFCFD5D5D5CDCDCDC3C3C3
                C2C2C2C8C8C8CFCFCFD8D8D8D5D5D5C1C1C1AEAEAE9F9F9F9898988C8C8C0303
                0300000000000000000000000000000000000000000006659469E0E975FFFF48
                E7FE2BD9FE0FCAFE0FC7FE2CD3FF4EDEFF77EBFF79E5FA45C1E61AA1D10288C2
                0082BD046A990119220000000000000000000000000000000000000000009393
                93CECECEE0E0E0D2D2D2CACACAC1C1C1C0C0C0C7C7C7CFCFCFD8D8D8D4D4D4BF
                BFBFADADADA0A0A09E9E9E959595222222000000000000000000000000000000
                0000000000000768956AE3ED6FFCFF48E7FE2BD9FE0FCAFE10CAFE2BD5FC46CE
                F66DD9F770D4F040B4DD1795C9017DBA0078B504679501102600000000000500
                0002000000000000000000000000929292D0D0D0DEDEDED2D2D2CACACAC1C1C1
                C1C1C1C8C8C8C6C6C6CFCFCFCBCBCBB8B8B8A7A7A79C9C9C9B9B9B9494942828
                2800000006060602020200000000000000000000000007689469E3EB70FCFF48
                E7FE2BD9FE0FCBFF10CAFE1148B71B2DAF1F33B21D2FB1142AAF0D24AB071FA9
                051DA90518A303099B02069A01069C0001770000000000000000000000009292
                92CFCFCFDEDEDED2D2D2CACACAC2C2C2C1C1C19292928D8D8D8E8E8E8E8E8E8D
                8D8D8C8C8C8B8B8B8B8B8B8B8B8B8888888787878888887D7D7D000000000000
                00000000000007689469E3EB70FCFF48E7FE2BD9FE10CEFF0CB6F21931AF677E
                FF5574FF496AFF405FFF3557FF2D4EFF2345FF1A3DFF1237FF0B31FF052CFF00
                0AAA000000000000000000000000929292CFCFCFDEDEDED2D2D2CACACAC2C2C2
                B7B7B78E8E8EAEAEAEA9A9A9A5A5A5A1A1A19E9E9E9B9B9B9898989595959494
                9492929290909089898900000000000000000000000007689469E3EB70FCFF48
                E7FE2BD9FE10CEFF0CB8F4152AAA5160EB4259EB3951EB324AED2B42EE243DEF
                1D35EF152EF00F2DF20928F20423F80008A50000000000000000000000009292
                92CFCFCFDEDEDED2D2D2CACACAC2C2C2B9B9B98D8D8DA0A0A09D9D9D9B9B9B98
                98989696969595959393939191919090908F8F8F8E8E8E8A8A8A000000000000
                00000000000007689469E3EB6EFCFF43E6FE24D8FE0CCBFF0FCEFF1569CA1635
                AB1F3BAF1F38AC0F2DA404259D001F98012099021C8F01057D00007500017B00
                005D000000000000000000000000929292CFCFCFDEDEDED1D1D1C8C8C8C1C1C1
                C2C2C29B9B9B8E8E8E8F8F8F8F8F8F8C8C8C8B8B8B8B8B8B8B8B8B8B8B8B8282
                8280808082828268686800000000000000000000000006689467E3ED80FFFF74
                F8FF7AF3FF72E6FA70DEF27BE9F483E9F295F0F69EF7FA8FF0F853CFE714A0CE
                0082BB0470990113250000000000000000000000000000000000000000009292
                92D0D0D0E0E0E0DDDDDDDBDBDBD4D4D4CFCFCFD5D5D5D5D5D5DADADADFDFDFDA
                DADAC6C6C6ABABAB9D9D9D969696252525000000000000000000000000000000
                00000000000007699583E1EA80D5E249A1BF3595B52189B01481AC1683AF1A84
                AF1E84AC2489AF3393B54AA5C076CBDC62CAE20B709F011C2700000000000000
                0000000000000000000000000000939393D1D1D1CACACAAEAEAEA7A7A7A1A1A1
                9D9D9D9F9F9F9F9F9F9F9F9FA1A1A1A6A6A6AFAFAFC5C5C5C4C4C49797972727
                270000000000000000000000000000000000000000000768941A7AA41C8EB224
                ADD11CBDE60CC1F60DC4FA29CFFC4AD9FE70E3FC6CD8F233ABD40A82B6026EA3
                2182A90E6F9C011A270000000000000000000000000000000000000000009292
                929B9B9BA3A3A3B2B2B2BABABABCBCBCBEBEBEC6C6C6CDCDCDD4D4D4CDCDCDB2
                B2B29E9E9E9797979E9E9E979797272727000000000000000000000000000000
                00000000000004639041BACF72FFFF4EF0FF2CDEFF0FCBFF0FC9FF2BD3FF4EDD
                FF77E9FF7AE2FA47C2E61BA3D40187C20075AF046696011B2700000000000000
                0000000000000000000000000000919191B8B8B8DFDFDFD6D6D6CCCCCCC2C2C2
                C1C1C1C7C7C7CFCFCFD7D7D7D4D4D4BFBFBFAEAEAEA0A0A09999999494942727
                270000000000000000000000000000000000000000000768956EE5ED70FCFF48
                E7FE2BD9FE0FCAFE0FC7FE2BD1FE4DDCFF76E7FF78E1F844C0E51A9FD00286C1
                0081BD046A9A011B270000000000000000000000000000000000000000009292
                92D1D1D1DEDEDED2D2D2CACACAC1C1C1C0C0C0C6C6C6CECECED6D6D6D3D3D3BE
                BEBEACACAC9F9F9F9D9D9D959595272727000000000000000000000000000000
                00000000000007689469E3EB70FCFF48E7FE2BD9FE0FCAFE0FC7FE2BD1FE4DDC
                FF76E7FF78E1F844C0E51A9FD00286C10080BC046A9A011B2700000000000000
                0000000000000000000000000000929292CFCFCFDEDEDED2D2D2CACACAC1C1C1
                C0C0C0C6C6C6CECECED6D6D6D3D3D3BEBEBEACACAC9F9F9F9D9D9D9595952727
                2700000000000000000000000000000000000000000007689469E3EB70FCFF48
                E7FE2BD9FE0FCAFE0FC7FE2BD1FE4DDCFF76E7FF78E1F844C0E51A9FD00286C1
                0080BC046A9A011B270000000000000000000000000000000000000000009292
                92CFCFCFDEDEDED2D2D2CACACAC1C1C1C0C0C0C6C6C6CECECED6D6D6D3D3D3BE
                BEBEACACAC9F9F9F9D9D9D959595272727000000000000000000000000000000
                00000000000007689469E3EB70FCFF48E7FE2BD9FE0FCAFE0FC7FE2BD1FE4DDC
                FF76E7FF78E1F844C0E51A9FD00286C10080BC046A9A011B2700000000000000
                0000000000000000000000000000929292CFCFCFDEDEDED2D2D2CACACAC1C1C1
                C0C0C0C6C6C6CECECED6D6D6D3D3D3BEBEBEACACAC9F9F9F9D9D9D9595952727
                2700000000000000000000000000000000000000000007689469E3EB70FCFF47
                E7FE28D8FE0CC9FE0CC5FE28CFFE4ADAFF75E6FF77E0F843BDE3199ED00286C1
                0080BC046A9A011B270000000000000000000000000000000000000000009292
                92CFCFCFDEDEDED2D2D2C9C9C9C0C0C0BFBFBFC6C6C6CECECED5D5D5D2D2D2BD
                BDBDACACAC9F9F9F9D9D9D959595272727000000000000000000000000000000
                00000000000007689465E3EB69FBFF49E7FE39DEFE26D5FE2AD8FE47E2FE5FE9
                FF79EFFF7AE7FA4DC9E91BA0D10180BD007DBA04699A011B2700000000000000
                0000000000000000000000000000929292CFCFCFDDDDDDD2D2D2CDCDCDC7C7C7
                C9C9C9CFCFCFD4D4D4DADADAD5D5D5C3C3C3ACACAC9D9D9D9C9C9C9595952727
                270000000000000000000000000000000000000000000668957AE3EBB8FFFFB8
                FBFFB4FEFFA1FFFE8EFFFE86FFFE83FFFE82FFFE82FFFE7FFEFE59E7F725BFE7
                0693CB04699A011B270000000000000000000000000000000000000000009292
                92D1D1D1E5E5E5E3E3E3E4E4E4E3E3E3E1E1E1E0E0E0E0E0E0E0E0E0E0E0E0E0
                E0E0D2D2D2BCBCBCA5A5A5959595272727000000000000000000000000000000
                000000000000076894C9E3EDFFFFFFEBFFFFCCFFFFB2FFFE98FFFE84FFFE80FF
                FE81FFFE81FFFE83FFFE7EFFFF60FAFF36E1FB0773A1011A2600000000000000
                0000000000000000000000000000929292D8D8D8EAEAEAE8E8E8E7E7E7E4E4E4
                E2E2E2E0E0E0E0E0E0E0E0E0E0E0E0E0E0E0E0E0E0DBDBDBCDCDCD9898982727
                27000000000000000000000000000000000000000000025983539EBDE9F3F7FF
                FFFFF0FFFFCFFFFFB2FFFF98FFFF87FFFF87FFFF88FFFF8AFFFF8BFFFF6EF4FA
                28AACC05629100090D0000000000000000000000000000000000000000008383
                83ADADADE2E2E2EAEAEAE9E9E9E7E7E7E4E4E4E2E2E2E0E0E0E0E0E0E0E0E0E1
                E1E1E1E1E1DADADAB0B0B09090900D0D0D000000000000000000000000000000
                000000000000010F1601507A106F9C4496B76DB4CC91D4E28FE0E982E3EB6EE3
                EB64E0E95DD8E344BBD02A9ABA0F76A0035984011D2B00000000000000000000
                00000000000000000000000000001515157D7D7D979797A8A8A8B9B9B9CBCBCB
                D1D1D1D2D2D2D0D0D0CECECEC9C9C9B9B9B9A8A8A89999998686862B2B2B0000
                0000000000000000000000000000000000000000000000000000000001182200
                3A57004C74035D88066393076894076894066493045F8C024F77013D5C01202F
                0000000000000000000000000000000000000000000000000000000000000000
                000000002323235959597474748A8A8A9292929292929292929292928D8D8D7B
                7B7B5E5E5E2F2F2F000000000000000000000000000000000000}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 2
              TabOrder = 0
              OnClick = btnExcluirItemClick
            end
          end
        end
      end
      object tsAuditoria: TcxTabSheet
        Caption = 'Audit'#243'ria'
        ImageIndex = 4
        object cxgrdListaArquivoCloud1: TcxGrid
          AlignWithMargins = True
          Left = 3
          Top = 3
          Width = 785
          Height = 364
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object cxgrdbtblvw41: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = dsListaArqCloud
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                FieldName = 'PRDG_GRADE'
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsSelection.HideSelection = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            Styles.Content = cxStyle1
            Styles.ContentEven = frmManConfiguracao.cxstylCor2
            object cxgrdbclmncxgrdbtblvw4LAC_NOME_ARQUIVO1: TcxGridDBColumn
              Caption = 'Nome do Arquivo'
              DataBinding.FieldName = 'LAC_NOME_ARQUIVO'
              Width = 506
            end
            object cxgrdbclmncxgrdbtblvw4LAC_TAMANHO1: TcxGridDBColumn
              Caption = 'Tamanho'
              DataBinding.FieldName = 'LAC_TAMANHO'
              Width = 100
            end
            object cxgrdbclmncxgrdbtblvw4LAC_DATA1: TcxGridDBColumn
              Caption = 'Data Modifica'#231#227'o'
              DataBinding.FieldName = 'LAC_DATA'
              Width = 123
            end
          end
          object cxgrdlvl51: TcxGridLevel
            GridView = cxgrdbtblvw41
          end
        end
      end
    end
    object pnlArquivos: TPanel
      Left = 1
      Top = 1
      Width = 805
      Height = 70
      Align = alTop
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      ExplicitWidth = 474
      object lblOrigem: TLabel
        Left = 60
        Top = 13
        Width = 42
        Height = 13
        Caption = '*******'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
      end
      object lblDestino: TLabel
        Left = 62
        Top = 41
        Width = 42
        Height = 13
        Caption = '*******'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
      end
      object lbl1: TLabel
        Left = 10
        Top = 13
        Width = 44
        Height = 13
        Caption = 'Origem:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl2: TLabel
        Left = 10
        Top = 41
        Width = 46
        Height = 13
        Caption = 'Destino:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl3: TLabel
        Left = 10
        Top = 82
        Width = 84
        Height = 13
        Caption = #218'ltimo Backup:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object lblUltimoBackup: TLabel
        Left = 100
        Top = 82
        Width = 42
        Height = 13
        Caption = '*******'
        Visible = False
      end
      object lblTitProxBackup: TLabel
        Left = 323
        Top = 82
        Width = 94
        Height = 13
        Caption = 'Pr'#243'ximo Backup:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object lblProximoBackup: TLabel
        Left = 423
        Top = 82
        Width = 42
        Height = 13
        Caption = '*******'
        Visible = False
      end
      object btn1: TBitBtn
        Left = 358
        Top = 13
        Width = 75
        Height = 25
        Caption = 'btn1'
        TabOrder = 0
        Visible = False
        OnClick = btn1Click
      end
      object grpTamBanco: TGroupBox
        AlignWithMargins = True
        Left = 658
        Top = 4
        Width = 143
        Height = 62
        Align = alRight
        Caption = '| Tamanho do Banco |'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        object lblTMBanco: TLabel
          Left = 2
          Top = 15
          Width = 139
          Height = 45
          Align = alClient
          Alignment = taCenter
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          Layout = tlCenter
          ExplicitWidth = 4
          ExplicitHeight = 16
        end
      end
    end
    object pnlRodape: TPanel
      Left = 1
      Top = 475
      Width = 805
      Height = 46
      Align = alBottom
      TabOrder = 2
      object lblStatus: TLabel
        Left = 1
        Top = 1
        Width = 416
        Height = 44
        Align = alLeft
        Alignment = taCenter
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
        WordWrap = True
        ExplicitHeight = 39
      end
      object btnConfirmar: TcxButton
        Left = 562
        Top = 1
        Width = 121
        Height = 44
        Align = alRight
        Caption = 'Backup [F12]'
        LookAndFeel.NativeStyle = True
        OptionsImage.Glyph.Data = {
          36090000424D3609000000000000360000002800000018000000180000000100
          2000000000000009000000000000000000000000000000000000000000100000
          0010000000200000002001010130010101303A29025761470BA9705516E17258
          1FFF635025FF5E4E27FF685323FF72581FFF6C5215D95C4207963223024B0101
          0130010101300000002000000020000000100000001000000000000000000000
          000000000000000000000D09000F70500799816322FF7E6937FF8E753FFF9D82
          46FFA28647FFA18648FFA28647FF998044FF8E753FFF7C6634FF89681CF76548
          0586000000000000000000000000000000000000000000000000000000000000
          0000000000002E200137876519E4806936FFA28748FFB28F3EFFAC8428FFA478
          14FFA27610FFA27610FFA27610FFA57A18FFAD862CFFB18F43FF9B8045FF7D67
          32FF896513D60D09000F00000000000000000000000000000000000000000000
          00002E2001378A6A22F7947B42FFB49145FFAE8423FFA27204FFA17000FFA170
          00FFA17000FFA17000FFA17000FFA17000FFA17000FFA47408FFB1882BFFB290
          47FF8A723CFF8E6918E20D09000F000000000000000000000000000000000D09
          000F89671EE59A8147FFB8933DFFAB7C10FFA57300FFA57300FFA57300FFA573
          00FFA57300FFA57300FFA57300FFA57300FFA57300FFA57300FFA57300FFAE80
          18FFB69446FF8F763EFF866414CB000000000000000000000000000000007253
          0DA191763DFFBC9744FFAE7D0CFFAA7600FFAA7600FFAA7600FFAA7600FFAA76
          00FFCEB16FFFAF7F10FFAA7600FFAA7600FFAA7600FFAA7600FFAA7600FFAA76
          00FFB28318FFB89648FF8B7238FF513A05690000000000000000201700279174
          32FFB5954DFFB88A1FFFAE7900FFAE7900FFAE7900FFAE7900FFAE7900FFE0CC
          9EFFFFFFFFFFEFE5CEFFB48210FFAE7900FFAE7900FFAE7900FFAE7900FFAE79
          00FFAE7900FFBD912CFFAA8D4AFF937022ED00000000000000006A4D0B8F9F84
          45FFC49A38FFB47D00FFB47D00FFB47D00FFB47D00FFB47D00FFE2CE9FFFFFFF
          FFFFFFFFFFFFFFFFFFFFF0E6CEFFB88510FFB47D00FFB47D00FFB47D00FFB47D
          00FFB47D00FFB68108FFC39D45FF967C40FF4E370462000000008F6D1FD8B697
          4FFFC39326FFBA8409FFBB850AFFBB850AFFBB850AFFE4D0A1FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFF1E7CFFFBF8C19FFBB850AFFBB850AFFBB85
          0AFFBB850AFFBB8509FFC59831FFAE8F4BFF7D5D15B300000000997C38FFC9A6
          54FFC5921FFFC38F18FFC38F18FFC38F18FFE8D4A7FFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2E9D2FFC79626FFC38F18FFC38F
          18FFC38F18FFC38E16FFC69627FFBC9C51FF906F24DA00000000A58949FFD4AD
          54FFC99620FFCA9724FFCA9724FFE4CF9DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFE7DDC6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4EBD5FFCE9E32FFCA97
          24FFCA9724FFCA9722FFCC9B2AFFCDA956FFA17F32F700000000AA8D4DFFD9B2
          58FFD09E2CFFD1A132FFB98E2CFFC8B079FFFFFFFFFFFFFFFFFFFFFFFFFFEBDA
          B2FFAA8329FFC8B079FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6ECD7FFD4A7
          3FFFD1A132FFD1A030FFD1A133FFD2AD5AFFA3843FFF00000000AF924EFFDDB6
          5CFFD6A536FFD7A93FFFC89D3BFFAD8833FFCCB580FFFFFFFFFFF1E0B8FFD7A9
          3FFFD0A43EFFAF8933FFCCB580FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7EE
          DAFFDAAE4BFFD7A73BFFD7A83CFFD6B25FFFA18039EF00000000AF8E46FFDBB7
          66FFDBAD42FFDDB04AFFDEB14CFFCDA547FFB28E3DFFDAB86BFFDEB14CFFDEB1
          4CFFDEB14CFFD6AB4AFFB4903EFFCFB987FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFF8F0DCFFDDAF47FFDDAF47FFD2B062FF9D792AD80000000099762BCED6B5
          67FFE2B754FFE2B754FFE3B95AFFE3B95AFFDEB558FFE3B95AFFE3B95AFFE3B9
          5AFFE3B95AFFE3B95AFFDBB357FFB89749FFD1BC8DFFFFFFFFFFFFFFFFFFFFFF
          FFFFF4E5C1FFE2B550FFE3BA5BFFCBA95FFF87661BAF00000000674D1082C7A8
          63FFE8C169FFE6BB5AFFE7C066FFE7C067FFE7C067FFE7C067FFE7C067FFE7C0
          67FFE7C067FFE7C067FFE7C067FFDFBA64FFBD9D54FFD4C094FFFFFFFFFFF6E7
          C6FFE7BF64FFE5B956FFE6C16BFFBFA15CFF412F0750000000001912011EB696
          4FF7E1C075FFE9C269FFE9C36DFFEAC775FFEAC775FFEAC775FFEAC775FFEAC7
          75FFEAC775FFEAC775FFEAC775FFEAC775FFE1BF70FFBEA15FFFD9C085FFEAC7
          75FFE9C269FFE9C269FFDBBA71FFA38238DB0000000000000000000000007458
          1693CAAB66FFE9C87AFFEAC570FFEBCA7CFFECCC82FFECCC82FFECCC82FFECCC
          82FFECCC82FFECCC82FFECCC82FFECCC82FFECCC82FFE6C77FFFECCC82FFEBC8
          78FFE9C46EFFE7C77BFFC1A15BFF4B37095D0000000000000000000000000000
          0008A48236D9D6B875FFEBCA7CFFEBC97BFFEDCE86FFEED18FFFEED290FFEED2
          90FFEED290FFEED290FFEED290FFEED290FFEED290FFEED18EFFEDCD84FFEBC8
          77FFEBC97DFFCEAF69FF8D6D26B6000000000000000000000000000000000000
          000020170226AD8E45E6D8BA79FFEBCC86FFEDCD85FFEECF8AFFEFD394FFF0D6
          9BFFF0D79DFFF0D79DFFF0D79CFFF0D599FFEFD392FFEDCE88FFEDCE88FFEBCC
          87FFD0B270FF977832C600000008000000000000000000000000000000000000
          000000000000201702269F7E35D0CDAF6CFFE7CC8DFFEED18EFFEED18DFFEFD3
          92FFEFD495FFF0D597FFEFD392FFEED18DFFEED18EFFEED18FFFE5CA8DFFC8A8
          62FF8F702CB90000000800000000000000000000000000000000000000000000
          0000000000000000000000000008634A147BB89854F0D0B372FFE2C584FFEBD2
          98FFF0D598FFF0D597FFEED293FFE9CC8BFFDEC281FFCDB06DFFAA8B46DE553F
          0F69000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000010101105F48117690722DB9AB8D
          4CE0C3A562F8C8AA65FFBD9F5EF1A98B49DF8F7029B646340A56000000080000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        TabOrder = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnConfirmarClick
      end
      object btnFechar: TcxButton
        Left = 683
        Top = 1
        Width = 121
        Height = 44
        Align = alRight
        Caption = 'Fechar [ESC]'
        LookAndFeel.NativeStyle = True
        OptionsImage.Glyph.Data = {
          36090000424D3609000000000000360000002800000018000000180000000100
          2000000000000009000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000040000
          0010000000180000002001010128010101303223024B5C430AB25F4812E65342
          1AFF4F3F1DFF4F3F1DFF4F3F1DFF53421AFF5F4812E65C430AB23223024B0101
          01300101012C000000200000001C000000100000001000000000000000000000
          00000000000000000000000000006A4C07A56B5219F9745F31FF87703CFF9C82
          47FF987F46FF987F46FF998046FF9C8247FF87703CFF745F31FF6B5219F96A4C
          07A5000000000000000000000000000000000000000000000000000000000000
          000000000000140E0018775913E776602FFF997F44FFAB8A41FFA37D28FF9B73
          18FF986F10FF986F10FF986F10FF9B7318FFA37D28FFAB8A41FF997F44FF7660
          2FFF775913E7140E001800000000000000000000000000000000000000000000
          0000140E0018775A19E889713BFFAB8B44FFA9832CFF9A6D08FF976900FF9769
          00FF976900FF976900FF976900FF976900FF976900FF9A6D08FFA9832CFFAB8B
          44FF89713BFF775A19E8140E0018000000000000000000000000000000000000
          00007B5C15DC8D733DFFB39142FFA57A18FF9C6C00FF9C6C00FF9C6C00FF9C6C
          00FF9C6C00FF9C6C00FF9C6C00FF9C6C00FF9C6C00FF9C6C00FF9C6C00FFA57A
          18FFB39142FF8D733DFF7B5C15DC00000000000000000000000000000000674A
          0893846B35FFB39145FFAA7D17FFA27100FFA27100FFA27100FFA27100FFA271
          00FFA27100FFA27100FFA27100FFA27100FFA27100FFA27100FFA27100FFA271
          00FFAA7D17FFB39145FF846B35FF674A08930000000000000000000000038265
          22F8A98C48FFB78D2CFFA87500FFA87500FFA87500FFDDCA9EFFDDCA9EFFA875
          00FFA87500FFA87500FFA87500FFA87500FFDDCA9EFFDDCA9EFFA87500FFA875
          00FFA87500FFB78D2CFFA98C48FF826522F800000003000000005F4408839177
          3DFFC19B46FFB2800FFFAE7B06FFAE7B06FFE0CCA0FFFFFFFFFFFFFFFFFFE0CC
          A0FFAE7B06FFAE7B06FFAE7B06FFE0CCA0FFFFFFFFFFFFFFFFFFE0CCA0FFAE7B
          06FFAE7B06FFB17F0EFFC19B46FF91773DFF5F44088300000000846317CDAA8D
          49FFC29836FFB88715FFB88715FFB88715FFD6C5A0FFFFFFFFFFFFFFFFFFFFFF
          FFFFE4D1A6FFB88715FFE4D1A6FFFFFFFFFFFFFFFFFFFFFFFFFFD6C5A0FFB887
          15FFB88715FFB88715FFC29836FFAA8D4AFF836319CF000000008E6E27EFC4A3
          58FFC79A35FFC29325FFC29325FFC29325FFAA8020FFCDBF9EFFFFFFFFFFFFFF
          FFFFFFFFFFFFF6F0E2FFFFFFFFFFFFFFFFFFFFFFFFFFCDBF9EFFAA8020FFC293
          25FFC29325FFC29325FFC69A34FFC4A358FF8E6E27EF00000000937533FFCCAA
          5DFFCCA03AFFCB9D34FFCB9D34FFCB9D34FFCB9D34FFB1892DFFCFC1A2FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFC1A2FFB1892DFFCB9D34FFCB9D
          34FFCB9D34FFCB9D34FFCCA03AFFCCAA5DFF937533FF00000000997A35FFD2B0
          63FFD3A947FFD3A743FFD3A743FFD3A743FFD3A743FFD3A743FFB9933BFFE7E3
          D9FFFFFFFFFFFFFFFFFFFFFFFFFFE7E3D9FFB9933BFFD3A743FFD3A743FFD3A7
          43FFD3A743FFD3A743FFD3A947FFD2B064FF997A35FF000000009E7F38FFD7B6
          69FFDAB153FFDAB152FFDAB152FFDAB152FFDAB152FFDAB152FFF0E0BCFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0E0BCFFDAB152FFDAB152FFDAB1
          52FFDAB152FFDAB152FFDAB254FFD7B76DFF9E7F38FF00000000A07D30EEDAB9
          70FFE1BB64FFE1BA61FFE1BA61FFE1BA61FFE1BA61FFF3E4C2FFFFFFFFFFFFFF
          FFFFFFFFFFFFE9E5DCFFFFFFFFFFFFFFFFFFFFFFFFFFF3E4C2FFE1BA61FFE1BA
          61FFE1BA61FFE1BA61FFE1BB64FFDABA72FF9A782EE5000000008B691CBDCBAC
          66FFE7C475FFE6C26FFFE6C26FFFE6C26FFFF5E7C7FFFFFFFFFFFFFFFFFFFFFF
          FFFFD8CDB4FFBEA05CFFD8CDB4FFFFFFFFFFFFFFFFFFFFFFFFFFF5E7C7FFE6C2
          6FFFE6C26FFFE6C26FFFE7C475FFCBAC66FF8B691CBD0000000058410B70BC9E
          59FFEBCC86FFECCA7EFFECCB7FFFECCB7FFFE6DBC3FFFFFFFFFFFFFFFFFFD9D0
          B9FFCEB16FFFECCB7FFFCEB16FFFD9D0B9FFFFFFFFFFFFFFFFFFE6DBC3FFECCB
          7FFFECCB7FFFECCB7FFFEBCC86FFBC9E59FF58410B700000000000000000A986
          36EDDCC07EFFEED290FFEED18EFFEED18EFFD0B77CFFDAD2BEFFDAD2BEFFD0B7
          7CFFEED18EFFEED18EFFEED18EFFD0B77CFFDAD2BEFFDAD2BEFFD0B77CFFEED1
          8EFFEED18EFFEFD291FFDCC07EFFA98636ED0000000000000000000000006349
          0C7DBE9E59FFEBD196FFF0D69AFFF0D79DFFF0D79DFFD2BC8AFFD2BC8AFFF0D7
          9DFFF0D79DFFF0D79DFFF0D79DFFF0D79DFFD2BC8AFFD2BC8AFFF0D79DFFF0D7
          9DFFF0D69AFFEBD196FFBE9F59FF63490C7D0000000000000000000000000000
          0000987526CBCAAE6CFFEFD69EFFF2DBA7FFF3DEADFFF3DEADFFF3DEADFFF3DE
          ADFFF3DEADFFF3DEADFFF3DEADFFF3DEADFFF3DEADFFF3DEADFFF3DEADFFF2DB
          A7FFEED59BFFCBAE6CFF987526CB000000000000000000000000000000000000
          0000130E0017A78334E3CCAF6FFFEED9A7FFF4E2B8FFF5E4BCFFF5E4BCFFF5E4
          BCFFF5E4BCFFF5E4BCFFF5E4BCFFF5E4BCFFF5E4BCFFF4E2B8FFF3DFB1FFEED8
          A5FFCCAF6FFFA78334E3130E0017000000000000000000000000000000000000
          000000000000130E00179A7727CBC3A460FFE5D1A2FFF4E3BBFFF5E3BBFFF5E3
          BAFFF5E2B9FFF4E2B8FFF4E2B8FFF4E2B7FFF4E0B3FFF2DEB0FFE2C993FFC2A4
          5FFF9A7727CB130E001700000000000000000000000000000000000000000000
          0000000000000000000000000000644A0D7DB08B3CEDC7AB6CFFD9C085FFEBD4
          9FFFECD49EFFEDD59FFFECD39DFFEAD39DFFD8BD7FFFC6A766FFB08B3CED644A
          0D7D000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000644A0E7D927023BDB18C
          3CEDBA974BFFBA974BFFBA974BFFB18C3CED937226C0644A0E7D000000000000
          0000000000000000000000000000000000000000000000000000}
        TabOrder = 1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnFecharClick
      end
      object btnOpcoes: TcxButton
        Left = 441
        Top = 1
        Width = 121
        Height = 44
        Align = alRight
        Caption = 'Op'#231#245'es [F6]'
        DropDownMenu = pmOpcoes
        Kind = cxbkOfficeDropDown
        OptionsImage.Glyph.Data = {
          36090000424D3609000000000000360000002800000018000000180000000100
          2000000000000009000000000000000000000000000000000000000000000000
          000000000003000000040000000E00000017010101230101012D010101380101
          013C534011EF463715FF463715FF533F11EF0101013E0101013B010101370101
          012900000020000000100000000D000000040000000100000000000000000000
          000000000000000000000000000038270149674907AA140E001800000000523A
          037767542BFFA58A4DFFA4894DFF65532BFF523A037A00000003140E00186749
          07AA382701490000000000000000000000000000000000000000000000000000
          00000000000000000000694B08A965501FFF766234FF685019F9694B08A9684F
          13F287713DFFA78435FFA78435FF87713DFF684F13F2694B08A9685019F97662
          34FF65501FFF694B08A900000000000000000000000000000000000000000000
          0000000000004531025E735E2EFFA88C4DFFB7964DFF9A8149FF806A39FF9981
          49FFB2944FFFA37A1DFFA37A1DFFB2944FFF998149FF806A39FF9A8149FFB796
          4DFFA88C4DFF735E2EFF4531025E000000000000000000000000000000000000
          000000000000271B0131735C28FFB6974FFFA77B18FFB48E39FFB99748FFAE86
          2BFFA77B18FFA3760EFFA07105FFA77B18FFAE862BFFB99748FFB48E39FFA77B
          18FFB6974FFF735C28FF271B0131000000000000000000000000000000000000
          00000000000000000000765818F0AA8E4DFFB48A2BFFA47200FFAB7D13FFB68F
          34FFC09D4DFFC09D4DFFC09D4DFFC09D4DFFB68F34FFAB7D13FFA47200FFB48A
          2BFFAA8E4DFF765818F00000000000000000000000000000000000000000513A
          046F6D4F0AA577570FC3856C33FFBE9D51FFB5871DFFB98E2BFFBF9D4FFFA388
          4AFF887038FF806831FF806831FF887038FFA3884AFFBF9D4FFFB98E2BFFB587
          1DFFBE9D51FF856C33FF77570FC36D4F0AA5513A046F00000000372602468269
          2EFF997D3EFF997D3EFFB89951FFC19530FFBF922BFFC2A051FF8D743AFF7E5E
          16DB523A056F0D09000F00000009523A056F7E5E16DB8D743AFFC2A051FFBF92
          2BFFC19530FFB89951FF997D3EFF997D3EFF82692EFF3726024676560FB3A588
          46FFCDA448FFC99D3AFFC99D3AFFC08D18FFC9A450FF92783CFF7B5B11C10000
          000000000000000000000000000000000000000000007B5B11C192783CFFC9A4
          50FFC08D18FFC99D3AFFC99D3AFFCDA448FFA58846FF76560FB386651ADAB699
          56FFD1A747FFC48E13FFBF8500FFCC9E34FFB2934EFF85651ADA000000000000
          000000000000000000000000000000000000000000000000000085651ADAB293
          4EFFCC9E34FFBF8500FFC48E13FFD1A747FFB69956FF86651ADA5F4408809071
          2BF7B09350FFD4AC4EFFC9900EFFD7AD4CFF9E8241FF523B066D000000000000
          0000000000000000000000000000000000000000000000000000523B066D9E82
          41FFD7AD4CFFC9900EFFD4AC4EFFB09350FF90712BF75F44088000000000261B
          012E977832FFD4AF5BFFD39C1DFFDEB453FF9D803EFF00000000000000000000
          0000000000000000000000000000000000000000000000000000000000009D80
          3EFFDDB251FFD39C1DFFD4AF5AFF95762EFF261B012E0000000000000000251A
          012D9E7E35FFDAB765FFDBA62DFFE3BA5CFFA38541FF00000000000000000000
          000000000000000000000000000000000000000000000000000000000000A385
          41FFE3B95AFFDBA62DFFD9B562FF9B7B31FF251A012D0000000060460A7DA180
          33F7C1A460FFE7C16CFFE1AE38FFE9C269FFAF914CFF543C076B000000000000
          0000000000000000000000000000000000000000000000000000543C076BAF90
          4BFFE8C168FFE1AE38FFE6C16BFFC0A25DFFA18033F760460A7D947122D7CBAD
          67FFEAC570FFE4B64CFFE2B03DFFE8C064FFC8AA64FF947122D7000000000000
          0000000000000000000000000000000000000000000000000000947122D7C8A9
          62FFE8C064FFE2B03DFFE4B64CFFE9C36DFFCBAD67FF947122D7805F15AFC3A4
          5CFFEBC878FFEAC674FFEBC776FFE7BE5FFFE6C67CFFB29551FF88671ABD0000
          0000000000000000000000000000000000000000000088671ABDB1934EFFE6C5
          7AFFE7BE5FFFEBC776FFEAC674FFEAC775FFC3A45CFF805F15AF37270343AA8B
          44FFBC9C51FFBE9F58FFDCBF7CFFEBC97BFFEBC97BFFE6C988FFB49754FF9674
          24D7543D086B0000000000000000543D086B967424D7B49856FFE6C986FFEBC9
          7AFFEBCA7CFFDDC180FFBE9F57FFBC9B50FFAA8B44FF3727034300000000543D
          086B7859129F89681BBDB3944FFFE7CC8EFFECCB80FFEDCE88FFEACF90FFCEB3
          75FFB69957FFB0924EFFB0924EFFB69A58FFD0B67AFFEBD195FFEDCE88FFECCB
          80FFE8CD90FFB49652FF89681BBD7859129F543D086B00000000000000000000
          00000000000000000000A38031EDDBC287FFEFD496FFECCC81FFEED08BFFF0D5
          99FFF1D79EFFF0D69AFFF0D69AFFF1D79EFFF0D69AFFEED08BFFECCC81FFF0D5
          97FFDDC48CFFA38031ED00000000000000000000000000000000000000000000
          000000000000251A012DAF904AFFEBD196FFF0D79CFFF2DCA9FFF3DEADFFF1D9
          A3FFF0D79CFFEFD394FFEFD394FFF0D79CFFF1D9A3FFF3DEAEFFF2DCA9FFF0D7
          9CFFEDD59FFFB0924CFF251A012D000000000000000000000000000000000000
          00000000000046320557B49753FFE3C88CFFF2DBA7FFDAC491FFC4AB70FFDAC4
          90FFF0DEB3FFF3DEAEFFF3DEAEFFF1DEB5FFDAC38FFFC4AB70FFDAC38FFFF2DC
          A9FFE4CC94FFB59856FF46320557000000000000000000000000000000000000
          000000000000000000007A5A149FB1924AFFBFA465FFAB8B3FF77A5A149FA684
          35EDD0B77FFFF5E5BFFFF6E6C1FFD0B983FFA68435ED7A5A149FAB8B3FF7BFA4
          66FFB1924BFF7A5A149F00000000000000000000000000000000000000000000
          0000000000000000000000000000372703437A5B159F130E001700000000563E
          096BB89C5AFFE8D099FFE8D19BFFBA9D5CFF563E096B00000000130E00177A5B
          159F372703430000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000A38031E3B08F44FFB08F44FFA38031E30000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        PopupMenu = pmOpcoes
        TabOrder = 2
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
  object statBar: TStatusBar
    Left = 0
    Top = 576
    Width = 807
    Height = 20
    Panels = <
      item
        Width = 200
      end
      item
        Width = 100
      end>
  end
  object FDIBBackup: TFDIBBackup
    DriverLink = FDPhysFBDriverLink
    Protocol = ipTCPIP
    OnProgress = FDIBBackupProgress
    Verbose = True
    Left = 23
    Top = 174
  end
  object FDPhysFBDriverLink: TFDPhysFBDriverLink
    Left = 146
    Top = 367
  end
  object FDGUIxWaitCursor: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 597
    Top = 315
  end
  object fdmGrafico: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 700
    Top = 248
    object fdqryGraficoGRA_LABELS: TStringField
      FieldName = 'GRA_LABELS'
      Size = 50
    end
    object fdqryGraficoGRA_PIE: TCurrencyField
      FieldName = 'GRA_PIE'
    end
  end
  object FDIBRestore: TFDIBRestore
    DriverLink = FDPhysFBDriverLink
    Protocol = ipTCPIP
    OnProgress = FDIBRestoreProgress
    Verbose = True
    Options = [roFixFSSMetaData]
    Left = 701
    Top = 354
  end
  object dlgOpen: TOpenDialog
    Left = 700
    Top = 304
  end
  object Timer: TTimer
    OnTimer = TimerTimer
    Left = 700
    Top = 192
  end
  object ACBrEnterTab: TACBrEnterTab
    EnterAsTab = True
    Left = 609
    Top = 179
  end
  object tryIconUp: TTrayIcon
    AnimateInterval = 0
    BalloonHint = 'Duplo Click para Restaurar'
    BalloonTitle = 'Parma Backup...'
    BalloonTimeout = 0
    BalloonFlags = bfInfo
    Icon.Data = {
      000001000600000000000100200063F400006600000080800000010020002808
      0100C9F400003030000001002000A8250000F1FC01002020000001002000A810
      0000992202001818000001002000880900004133020010100000010020006804
      0000C93C020089504E470D0A1A0A0000000D4948445200000100000001000806
      0000005C72A8660000200049444154789CECBD59AC6DC9791EF6FDB586BDF799
      EFD0DDEC6E524D8B836425101559568438142859806C2BB225911A10277E70E0
      871879091027406245C98B8318481004F14382E4250E12D8B24C44D140418E2C
      5A1E044994A8B1D522D9ECF98EE7DC33ED69AD55F5E7A1AAFEFAABD63EB75B11
      FB9C4BF6A98B7BF6DE6BD5BCEAFBFEA186055C87EB701DAEC375B80ED7E13A5C
      87EB701DAEC375B80ED7E13A5C87EB701DAEC375B80ED7E13A5C87EB701DAEC3
      75B80ED7E13A5C87EB701DBEEA035D7505AEC3572EFCD66FFFF63731F3BF0600
      444460060072CE7D3B807DFF13C4F0D7919E3F81990080898898CF8C31BFE6E3
      C6083064CCE7BFF55BBEE5372FAF45D7E1DD0ED704F00487DFFB833FF82E306E
      33F8CF8379CB39F78D009103DF666BF7C00C067698B965061801DA0098198100
      E02F72F8C9706F573033409B878601002218A281808E8940444B039C32119131
      2F13B022A2CF10D1FD7FE3631FFB077FF29EB80EEF56B826802B0C7FF8D24BDF
      C5CCDFC6C0BFCECEFD69663E60E65B8E7987995B307B208310500CE60B400EFF
      B52401CAE251C8CF0787F4FD71C1C42F447EC0447288BF0150B846EA7BBA4E0C
      E69E094B43B400D12B00FDBE217CF65B3EF6B1FFE31D55E23ABC2BE19A00DEE5
      F0852F7EF18099BF8799FF6D307F83035E60E6F739E76E004002B9873817D722
      C0A3F4F6DF7390D7758D980133A36D9B0CDACC0C526924BE0ACE3958E712A114
      1A80730ED65A7F4BC5D760373A8D228794178128D0992AC63AB6043E07D14300
      5F3244FFAF31E6EF7FEC9BBFF9CEA63EBD0E5FB9704D005FC1F0072FBED85455
      F54966FE6E007F96813FC5CEED97F134E0C385110934550500A8EA1A44842AFC
      AEE3F5AA12F09D9E9E265260E0D1A31325B6431160900300C2D9F999FF4D41DB
      07A16D1B4CA6D37C4044C5838069DB86FB3EC664D26232990000866100E04921
      1283B316CC0CEB1CEC30C46CDE51E0D0478E61D9B96363E845803E43E0FFEECF
      7CEBB7AEDE6136D7E11D846B02F813843F7CE9A58F33F38F30F06DCCFC5166BE
      0960A4166F0A04C05415AAF0DF54152A6350190310E1F4EC1CCE5A9C9C9EC23A
      8793931338669C9FCFC16074AB0ED6590006E43D74C1654730C680BC6DEE314C
      51084715DEC004172011059013E0180E1CE200C424AE4286CF3E6A2211A420C2
      A4A9515185AAA9319DB468EB06B3D9144DDB08714CDAD61383630CC380C10E70
      D6C23A87BEEB54AF2822E4A4F144EDC6B11BC0FC80887E8FC8FCAF7FF6DBFECC
      3FFCCA3CCDF766B826803F46F883175FFC1833FFBB0C7C1F3BF72106A64061F7
      2A5B18E17AD334A8EB1A75047C5DA3EB7BCCE7731C9F9EE2FCF40CF3E5128BC5
      128BC522A427C0781047401BAA600C814C007DF8A4807043040207C01B8053BD
      22C609C20630865245397D3271164F2902D967169CD75D9C381C597C0F8EBD67
      A2A91BD45585D9D60C5BB319A6D32966D32976B7B783A6D0C35A87AEEFD00F03
      866108F9E479FA6C9D2704C78EC18F88E8976B63FEDEBFF9EDDFFE4FBF12CFFA
      BD12AE09E031E1777FFFF75F00E3AF33BBBFE898BF8999B7C50916A46BE9FCAA
      8C41D3B6A8EB1A4DD38088707C7C8C878747383B9FE3F4F414F3E512EC1CC818
      184330A6823106862A541581C878307B973BC8102848F6086A22E3814ADEAE06
      6B071D43C478AC9BA706B94EC11EF781A12C764566FAA3BC166711C38C4190D2
      5E5BE03493201311C961E9449A335CF03B545585A6AE309B4CB0BBBB8BDDDD1D
      4CA753745D87AEEFD1F703BA6E0D6B1D0086730C66E7F3B0FE3BD8C13A379031
      770CD12F11D1DFFDF89FFB737FF0271F095FBBE19A008AF03BBFFBBBDFE19CFB
      4F99F9DF72CCCF00C8C1A23CE19531A8EB1A6DDB8A945FAE56383C3CC2E191FF
      7F369FC3980A8D31309581A91A54C6C0545E927BA9AD404E46910A85597BCA41
      198016EF47E71A38C5D1D29A3478B529A02EB1360790B01BDB2AE680040AE503
      002B73278F276DA1426B70B973334A77C70C760C07073030696ACCB6B7B1B7BD
      85DDDD3D303B4F08EB0EABF51AEBBEF3699DF3E90229B0F3E442C0DC18F37BA6
      AAFEAB4F7CE7C73FF30E87C17B265C130080CFFFF66F7FDC31FF27CEB94F30F3
      5E66C32B30368D97EA4DDBA26D1A30B307FAC3231C1E1FE3E4E414D6590FF8AA
      82A92BD45505531990A95099A0A69349923BE41E0A8C788AD367D9ED148D44F0
      A6EB4A82232707B91E7D022A89B6F3F3DA28FF81AA80A40FEEFC748FA38D118A
      CDC928A64EC529BD820C105627C4D901C77EC50233C30D0ECE593866184368DB
      16DB5B33EC6EEF606B6B8675D7A1EB3AAC572B2C572BF4FDE04D041709C59302
      80B5A9AADF6AEAEAEF7EF7273EF1E9F14878EF85F72C01FCD6E73FFF11EBDC4F
      38EBBEDF31EF5194804840216330994C309B4ED1B62DCECFCFF1E0F010870F8F
      70747C8CC5728DAA32309507BC077B8DCA10A8AA608892CD0E009416D224377D
      98AB2F4C8A529A83723052763305ED13F0F97296267E4B76BE4AAB3249123FA9
      F9A488299A1F296D71AD584B14D3E9EA7ABE30C96C919C4230048E9A82F35390
      36980D5EC25BB073A82A83C9A4C5D6F636B6675B0080C57281F97C8ED57A0DE7
      18704EA57520A2555DD79F6D9BE66FFDF9EFFEAEDFC57B34BCE708E0D73FF7B9
      BF659DFB0FACB51F054051054790C87555613A9D623A9DC218837B0F1EE2F5D7
      DFC083C34358EB60AA0A75655057B578EF4D54E9C9A00E121E4052B703F2449D
      96DA98605E1473EF1A4448D2365C128F7E0CA4411ACB143341990249A48FD574
      DEA435E40B7F36A6D75AC04861891A544E4251E2FB7ECA8720A555471B3E7C2E
      0E00DBA83158B0635866B06538B60033DA4983FDDD3D4CA7132C964B9C9F9F63
      B15862700E6CADF80F9881BA326F3475F3BFFFC5BFF0BDFF05DE63E13D4100BF
      F6EBBFF11DCED9BFDD0FC3F7009800089E74DFFCBAAEB13DDBC26C3AC5E02C5E
      7FFD0DDCB97B1747C7273054A1AE2BD47583BA09600FEA3C192FE523BA626726
      294F39A6F5CAB9483A5113284840D2659218B92D1DA4BD803EFA0BD26D5507C5
      08A1FC8867A94FA1CE938E599246AEDBCB4774366A892F244490D909AD1E8805
      601291E9FAABE6AAC254DC30DBC0F0C4C0F0DA81B57E3D8221C2D6CE36F67676
      B05CAD70727282F3F333EF4844D2288868A89BFA5FB64DFB137FE92F7CEF2FE3
      3D10BEA609E0577FEDD73E35F4FDDFB1D67D2473E29157CBB766336C6D6F8388
      F0CA975FC1EB6FBC89B3F339EAAA42DD36A8AA0A755DA33241DA1B0352536719
      D00125E5036C8A811CBDFAB11E49D8258D61AC3643A4AEC69B9332FC7DA52428
      B025B6202259244C52DF4C21CFA439894D4F1977646648A69544FF05A524B14E
      6C440BBA50E2EB44712D42AE37A8A4F96F2364992A65E314A4B3600B58376018
      2C982DB6B7B6B0BBBB839393139C9E9D61B95C852945EB7D0FCEA1699AD7A693
      F66F7FFFF77DDFDFC7D770F89A24807FF1AF7EF53F1C86FEC7AD75CF46675B04
      CB6432C1F6CE0E266D8B3B77EFE1E5575EC5E1A347611AAA41DB78E07B4F7D15
      A6EA00825F812720CD24A90268049EC87652E37EAC2D24BF8309B7CBA5B8B91C
      4C9A0307E99DCB6E91F8A5B496CAB3CA31C14CDBEFE359033CD6B157AAF9D21E
      51F353AE0CE46AFE86B4516710922ACA06F4FE04DD5D89ACF29C00388675DE44
      7003A3B73DE02C76B6B751D7154E4E4EF1E8E404FD30002E9A070E4DD33C9CB4
      93FFE607FEF2F7FFF7F81A0C5F5304F02BFFFC5FFCD7C3D0FF47D6BA9BD1831F
      57C4ED6C6F63776707E7F339FEE84B5FC2DD7BF701309A7A82BA6DD0D6755899
      676010243D90E6E2C30FE93093A46836C403C063A8107F27864866410473BCAD
      CD010D26957FA16DF0E83E0A0004722A9D7AEA3A519649FA20ADCE23AD41001E
      ABE67BDF46FC11A62937A8F9B9B1C2058805BABE8F4395250BA92A65EDCD9B1F
      094F4560BF098A1D6370166E70E8BA3508C0FEFE1ECEE6E7383A3CC27ABD0E8B
      8DFC12E7BAA98FA793E9FFF2C91FF82BFF19BE86C2D70401FCB35FF995BFD1F7
      FD7F6B9DBB216A3108555D6377671BBBBB7B78E3CDB7F0475FFC12E6F3B99FBB
      9FB4A89B1AB5A950994ABCF6DAFE4CB635D4754AD74C1A5ADA1C8819C4F16C94
      DA207F4DCA33FEF4DFA3DE80948FD2068891035ED609A4FED08A739C5D4877FC
      2F5944A44ACB84AD52FD25069168028A46425F9990AFD638423AA3F2434AEFBF
      8EA57659B6584E8180FCAD629A4197B781F0CA3A71FC1F9C81D63A0C7D8FAE5B
      637B7B1B761870787484F3B33389C7CCA8ABFA746B36FBCF7FE8077FE0EF8D0A
      FF2A0C5FD504F0D95FF9958FF77DFFBF0DC3F09128E901A032150E6E1C603A99
      E2E52FBF8A2FBEFC32066BD13635DA768226A8F9DE73EF87B089D3514A281991
      B67A30C55D6FA5775FC9C2F25A248108C0C40C123703B9009265C04BEE1108C8
      EB0A1547BE15529482744DB30A85C3ADD002746DD23A206D721880DCDB3BF60A
      35DF1B30257EF3B2A3A22097639F956481542FFF919793C58B3F3798140C6FFB
      FB25C916ABC51C55D3A0691A3CB87F1FA767A7D912E4C964FAE5E964F2D73FF9
      833FF0CBF82A0E5F9504F04BBFFCCBCF39E7FECFAEEBBE937C00E0D7C6EFEFEF
      637B6B0BBFF7E28B78EDF5B760C8AFC5F7ABF56A54752D12394ABA04400335BA
      E1857C54CB497FC87591708A2C44CA67D23BD704242F53823F96111C670138D9
      98CDA4A902A9FA9DC155E6042971024520722204E183745D4369B3632F47AAAF
      BACE2CD34794C45768BC48C5CF99270B8952D21A8591C4574D4F0D0CDFF395CA
      8900E38A44C7E8ADC372B90081D15415EE3D7880F3F373310D88C0B3E9EC5F4E
      26931FFBA11FF82B6F8C6BF9E487AF3A02F8C55FFAA51FEFD6EB1F67A02105DE
      DDBD3DECEFEEE28B2F7F195FF8D2974054A16D1BB493099AAA86919D76C84092
      066C0462BA26B0D4608F18060540FBEFDA4C88E6406E935310FA242421F550B3
      031160E5C299849B42AAA12C279545327B103355B7D542A33CB9D652DE99630F
      00D8A8F4A18ED952E402F060DFED0EA58A1F4AA50DA25E7525948A1F8D022A22
      6671B3FE2973D624937C1C08127FB00EF3852702B61677EFDFC37AB516D30064
      86DD9D9DBFF3A39FFAE44F8C2AFC8487AF1A02F8A79FFDECD3ABD5EA17BBBEFF
      E668AB1311A693099E7EFA69BCF2DAEBF8A32F7E11CE5A34CD04D38977EEC5ED
      B5951EE502D43430C5E9E77F8C4920827C047661946CD099E242B9CA300133D5
      4B4B78650864AE851824BF729D00941D2E4497AAA2EF694D409C75DA070225AC
      C9A899804D8E3D64E565A454001ED04A423471B47650B455FDCD9D7A94C721E4
      12BF74A6A2C83E2B2F2B2523DA382330588BF3D333344D85E57289BB77EF6108
      8B8A9881D96CFAE26C3AFBC4A77EE807EFE3AB247C5510C02FFC937FF237D6EB
      F5FFE09CDB8AD2D154156EDCB801DB0FF8DCE73F8FAEEBFD1AFD498BA66ED054
      35C2FC9D0C18231203323033091A9C555E2219352E4840ED7F4670F940853990
      6CF828FF729201C5BAA8F97F7D1F49894F64E387AF949F5A124B562A7BAA2374
      8E059168E53C013124655F3FA2B771EC016A76409519C842A47C043CBC63F271
      808F75D3CEBE4D30A63C41EA9B0B4944471CF7436C7C9EAFFA150F3871034E8F
      4FD0B40DEEDDBB87D3D333BFE600405D55CBEDEDEDFFF8C77EF853FFF3B8554F
      5E78A209E0677FFEE71B22FAE975D77D2F98293AFAA6D3296EDFBE8D17FFF025
      BCFAFA9B68DB16D3C9044DDBA0AEFD821D0020AA242FB1DDA3A8152CE68EB9B8
      3A3592801E300465FB93CE37E51155FA5C1252B2B309122F0ED84813899474FE
      653E99D58AA80925F396B2DB9A00F3B14F793D00100C985C28FF02C79EA48D84
      A4EA5794ADCF12D48B7BB2FAA9D670FC1BDB439907649C6C437B747E3AE7F87C
      F55DD249335FC386BCE48F5F3EECEC80E57A85D56289AEEB70F7EE5DAF0D0000
      33EF6C6FFDA275EEDFF96B7FF5AFF67882C3134B00BFF08BBF78B05A779F1FFA
      FE05AFF1FB817EEBD62D0CD6E273BFF9DB18860193E90493C9044D5D7B753FA2
      5780932479025C527521514D1ABF26C6F3D7254EB866480DA0608EE8C9BBE465
      0F3990493D5D680819F84131BB940F52D2B4765E79F6B3380AE8B9B72F8BA31D
      83D237ACB4A582647CF74420498D913B1129B7EB15C1A68EC6C6A0298E0BB250
      AD4DFDA24D910CD8653163B219990F7A5354F2A2A6F81B4821B69B1DC3D9018F
      8E8E503735DE7CEB0EE6F379DC7988B66D5FDFDE9A7DF38F7EEA53C79B5B7EF5
      E18924809FFFCC2FFCE9D57AFDCFACB5B7E3A03486F0ECB3CFE2A52F7C09AFBF
      F926DAA6C56CEA8F9DAAE57C3CA5A28B76AD947CE55E4EEA7CF8A3A521915AB6
      ABAE11249E2C098AD7636CED2013E76251865E121CAA4530D9D84BE640CC9752
      7D940A9D39060B49A634F4CC67A0EBCBBA6CB5E43858001959495E81A8F26981
      B15DAFFD7EE5481B1156EC3328C08F1324B3A1887031E8B587239645C505CEE2
      A63E8B97A9B89B8A707060CB58AC57589C9DE1E4E404874747C141C898B6EDE1
      D6D6D677FEE80F7FEA893C98E48923809FFBCC2F7C7CB15CFCBCB36E3B4AFDA6
      A9F1CC33EFC3AFFFC6E7707ABEC07436C16432F5A7EE18A39E54029BDE419701
      335BBC13670548C5CBED7C84B424D2518134F31340C5117A49608FE057640024
      601921208A38CFEEE7404C5384B91331213E9926FE9E0057D55DAAAE1A213D79
      A1632F0026D65B22E52B06378D2C51E663D6A589A13EC7C2984679928E9D3774
      D41E02A1F0978EA6186954673D868A7AAAEB0C7F1089ED071C1E1D62B958E2CE
      BD7B72A6615D99C5FEDEFE5FFA914F7DF2B3E35EB9DAF04411C0CFFEDCCF7FDF
      F97CFE693FC5E73B77369BE1607F1FFFEAD77F03FDE0B0359B623299A0AAD3CA
      BD288D356393BE26A0CE1D7BBE8CE8F18F970B9F4018F3A690D0C9564FE0D01A
      42B61C562D25202473409F96E3B50ADD08A899092AE24B41A93D2320953E86DC
      A32F0B8254C8B7E2264D43CA0C80C9D57CAD49E52133118062259FAE6BFA1179
      AD60890D79ABD423625013831B4924CE78F8AFB9B40F9FB2A92997FBB99B83B2
      2AF8E3C91C1E3EB88FC139BCFADA6BFEC833008630ECEFEDFFE08FFDC80FFFCC
      B8A7AE2E3C3104F0B39FF9CCC7CECFCF7FD559378DB6ED7432C16C36C5E77EEB
      774095C16C3645DB4EFD461DA2429A876F4AEDA6CC7E47F8EEED682D2145EA67
      2A7B5AF71F7D02EA8ACAB3302744325242947CD5363B49DE9AAC326722144845
      5348BF33D51F5AF88D64B664C14A3B81DC23C0286D02CA6C2A7C0946D5A95CCD
      278097C222E073072095693332522B74B2BC55C888AB6C4BA82A532EE0F38A16
      035FA33A9F661CD555B762948F0F83B3383E7A84D56A89575E7B5D3481CA98F5
      C1C1FE77FCC8273FF9F90DC9AE243C1104F0333FF77307F3C5F2E561E86F44B5
      BF6D5AECEDEDE1577FE337D1541566B319DA690B632A44275E1AA03E88734EAD
      CC9387A91C83068A040A6069FB7CEC1308708F685703202D0F8E170B091C080B
      A3F821DF9826244F1B8390815DF252A88EC3544B572112F68D2AFB4ADAEA04D5
      C8520BA3E512FFC2B9FA0DB679A2A142332F3DFC17E5A933D3E64E763D8F9749
      F2D2C4C859045ABB083D08456DC27DA969A9BE63E0C467E2550AC78C47478F30
      9F9FE1D5D7D322C1A6AE4F7677773EF8A43806AF9C007EEAD39F6E9CE317D7DD
      FA43B1D3EBBAC6AD1B37F1AB9FFB4D54A6C2D6D616DAB62D56F2A5033D80F470
      7360A9A11154F1F8E8B2B5FFE123A6D500D64443AA6C0DFE482446EF0B8C71C5
      A4485226D6AD9C4D48CDD1E64048AF970C934A23E5C5219C22F83826B3B5C937
      1E454689EC62A4D03746261C5483532B53FCF21AF25B04E436F886D57972AB24
      06E98B5C214FCDA262BB72D258A854F18B76BFED8C835C4CEDBF08FCE57566C6
      E1E1431C1F1FE3ADBBF7E2454C279397ABBAFAC627618AD0BC7D94773730E367
      57ABD587C2042A00C2ED5BB7F0EB9FFBBC07FF6C8AB66D646E3FF97B58C92B1F
      724112019C22C4E5AF7EFCC5479DC682BE92D27206CE5836E99801E4B1460984
      7A40420D9222BF6C58E79A4D92E49A40629909AB316EF44508F8553D3CF82341
      2AF06B6D8A484E3932803FAD58C5955AC63C89548B5339D2EDB1782142D5119A
      44755F90AFBB6EAFBFAF174E514EF6D91E614D80892462FB627A4A4F5AC68951
      F1130968CDAC08EA9E7E8214EA7DEBD66DECECECE1F6CD9B727FB55E7F3D40BF
      50667515E14A09E0D33FFDD33FB6582EBE27BD44023838D8C7E73EFF3B700066
      93299A7622E017700B90D3FBEED4100FA7E5A8101F3A69C042802CF24F06871E
      EF2400D665031BC019E3C67C8AA9A60493049AE498931C956643A0E2F0CED271
      9711010CE2CC04695BDF043C69F023F82E223003804C006BA5CB52758BC79693
      E4E36F1B19F448A0CD8825EB54E86FD282D27C92E792005B12897688EA499D4C
      3BC9B4AB0D44257D8B5416A9F2472191490E7C1475038C213CF3CCD338D8DFC7
      A46D24EE6231FFC4FFF50F7FF2AF6DC8FC52C3A6D65D4AF8C97FF4534DD7F70F
      063BECFB8A109AB645DF0F78F58D37B03DDBC2643A435D077B5D6AAC40425083
      300EF6F478458D56AC2E6BF4D5621F21053540C5C35DFA1354993E1B933DF0F8
      99E549BA3E8573311B6C6A00A976495BE55ECC32A5F151C62B17935542791948
      6528FCA7BBD9C8CED311469A79AE629724A56FE91C62BC0BA603635B4825D1ED
      D3C5E53E06DDBE5C5BCB0406A9FA9054E462501064AD44E9B2C8F3D157BC90EA
      FA1E6FBEF9265E7FE30D70981968EAFAB49DB4B7AFD214B8320D800CFD8F7DDF
      EFA757D833F6F7F6F0EAEB6F60D2B668DA16556D92D527404A0367F4A828D882
      E14E6E66E6369EBC4907084764A798F280C3034F18563628A56B521375BA4E3E
      C59CEA43C1862152F1E1AF27757D13F8B3EA09283390C0A5388636833F13771E
      F8955C4A8495CC8931F8E57148597265047ED269622292447243882C9623AAB5
      CA53F745FCA9EAAE2A3FAEF706ED8E549ED2DF2803A972755C5D7DCAF2D13487
      A0094D9A06FBFBFBD8DFDD954AF7C3B05757F5FF342AF212C38564F76E86FFFB
      FFF999EDE3939387CEDA69ECBC9D9D6DBCFAFA1B58AF7A6C6FCFD04E27991A2B
      0F4D6C4F933D4CFFC520A99D1A28B994CDD4C86CFE3F4C1B6A67A1CA2F662A87
      7B28679A3825D588CFD5E0348024BD425352A9294B9BE5277122003539C86A08
      B5E928CA3C0582703D2EDBCDD5FC546F3D354778CCB4DD86797A892F3FA888A2
      C857F2A50D7BF78BE19965935546953B56CBF3B661E480DC587B4AB5DC2CED47
      151AB52DEB3010981DDE7CF30D7CE9CBAFC87B13ABBA5EDFD8DFBFF5C39FFCA1
      7999D365842BD100BAAEFB2FAD1DA671B924C2914C67F325DA698BA669A167DD
      815C39D30B54B2A01D7BEAA9E9C333E343894EC074C455183E84E42C24CA3486
      182FF92242BE3E5136A0449A4A7D281B54943921291BC4DAB1A6C924162AE410
      6F67E00F15130968244F119914364A8E0826F66D913FB219CC6C57E326F8E47D
      2D0C854C26873FE2C803D2C10014D3E63F47E611F9B6A712299FE01891A78A79
      11F8C34D4D23FAF403C93393F8D27B1BC01F7208647BF3E62DECEDEE4A1C3B0C
      9361E87F025714AE840056EBD5BF1FBDFE0CC054066FDDB98B4953A3695AC0A4
      010DC4719B1FFB903ADAFFF1AABA228642F2881B2FCE1045E949A43CEC9ADBD3
      7796419115990F94686F6AB2C9440FC49CD049B23D0C2896AB86E6E4D39DC992
      F557A3964499CA2F2605C883843C38A265902F958E5A9249304D9C9491C2468D
      41D54DDB058AD2E47B3C448584AC943616DA20B8D57D213FF46ECCE8F5D084A0
      B0199F6F4642AAFF53A74A22D2D7759E5965F43829FF4AE5528CD85E32D8DADE
      C6CD1B37FC9B9943DCE56AF5EFE18AC2A513C03FFAC7FFF885F5BA7B5F3C7105
      604C26539C9C9F878D3D5E957685042A17BA40183D04A2F4EA2A35822331443E
      D0A00D9A6ECC403D404E83411E7E02DD684E5CBD993779F555FDD5C0949244BB
      50A7E146A25336A7A8E3A1DC48823E897A91A83265520C96B20D1152D7E48492
      7D42EF99A242DA97E050523D5377C480923E946BD1D4D2A05600CBFA4BD0ACFA
      439E14A9FECC3117DBA8B5A812D8420819E9EBDBFA9E7EDE2927198728EAAAFB
      A1484A44D8DFDF07110909745DFFBE9FFCA99FFA20AE205C3A0158E7FE263393
      9FF5F324B0582E519B0A4DED8FEE8A5366C9631B1F0607D0D286870941B47F06
      B282251B6BF940CEEFC91E1765628C4FDC51834211894C4DAA919688CA5F2C7D
      CC49F5F72DF29A8822B6484471B042992019A1C02FD5D3DA8456F7A9B826DD15
      257F1AD02521E8FECD067C813E45AB8A885419C078AE5E5789246542B45CCB55
      720D7892F55C8A8848749FF494721466FDACC941DA26F11344120101F24E4355
      579DBFF6FDE83E0408BB7BBB984DA6D23F0CD030D8BF892B08974E007DDF7F27
      105F07ED4960315FFA833CA856D378E9A599E167F6C0D2BAA1D4D1A21DC473A7
      329F407A48E21328978805206B7EF7A492861F2796C80945C682A62612724803
      513998D4C015DB5ED78534A872C03069E5171E5CB19CA4BB875D86DA3FE1E3C8
      3B11559EE50C810EA33ED16D94EF469D8788CDB3037A63548EBA703D9E799072
      D693199A2C747D890A7EC92A9FC7A3224E02358DDAE6FF960E5E4A9FF13966CF
      344B3E8A5BD70D767776114D2A6308FD307C6759EDCB08974E00C3605F88AA6F
      248175B74265BCF4270794E04AEFAEA7A24F73100B3164404ECB42B3576CA911
      181F9C9CAF1F5FB515D8248D1FCACAD2D7E4D82C5677E3D9FB9A1C48B741B586
      08C9CC48833B5B4B04A8B5FD0A506A3D41A93623B655CA2394B67E6A876A1834
      3000140048FF5219FED6F82835F918F1874274AC83CA3DE30D5DAF42E26E826C
      AA7CA19964714915AFF3CC7A4B01387C1A5D8E121826AB96AE70F64888085B3B
      5B599FB0732FE00A427DD9053AE7F65830E909601806D4758B68FF1A86DA99C7
      000C98D2FEBC9C1C48BDB63A76680E641F21A46604BB967D59EA49E9B4328B90
      81277DFA2A7A528ADA60B82A7979F58E91E00695564A55E053B1A48F126909C0
      A23623D2D4B747D452F65EFE740F526BBD3A6FFC1AB21432755C5DCDFBC2FF11
      9232F147D9A73A574E0975393A7E31EF4606D99A89BC36E15BD4F62ED8C66BA0
      D71151CEACFABA2E7ED42FC93CCD9E95268F11CB8C890700A6ED04A93F0883B5
      BB1BA2BDEBE1D2096018861600340938CBA0D6BF8ECBE396226601281240A1B2
      48A76BF0230C06930D766F6C8469A790511C6B17EF6B4FC065E2D1661F0D642D
      793CE75036A812822328292F81B28C246D24A5948DFEEED385D6CA7539992717
      9B8A448A32758B95C995C88FD3DF784DDFDF80B4AC2F559E5EC5CF774DA4B6A4
      3CD2CC4CD2E0360129BF91484200AF15B10B060000200049444154F2CEA048F9
      17299FF33E2ECBC99E675640511D46F156A6229AF1A75831FB9E65E6C9C6E6BD
      CBE1D20920BEC639361E0498BA0A4052A807FCC2B62A3E207F827C36080B753C
      5C2C804C72F87C04ADA8CAE16905D9097535E4A3A50312B148D914158010490D
      E892541480B5639122D349D31589C41C04487158E71A0581C260A3CC839FEA92
      B18A489D54C30D9A40D6B70654CEC288B4979CD3FA9A782F7B0E793D7289ACA2
      2AC2CBE9478788D4BC0FF4DD94556CDF06281264E5A8A0F671A458B4272804F0
      2955DF86724724A443DC64050412B89A70E90460AAAA73C3D068129834ADBF29
      AA2CA5DF0E6ABE3811445AADA69222F8044CCEBCFE41870724AA851EE00C2603
      79F377145811DC9934652FC512F247AFCC2664B77330421542494A509908AA6D
      6C32BBD303108AECC6367346381AA52AE3DC07517498AA932FC30F6752E93500
      52B3745963080B1E913804A4EB925735D533A9153AD7AC5945BC141214934657
      D4573588B2081B2AB481487509799DCA56792275439FB43B00644C872B0897EA
      0464E66A7B6767E54531CB4929B3AD19C2FE0805A45CB4A481EE3B3D69A0B96D
      18CD07C949EFCED37984ACA3C38D28ED2C4CABFE92BC854CD191B07D7AFE297F
      BDB230A54D4DC90FA148C095FFAA4E7A1F84482A007ACF8FD62812A028CB275E
      22D5AF91F8E42694D3ABECDB4C8350754A9D98DF534F526AA2C949CE3688B314
      3A95028D2A3B5F30957583BA9FDA92424C13B746C7BACB172927D30C4D9685FA
      AEC6D20560D7F5A7326EA8E77ABD96EC8C21ECEEECAC99399D637F49E1B26701
      A6EC5C2B4B6C03094CDAD6BF62C905607A0A2EEC5FADDAFB4D2F9BD60378BE50
      366E2191E22C83561F125CC2B4A39008543E1A1CAA9EAC5439F8079C9612430D
      B83488FDC0184BE63800F3FAA83A00723C99AA4D1AAFA4009F92207467A68908
      D96555F0C3215B9E9B467006FA34C8D3284F14A2740B7904A4F2887D90DA9903
      3FDE54FD880293925D6A73C14848CBB14B9F474E2A9078799FE867A72A8C4D51
      63BCB41499B2F6A473060066C6D9D9B9A43664C0EC6A00535C72B86C13A03A3F
      3BADC9180F7E2210339AB6C1601D1C23EC434F09B2C1A33CF399632AAAE88504
      8A9FF9C3D50F3F924021D5D47759E70F35F516B35720265DC5985665285A8432
      250438C16C1127A7360B8AD38754CE9181E470D46C5F4E2131A3C9948F5E3DA0
      633B82AA4F655BB1F9D49DD4BA2C7AF645EA367E3AE957393B9087DC1C297D16
      21BDA64E52D736B6397F6EE3427D830950330B17813F6AA63AE7715B628DBAAE
      C362B9803106CE3990219C9E9DD5F0C3FF52C3656B00FD5B77EEB4D3C9144202
      00FAD50A5BB3993F41353EE820CD46D24196F626736034D8D51F491F599E2218
      B3A43EDD6897583EC0D359209154388D2FF11E539116292D914862BD1741AE23
      AE2788032F9D3FC8409AEF87967A94EA209752A3B236AAFB996310407C15B924
      4299278A298FEC85E78924C2F77CBA31DDCB9E6562B9BCCE4821455119E4CA7F
      568F8DABF8627D288D9CBC22BAB054566626E002AB40844E1A83BA25858E0A02
      61BE987BE013505506B3E9146FBEF1660BE0D2CF05B86C02E8D6AB35665BB32E
      4D373116EB356EDD3E807383B70234DB230DA4F83F399E1209248710E9B151E4
      118A8CD9B17E3869F4C6AB620EC880407AE04AA54E33134972CB6E4349439079
      78A5267024918C38127801829CE803F24095FAE66DD5E915DF08C8E4FE46FD9F
      90A4708683910A9FFA486B2A099BA412A689535D66CE585AC5D7E490165EE5CF
      898ABF8A755434524454007E03F0130151D6AD5263D5C631F863BDC6F5CC0A24
      826387C3C343B95B5515DAE9B45BAD560070E98EC0CB2600C7CC387EF4A86A6A
      657D30879D6A04761625BB2BC4456E28EE259F400246B2E9CB87944914593E1B
      5C76327609FA15D5D9BBE3A204650D342AF098066FBEDB900599B19CD88C6CFD
      B81A6914D7F9EB7A232D02CC1C7B4A6B82BAA77A4C7E4995A0EBA7B19903557A
      B0E40DE89DBCA97E23BC25DB48E0A2BA34CB7F93E48CCF474848F7895EF89499
      3659F5D56EC3BC2E315A46405254EAABA44194E34A17763183CCCFCF70727C0C
      3206860C9ABAC6C3870FE3CBAB1D2E395C2A0110113333DE7AF3AD6A7F7FCF99
      AA92998047C72778FEB9F761E8077F6412519918E52AB2E4C44EF28015A8FD73
      48BA7E2EC973C043AE01F990E0E4F5970118C8485571BCBF3F54500D52ADBA6B
      E04552133030407AADBF21311162FACDEFDEF37D9491501672DB9974AC0BC1AF
      55FDD47FDA9C4AD77318A46FDAE4B8101BAAAF72655B9E86544E015E1FC9A65E
      F14ED997943765DF6954E7ACE9A1724218B19DA46B58F4725626B2F1350C1687
      474770CE3FA3AAAEB1B3B7E75E7BEDF5CA5AC7A407D12585CB5F0ACC8C75D761
      319F633A69B170CE03DE39ACD71DB6665374C380AA1ADB79F1671A34A5999096
      F40089B1A3134FB2A0145F33B63CCA9C15C2604F0F3A3A107D69A90639901409
      E8C5C0D16C202959F2F6BEC0FC2C84B4CC58C94CF2A2A2D2E4A2EA9BEA88C7AC
      8109F1820332DE93E845FFAAAA4B1F698ECB0B5199E8B51AD96D7D317728C6FB
      655D466D50C498251F394391B5A3C8A62827CEE99729E2EF82E8CBCC74FEAA00
      02B0989FE1F0E8082042650CDAB6C5A3C323F45D276F10BAEC70250782386BF1
      DAEB6F98DB376FB92AECFF67661C1F1FE3E9A79F82B30ED6B91CACC2D7B90ACF
      2035F70EC8C93C847CC55D480289AF418B6CEA8E324D20818B45F54F7972994F
      B1CA2ED63E7702A6414BB13E524ED27EE2949FF66F03E1508FC41EA1B94A9A09
      3225C946D5583B2035F7A5786AB0EBAC3332D44F368B34BA1FAB33DA59572CB1
      CE084F3DEB98A1D684741BA1B2CBB42D8C4309F8ACEAD2A72936A97BAA9259B3
      B3FCB5EF8280E56A89BBF7EEC131C31883AAAEB1B7B3E35EFEF297CD6007D184
      2F3B5C09013033FABEC79DBB77CCC1FE819F1108D7EFDFBF8F17BEEEFD18062B
      ABC458D46D25E9B2D75B5336CD14E3F2682085A4A4E0A224870CCE1433231B59
      2CA46CF5EC3973BCA0C45E1888325E136B780241DAA0E3CB1FCB1F51EC89B337
      F086DE2CFC085005457C1012968B37F7C6481B2579014831A552B2F425F6BD52
      D9D5FDA4BD9405C76F46DD22E5114C5BEC467BEC53030BC0A7E75D0E7052F713
      1969FAD4FD96FA60DC685D765146D1C6AEEBF1E8D109CECFE72010EABAC2EEEE
      2EBEFCEAABA6EB3A387735E007AE8000E20EB961E871747884B66DDCEEF6B690
      C0602D168B39BEFE850FA01B3AC0158780287DCD3F3BF564143048EDDB4F65FB
      FFE53BE3CA3CD260CE170B696D20E9235A32A436A63584091808ED90A8A16C1F
      D320F399CB525F92B6C6F8490B49FD29ED2916FCA4C6C75AE7E49180003DCF99
      B70750ED56E0D05F288F63B26C6843A28230F43D4504515BCAF388B737015E93
      4A51E708764D48729FA00E8DCFCA97B0814DF4780068D4F783B5989F9FE1FE83
      FB20F2E0DFDEDAC2D0ADDDBDFBF731F4FD95497FE02A0800BEB3D8317A3BE0F5
      575F33B76EDEE483FD7D6C6F6F613A69B15CAED0751D3EF8FEF7A3B7836C9610
      E91BD70900106A880345701FAD48B57E48832F3C3DFDB620F527014D40928B80
      7846410238E775804AABD4ECC449299EFFE9E4665AEDC7EA3E055FA03271A425
      6A1A5491436CBB06BF6E89D6648A61BF515067439BF22F34FAA581368E3B52E3
      A551AA9E172EC74D75A7ACDE3E88F2A0FA696C0E14525FB7274A8A0D7D10CB86
      7AF6316EC9BBCE392CE6E778F3ADB7FC4C5755613A9DA1695AFEC33FFA8297FE
      7C35B67F0C576202C4016DAD45D77778EBEE1D7AE6A9A7783299CAC33A393D85
      6387679F790676F0EB23F44295B45497A0D7FB7BDC69752E691031BE2FBF9805
      A0542F0F4E520F5AD9F048E3235F7BA09EBEC4538388904F25AAF6F8FC2E52FD
      7DDBCA8D451BE05CA2B088AF4C266503E4423F57843539643053759078D275EA
      396C583AA3974367FDA52F2B934917A0A7FD36F081CAF6EDCC81B23D7959058E
      0B2EC8DB3C8EED033B87C56281B7EEDCF1767F6530994EB0BBBDCD2FBDF4122D
      974B0CC3B031ED6586CB270051C33C828661C07CBEC0BDBB77E999A79F66FF3E
      00DFA98F1E3DC274D2E0850FBC1FD60EF0AA40921A023C25C9383E7C75B4B77C
      6A891706D918C42C71D35C7D566C06123D6272C050361DA94711A9B27D7E46BE
      B14C6F9524A2240E92EF4077ABAA549687877FD013347BE9815DE02092440E35
      409F5A94FA23969FC332F655D6164079DD68DC065DA1582FCA013DE206CD39AA
      9F4D06F9943A2BA260925CA557FD5AA6BD2010006B07AC964BDCBB7B17433FC0
      1061D2B6383838E0175F7A89CECECFD0759D1FCF571CAE460388B6AC3181047A
      9C2F17383D3DA1E79E79066DDBCA807AF0F01083B5F8E887BFDE27762E4911F5
      581317E40421DA1C4573200D4B400D1A3548F5582EEF475088F45352235DD5EB
      0442DD30361108F067FBC5C19DA6B4535ED29EB44A2FD693A535B1482D977246
      F065C5BA8532848174BA742DDB10A56E8EB86613F83366D9A0EE97A49A212BDE
      1F432E7BF2AAEF4B346B0D49EE1760CF33CE4DA358FEE6C89B2F13015DDF61B5
      5AE1ADBB77D0F53DAAAAC27432C18D1B37F0CACB5FA6B3D35374DDD5DAFD3A5C
      891350EC37AD09F43D4E4F4E315F2CF0FCB3CF613A9DF93302019C1C1FE3E8D1
      237CF4231F42DD3470CE86CC4AA68E522E7E475A7BAF019B813F81DC83330D14
      AF4890D2263C90D31C7E8A9BA018077B324B461B610A5342EAE2523DA2EA0F46
      F6069FDC72D527045366FBA3706026ED276F7BB2017280667D9325D0B1630352
      7D32F06BFB4AAEABE7B5095FB1CFF4A5F85FAA58DAF439F0F3FD00BA1EC8B652
      EBFB9B48645CB90D9765AC10BA5587D57285BB77EEC25A27E03FB87103AFBCFA
      1A1E3C7C88AEEFAF6CCE7F53B8020228BE1B7F141833A31F7A9C9C9C62313FC3
      D77DE0FDD8DEDA82A92BC0182C972BDCBD7B071FFED007F1CCED5B420269E66D
      3CC0C551A7B7E70682C89C6611B07164C8598209E449EA6C9628E5BD6C996A61
      4EA469F7B4C39081709009652A6FB95F3E9E5AA0894FCDF0A976FA36497DCAB9
      BF9CFDE4A7AF1B97CD93CC3342503F4A224E9D96B430A1089DB15AC2BB69DE9E
      745E40066EEDB34F1A5351657976A4AB94EAAC257F1928FB904759F20B3B87BE
      EF305FCE71FFC10380FC269FEDAD19F60F0EF0E5575EC5C3870FD1ADD7B0D65E
      54DA95842B32010032EA645A004406EC18C330E06C3EC7F1F1319E7FFE39BE71
      7080A6F2E7A7F5FD8037DE7803B3AD19BEE1231F415557F03B0A0BE98238E8D2
      08205DB8CC1C50E62BD0FB01623E39C8B526C16A8024A9CF9A20543C122047B0
      152FF5D0D37E22D6637D751DA0CABDE01A6F4AA3592F7D6EB2A947AFF22BC05F
      DAFB19296415A1BCFA1969E838E9A2DE3C3432E7B232635F2AE09748A6E2A52B
      79C337901CF2FBD25624D350C531200CC300E72C1E1D1DE1F8F818C610AABAC1
      DEFE3E26D3197FE10B5FC0D1D11156EB15EC1324F963B8FC33015588AC2FEF9C
      3706CC0E7D3F60319F839DA39B376F62677B070F1F3E443F0C60C778787888AD
      D90C1FFDF0D7E3F0F008F7EE3F045595BCD453DBE53955A781100F1A1573C457
      48A265D225A4890B8D2903A61A98144D907CD9718C974C9F542F02E2BA5E5F76
      E817703CD977ACCA677DA897F2A658D0C3BD78B749914F3E3B10D7D367AB0F15
      50C6E01F77B4AC6DC8184AA7885A580EAAF8DD8032CB84241D900E78E431A1E9
      BCB28C636B7873E4622964EA6D1E5D8BC799323B38E7D0771D1E1D1D62707E9A
      AFAEFC229FF3B3395E79ED153A3B3BC77ABD86B34F1EF8812B5907E0FF1993BF
      462B7AC6E374D83058AC566B1C1E1E01003EF0FEE7B1BBB383AAAA4020AC562B
      BCF1FAEB984D67F8A66FFC2876B6B733DB4A5469A80114ED7C8AE493D6096891
      20002F044BC28C1EEC3142AEBA8BAE985C12520A582D5751EB7A35398C57FC85
      D4B2C6405520F327713E88C5F657E5ABF41A84D90223C95F6F2E022E5A2C14EB
      926F765209B5440D8D345203244D49B24D4FC57F329299C6E37C7595F48F5160
      C9DB6B08D17BC359B9C5EA119D1CCE5910809393133C7AF4080079E06F6FE3E0
      E000F7EFDFC72BAFBE82F3F9E24AD7F9BF9370651A00219E609B8093C0E9DDE1
      D65AAC572B5867B16C5B3C75EB16965BDB383E3D9639D4A3A387582C6678FEB9
      67003C83D7DEB883D57A8D4A4BAEF0279EB999EF1188125B3BBEE220534A7BE1
      44F35FD5E020CAA4715C4548792ED8FC265F939513F346B89DC053104F8C9081
      2E4AAEA085680D2193D44ACE51B9726F54488281025706B42C1D80EC7B92FAC8
      806D60C0C5D9093E4ED4AB46327B9477E483589F8BD402CEB9A3BC4DFA14DF12
      FCFEB7638BAAAAB09A2F707A3E87B5167555C1D435B66733745D8F2FBDFC32CE
      CFCFB1582DD1F757BFD0E7EDC2A51340049138B3C2833086E4BD0022A1E1770F
      76EB0EC33060DDF73838B881E79E7D0E27A727389F2FC0CEA1EB3ADCB97B0FB3
      AD2D7CE84F7D1D56AB35DEBC73077D378463C52948B2F8DDD724D625D3D2050D
      1AF09A1C385D4B2EF84424C2273A53EDFC720085EDDFA2FA277324AAFEAC5638
      FA6AA4978C00C8D475E957456C0C96B3FD247B2032827A169104B4B62477D5EF
      D4EED15D9D51163FF65C363D81B4282992640E731AD5A2F82245E9ADDAA38859
      C8CD11ADD2EBAA13F4C2EA9884D9A1691AAC566B9C1C3FF21E7E43A84D83C964
      82A66DF1F0E808F7EFDDC562B1C46AB5C6D00F8566F664862BD100D2B45C3007
      B2A7A3AE854119DF1E6487010FBB0E93E914B76EDEC4DEDE1E8E8F8FBD8DC58C
      D57289B7DEBA83EDED1D7CC3873F84C56281BB0F0EB15A2E939425CA1FB87234
      E5767D39689003B220926CEA4F0F209DBDDAD8C2F1E8F2384D1989709C0DA263
      306AE8F1DC408D9B647327B292DB51F2C9029CA4F88F7D08A9D217E14AEE3210
      5EE3847C2B3B85FECE1190243489599E6847BD2C64CC1901A8BEE4F208EE1267
      929C00D58D72774C35B9DA9F488BD13615BADEE2D1F1230CBD5F915AD515DAB6
      C56432C57C3EC79DD75EC5F97C8EC56289AEEB609D95F44F3A0B5C9D0910ED45
      717005F5DF44EFB876AE7987CF602D7A6BFD79028B2576B6B771F3D64D800827
      2727B0FD00C78CC5628EE5728EDDDD3D7CFD0B1F80B50EF71E3CC0E9E919180E
      E9ADF29424A9A031B9FFF22D9DB9E48B4EC45853644492A7F720CC37FA505656
      4AEB104F862C872D24E666A71EB2543A4FB93F5A8A1C6E242B22844DAB0C2371
      240D22E649460DF2D08F0577665F6255F4C69D98A25C96105368BEDB08293554
      80DC1C505BA51439907A77AC625D665415A1A91BACBB0E276767E88601C48CAA
      AE51551566D329BABEC79D3B77707A7E86D57285F57A8DC1FAF197F2243CA6C6
      4F44B874024852290CE9289189E41DF602A2285539C2D5EF1FB0D6A2EB7AAC96
      0B9C9C9DE1F6ED5B78EAD62D74FD80F9FC1C7DE799FAFCFC0CF3C502B3D914EF
      7BE669BCFFF9E7F1F0E81087878FFCA92CB1BC4C9D8E120DC57A00A5FAFB9AC7
      84228D47AA7FF192519082762CB838354FA47BD96B94E0E2D32BEFBD4A9F6829
      E5A35F5C8298EA31E491EA16F19CE273784B50E6774826B3A4CA86BEE49FEA48
      0807A0B28207E9345153A071FD74BF00482F2D890F211166A1488CFA254630C6
      A0A92BD4558DE56A89472727FEE04E00B53130C61FDE09663C3A3EC6C3C323AC
      572BACBA0E5DDFFB293ED6702F3580B7D506C6CDBB8470A5D3805AFAA74BFA9D
      7EE96E3CB5364A263B0CE8D961DD0F58AF5778787888679E7A1A376FDC84750E
      E78B39FA75E74D83D51A5DF71075D3607F7717EF7BFA69CC170B1C1D3DC2C9C9
      398C7AA9650417C36C7CCD5612A94804122FA97DFEB96531DE479ADA9C066D3A
      9882F3BE1169B6C93A2E800D80F5C94852DD686F53968A49ED38947259BB11F3
      F2D5945ADACA9C86B64939A9F2CB5A2B42D9D0B678EE4222BABCEF3220890F21
      DDDBD023A9C58AB18880BAAE30695A387658AED6389F2FE0C2629DAAAAD10475
      DF3987B3B3333C3C7A84F57A8DD56A857EE83158EBDF698131C413F4F3FA3D49
      1AC195F900D20FB9886C309386C806114004767E4AC60E3DFA7E40B75AE3C183
      0778FAE9677070B007DA23CC170BAC972B30186E1870FCE8118E8F4FB0BDBD85
      679F7E1A5FF781F7E3F4E40C47C7C7582C16401509287F99A8D8D717AAFE0958
      D98AB6E01894FB4A4BC8F7E597D7D2F0D50092F2644CE7DA8126312F41A55279
      978B63508BF048549CAE52964A3EF56CA01CBCC2D8304B386E4F066AB9244E81
      B2C559902DDE54C629657E5111456E75E5415D5515D6EB35CEE7E74182FB8543
      75534B9CA1EF717C7A86E3E32374EB0E5D90F8C360FD51761B213F7261A8AB57
      22E82F0C57AB01447B498188B241131F1CB201ACFB9099E11CC3F63D8661401F
      660B0E0FA7B879EB266EDDBC89FDBD7D2C1773ACD71D066765ABE662B1405DD5
      D8DADEC60B1F781E04C2C9D929CECECEB158AED25012F0EB3A15AA7FB8951C76
      CA9C898353EDF3074C1A0F1AFC99638F61E45D88E95A4E301AC03476EAE9F20B
      82F5BB2BC5FA4E60D471A0ABA4C15FBC9E4D25D4CEBE540DD63FB382523BC6B7
      33134279F64A47A06E65763998775555A1695A34758D6118D0756BF47D9F3417
      433054A16E1A54758D6EBDC6C3A3239C9D9FA25BF7E8BA0E831D60070BE79C92
      EA4805659F9B7E150D7F02348127C204789B482855BE4D8199611D83E1BDB076
      18D0DB016767E7D83BD8C7AD8303ECEDEFA35BADB15A2DB1EE3A58663830CEE7
      E7389FCFD1D615665B5B78FED96751D515168B058E4FCF707EBE405C8196EF6A
      8BF82335CDA6A6D3B464568944EA068688AAFF2670CBD49F44A72CA7883351D9
      D5548116DEA9CCBC3AA5804FD43B3E8B3096E31D7F3A9BF806D730BBC02CFD20
      D7CAE7A6CBCEB490A2A788C1591E6A0623ABA37244909F4A6DEA1A4DD3A0AA6A
      0C438FA1EF71BE5EC9A9D3C67812AF03391080C5628EC3A3239C2F1618BA15FA
      6EC0607B0C96C1CEBEC35D7C6312C8F584CD5AC355842786000A5C211FA948A2
      802FE8BC308698016B193DBCFD6F2DA31F062CE70BCCA613DCB8790BBB070738
      3006F3F91CEBD5DA6B05D661B0DECE3BC3198CA930994C70FBD62D3CFFDCB358
      2E57582E16582C5658752B5F0DADCE234ACCA44E67E7148EF6F95FDC1DB9BC0E
      7E772D625529A232537E4DABFEF949B6F14BB606B0AC890034995FC5B352EFB4
      CE4E382EEDF91CE92AFB4D1739562DFB1DA5BD2743DD7A35DB60087555A36E6A
      B4E19D1383B5E8BB0E4BBB94340600AA0A860855D3A0AD1B747D8FD57A85F3B3
      531C9F9EA0EBFC94B37541DABBD29907E4B0DE04E2B1AD1FDB304EC3B8AAB301
      AE741A705318774371E5315A4369EE323B0C438FD53A7CB7037AEBB0359B6167
      6707DBDB3BD8DBDB831D062C964B74EB35FAC1CFE1C67505E18D2D984C5A4CA7
      13ECEDEEA2695B2C964BAC962B2C564BACD69D5460D3BA026D2264CEB5F0514E
      FDE938A4D215C23B0792CC5838252D3D48946C545D9816DB6ADAF29C959D3450
      4C09961A1954CA1CF0B90333D6F782506831A29A0301F69C3C14C119DC56159A
      A6415DD720537915DD5A2C978BF09E590E929E4054F9D3788D57F3C18C6EE871
      7CF208ABD50AEBDE6B088BF9028EFD7B2A3D28599E49FAAF65F8DB0157A7CCAF
      169D7825E16A350015583A5CAE4086AD9236D29751F269E976413F323B58EBD0
      773D0804E7188363ACD76BCCA653CCA633DC383800B33FC7ED7C7E8E75D761E8
      BC16E11858AF3BACD76B307BC93999B468DA164FEDDC421B5689ADBB0E7DD7F9
      C1340C00E20B5F3428C25F65AB97D29D806C79AE56D3D3F704EEDCD020356BB7
      0994496E4A1CE550A3AC2E713621F96A649D9C44A1BCDFFD6B8C12AD94ECA3CA
      D70D4E7455F44320B3BAAE511B425D37A8AB0A640CACB518ACC572B514D53C6C
      15F2A08781A90CEABA4153D770CE61700ECBC53916AB15FABE473FF4E8FB1ECE
      3AF443BF71C71E6F043117573603BDCC69F355B53FE192C3E5AF03081DCC1CD4
      1E0D7CA27049CBA39830FE61F57BDCA5F4985F600E66418FBE4B037B700E839D
      A299B4984C5ADCDE7ACA2F2A721667F3B907F5BA8373168E19EC1C56AB351641
      3B0080493B41DDD4D8DA9A61BFD9435DD758AF3A74438FBEEBD00F16BD1DA016
      06001C77FC21036804A448444516B9826D44C60B70A904B6063BF2B540528D38
      15C890C9F90862F58E8454BF944166B6102B6D469A98975F3EA182708CF1D36F
      95F1AFCDAAAA1AC618583BC039076B0774BD7F16B2DA304E1D13A12683BA32A8
      AA1A6DD37802770E8BC5DC93FA30A0EF7B0CCE6218ACCFD73ABF8087B46C2FC6
      5FD6A25C8D1F43FF716430D62A00A80544971BAE440310F0E717B36BACCFFF93
      8BDA86CA2E679FEFA80EF003A3B716E80754660D1B32716D83B669306B66D8DD
      3F40DF77B0C3E0A78CCE3D2174DD1A83F56F35B2CC58AD57E0659A0F8663B493
      166DD3A09DB4D8DAAAD1B60DAC7318FA0183B518861ECE7A47A455479DE9179D
      C8229EC08911685AEE67FBE60B891B492472480640558EC4D4AFFD16F01B5576
      2C541B1190E93F02F9838DB20A474D20390A4D6D501B2FC9EBAA42650C2AE357
      680ED6BF1EAE1F7AACBBB52CC80120C7C7C745635435688C81A92AB44DEBD726
      B0D7FAD69DD7CAEC30F8C53AC3E057EB85E7EE9C1535DF221ED411C199664736
      6B00BA1337835AE7B739DDD587AB3301E2341434A819CCE13F389CE4937E738A
      E63F580DC071019BBF6FD4A7FD54A2715E2290F5A714913168C861329DA22602
      EDEDE1D6ADDBE8D66B747D87E56281F97C8161E8B1EEFA6083BAB003CCA10B0B
      4662959981DA04E753D3A0AE6A4CA74D98A26AD0F703FC3B132C180C3BF86DA7
      2EB4DFDB05B1D25ED6A6ADADE3F60AF843533953D7A386A07A8EA2029DC97BE8
      2DC100C2D98239B9C4157B5EC1F17B034C55C100A84C2D537195313EBD73B288
      66E83B74415233276D26EE078947C3C53323A286D0B61354264A7F8361082AFD
      30C0DA21EC1FB1189C275CEB065876B27027823B82BD54FE39FB1B6940037E6C
      164062696DE27124C08F8DF16E87AB20804CAC7330033CF00191164ADA7388C7
      E15EDEB96F53D01F47B58A033BD4C505E96E9C8333061580A63268B7B740B40D
      DCB801E71C56EB35BAAE43DFF7389F2FB05A2ED1F55DB03107BFB28C01C73EBF
      7EB9C26AB1F42D50ACD6B47E2A6A329D024468EB1A448459DB828C5F9F6E99D5
      E112F1156A9E029D6371A011C14F8B923E562C92C5C82C2FD638044D04045305
      F320DCF76FB5254954D79580B3AA2A3020C75E393B8001F4FD3A3C43277BE3E3
      2AC22A809C02D08D3120ADD2077B7FD2B4689A16C654921EF027F05A6BE15C87
      DEFA4561D63A0CB68763C6E086306F1F17EDBC33F57C7C3D7D6A9D2F2B1B4D00
      0020004944415420FEBE288C49E38258EF151340401DD85E6B01DEBE66B0C93B
      3CF50FA779D8481A31BF98A4B01AC69A807632E925B98FAB7328802848A894A6
      AAFC9B5EB6B7B6C0CC78EA36D00F83F71B747EE5D86AB9C472B5F64B4787C1FB
      03BA35D8B1789C9959DE12B35AAFB2F223740980A92AC457AB5378C1645C3559
      358D7FC53A3C40DA40283E729A35D73B22CB69BA7C83967F1E969DACF2EBFBE4
      080507DB39E43BD81E64122124FB1C421C44469108C354B55F6B1FA4BAA92AB4
      7583BA696188604C98B2AB6AB8300FEF1DB39E4C5C50E907177E3383D9818134
      1300EFB701C7BECCA534914B5A66684BFA5B82577F66BA6B112F1B3D8506F1E4
      842BF301B0EA18A7A47FBCE7D8C9B9EE9128583405656B87FB51A25C1828FF51
      3AC2364F4B6AC7173D265E1E9ADA2F259D4EA7C93BED1CFABE57B6A8C57AB5C6
      72E55F101189C1B143B75E891D2BDA8F22CB2EBE4E8A08CBD52A07799CA693EF
      1082A00D2420FD5145C0C67B01B0A1B7E25E8CA861F8938A2B90099BB88C072B
      91B7CF11A4B981077F652AD4751DA47C85AAAAD0B613345594E8DE5B1F55FA18
      5C68FB10B409765608D985DD77368E0966809DDA5F90004986E038021D599CCD
      6A3D6590E551DC18C614F0CE34898B88E572C395EC06D4525F047A94FE884047
      50DB94092080C0F8A415C9880AB0BF93F0C74EF0D8207E8CE27F555598565522
      B4DD5D2F61ED20CE41EB2C2838C2FC92D54ED4DCC17AA795B79D7D7B57EBB52E
      593495A246DEA74171194D585D4851E50E71808C3440718766B866C206A970AD
      691AC45D9C5550D52B53C184E9BAAAF2DB676B63D00F3DEAAA963CABAA96BE32
      26BE21DAC13A0691118DC7C7193F6B97B5538190BC6622BFE1C7117301B8D2E1
      2CF113F80939903711C2A6FF5AB8E5204FFAC79312AECC0918670045EAB306BF
      033B82933932ED04CCD9D73F6B3D5C46253DB61ED1F44D83E02B4706390120A9
      A8C1FC1193270CCEAAAE60C2AB81AABAC2A49D606B6BCB9B087600E0670BA213
      8DD96F6C0191D7308A574D596B85283370031978E21E0426CAB61198E0B44BDA
      04A109363F88B0EED6E2A01BEC0043C60387C82FBD0DF3EAC6249BBE32C69305
      854F0095F1A73ED77513FA22D7F0A43FB3BE8DC22077E82138F992C0C8C1188C
      8338A2C0B0C13BE090008B2C4D2ED573A0E7EEBE326D7E25B919C725E12B2D85
      DE61B87C0D80A3E46711585020F1E03760C3A0A8EA33C44E66C7F20CF4E38911
      1F4705571B726DC05A17249E83730C0E6B0CE2BC358725A87E6006B53E9A0248
      9A5417E4946387CA185199198C4A496F30C306F539CE2C203C8B381596846200
      8B7358F79D9EF9C37CB5106DC2AFA98FC4C2A883E9E0CD023F8FEFB5860A4D53
      A3AAFD8C47DBB4A1AE359ABA816307A20ACE5971F24988D3A1CA044A523C4E0F
      B2A8F76944B8E80596F86335BE208F02CA54A4CDEF8ED5F97C3CE6D23F07FB45
      F72E3F5C3A0138E71C50192830886D2692D1819C91A570420C519206668F5A1D
      3BDE70AC550C6AAA6B43949152B1215C74FB9DF8032E0C04557FAF1938EBFC46
      26EBFC36E7304DE69C07A3270B2B24E1D881431A176603A2BAEBC26BD5BD23CC
      CF3EC0B194C541523A061CDB603E5BE97FC70E082B281D07A03330B09F9A8CE6
      8089D3725585AA367EC55EDDA03615DA498BA6F2BBEB981C2681289C31203420
      E3EB4E550D034F7EC4E1E014E56CE512F8C8895F93BED3E0620D6B2E1EA496DE
      6A719ADAAA2C7E2929A594FC0E29C6F8BE2E07D9B5D41695FB959C1E7AE90430
      F4FD51D3344F033917B3803AA8C5E4E0E29636A52A4B2706CD4102A761C0D983
      86BF9EEB5C45183F9871141ED9D6E58CC01F2B3CB62E6A0007B0FB796CEB97AC
      5A0BE7FA40180E7618640EDD05ADC25ABFEDD95FF7201EACEF631717C1388721
      4856A754671B88802838CE9C030CA10ADD186D7E53557EA96D53A1A91BD4AE02
      A305B3856927B0D69FB0E378007305074605F8A9D5B8665039742351BB603648
      BF1741FB7F72F02589EED45FC0DBF38EA259E0C0D0E7F601ACCC029F6B3CFB21
      96C2D97D0DF6311DB1AAC5E6A75B5EB5C37074D1887837C315680036299A0C6F
      CB3A16A9E59C8321826303A3D665FB81C800A7819EFC0265E0E21797AB0F468F
      6D73D8F0A8E28C43F1A9EFEBCF0D19145F23D8C380B9A83D45FDC763CBF7C9E0
      9C3727C27F6B1DAC1BFC9909D60270E19A03B3F5E607FBA93E17FC0CB22027BC
      B28DC0203670C1DB4F26AEF6439815701E2C51A5A160659303F3007013FACAC2
      C1A08E3E178E0B8F92B4B6EC509B6AD4F77AAD3FC800AEF765C4F180F03C3907
      29B3F56D935982C203C0160E4E49FB52CB6030C531546A002519B8E21A36C64B
      6D4BDF9D1BDE6E30BE2BE1D25F0CD2AD3B7948C92676C97665BFF986838AEBD4
      C363383887B03D13D28F5E19883F3680BFB8229FA35BFFFF9F81AC4ABC4023D8
      C4FAE3AB34AA6F946BA96A2E2DC4513E8F4D126853B9DE85924BCB7C914C1CB4
      E95AFCCD64C1E454AA34B8BD7352691288C4C2E93A80B87680E184C4BD448F92
      1AE97947155E833F6A24BAB5B2BA8FA53362BECC2EF42A83610329252112CBD4
      D25C835C6B171C484D13C5980CF4982B35056C88E37F0D83BD12D7D5A5138063
      6EBD6D1B408E20C5450B080E30B1F9F57535ECD83F78ED18D38EA07704E61C39
      00CA8707C9270EC44D925D5FBB48F26771B20AE4A53F3E6CA2116545CA1520FA
      BBC783500FD4D24B1EB490F2B781BCBC23C50940602B04E1D80A917BB3C2C2F1
      90081FF1790F01B07EEA8F9D4D74148922751C004D57FE57D22094E467EFCF00
      388D0304BF003BB9CE70881B7FD23F97FD47F89FAEA9B1475E1B8864B0A97F4B
      93223DABF23722D14D2E78E8EF6AB87413A0AACCD672B940D3B6E1C121399EAC
      0557557002C66D253E88F3CFC5F881389841CCB23E5D07D65FA2E4CB89175152
      497C85FB28814AFBFFEDD4FFAC5801848228EB21A02AA882408CD5FD1025AEBE
      2B87954C9F491BBC2330C688F3FD3AB50C562E063A395844899AB6F718F883D5
      09151CAC97AE5C05359AE0A5AC818385630250051268947680E09671E0F04214
      76166C2A301815AA347DA9B41DE99BF8DC90C0CDC470E41701597270916C72EA
      913EB23245C870612350EC972417F453D2FDA5FE51F80F37BA0704A2289E7199
      DF6AB504114F7105E10ADE0E4CF562B9548CED04CC2E38A0C4C3ED38F8078264
      10B24058DA9977E51F27701A0BFE7776AF046C2EF94740DF703F9FB62A0BE1D1
      47A912D23811C6B10B36CBFE264914EFA7811925A7966C41F205C9964BB334C0
      8130552912920325846FC1648BFD61831960D97A8207836161D94ABAA88A8BEC
      575A4024D1D8AF3E6F2BF1F4A29F3803C09CEA86084EF2FFA3E9211A8C026E2E
      F13561E45A02A42F54BCE8272880EEC92E194B63126074EB158C3157B226E7F2
      5F0E4A80738CC572E90704233802E3546000BC538329CE9573E0F530005C5003
      454A6BD05E507E501AF4AFF49DCB9859E4CC24799CB36FE3B512E641B22B4D55
      EE39E18E30F058E7A3F3A3948F1A60F158ED9436E623AEB28C182447D90F1FA5
      5784D5A6FF1A3C2E6CA74D201B5C0F860D00B47018E0D02B22F12907B6603740
      DC3A5108449B3EFA1362A9CE2F76921A70342B3C194413C00582F180E7E49740
      D014C0E2D3F07D633332488420254BBFA43E40764D9367E943D10E44DDFEE56A
      ED15CC2B10C5C015104055557D65088F1E1DF90116E7C099FD660F17E6C29506
      201B3FA2461016CEA4819DCBCF8D61430456D74B55DBF3090BB98CE47029F5E3
      7F2108759D551E924EE0AE2A91CB87ACD2AC078E06AFD634749DB414CA694306
      66548389D5C9235A4B48A9E3A0764222499AB302AA0DFE1B3F5310B58A04251B
      7C068E2D9C1B02A903D675C9E11B80CE007247B06A77E65474C114B0EAA12682
      C87C16B0AA8D910A598137813D07BF26BE314168E2D08EC2D4E3A19F0B929D9F
      9DA1AA0C8CA9E28104971A2E950098B99ACD669DA96A386BF1E8E808716EDF05
      15DF3183AD83B32CD337F118E6E80C8CE6432ECDA19C4FEAF7638256B3C5E6E7
      242323203570D38A451EFF7769BBAB809115000B6543D79F192253F2C8FAB706
      73294F529AE423E02C1D07D06BA9A4077D29E1BD17C08131C0D7CEFF761144B2
      9828815AA6DDDC10162D0DDE0780A4D1F5B617E0269022D52D3AFEDC20C08F6B
      199819433819A88FCB8DED20A7405BDBA31B06D8C1C10DBD5F0E6DC30940CE61
      601748C04A9FA0B0E133D5BEECBF42B2F3C67B10472150E60D2181D3B33338B6
      A86A83ADADED9E998B6590EF7EB86CBB635A55555D557EDBE7D1D11176767751
      D77550FD83BA4F009C0587577411481C7F024430609D9CA9E5A77B149FB1FA22
      206425E935B8B3A8791EAACC7CF3090931BC6D100D424BE09836C99BBC42E5EF
      B8332EFECE07A82E630C7E64DF996C9244D237CE3BE3C41EB7A850157900F1D4
      3DAF3DF8854286AD5F5108841D9C2E48F72A904285C1F630C608993BF8557F7E
      19300130FEA59A719762F88884EAD379F3D1598BDEF9C5509E6C2CACF544E098
      D1DB4E56355A76E8070B828503C1B2035C3425212B1013C1F8A3C6467D960159
      7BF835B8B98857823F5185B53DCE4E4F30994CC23B07C900980298BFFD80FACA
      85CB2680AAEBBAAAA91B745587810CDE7CF34D7CF8C31F415519BF33CE3880C9
      BF29269CDF0E8248FE783A8E9F12F492386E596575A20DA0A46BF63B3C5AF60F
      279F088B5252910C6B0D2071402C7713FC53FAA455C4CAA4EBD1C6D595CCB585
      B1AC1F95A4EEC7DF3A6E31482910076B699F0FDCDCC66778A98FB01888C1A8E4
      5AB8EAFB911379787B9AE08920DAE1C1E917661506DBFB4D43B6872183AEEF41
      34A0317EE52081D25A1097FE03EC0F75B543D0366C583EDDC92AC8C10EB29AD1
      5F1B0076B08C70380BC31140E1195A00CC7E17A6751644CEEF69F00D573D3A06
      FF18E439E04BF0C7F99D07F7EFC15426EC8D68D075EB0AF9718A97122E9B00FA
      E3E3E3E6F6EDA7D0F51DEC60B15EAFF1D69B6FE0850F7ED01F3CE14C0026A5C3
      2D8C49878906F0CBA08F00DA305D2412BF10F3F15AC22027755DD476246D8319
      1CA6FD247BF28BF9B369C098462E24899DC8204AF6309B2169140D853A45499F
      2FDE61519D939F623CD8E418B11883D2E0951A711CC44ED4F738C88178D88792
      FF0480BD2425F8B30B0DD5881A03C360703D6A5488CE37036FF7139BB0A4790D
      22878A5B107730A60EA0AC01E7B00ED382C4C194091B1A9C1DB0EA3A9C9E9D61
      B55CA2EFD7380BE7333A67B10EE7368208D60DE17C020213A3320693498D6632
      41D3D6A86A13B6427B92F163CA8FAFF57AAD4E2622C4330665CD02743F8EA57D
      4E0E4EF5761AB3E76767E8ED80E9648AA66D309D4E70EFEEFD1A40FF38F0BC1B
      E1B209A0B3D6616B7BAB5F2C17CDD0FB7DEE47478F30DBDAC6B3CF3CE3F70010
      819C830D7BD5C9D964F30310B51CECD535E6F0C2EF703F9C2AA457066C929FE5
      0DAD2924C7A2220330E448ED303837FA19B4068031A9201B186A910BC7A5C089
      ACE2669E1864C90CABBC331A486420529FA2C69154593FD7AF341D19CC39E0F5
      965AAF0219B0487E805D8FC1B0073DFB797DCB3D2A18585818260C162032E86C
      0FB085758C9A0674A850991A8E81DA34A21075CB2596EB1E27C76778F0E03E56
      AB25BA6E8DAAE931BB41A81A86218BBD1BBBD89B35704307F01166B3091C06AC
      176B90B905CB0D96CB15AC239C9ECC717C3C60713CE0F478856632832160FF60
      0FD3ED29DA00C475B74645266C8D36A80C85F71098A001B1121AF9742A74DF66
      44909ED16AB5C0FCFCCC1F1AD354E1C0D8ED61B08301D05D344CDFAD70D904E0
      8C31582E16D5743245DF7B278D75160F1FDC070178F6B9E700E702F0432A63D2
      40F7A30E4014F62CDB45B3976D6641B3071468759EB9CA1D49C631A38AE0252F
      29C8188801A0172045691F25A74BC0677D3F8F8EF2AAFFA63DDE65930A906783
      2D9100532C5FCF798FA7AFC6E640F09C73CACB6FB8F447813986B7FBE1DF1BE0
      F325380C30F0FB380637C0D80AFEED7B06C4BD7FAF5E5583B9F7C77FA1863115
      56F3350E1F1EE1F0E123CCE7C7A06987A6B178FA768F6FF8F66771B0FF14B6B7
      0CEA6A0DC0ABEA6410F63B30405B20DA0A66611DF69230801A860E3C508D5F54
      E4FD052DCEE76B9C9E2DF0DA17EEE3EEBD631C1EF538395AC15A60676F07FF1F
      796F1A6B4B76DDF7FDF6AE3AC39DEF9BDFEB99DDCDA64889A4285A1265914DC9
      0E1449B1E5C43162C94662C71A4C4789A7200812184410201F1223F964200802
      248191385FE2180820C392222716144A320771109B43B3D9E39BEEBBF374CEA9
      AABD773EACB5F6DEE7BEA62C19D27B0152DDF7DD73CFA953A74ED55E6BFDD77F
      4DDB57B6595D99D0B49E14CBAC056B6B162B459073597837855009FFF929E767
      67F4C3C0783C613C1A33599970727EE29BC6D737FD916D8F540138E7D2CFFDFC
      2FA4838383E6E9A79F8E8B6EE1C3100831D2771DBB0F1E4082279F7A82181DCE
      4BBDB78F0207CDC217F94DDFB1F83F27F35C10ECC2BAA77CAC252BBDE4BF57FB
      56D63EA65486795C4000E5D41239EBCDCEC596837D56EE805412678A12290ACE
      FE2D086209DCEBF3312BC7A8D69D54B90B4BFFA9C0E7105952C67A39E445FE24
      AACF0C3AB0549A7F04A292798E8497F01E2D2104BAB46014478421D0BA06EF5A
      423B22C6C4FC6CC1FD3BBBEC1F1CD08E173CF53C7CE087AE70F35ACFDADA8451
      BB458C63668B9EA17FC0D96C46881D43EC2464A8C5403179527284D423F84C38
      89C68DF571A275239CF378E769FD04EF478C9A09D7AF8E79FAC9A7708D0C0C5D
      CC3A76F67B6EBF75C42B5F7C8BD78F06A6E3152E5DDD66636B83A6A9AA4D9DB9
      A82EBB0FB1464B1794C0D9D931E7B31921F434A346ACFF74CCD6E6667CF5D5D7
      7C82E04AF9E123DB1E79F691F35E489C21B0BAB29A1B63A418F14DC35B6FBDC9
      A25BF0C2F3CF0302C5B23572B538942D618CB194998A852EDA7749600CCA57C2
      5E5C0A0A12480A7FD59D30250048E292BF1041754519E4AE3F502100858CF567
      D51A2AD5E766CBA684C712A50D98BD66452CF9FB39B3FAB572789894BA98E0F2
      9D7E538E5C5D732FC49A8B34A9C1D110D2804F8E90020448F4441F090C0CAEC7
      BB86D08C383B39E2DE9D3DCE4E8EB87CB3E5A5F74DF9919756D8DA58278643BA
      EE01DDE0D93DECE98643FA784E4C9DDE27492C724EB832C70470FAB72864B107
      1A6588F3FCBD8718494E22122841E969B4455A43D34C98F82993F11A572FAF70
      EBC6157EE8E34F727AD6F1D6EB877CFDAB0FF8FA57DF62D4AE70E5FA25D6D7D7
      48DEE19320039CC3533822A981B0684A64FF608F6E36C7E359F41D93F184C974
      C27475CAF9F919310EB8E63B36B4F823DD1EB902F04D438A91DDBD3DFFDCB3CF
      C4AEEB7CD41E77F3C582CB572E73FBF61DBAAEE77DDFF552EE0D9FA5DC2EB41E
      CF45724BAB5CF69FF5832EE27AFD2EE3F1B2CF05A5F090B2A03AB0424C8B3E38
      EB5900F9FDF6C1290BF772EA722600B3702EDB752E3C2B8F2CFE2EC78CD831D5
      82C7656197109B25D3044AF24E1515C83500355230B2B1D412D44A571B864B93
      9134D0D0128214FD0C6EC00F030ECFA869094364EFFE31077B47DC7C7295EFFB
      E32BBCF8DEA7988ECF18868ED9FC2EF7F70E580C893EB40C5188439C553D8A90
      376E055C8367642751B61495002A2E60648C11773289BD557DAB390B51AE8734
      5A99B34833C2EC01DE8D18F929A3D11A6BE36D5E78F132EF7BDF254218F1FA9B
      FBFCCE6FBFCD375FB9C364758DEB372ED18E85BBB050A65DB7A4D77FE7FE3D86
      AEA7695AE6B38ED1B865341EC9A0DACDADF88D6FBEEAA575BB4F3C86EDD12B00
      EFB3A01C1D1DF94B972F11760502C798E8160BAE5FBFCAFD9D1DBA6EC1FBBFFB
      03DA39D6E5D6D4950F80DCDD44D25EF2890BD7D1ACA6096316207B2CB9EAED45
      4B5C093466D12F5A7D4505799A6D65BD972D7FF9A9CB9E2D9BAD7C0E1914D856
      DA6E5B7150117213D95CD95609EBBB5B7E2E58F92AE1272DBF27D6492DFA7E83
      D7124F9776DA310A4BEE1C0C08CC762E322C0676EEEC9362E0C37FEC323FF9AF
      5FE3CAE5C8D0074ECFBFCDFED101B37E97213A1CDBC008EF136DE374E691361C
      658463AC969E9C1F903F94046E0C347AFFC74092A98C090D7D8A0296B264F93E
      DE7B52F2DA78266A3E8327A68145386236EC71347B1B7F3C62757499D5D126CF
      3CB5C97B5FF82027A71D5FF9CA0E9FFFCC5B9C9F39AEDFBCC2DAFAAAF011C89A
      4843E0F6ED77882131194FB231198FC7ACAC4CD9DCDE66E7C18E97116732CBF0
      716C8FA11AB0D12872E2FCEC9CEDEDEDB8BDB9E90FD44A0E83D8975B376E706F
      E7019FFFECE778FFFBDFCFE6E6A62408A9A0E4A81F68BA4A3DEE3A65214AD53F
      A5C8A740ED7A2BCFA7D2AC338958F86CD965D1D9BF45E55407AB948D65BC1517
      C37E1BBC57E137AB6D445DE624E43839BBAF2A9401C0A5B2F06AE14F515F0B39
      1D36BB14177CFD5A29F0D0EFA2D00209A25792CD69A4DF93E2A02DC73DDDA2E7
      DE5B075CBE34E5933F768DEFF9AE098E73CEE7F7B9BF7FCC69BFC7104EF49D97
      71EE1ADEA54C304A0352B3F463BC6B8AD0E73BAC1D8EDD0818E93DB1B16376E3
      23C98B4B20F7DC4302AFC94911C03544177029E29328429F5ABC972ECDA48E90
      7A8E17EF70344FB4E75356DA2D36A7D7F8631FBDC60FFCE013BCF6FA1EBFFE2B
      AFF38DAFDEE1EA8DCBACADAF713E3BE5EE9D7B8CDB11D395293105E6B30593C9
      8495C994CDCD4D1C2E1D9E1CBB44D2B6EAFF02C1F923DA1EBD02F01E97A4936D
      72B0FB60D7DFBA793325E7DCF9D988AE93293B6DDB72F3FA55761EECF2E52F7F
      85279E7C82679F7D5666C39920A6846B726E9AB0EE4BE5B9600BB9608602CFD5
      612B8F97E07B2C8A40ADBF907F19BB17B7DF5C1053051975C4A274CCFAEBEB22
      54FA1EDDA77E3D2BAC2CD87937F93EAEF898B9763D57CA15084AFEAB60862CF8
      9904E4423A6C1D1528F16F0B8345CD5A7703A410F1BE6131EFB9FFCE119B5B3D
      7FE6CF77BCFFA5EF230E671C9EDEE564B1C36CD88714F078BC5FC5BB9B384638
      179550F538D7D238B1F862D10D5AEB244427E5C5E2FFB7CBFCAFAB1E245765F3
      F9E2EA3848C98BC0AB32F54ED3C1529470B3931171CE07526AF10C783721A68E
      212C38EEEF7034BFC3F46493F5E9559E7EEA0A7FF9531FE2DEFD737EED97BECD
      173EFB4DF0035B5B1B783F2286C8622EC23F1E8F595D5F65653A4DDF7EE30D57
      ACBFCF330F1FF5F6585C0011DC02D98F4E8EDDCDEBD7D3CE831D777626C9177D
      DF33994CB976F51A7BFB7BDCBB7B97C383035E7ADFFB585D59295630C5A57EF7
      2059834DD55DB658E8228C59F6D0A69B4962FB19AA8386FF4C28558843C43717
      FAD5191C4DD559D470BF7A6E29E9C8D0468A191559DBB3A8E756D8FDA03DEAD2
      43BE7EFDDFF2DF15CBBF64D94D09A4A5D7965181AA9A1CA150A7C0CE5BD62E43
      1FD8B97DCCCA34F26FFD3B47BCF7855749C38FF260FF2D4E17B759847D709EC6
      8DF07E8C77D7805561E58959C81BC638B78228827A9089D3E726E20AE0B021A3
      6098C05683F690746DBEBE4A0F576826663257220829CF374C5EFB04344054DB
      101B700168689B11D127425C301B0E393B3960FFFC2D36A6D7D8DEB8C65FFC2B
      EFE7477EFC19FED13FF832AFBFBACFD51B233166CD582647AFACB0B9B199DE7E
      E71D3704C9F9691A0929FFFFC605703A2DC67B4FA37E7BDF0F9C9E9CB81B376E
      A4FB3B3BCE9FCB9CB8AEEB595B5B65346A79B0BBCB62D1F1E52F7D89A79E7E9A
      5BB79ED019F0AEF8CF4B5D6B8AD5AC64BF200013920A25A061396252A550F200
      2042F26245622A19C7D66BBF522AE5D80559E49E0756F380A18292D853CE91EA
      DF22B8166BCEC26E9A293F2BB179410196967B11FECB316AB7409A77C87BB2E0
      6BBC3D6AE9758A12AE95F26CE9EF7770EF8C96313FF6937B7CEC63DFA05F9CB3
      7FF0718EE677E8C22E8E44E35BBC6B843674D7706CA0805C05BFC1B9551C2D68
      ED877726FC0D30C1B9319E8632B93865974354800E19A95D4057D2955272402B
      57D4322253C2399BD928DF3792689162263411283248D2574AF8D46A1763714D
      621C1842C783D3373938BFC3D6F43A9736AFF0D7FEF60FF0DAB70EF987FFF357
      38D89B71E3E655C6A3091BEB9BE9AD77DE72F3F98C7E109EC2F99272FC38B647
      AF009C936EB2DED3B4ADC891832E0CF47DEF9EB879937BF77770EE4C074C0C8C
      27639E7EEA29EEDCBD4B3F0CBCF3F63BDCBB7397E79E7B96AB376EF09DC2A7B5
      815E124E1546EB2D585701A608D147E95A6B165B8783BA98705EC52DBA6CA9EC
      D0254F219674E59408197524AC64B5460275438CDC0A2DFF5D2B82DA1DB8A00C
      1EF2DF2F6283DABA6B5831FFF72E452E2949175DB43578D00A3B12B3B38EC3FB
      337EE887D7F9B19FFC32E3E6CB1C1C7C98FDF38FB20877F02E88AB4783770DDE
      6D82DBC4B192F327C4EF9FA8656FB5E423698E41834BFA9A6B4A7D904605C40D
      F08518B4B545D4D7ED4791614EEAF759F8736F4024EAE09CE433A4A4790DAA08
      9CEB200EB81CDA5BD874767049F20DA2A440EF9CBCC9D1F903B6576FF2CCD357
      F80F3FFD317EEBD7EFF26BBFF43A5B1B97B8BB73CF9D1D9F28FFE070BEB52F76
      B1E1F423DB1E8F0B0079424CEB5D1E28B9982F188D463C79EB16F77676383F3F
      A7EF3ABABE23B9C4334F3FCDDDFBF799CFE78421F0EAB7BEC5EDBB7779EF7B5F
      6463734BFCC42C584065E1754D67AB69FE754C092FD8B6C04653082A8C312521
      01ED38F665525238A928C041CDEE8B7003A952262CA39025BF3FD527493EF794
      42560EFA4C5634B9D75D754C115B29C1A5CA0614CBAFEDB01D2C87008D17D0CC
      3617A4382B04C2203F31041EDC3B617B73957FEF6F3DE0D6CD7FC2E9E99CBBE7
      2F325B6C93DCDB3AE5476704E2804BC0155DE7723E1E4FE356716E9AC3A862AD
      3D30C1B3024E478267D5EA106C2ECAC242BE651F2FD01FABA931ED8F5E83A8B4
      91B91796D21CA531882AF46404675274C918BC10872E0524AB3192E21C973CCE
      2D084ECEC9B78E3E76DC3F799DE3C53E9756AFF1B18F5FE1BB3F72997FF40F5E
      E55B5FDA61FBF2064DD36A14A2B8AF8F6B7B0C0A40C346DE4B2384A6A569BC58
      0CEFC467F20D4F3FFD14F7EEDDE3F4F40CDF3659113CFDE4931C1D1DB1777040
      181A16F3395FFA9D2F71EDC60D9E7FE13D34D3150BC8A92C297437D12BF2957D
      747BDE607BB6B906B18D0C6C44FACDCE800D1D29A9C94BCA015322862E6AEB2F
      73F0F4A33222283A2A66C1B763D71C42D23E7659315488205EB0E8B12AF2298A
      E0E1229698CC8D90F9032104FA5EC69B2FCE3B76DE99F1E37F6ACA8FFCC95FA7
      5FDCE1CE2E9CCC9F25C5EB34FE5CA1BE18479F1CCE5FC6B9CB7817711AA6F338
      BC5B176175368F101C236015EF5AC9BB779663214842017326052502281989E2
      029822B62BA8264D2A02490000200049444154D52208AE05B47599E56DB804AE
      25A5486C82761BF2380D753A270AD34729358F4E709A8B0EFC94881631B901E7
      E6CA4627061267DD3E67DD01C7F36B5CDFBCC15FFAD44B7CE1B357F8DFFEFE2B
      8CC72BACAE4D0949E0BF7318AFE4AB2FF048B6C7E202C8176E68BCCC9E6B7C3D
      19D6D38701DF753C79EB09F60EF6393C3CA46B1AFAAE673E9FB3B1B9C1FAFA3A
      F7EEEFB0587484A6677F6F8F9D9DFB3C71EB16CFBFF8226D2B556AB2A5223C44
      52F2B9524DACB0959D36E2FFABC0475778004FBA30B0820B7E5B5A7AB49C54A4
      F5ECA608F47530C85F04D0AAF04A5E805A65F3EF2B6BBF4CF0D511815AB0DF2D
      CC678FAD36409970A7FD18439469C55D4F8C819D3B47AC8E5AFEA3BF73C0B52B
      9FE7E068C68373580CEB34EE091ADF2B9927A13C0722FC5C11A22FF9ECD7376E
      0DB3E25EA553C8BF69C515A010BF551EC09E53217722F4C935E469C814A52CFF
      2AE477A6408D3BC87740DD00410F0D10BDB8083EC91A2189E26ABD2F08C025A2
      0FAA912329B5FAF12B245A52F4344E5CC5103B0ECF6E73B6D8E7CAF9137CF823
      5779E1BB7E80BFFFDF7E8DB7BE75C0D56B97D41D6E493E8240978031978F607B
      E4F5C71F7FF9E54F3BE77CA373EEDB56A7CA340DED6844D378D5FA22345B9B9B
      ACAC4ACAB09817E1051C70F5EA151A250B0D459C9C9CF0E69B6F707676C6DAEA
      2AD395A986599A52E6E99D4CB1553EC239996AEB1A2526BD26B4342EFF6D960A
      4A688A4A1CCB8F41EE8208620CD9BDC89C82B918180F2050BFF4D4B7565852CB
      1E154124ADAF0F9AC596D4370D2980D6C34BDA7028B5F4C9ACBEB5E3B6CF8D59
      3D041B2612648CF9D0CB74E23B6F1CF1C10F5EE5DFFDD497998CBEC0DD83819D
      3318E284D6BD5784D6483BE7F12ED2B86D70D7D5B7766AFDA738B7A2BC8015D5
      B47856706E5547919B3BD02A37A0A3C29D9346236EA484E068891BF0A236F4A7
      C98422AE7A3E8F37AFEE2385C7C9498405382CB92045D77B8C5B90C345DD3FA9
      5BE271C9084D51387D5C703ADF63BE88AC8DD7F8D8CB3770BEE5AB9FBFCB643A
      91CA435CFA9DDFFEF2DFE5115A7F781C2E80FA3CDEEB8DD518A86F1ADAB6C933
      E685DD87F97CC1643CE1E9A79EE2C1EE034E4F4EE9DA8EA11F383F3F67737393
      ADCD4D1EECEE71767626894631B0FBE001F7EEDEE5F2E5CB3CFFE28B3CFBCC33
      14EABEB2A33191BC8689925964FBAD25AE49F9649DDC1BB52230777DBA40422E
      597A6D4C915D0913E6A456C40434937F540A411657C8F0BC34BBAE080D329258
      B2FA85F433F85F7F73CB253025939240FEA11F18FA81B3D3193B6F9FF1A7FFEC
      824FBCFC4B9C9DEF71EF18CE3BF06E44E35E14E125644175443C5BE0AE8B4FEF
      9266064E718C15FEA3E73CC2A53551CC269C409DF567028E6B80B1FACB72F636
      405C9EAB89BFBA518B050993F0074EE07D324E50EFB973524322EFB1622ACDA9
      48D2BE2C45EB4D818C538BE27624EFF0712039595D8D4BE075047C5C012F0866
      881D7B676F72B638E4D6D67BF8933F718D675F5AE37FFC6FBEC2746503BFBE0E
      B0A24BC8FA025425A17F34DB2347009F78F9939F76CEF9B66D691B192C290325
      5BDA469E6BDB918CA042A07208D25FEED2F636E3C94404D0816F5AC23090486C
      6F6FB1BEBECE3048EF00EF3D6DD3329FCFB8FDCE6D5EFBF66B2CE673D6D7D759
      99AEE4860F5E1147E365CE9DA104EF5D460B19963E44D5A6258B513DBBC4F267
      44A008A0B6FED61433A5A8CA40C5334AE1CAA08A2292B469872CD0A088C19447
      50BE40FAEF95469A49053C77C9553460CD3B07EDDD370C81BEEB18868193A333
      4E7607FEEADF860F7DF057797070CEDD63980FD0B8098D7B0EEF363589A751EB
      1DF5B92B78E735B30FBC5BC5F97115DA03EFC638B726597ED90AB738572CBBCF
      48C02CBE53A2508D886BD545288D3BBC4327138F54F134382506BD6B84B07582
      08704991A6CBEFCF99887A1F9DF3C23338551E9AEF9F97815A7892EE9BDFAB49
      12243D63FB9E813E9C73B4D827F60D4F3EB1C5473FF1045FFEEC7D4E8F3ABEF1
      BBAFFE3D0A83F948B88047AE005E7EF9939FC63BEF1B9924DB340D6D3B623C16
      3740FED669B33A9B3E25E936BBE87B565656D9DEDAA2F10D21490521206E8177
      5CBE72999595A90CC774D0B432C43286C0EEEE2EDFF8FA37B87BF70EDE7BB6B7
      B7699B16DF48CCD7291F812F6E00BAB07C5E205018E6E2CFDBDDB231E6D625D7
      8CB5840E2F4605C41A4513FE4CC6192250084FF57716605506AA1442B22E3EA2
      108315BB24EBBAACAF1B09184521F461200C41607FD7737470063D7CEA6F1F73
      FDF22F73773FB1730A2141EBC1B9A7706EBB10740E51046CE1DD5575039CF201
      2B383F550BABAE9D9BE05855D7C1047724F05E3B0A8A304AFCDF55A9C04EDD06
      8C10047DCDAB00B6900941430664E86FE1B6C2126488B14CE7B8E56632B287E4
      9BCA7B24D291AA7550B8175353F29E8C359DD3734B84D8713CDBA5EB22973636
      F8FE4F5CE38DD78EF9E26FBEFE4F620C072C93817FA48AE0D123804FBCFC69EF
      BD6F1A991C9BAD7FDBE631D36DD30A21D878CD90B2115291AE5BD00F031B1BEB
      6C6C6C288B5AB4F8300C8CDA96AB572EB33299628D449BB6A5552B3F9BCD78F3
      8D37F9EA577F97C3E3237CD370E9D2B6E426785BC06AFDF56FAFD6DE16DDC55B
      5267F761825FF30151E7E4598F3C25FB62157A2BB507B56BA0D03F9139808025
      E40CD99D1045A0C841958815B9E4D7ABD97D2106C2207E7ED7F574DDC0D1DE31
      D376C1CFFF8D2FB23AFE22770F61F754C5C983E3128DBBA24CBD12792EE2D9C4
      B9ABE0922002509F7FA2D59CA8C0AFE199EAF54515C2582DB9A10349F575BEC9
      8841948D860031859C749F162E2885F2DB1E8BDFEE2BDFDD9080597ECB315842
      03F9BD6AE9E54ECBFB9309B5EC93005CC46A110A2D99905909F64AA3C7EE395F
      1C30EF3BD6275B7CFFC7AFBAAD1B57BFF7B7FFEFD77E378678F02EABEC21DAF9
      0F637B0C2EC0CB9F764DE35BB3F42AFCA37644D336DA2155093BE7B320E2A404
      37A4441806E6F3052925B6B636595D5D459862511A005DD733998CB9B4B5C5E6
      E60696D5D6342D8D97CF4E09F6F7F678F59BDFE4777EE70B3CD8D9A1693C5B5B
      5BB4A336A30263A0736EFA855B51FE348FD39867FB5D87D962A52C8AF537DE20
      5BEC3808EF9F04EE5B8D7986F531E4B05D4A9121BF1EB2C51772702027166514
      21C21F8681AEEB18FA9EDDFBC76CAD07FEEADFFC2C843BBC7300873381E2DE43
      E3B6D4FA3B85EA02FB1D1B38AEE17DACAED38A40775784DAB38663A4FE3E38D7
      A82B60CC7F4102126931E2D58376F9F1E61A3887140219D966F766D918385B3F
      F9790A09588520CBBD34974EC537F312AA209C2B642149F91F25A71571C83B07
      6C2458E122940B72969329AECE7977C8E9E298B15FE3FBBEFFFA8DAB4F5EFFE8
      3FFFBFDEFC7A1886BD6A79FD91A18047AF003EF9C94F3BEF7D3B52C8DFB6341A
      091899F0375E94811282609ADCE50121B278179CCF178CC7232E5FBAC4743AC9
      8AA31D49ABF141C78D6F6D6D72E9D2251AEF25EFDF7BDA565C8EA61138B7BFBF
      C7D7BFF6757EFBB77E93BB77EE905262636383F1785CC250EFA28797EF8EA5F9
      DA8B06C18DE5371EA016C842DE15F86F833663166C94E1370450FCFA41A3008A
      06A8DC85A59EFDEAFBC781AEEFE9161DFD3070FF9D432E6F477EEE173FC7627E
      9FDB07703A87C69BE5F778F7249E91587FDF540CFF6584CD57C20F137E83F21E
      EFD6F06EA44842E0B97793125DC1E1DD44FC7A8A0576B40AB7D5E25715808E12
      32F47975984FEF8B42A0700FB697096BB6FA1A31D0EE1EFA58EFAC850DB36228
      4AA18463EB15209D91CC19B06344D51C8988450EA4474162D19F70BA3862C42A
      DFFBD1EB576FBDE7D60FFEF63F7DFDB5A11FDE799725F687AA081E0F09E8BDAF
      A17F5BF9FD6D2BA140299154A2CEB477227302D6267A0891C562C1D96CC67432
      657B6B8BE9CA2ADE3B6CFE80B49F96B0D9FAFA3A57AF5C667565459B93484146
      ABEE47D3B638EF39D8DFE7EB5F7B85FFE7377E832F7EE94B1C1E1E3190D8DCDC
      A46D9ABC14B2A0ABA6B2EC3DFD1F61E81354C2BF34F9380F3A291102F3CF4568
      8D5054188F097828C2AD3C0156FA9B0243F6F99544D4894B290EF4FD40B79048
      CAFE8363D656E7FCDC2F7E81C5FC1E6F1FC059A7C2AFCCB6734FE1D9C2B9A8B0
      5B036FEE0ADEAD0912F0A8C0AE88E02979DAB835B1F498E5171EC05313701311
      740AF98772043E5B6AB1F82E57099A55970EBFF6E44561B74422A7A46026F332
      196890A03A1F2D2AB2632427B30E4C099828CB7DD7358912B9DAB4255396CE4A
      B351D4E7E45804E91BA0CAAE1FCE389E1F31726B7CF82357B7AF3D7DEDC39FF9
      D56F7F2986B06F4B0D231AFE10B7C7A2007CD32807D0D0B4EAF31BF1D7342A90
      CB3E2088828E56A7EFB45DB3FABD312616F319E7B339D3E9942D4D166A9A4610
      412B6E458A8961E8198D476C6EAC73E5CA65C6E3B1B61183B695F36A9B56DC80
      A6A15B2C78EBADB7F8E2EF7C815FFBB57FCA2B5FFF1A87C747D0346C6D6EA8C5
      B0A41283FD28D9A6162447EEAA7C809C04A4826F493F3A1A0DE5086294ECBCE5
      7D75020FB2C0CC5D48B5ABE0422112B57FFE3088F0F75DCFF1FE2993D18CBFFA
      373ECF62769FB70F60D61BD96772B58EE73AC6787B37D2049ECB38BFAACF59B8
      6F552DBEDA4137C53BCDFF77281168F9FDDAECC38D3515DC844F84D5638ABFC1
      12826A788FC27BB2A8B9422066E86FEF016B33625B21103579C95958D1E07FF1
      E54579D56E89B6A9B3EA4C13F8EAEF94B902238EA25A7F3BAE856BF57C52CB10
      CF39991FD2B8553EF4916B97AE3C79ED23BFF56B6F7C31C6B0A7A76CD95B7F68
      DBE3510046026A41D03211A821396F37D2650D0B2658C9626DEA47EB6FCDE29B
      771DF3F91CDF366C6D6EB1BEB9C1A8116136B7C3DC89210456A613B6B7B7D9DE
      DA64321ED1362D78F0BE65A46E423B3284D2707A7ACAEBAF7F9BCF7FF673FCEA
      FFF9CB7CF92B5FE6F6BDBB9C9D9FD3B62D2BD3693E590BF5C9E996A1A636FDD8
      62FE242ACB6E21C2A039005AB8A3996B8148B2019A390C58C37E491492C11983
      108A3130F4BDA654F71C1F9E1187537EF6173F4FB7D8E11D157E9FADABF9BECF
      23C93B9505678A73EB59A8E41EADA95575789F90B8FDAA08A04F625FDD44853B
      A9451F67252F64A124F16481CD61BCDAB2FB22FC8A08E539DBB724EA14C89E7D
      01CCAECBE6ABE78A6DCFEF410D0DE2C3672B9E146D24272E825EF3E20CD44352
      9234B2D1F3C9911F7C8E06093A14A4D28773CEE6878CDC261FFABEAB57D72F5D
      FAE067FFD95B9F4B311CEA414ABAE71FC2F6781580FAFF160D3001F33AB42157
      7F3932EC1741B7D25D797E293EEF0C32278610E8BA0EE71C1B1BEB6C6E6D311D
      8F691515348DB81F29C9441880E9CA0A9B9B1B5CDADA62753AC529123137A58E
      58B4ADA76947CC66E7DCB97D9B575E7985CF7CE637F8955FFD65BEFE8DAF726F
      6F47FACCEB0418E11F94F0ABA7D762BEBEC4FEC5C257FEBF8DD30A16F24BA464
      83355366F5D10CC14226AAF50F3238A3EF07168B8EB39319A7FB337EF6AFBF86
      4B6FF0F6019CF7D0A8E017257045A0BF17CBD5B806EFA6E0AE6849B715FD4CD5
      EF4F0AC34778B74163E5BD68329097945BE7ACCD97F9E76AE59D5744E1C08FB3
      AB21EE86088828198DC85488C1D8FA5AD02D7E4F2DD815A744AABB48392CEBCF
      D287E5BB143EFFC232C314842803B3FCE62AC8F16D1A934040AF035A7ADDD7E7
      280FB9D18CA71F669CCE8F98B69B7CE8FB2FDDC06D3CFFC5CFBCF179CAD8B03F
      3462F0B1CC24CF5B75450BD957F976F5AE38597021AA55F1B81868340F00EF48
      4133C5D40F1F86000C703E63E80746A396B5B575D6D637483170727ACA6C36A3
      EB7BFA7E60183A1D2629B5EFD3D5555637D62149C3D2D9F919F3F982F9629159
      F81874D6BDBA2141ADED8307BBDCDBD9E1B73EF31961E663647D638D6B37AE71
      E3C60D6EDEBCC5E5ED6D363636595FDB50EB4F8E74A40CEF6501590AAF117C75
      C8F1DD26DEE624A358427E5DD7B39875DC7BF3909FFB5B278CFD2B99F06B7D41
      ABE2618D914ABE481903124949ADBA2E6CC784C4042BC51554B09AF717B24E1A
      74CA309596945A752F1216C32F59794E660CA539096BBDAD2800A77D21A5AB54
      C28393EBE630F2AEB2DEA94078AB0500FB65D72B567F478C63724E3E2BE2F12E
      88C516F6380BBF33F723799C6FF141C2A20989884896A0A4F7279C2AC396E826
      78D7115DC0FB861447A4D4C9319DA76957980FA7DCDE7B9DE79AE7F8994FBDE7
      E3B75F3FFC1BBFF20FBFF05F02F72808C0B40BFC4B2A8347AE00AC87FAC35975
      FA7AF558C6322DBB3C4E33F5A2768D4D1E629485625D6C1D25D5D839082931C4
      00039CCD668CDA96E974CA952B578829D1771DA7A727CCE70BBA6EC1300C8410
      E907E90D1782288FE9F676269A66B373CEE77316F3390B1D4F252E48D029C1A1
      C0F22864DC1002EFBCFD0E6FBFF52636D25A32FE22379FBA49D378AE5CBFCACA
      64CAD6D606EB6B1B8CC66336D6D6716D35B032598AAFF9FC94C54CCA7C417607
      8640D7F5C430F0F66BBBFCD44F9F73F5F23FE3CE2E1C9E8BC54F176E874BB7F0
      690A7EA024D7AE02EBB8A4F5904E99FA256334C125C9B4136DDE2AD165C35B1B
      D5F6110BE38164F73D38BBC39B7B5F07124D83368C69B2116F80C66978564885
      7CBF9D190223ECCDDAAB4248E263E9F531940854507D4809EF1B5EB8F2FDAC8E
      AF92E875E6418353D28E246B4A54A2282287D4A6E0C1A756217E15668C0D326F
      5050A6A72131C2B95E4F53DAABD3685BF5E868DC84D3C53E6FEF7B9EB9FA2C7F
      EDEF7CE8DF7CFD9B3B6FBCFA9577FE3B84693457A0E75F52F8E17123806A3382
      AC7A06F1FDB407A0AB9E4E68924E830B41C83D07D21E4C0454D2424B918F1146
      4923075D2F107AD48E984E56585F5F976CB830707A7CCCF962C162BE60088121
      E804A3414A634308B4A3315B93097E7B0B80C562CEA25BD02D7ABA7E413F844C
      BC59214E0C91984615CB1F333AD8DFDB23C6C8BDBB7754310C14A248F6BD72ED
      129098AE4C58599D12886C6F5FC623ACBF6F3CEB6B6BB91168D78BBFDFCDE6C4
      087B7767FCB11F9EF3FEEFFE75EEEEC1CEA9B0FD54C651E47A0D580537909086
      A86219B7644A8B0AB7634A4ABAB84924B78263B4D4802317C520B5F562C56386
      F3729C48EB57982D8EF9DABDDFC0394FEB3CE3D6D36879BFC7D13A876F04B437
      8DA47B1BF8F7CE8272E22EC819E48A819C10866215E982948843E98314A208ED
      33973E44E365B849461058FD41116EAF83DA8C20F478E5791CDEB5E0A3D68D80
      8B1EAFA5C7C92549590E13A29B23E5C41E1F5A1251AE971BE15DE4F0F43E8D6F
      79FADA13FCC7FFF5C73FF59FFE955F7D73E79DBD7FCC725460E05F9217786C0A
      A0E4C953045F99FD849137E5FB388550CB308E6C9113497300C4328902B0B09E
      93488373D285C8D75A5CE6EDF9D4309A4C988ED6D8DCDAA29FCF59F43DA76767
      CC67E72C160B21D18264CFC510E9071B6D16699A96D5D596B5D5242695C4A2EB
      34737141A7B3ECCDB70F21688EBEC6F66365B509C438D298BE85FF122727A7C4
      3470744C0E09C26B582E811152390F204442488421303BEDF8E0075EE4477FFC
      15F68F061E9C3E7C4F0CFEE3B6457E8D0F20425A073FC6630349ACF986597669
      E621573522F5FD23B951C9E1FC18EBE5E732E1A737D28D808695F10AB72E5DA5
      F542BC8E5A87F7686D812F6149ADD1501C804FFA38B3FE2D16874F0859675119
      F0EA489584A9A46E63409AA08C9BA926F9D82704484ECA8FCD952121DD8B6504
      B953CEC1B948E38CDDD71A04242D5DC27E9EE81C3EC9DF3E8D895E3A0EE13D2E
      B6488155125EC547768F6F336E26BCF7FD37D67EFE3FF9D8DFFA2F7EF11FBF0E
      E977E5C4321AC83CF91F440E1F87027059F8EBEDC27316EA5BDE874CFE3CF474
      1529305639E71158CF81A6D13E042E87055D63A5C2806F695C4BD33A26E3099B
      DE71E5EA35BAC59CF96241B798737C7A4A379F335FCCE9868130C85CFA7EE833
      771086408C03DE3956A613569A490E47F5A167E83BFAA1A71F3A796F0C84D8E7
      1060560269C8C25C32FAB47F5F0EF5894B6064204EA6F14A4D7FC4F7032E39D6
      A62BFC854F7D9BF3B33BDC3B82214A928F5D3FBB708E5548D2B78FAC703DB80D
      5DF8080260A57A6704B7A6FEBF0A1D8DBE3FAA808B1B80AB587A97C8A5BB24AD
      A89302ADC6397C8486466B355064A799A1F9943DDE379A9E0C39C9878AF1CF44
      5E82686EA5C34298116903E652227890B4635F9920512E290D85E033C54293F9
      1059BF1A9148C69D78253D23CE0DE03C5EDB918B12897846D29EDC6965255E50
      41E6623AEE1FBECD74B4C2CB3F71F53D5FF9CB1FFD6BFFC7FFF4B9FF0CB8CFB2
      F50FFC01B7C7E7023897053E55CAAB34D1481266A1FC9D2A1D572B8125046B82
      5F8D77F6BEA9FA106A1312EB446455899A80D47A876F5ABCE522E058595D612B
      4A08AE1B7A16F339B3D939B3F319A76727F47DC77CB160D177C4A1A70F8118C4
      9D883132C45E1443921EF438C77832663219E71E8378E8FB8E9844990C49D085
      288441E3FEA204221602B43A01F5FDB5A187B9394D3F3038CFD9FE829FFB0F36
      58997C91B71E48496FABA47974D0645DEBC05D22394F22A8DC24122B22C4367A
      8C8986C2444924A638DAFCDD5C6A55C61356BCA3A251A18508492CBFDC503B09
      0B0B26926F6452B49367BDA42502A92412791138B1ED3E0B90ACA9C6960B993F
      F1E2D2A4D828B017A18BBA1E7DB2BC00A904347253E2FA5EF562215A05ED4819
      53D0A1284ED7B74B1E18D40550CBEED445A021E863A2C3BB31D1CD64DFD4E262
      10772B4AF5641FCEB9BDF706EF19BDC0BFFDD7DFF7935FFDDCDDDF7DED776FFF
      0F2CA3803F3021F8D83980BA6F7E9D45472A8A21E97E39A186945F33214FEFF2
      9D257FDC65656168C06B3FC2A66D6847631AEF18B52DBE1D316A3C5E43916DD3
      E0143138C0A5C4344D882B2BA4ED6D11EEA1E77C3E67BE98D12D3A4ECF4F999D
      9FB358CC58F43D7DBF50453030C4813EF4B9BC794801FA8190222176F846FAC4
      B5E391583E2796DD9B927002FD8730609981210ED9750869202608A167E806E6
      781627911FFEE475DEFFC1DFE4DE2E1CCD54F7E60B5B08C094A6C03A92CB4EE6
      D1701B429669C65D72233C5163D75AD0A3165C219AF23689A424A1D4E18FD465
      8B6251333FA0B63A795223C771197E03C9898042F6F94D480D0C88CB61F9F812
      552838203703D3EBD8E4CEE2D2E341E547151FC94EDFE7F597E127A6142C1CA9
      BFF178ED271ED55D7596C894829C87B366A6727DBDA28AE894A04C123190AFD4
      288208A07513A78B43EEEDEFF0F4AD27F885BFF3D19FFDCF7FFEE08B6727E7BF
      2D372C2B014301BF2F25F0E8A300763963298AB1E7AD1557CA63D28ABF6FCAA1
      0CEEA89402805DF487FAABBB4AF02D25D4658250045D1181A20167317F73191A
      4F13637D4619AEA73465757555C36D1231E8FA8EC562CEB9CEB59FCDCE99CDCF
      98757386D0D30D3D5D3723848121F40C294AD7DDD0119320864412244124F642
      F4466DC62FC35104FE372321961A12233722C4C8D037B8D8C374C4DC3B7EECDF
      788BC3A373EE1FCB4881A6A9AF4E59DA8ECBE5B22BA99A58C3A9F527455C9A62
      9A410461C2F29B94C822E1B2C0A7F29E9434B5D6388048D2BE00207D1E1ACB44
      42DA871B5968672CE141B99F2288560968E8C20A8BCB37D45620583C02177129
      D0E019F2A11B526331045364F6B72A03B5DAB20C1DE6BE381C29596A6F834F9A
      866D6E894600C4E519F407B90EAE56102DB0D06B652A2C826B697C60EFF40E2B
      7BAB7CEF0F5EBEF2AFFEF4077EF67FFFEF3FF72A22F43D9687FC0770051E0B02
      A805370B7E25E096C86237B11E936529B4B27739DE12075059FDBCB9F29AD776
      60CE796D022202EFBC93D4E1AA4189A42C2BF35C1D336A62929D7354E18F2932
      8D53C2EA2ADB16838F81100616DD8C79B7A0EBE6F4A1673E3FE76C764A3774F4
      BD108521C97E210E62DD89843848183349CE418C033179CD13087AC793940A6B
      6D7F370CDC7FEB843FFB171734CDABDCDE877E10D63FE79CB84AD69334DE4C32
      6D55E5D5011BD8041D11EE9158BC1449BE55E560B1F8CAEFA715FF9828429467
      FB455C921EFDCE47ACC5B7AD069FBCC6FE15725BDF7CEBD4ABF7CD6A0DC82DC0
      0C2F1457C2168453A5E4B35B20DF3A794F8A5105ADC1C5888F354FA17474CE53
      707A2E66FD25BFC0393B372F39019613E1BC1E1BC0E3FC0041DC22673EBF73A0
      C347CAB51292703085928C891831A419F78FEFB0B63AE5CFFDC2B37FE20BBF71
      FBA7DEF8DADDFF0551003512F8FF2A0260C9EA67836ED61F137485BD542E404E
      A9D532DAA503DB81DC92B0BFAB32B0D77C71111C258A90FB02186760A414857B
      30249233F6A2405CC9078859E8ED718C410643EAE31084F41BA2840D8738D075
      33FAD01363A40F3DDD3067D1CD19C2827EE8E9420FB1A38FBDD401A440D7CD94
      CD0E04CDF46B5CCF303BE7F917D6F8C0875FE1FE03383A974CBFA468D3DB25D3
      3F9CDBC03151CB8D228C75C0E07E023F423AE428CB9D84DC1361C58EAAF740BA
      FECA078CF2DD4FB46AE94C0CE5910894B0F8A2167C7E2DA98DF749AC7C4A0E6B
      F155D7025A1AB0704716DFB40425A778C218025512DECBA8B01888CED3F856DF
      AF8E49F666CCC078920BD9E2672ACB092A13E450770F6A90A94E0192C723905F
      AE810ABEB93C1955084AF01E62940C2D4722794F935ACE17C7DCDB7FC0334F5C
      773FFD8B1FF84BFFD5DF7CF0CFE330BC42510275A2D0EFB93DC63060F1AD6AE2
      4F845F7AB0C53C2FAD2601EBEF94248F23DBB177FD24E03B2B036B2365E144E7
      DBEC22782F3D0A9BA6A171E4F4D77CE64B4AC05C8256043C4642684AC6608CF4
      43479322C3D0D1782FA46090C53221321E8FC9FDF9343F20A49E2126D2B020A4
      200AC201491082775E8A7C42CFECFC94D3B339DDA2E36BF7DFE2C7FEC21B9C9D
      1DF1E0A45C22996C44910F27E247DA02170C742396720DE75211D4D4E499841A
      99A73449F71960DBB45E39B2FAE53997A3E2D693A4DD96633AA22D5B53B4384A
      C350B1EA12F377C4D42CA13230516F48F635A24C1472F909B3EB6265A266021A
      0AC81FED9228BBDA9866015523638A42D189850DA545802930FBA1DA47FD7C13
      FA3C69A4C1D1EBA125A7C0F800949B909E0A91FDD3076C1E6DF043FFCAE6333F
      F0279EFF73BFF52BDFFCBB88023057E0F74508FADFEBC53F8ACDE2FC85FC43E1
      7D2DFC46F869B14BB43E7A490B6890F76237B31CFCF7837B969581AB9ED7DCF5
      AA8370EE1DA8CAC0B884DCBDA86D19D9CF689C7FC6171E8F472326E309A3D198
      C97842DB8E7235E4682461C246BB1747CCC51834C73F909A82485AED57386A6C
      4886238484F713BC6B39D83DE7999776D9DCFE060F8E60A12D26975567FD5B42
      7109C976456D30694C2974192BB8B27097B4F08F5EC4A40000200049444154B2
      105BD29C00F2F1D46D330BEFA2EE2356D938F4521D27A457A3703FBA24F2A77C
      40F29296EB924619921603258FB4F4948CA1E41CC95BAE81CB4960961590AB29
      B5964403F480C345A9D54F95E0EAE52D0622AF18CB4B31BEA26019DB27AB0045
      03A2ECA074FC825C8EE3623E3E24EDA064F50DE553A3BA4043ECD839DC0506FE
      DC2F3CFF532B6BAB1F41A0D6447F37D48BFB3B6C8F1C01C4182334BE087D2983
      356230A6888B3EABA7AC185449D4C91BA227123C44FED95616D9BB5E0EF5759D
      2B96E921D460CA00F25C00BBA9B6C974591180E83D318A7F9752A3493EE21FFB
      D48830370D436868C2403F74383711E22E244274340EA2869D52901E7F431C08
      519040D088420A03DD62211590B305E767E7BCF5E69BFCCCBFFF4D8E4F87DCD2
      CB5C27FB76860244083631E6DCAB0B90D254A1AEBE234946A614B3785C1A9334
      41461A7CA836776355CCC2B68B47209C80CFC2AF7902FAD82741129144F4DA87
      400DAFF30E5A132775164C50BC15EED4909F0CF5ED9B8B9E4819593429212320
      92B8451161E28D6FD3A338F5F18BE674D567C5AC3C9C7A3D067292E52E47530C
      9AAA8E2B0DA41D4806A51096D1C9CC019CC7F9245C01255352BEFFA067D6E07D
      E078B6C7DEE12AEFFBF0E6A5977FEAC53FFFCBFFEB97BF8A58FF8EE20AD40BFB
      A1ED912380A1EFF7CB42CC608C52029BF2486E2BEFCDA8A066FDEB158D3D76E5
      E1D2E67E0F8FA882A44BEDA32E680B251AEB50A23D2E08A1A0064308F2BBD5CC
      B691B63B9349B3E3D198513B966E48F67834663A5E61349E326A5BC6A331BE6D
      A4F2D09B0BA2E79CA4E351177A51028B39F7EEECF1BEEF3B65B2729707C71074
      9DE6CB962E5C0AB5A0A5FEDD20EF585F574176259C577C6B3B523D79C95C24ED
      769C6BE45D75028E524BBFBC0473496E32ABE914FA9A8DAD7776903C2E259AA4
      9386F57ED8FA10D4AE3EB737AB2DEACEE21039AE5F451FF227551F99EC44EC05
      970A0A50412FCBD365E3927D2F75938A5CEA8D7988A3B2332A79DAA9DE9F24C5
      5029B27BBC4BD72DF8899F79F247D7B7D73EAA374EE6A7FF3EE4FB912B004100
      B2090955843B462DF9D5D4D6142329980B60F5F355134D73251EDAD285BF12CB
      6B272FD7DFE37DEE5D9541E9F357CA908BE03705CAD739071672F48DF6231CD1
      F846AC9F47DC8866A4BFA55C79D4B4B4ED98B61D33198D68DA11D2464D14CAC8
      8B02699B164F4B881087C0D1E1111FFEE16F717034703C63D95DB2F2F364501F
      89E5A735CD24949B92D298A4A3B30189CF27EBBBA0093C3929283BDB79EC76D1
      C06AF1D577963CF8EA3A3AB17FA55D394568D58B269AAEC8AD3B54BD786272B2
      26A217C43838F58093EAA7848B88258E3AD22B8AD2207839762CC21615CEBB7C
      F69ABF5056048A41649F4C169A8A2B482483F96ADDD97A2A82EC2AC56B8A014A
      6831E5E319EF612A0B7505CEBB63760F8E78EE7DCDDA27FEB5F7FC59609B3F80
      1BF0381080DEE48AFC3381CF2E013A3DA7FC60596F913CD577190C5426AEDABE
      B390A78711C1D27B975F5C6E36F930423085604AC02FA18226BB11A61C643A51
      4110B903B17719358CB43B32DEE37D9BFB268CDB11BE912E39A95C008EF6CF78
      F143278CDA77D83D824113CD6C9F2AED02909C005853281FB25A8C2A9428FB9F
      18E99BA3DACEB62036F5AD45BBB4EA2244CC65C8093639E450709F0C5CA99585
      5943E52310518AD18B82CB9C421135B3AAB96CCAAB62A9C69429C6C9763D2599
      F3179D572BDB20A53C129234D14F5A43E0F2A79A2B5963575491A50242975C86
      A54544CE2FC86B4CEB582C82A1EF1334A1E4A5AB5C99CAADB175B77772C06C76
      CA8FFFCCD33F325D9D7E104101634AC1C67754028F9E04244D42D05E773116CB
      935140542EA0EA9B979F4F7A9B0B61685C0290B984BCDAFF056722D7F23B298C
      E5E39892A91147AD084A78F04278B27AAD2421593AF228A302FB6D9ADD8E5D5E
      F3D5FB5AEDB4EB70A991B1DD0176778EF99E1FF836C7A770322B5FCF2CBE9D79
      E6B53D6AED45B0514BEBDC149B702C021E54B01339069E354AF1EBF580CB5733
      5B6E139A0263E57135A63C25623E39B77CAE7205C9419FEA1E65D59247359995
      1625A66D64D01420F05AFF976C3D457D8F5535A6BC3E8AE85F743F976EB0FEBE
      B0E652AA427B64DAC0604126429DBC57AE520457D28F93A20043184B97571BA1
      CCFA738E4E663CF15C5CF9E19F7CE14F016B2CBB0105AA5CD81EB902689A6665
      3E9BE52E37721FB4838D2A06E964531A7FDA604D71036C7F530249B2CBDEE5B3
      2EAC93FC79F50EB51B91AA37D9B10D962E1DB772032E6EA51F5DD1F4A2A88A72
      49C9C09E5A3CAF16CB1577C2296A10F8E740FBE439E7ABCA3FE97A1462E270EF
      949BCFEDB2B6FE80BD6329F65912FE54D66DD691C193FB55E94091647176A2A6
      B09A6532516C8B12CE17B6E2055211A2A4D65F96722CD7C2144656E076E115F6
      67B7D9A06E51A2F9BA27E9B4ABAA5F8B854C15485725ADA953C13295A0563D25
      AC21C972CD40CAB601B404788910D0BF731D84ED5FE42CEB075792D31426E8DB
      AC48489FA8179E7E1F5C798FB80AA21CB2FDB71BAAEFDC3B3D24C68E97FFCCF5
      8F4F5757BE8B1211F83DB98047AE00C0B58B6E916F7CCCF05F205ED0441AF3F9
      851F803C66BB7211CC5FFC17D9FA77DB3222AD7CB8FC582FAEA985949105E5F5
      A563A50BAF2FA73997B15166DDA54EE13B1994E20B9A6230721272382A3A6D8F
      1E8843646FE7800FFCE01D4E4E7B8ECFC9D0DF1440B4C7B128A0C494C44804DA
      A91B9056CC4E8A883BAFCF0792BA1C99284C361D27096760163495462E511FA7
      0CDF2B85EB8A75CE16D7A13EBBBA28115294C8B9F8FC48FE4074797DE463EA85
      B43ABCBA68A7A82CDDC9EBFDAE5B76195FA00226855735DCB7CFA87802679F51
      C2EE4EDF5F07E245C65511A962B0EB6446269941C8AB4194A47CBE65592A1270
      A69E2453F07C31E7E0E88C973E3CBAF6D2F75EFD24D2BDC5B8801222B9B03D72
      05E0BD5C84D97C962D3E19F657021F4B5F3B8B08945AF7D25C93EA02D606FE3B
      29856C0181923AADAFBC1B077041F0EB1F7BEEA1CF480F9FC532ED98B2F1B7F2
      96873BDD1AB42E845DF9CE494A888740DF0D2CE60BDCE488CD2B77383C816E90
      8F30CB6F5F2DA750941599DD84DCB73E258A0D4B190D48544905CF845CAF61FE
      4E240ABB9F969FCF8FA35A46131A3B5ECA32985DBC581118D4EE801D2748A354
      63005CAC6E971CDF1C0C3B0FA7EFC34519C9ED0C9124494DF6E55332E1F69D5C
      E86C8513B56B63EF58A603CB1531D7030C8564B591853AAB0FBD41A9BA0EA22B
      EDB364EDC4387074768AF30B3EFEA79FFE51E02AC203D464E0435FE4912B80B6
      1D0D8D779C1C1FAB822B8333A28DBEB2765AAAE173734B4304319162E98397A1
      FAEFB5A5FA81DCB0AC38F2AFA2E5E5DE1617E022D678C8EADB4F8E52903F4304
      CE14955943B30F6AE6F24914AB559482DE3D752D12404CD2982426EEDFDEE7D9
      EF799BBE5F707046511A95C0670E207F37478A6BEA219B22752437AEB81915D3
      4A91C8304C2D6C719AE1975CFEEE31257571C59DB0AEC5D87747F627BFCF445E
      FF4D59BC814420114CDEE5538949D04FE6D35D246AC7E4E410B1771A71C86DCB
      B5F65EE3ED55A4B024E838B03AB412BE34B7A6566B45A19533B77DEBE6DF55CA
      53AA8F57E882945CB907590DF87CCC942AA5AAADD6927544C65095B88EC7B333
      CECEE67CE0A393E76F3D77ED0710E13732F05D65FD912A809452B3BAB6DA35ED
      88041C1D1E558BCCFCFC440A911892E6BB97AEB846069A46CCC2558E2F372055
      7FBFEB663A37BFB3F8FC59F0CB62CC4A20993B5014C0D28FBA2FE598B6204C00
      F24B4BCB060CA63F4C202E291D139690B4235160E87A0E0F7778FE03BB1C1D45
      E67D314C31098C3601CE8FEDBAB956CF9BF2264B994D89C8184B224840724D3E
      67EB6A0CBA20B35B60C8C5B81989E35DB4F8A6F896E0B52A669C2B2145948DCF
      8659ECBDDD3C1BB39E1B76A5A0EE435D225FEA6344642ADF3C97232B7A702557
      C0C42BF31F35BA49CB563FD747506C79546DBB643E12AA7C2AA89F6AC5923510
      798DDAADC99C428D082C5A2175250727A75C7DD28FBEEBA39B7F1CA9ED3614F0
      AE6EC0A34600D3B6695A19C9D5727272CC7C3EAF7CFD58C27F311042D42EBBB2
      E0433D458724592EBA3DC4BEA7EA41B6E0B182B42CDD946A57807CE155DA2F28
      93CA6A99857B17F6BF3AB97CE3627EBF7DAE2D9CB874FF2154505D76568FA734
      0D19064E8FCFD97AE21CDFDCE768A6A13F8AB09BDCD4825FB894A24823D23C35
      23AACAB7B6FF9CB62D9705D964148629448B1624A1BB6D5147B5F425DE6F3F40
      AA607B82181231989A90DA00E7E4FC434AFABD2C42A09F10C18708210A38D12F
      1F432085C81092B4460B8910E4335248B82879022E24082EA3FF58DD6F530335
      D96C6BC6F6C80B272BDE923B50D69F741DCA569DEA66A0AE4942AE61FEDC52FC
      26EFABB919979164096FC2E9F98CF9EC8C1FFAF1A73FE67CFB0C62FDEBB1C94B
      DBA356004DB75834A376242DB99A96070F7618B4DFBD4CD0AD72029692848415
      8A064F35973BDFAC54C4CBB67C9DF3DF26FC2E2F6C5B4476C933D248A6C1ED86
      A7B250413F73395479B142B028887232E5795B386639E51C6226D22AD9B72591
      04298521E49FDD9D036E3CF7268B0E49FCA1127ED54B750250F959CB880B13F8
      B45A04DEC9F5B2734D8C14DA4A711320D03B2BD7502DE8D2A2AC2847BBD215B1
      95DDA17227ECF32497478E17F45E940E45A9AC917CEF6CCE42C0867258CA90A9
      3887CDE52BCF2502CE275C15C293CA44B22B53CEDFDA8A444D6F1EF227D8F72E
      5ABC68EF822AA156A845D0F5DEBA9A3C76F955EBC5B0A46CA27D739715B0738E
      F36ECEF9ACE3C917C3F55BEFD9FA1E8408B4EAAC8750C0A35600FDC1E1E16865
      7545B2D8DA8621441EECDC970880F9FD21E67C80184A9BAB7CF1CC3A41B5E874
      5BB2D4A9B2A2A97A2E2DCB5E5622A9BA01E4BF6DF2D092B063425CB60879DFF2
      7E79A52883628A2D61CD2C849DA5153E65989CF4554548439089467D3F707CB2
      CFAD170E393816F2CFD6869D5AB4BFE345C5D0E4316BD945B0105F4AA4E849C9
      67ED91D46FB7F977E59A3565114BE1B07E7FB3FAA24C4CD144B3FE96DDE9CA75
      CFE7E85275CC62692D8201105D094C4A4A7ECA9585D109592C5D92CA5A29C459
      491D8A2E9153A032A3AFFBD95A70E51CAC72319992CE496A4590658DD65C4F51
      53B894C96B5B2865891AA2B185594555F2EBA6404DE71802907D428A1C9D9DB1
      7E093EF2C95B2F23CD1BCB28E5C7AC00BA6108696D75AD6F47AD54C4B50DC727
      27ECEFED6BDA6F490336CD6F25B5212FD6545C0696854E2EA0DDC4B2D5FAFDDD
      5EC89A1C13A25A43531629E566C9AFA2248AE288795F23D3C8420C19FEBA589F
      425E4CD59954D579B285A8DD7E7B81FFD3ADFBB8D111C7E71043D17517D37E45
      399935225BF1983F43AF5B346BA2829ECFB6FE57C9BB5804D8CEDB215AA62852
      531AD575CC57D160B5EDA7D73238A479A7C07D81F5E20E0CF5358DA822490CC9
      2D454BEC1E943B18F36F97D182BDC1C281F53A5956CA65A194FB2C28A6BE5F05
      29447BFF0584589F5339878BC75303A57F2717ABCFACB32797CFD7A5848B8ED3
      D98C183A5EF89ED10BA3F1F84944F8DF3535F8512B80E8BD67369F35D3C95472
      DF47520C737272CCCEEEAEFA7925FC974221DDCC0296C2A1628597AD71BAF0B1
      6675E571D9559E8CA9CAC7C8FBCB05CD10D96E5C4D42A67A29539EB373BA98AB
      A0C2BCBCA02E9E71513C7AC9AA3591B4DBAF0C2ED9DF3DE2FA4B0B66B39ED942
      2C614DFA855A0944F3A34D0140547890DB91C798052A4453BC6A6DA2CBD720EA
      97CD03482A9F5EF2FD158A57CF45ED5295EF9B3345B8FC5F4C0ED7C80D917480
      04AE127ABB58AAAC305AA22A1673AAA49CC6C81389E80462470783D31E8339C9
      C8B2EC2B64978A0B6144A6A1B19489C5A4DFA3422B866888259A52298A8C10B2
      72A41C3345556276342F558AC9929163B6FE762C6A590092876EE8393999F1C2
      07AF3CB37979ED7D1405F0100FF0481580732E79EFD9DFDDF397B6B7E36432D6
      3AFA11C310383B39E1FEFDFBB2601ECA03A8F800B56A59321E1278BB89C5E2E9
      B32AFC9535AFFE3681CFC3465339962D8CA448E4218BB0646D6C5F23BA8A46AF
      1758B2997F56EFA0FB2E7D35E48E5976640891300C0CFDC0E9E9215B57DF6036
      934EBF54103FD8E35459FE25C5E0CA7344621C236DC66C815A914E2FD6D8DA62
      D93D40893E7D7F718D2E58B9EC67D5391C813A97631946476270849848A1B2B6
      89224C1AB68B0E82AB3E17BBAE26106909F416C55A22F372A34DB9692CD025CA
      90D64861F5C9DF25A7A567C5593DA67C7FFD80CC2925527E6F34A5905D225479
      966B41F5DDE4BDB646AAACC3043667D0017D18389F2F58DD3A774FBDB4FA22E2
      06D49353B3DC3FFA4C40E70831D2F73DABABAB8C276346A3914CDF6D5B76771E
      F0D6DBB72B6B848ED87A97AC2CDDB2ADD43262796E79DF7C4B4C106B48F61044
      5744906AA5531D2DF72D58561839EC9734A701B240D733FDECB9250D95D427CE
      4A2A64BB1A95848A21E6C9448BBE23B467AC6E9E727AAE161E13947CC8E2F7DB
      E308D27D76ACCA4739011A5D4451DC802A592766B2AF042A8BAA43C8593BCF14
      A88B7FEC184B5630731B85D8B27D1C62CDB50F8A285C941B4F49A20495019023
      1609CFD7C1D9B52B8A5BEF6CA588F5D3156DE4EF93E1B63DA361C464E76EABAE
      909BA604736291453B927D5AB1D80FBD2787258BA1101766E9A4F4A1A418C9BD
      ABEB236B59709C2F1640C7F77EE2C9EF07B6204F6AA9BB913CFA8620DE4BC1C8
      CEEEAE7FF185E763DFF5DEC8A8AEEBB872F50A77EFDD67187ADEF39EE7F2A49F
      A2B88DC1974D7A5896D78B5507FB9EB5352DBA232DED13919EF0D90FB5BF4D59
      501DD839422A7569CEB2B5A8179B3E670BB5523289E297DBE2AFCF880C97AB33
      4C30C48161880C43607E3EC74F77713E71362FC29E8D9BFDF692DC62CB150731
      5645AEDAD4272AE435C2D1C744F2667506F07A1D5C2BD7260669C8A117D4EB55
      8C384883AE32690A2AB0B815380BF8249F6F357FC914461262D4BBA42D37AC39
      4952565EAAE5C2A0138415BE7BAF8ADD8365F7679CAB7144E71356F790B36D8D
      3C4434CAF27FC65B980B5AA207592519D42765818F3AFF2129DA89C9DCA4B24F
      6D8020699E4BAD346AFC5019A90AD914772C2E233CC0E139EF168418B97C2BDD
      00B70DE91EA53AD0DB227B0CA9C0D27833C6C8C1C181BF74F932E3B1A080F178
      CC7C31E7D6AD1B1C1E1EF1EA37BF45370CCA09A4EC9F16AB1DF3CAAFE3B64B5B
      869066594D28E5B1918B17857589E937B89E963981A43EB235022D61CBC2DC17
      781CF34FB624E65F63E8A1DCC872FA7919A8651C483171B077C295A77798CD3B
      E65DC5F4D7565F2D7E08954B507301153228E5D772AEA5190BD8082D51D4014B
      D237A65D145AF99EE6BE19BF9E231A4985A2B2A6B5F064C118C88C7FEEB4530B
      9BEDE7CAFBE51EC9BE81247D14ABB472068821157F88587D27327F224254845F
      905919E55E0B5FB99F26F066E5ABFB4D717D2C53B284892B37C0D65BD47333F1
      3794531BA3BC268AC1C948431F0FC3C0F959C7CD67FC951BCF5DFE2E74B62A17
      AA031F4735A0B4794A91D393535656A6717B6B8BF16422AE40DBE280A79EB8C5
      D9EC9CAFBFF2354E4E4E3314CC8B140356B22D0BBE097B6DECAB85921751C9E5
      B263E48B5C31D902AD9705422EB48664F20DB7856E445954AB16F3710C29583B
      EF68C7030A3C2EE76AA49054472686A12784C8F1F131DBB7E0F41C161A82AF85
      3A2B83FA397BBEFADC5A6994C564D74BAE770E8755AE58240A3248C59F2FF846
      1775ACC270A970E3390FA07207CC9A99158B7ABD042929EC37DD93CAFD330F3D
      90F2BAB07B693580AA86F37A48D5DF26092E5DA881C84AA052C059D094B3714A
      DC9972304B5F29031374AA7D96DC03532279F5C5B2BEF2E70AB493FB52B98986
      8CCAB2CF5B4C89B3F99CF5CB93D1B527575F643921E8F17100D628C339219C76
      EFEFF8AB57AEA4CB972FB3B1B9C1DADA1ACE79DA51CB53B76E12816FBDF66DDE
      79FB6D621511C89A9D0A4AE78477D9F242AE6EB7DC50CB45CF2BBFD2DCA63962
      510495F57F480B67A450CE2BD6AF65CBBEACCD8D6F30CB98F7A15208F571A254
      FE8520D388BAFE88F1EA1EF38564FF2DF9F9B532A8144130E10F29A3A95C7599
      8CBBD0EF1ACDDF4E04AA7A8DA5C52BE849A06E5C4201F6BAD308401967260B38
      6894807C5C81D4A6A996AEB7299C2C64B25981580E1763880DE3CCB3DDB69F80
      ED5FDC3051843921B8B2CE913C8435598251B1F6394AA2D740DE23B03FDAA719
      895DA19F82100D19E867864489AAC83D286B79D9706503780101D8FA0C3131EF
      7A9AF19C8D4BDD151E26021F0F02B09659BE918F0E29B27F78E06E5EBF9E36D6
      D7998E274CA6138610188F27DCBC7E83F1A8E5E0F0886F7EE39BCC66B302C151
      E8AC9B697FA917A07ADEFE15AC57D879BD90B1086EE100A8B4B009B8F62CD0CF
      CA0B3DD72A908F6D702FA44A01550252C2377AC34C8DC5120E8A88F51565A70B
      2C06E6B339EDFA9CE48E597405BA9AE02F4502A241FCEAB7ED63AE81094594EF
      9D6B302A5720A642F4D5C2694B312A1A2AF577F65FC8E150570956411B955B94
      820AA82284982407A08FF27DEC7E65854D118648565A6988244D1DB7DC914052
      7F9F0CAFCB8590EF1E4C5B72C1553305A8025E2204091BD62AF7DA5E0B59291A
      0F50BB5792411972CE4BACAE676E31AFC7B763D83A2D46C814B7E296CAA6D9D2
      EFFA40B798F1D2F75D7DC1B9F60AD67BFC7122001BDC6963B900BAAEE7E8F0D0
      DDB87133ADAEAD31198F998CC7F4C3C0C6FA1A4F3C718BF178448C916FBFF61A
      3B3B3B8450F9FDF95B571AD3C4BEA0BABC5CEB344B4309919889205B10766354
      022B85512D60FB5413F4648F553965641149C9E59E87A2BD65B1572747ADCEEC
      CC92EE370C911022F3D98266BD2346580CD58D8F0FC3FF484101A6242C072097
      CB44A4F6220D99C7B07C819452B64CD972C54076052ABF375B4F5BBC992328D6
      3026CB0908759C43148556F065C69F92FC6595DBF61D869418A8DDC198853B52
      DD1B7D7F4A2EA7170B97E2442106CBC834D74B914B3EA6F9E97212C5AFB71E09
      850FB1DC87F29DCBB558720996947FFD7A4145390BD0567265F56D9997D597CA
      9ACBEB51C2815D17B8FAD4CA13CDC86F537880CC013CF22840EEACDB34346D8B
      77127A5A0C3D5DB7704F3E718BBBF7EE339BCDF0BE63DE2D984E263CF7ECB3BC
      73E70E5DD7B3BBBBC7FEDE3E376FDE64FBCAE5A53CEE7AAB9174B97076E1292E
      84FD6D96C4473CC535483110BD8C8E725E535C63E9136F87CEC5ADAA9DD11B9B
      43510AF9F2CD54FFDAFCE4805942F262CEE7950BA3027DD7E327A70C918C0082
      064B7C248FD2CBBAC5A223BE9CABF7C95C6FBC26DE1005983BDF484E44941CF9
      E8A31602D9843D5DC471A4AF017EC0E71EFDBABFF5E34FF2E37C20E9B00D19FC
      26D3787C72055920014981C4A2A86303107111829316E48D0D2A250A4AD03C85
      04D09499BE80B4FB148D4B7266F502B9E5A7290692845A6361EF4DA833699805
      55E7364685FD51FFA620B5A870DE5E4BC850D8403946515E35BA0A4589193A48
      C5D089E2B5E7CAFA5E22AE1DF421D00F81E9C6B0E65C5A67390AF0781480F5D5
      F74EE6F035DECBCD4C89D9F98CF178CC534F3EC1BDFB3B9C9F9FD3F43D7DDFD3
      369EF73CFB1CEFDCB9CD7C3E270C91DB77EFB0BBB7CF53CF3CC9DADABAB493AA
      E021140B6FD643AE90A107B9908D124B06F9B3102659B031790D09BAAC6941DE
      93AA2EAF52B516ABE3E8E757D6B3A0107DD7125AD0F33077202B255358032146
      E6B38ED1B5DB8441F3FF1125E0353906541948C858167C81168094B1B4249C97
      869BA2159264CCA501626B21674849C6558BB6906F1013B820E2EEC1A59E9846
      40C2BB408C0EEF2079A735FA12BE6D9CCC124849149290694E156590F06AB2F3
      8EA428612D1B2F680144BB5F8DD7A6A029EA9420475245DD04B9F7D181B5E776
      2911EC7BE5BBA188276854C099951FF4FE5421BF253FBE701B290DA21462C80A
      449092A2833864859042E562250D1D5625EFB60C725660560217E0BF298F647C
      4859422949DAF8100293E9E96865BDD9EC177D9D08F4B838800A0578876F5B9A
      518BF792DC707E3E63E8079E79FA29B6B6B6984EA74C57A62029C43CF7DCB3DC
      B87E9DF164CC74B2428803AFBDFA1A6FBFF9267DDF17B780227C6671B342B072
      525316A895CE374028A4A23014F613976F463EBEDEE858845C20ACA201BB31D1
      464FCBFB4334F866E762FC02902D8D6C2146E2202CDED9F98CD5ED4E08C0E265
      601C689D01B81416AC1E1B27200BB09061310D84D863996BFF2F79EFD92EC971
      9D09BE119155755D5FD7DEC235D0A09328D188901941A4F4611E49CFFCBF5DB9
      9D1969A49546CBA566A4195972245224614980004988204C0368775DDD5B2633
      23E2EC87734E4464DEBA0D484453D46CF673BBB2B2D2479CF7BCC7C48954AA3D
      66EAAF1A2B7D52D65EEAAE23A1C8DD62AEAA09CB75161C8D1A90D76B667B5783
      709EC40F10355519F0C9A1C966419A613A68E8B8347922CF9E29FBE950F31009
      E445100D25475EE9F18FE04959D9A7A142EE05B4BC983B3E390D597978E43C00
      650F995564C79DFA7D94E42FD2FEA59FA9D0151DF29B8F551968DB80C132D9CB
      8F6F5F431E0FF0AFC6004CAA906B2D4FF15C96D0169F40DD36B0738B2B972FD3
      CECE3DB37F7080A669E05B8FC9D1049B1BEBD8585FC7CD77DF435D5B545585F1
      E111F6BFF30AB64F6FE3CA952BA82A999E4A5E45A2F3105B9C349F4A5F7244E4
      E96252278A46FD00BC6F8C31311890BE42C2A2FF53B9326954A68AD0E686867E
      4AC1D798B00A2BA4EE3D6B080F2F9D76DECEB036009A9685B85F9456B53F6B5E
      A489412882137F2210B5868701DB0D91001B1182E1C2334608B2E113188A5C2D
      2704801C9C13BB599CB006969DAFBCC684C3449911C7C244036B59A3C370596E
      CECDE1F904357F200466103CDB5325594C11C1723D456A81E8D884D1849E004E
      1EE2C41E836875B61E6621916432F248290B88FD1ADC5ADA26119C6AADB49EB5
      BA6A70B94711764210ADAD2C2014518990045E814227884DEC20999772BD041A
      319D87958676063513D414503690CD0305064E1DE777D38688D5CA62F3ECF205
      1C8F02981F2700A4E4ACB2B6BEB516954EC059555C339080A669407468CE9C39
      83D5D555DCBDB783793D47DBB6A89B16D61A5C7FF461ECECEEE1DEBD5D54D500
      DEB738D83FC0DEDE2EB6B7B671F9EA556C6CAC03E8DB490AA33A961A892524E7
      5E2490633549D62182A9690704782BCADA422A6985E521854C3283603681D4C8
      7A58466FCA4E29153232A010104340E3676888109B0200346132025619B215E7
      5DF64400002000494441549F809CDF1AF5FE88DF41E69C4C6961008CCC511782
      0730E029CA40084624CD059902CDC8FBF1E0E9AC0023538599E841C621820B8A
      8288018978320F6322838128A34811C1C4824EEB209888480695B130E2B484E5
      82A821B2F9659C4D35FF758A2E23D891BE8313AB798E815EA16F7939CA048238
      5C490555ED75B5CDD59E27A5F47DC1F669BF4005382405D48D0E8428EB452856
      2348A5D73FE56D50EE2E89F5255690C1408FF321C093875B0AEA03E82402FDB8
      00200BBFFCB369465EC0380100A7536AF13D8610717434C1F2F232AE5DBD8ABB
      F7EE62723441D336F03EE0F0E8089B1B1BD8DEDAC4ADDB77717878884135800F
      1EE3F118BBDFFA16D6D7D771E5EA555CBC7811D9E251EAC5084B3642BDAF5D6F
      AD837AEFD9992509AF31723443EC554A4EC8DC3A7A05123B505B29877764ECAE
      4605341C061D87C00DCE685E38886240883522220E261CC673367708ADCE6534
      109EE795E073690282F530C4E5B07D2454AAD72CF72A63499C9E00499A1C2770
      05F0F43B03CE83B12CBC20C7135A4642B49E9D6D2442A7A692B03EC06730B021
      754502B32ECD2F08266020FB596B73F95152FF093313060283CAB2AF41AB065B
      C3ED930BEDF28B49B02B02C551630919F2144B886811B5547A91E7A07E8120C2
      9F427F68A17E8C9C551990CD098FA03E85E4EFE0BC821CFA235148DA1773DD85
      58F6ADD447733F4EDA864AABC0A0F61EF396608776053902F063650066D13A4F
      988854E8D24AE75010D0219D31044C6753386B71FEEC394C56A7D8DFDFC36C3E
      47F0159AA6817516572E5F44D39EC1EDDB7731994E418300DF7ACCE633BCFACA
      AB78EDFBAFE1F2E54B78F89187B1BEBE9E4C02147655D49749ACD9212FDE4412
      AD5A185C3140AB757287CC2090B47B8266B5EC903A9D362AFF93F881207A4076
      5232F55454D7B87C0B63B9FEDF740EAC2E2135A93AF75374426E139619818B48
      1E7F0B2755300D788CBC078867CC0BD4A693F2A4595127B5066C800952A6DAB4
      B0C4331A9B18108C01918723C7836CA2D416307233E0029D11E2A49438768862
      5B7B42A878788F334EBCF4920F01031B2C82D55106CA5E2C6C20B48627FE3490
      B2E98601D1A689633517C16496073191C46F4031C28B960EA9DE6006006507A1
      CCF3170D9E194064BF8032064D1317C008108D2FC56F7308B1E34151D2CF0ED4
      98053E24FF131283E5FC82AC080006B6A35983536B43B88119E1782AF0030780
      BEF0B3B96A725103750A3AC7C941569D833A332EC0053042C0FEE1186B2BABB8
      7CF90A0E0E0E70707408DFB4F06D8BD97C0EEB1C1E7EE82A26D329EEDCB987BA
      A979ECFC80CB67DD7CFB26DE7CE30D6C6D6FE1D1C7AEE3EAB5ABC23828C5BFC9
      66BB9FC419650DD352B64B81646911F1B872B09AC95E7D35030A1B0D94BCF9A9
      AE9E3A2829E720F031EA96E70FF51C27208835603C6200E60DE01CB03414B936
      FA4E91CC0203003197C20700582DE84D802144A9876F6C4488606D1FBD4C4249
      30D4C22861A408633D4740BC0539CBA0603C7729236AD500645A582BC745B637
      288A496022DF9345161C011A1775B40AF7031FB83A3299C07DC3E6CABEC6B039
      A0E0E72A03A3331DA90924A68149402F936C1436B5A722AC475E34BFFA68227C
      D4ED6ADF7B166622B9FF42F883CFE0A060A0D43F66D38088EB166A64412B5F2B
      2071C82FAB8AD201AD390AC9070040EB361019CC6A0F67038C19C1DAD0B1FD55
      281F240098059F22FF461C80163A75326FE7BAF8D65854954C4221C37B430C88
      DE633C3E40351860FDD41A3636D6B1BBB787E97486B66D1062C47436C37030C0
      E38F3D82C3A30976F6F6309D4CA4924E80F72D2693095E7CFE797CEB5B2FE2DA
      B56BB8F6D0355CBDF6908C068C804C3AC1316E9BECF6680956E7AF16FB9297EC
      4888E93B923033D3570D9EABEC6806601A6A5B52B8C2A993E6428C6A1786B43F
      0198D5FC6247C37CBCB25E5BACAB13B0140C02E00C00A3A3F348F840040CA7EC
      5A3208146154633AF64B301656B938AB09B08EED6C5806372BC53682156E4403
      58CEB290F986F85D0638B6BF4384B73C44D16A5BD8000BE27C0163E004C99C61
      B0609023F1F11944CFAC234FA5C928681CB70D6B49460B0271F660E1800D4998
      C54E2F7D00E2180C3AEA2FD1FC42E39317F32016A140B5F9E57B104D9FC2846A
      02E44143CA0A3303D477284D58B2006410008079E3D1B4014B43113DE38F093F
      F0E000C02CF86EA07330A170048A434D87D55AE7C4C9C6C040E22B40006BF318
      D14EA798CF6B2C2F2D616B6B0BEB1B1B38383840339FA3F10131781C4DA6188D
      8678F8DA55B46D8BBBF776303E3CC4200C104280F7DC186FDFBC8937DEFC2106
      D500172F5FC1138F5FC7D5871EC672E5A033E4325DCF4E26281348164159E439
      3BF6CA187F426B41F41CEB4F46A87C8FC9FE9778010B88980C8C052DD352250A
      044C6B7EC3C34AEDE39C17A05181340B18D8D9C736A8E93006AF094C122E2063
      E0906AF48A1785102C53EC0A9E273311272025F77E0332C23829C0449E093718
      C70CC280B53B3C2802CEE4E4991082287E23D102237E0E03AB7309900539D6F4
      56BD9BE201740204C918B27C0E1494DF74589972024AE14EF6B56898AF48FE49
      A6404EF12DB57A102167C12F22007A2C78DE0B0517247F412CC66488DF07D9EB
      9FCAE64BED85C42AB50B486E0588306F3CEA967D2B51AA331B1B8FD17FE0C100
      405FF8759BE8994403F8072333E34A3890E7C230B08ED90167CB893960A5224E
      245068D1363526D32936373770E1DC39CCEB1A878787A8EB8647CDF980795DC3
      5A8BCB972EE2222E606F770F7BFBFB681BCECAF22120D2102178BC73F36DBCFD
      E69B70CEE0D2D5AB78F2C60D3CFCC82338B5764A4258169182D063CD04241189
      DE64548526CF434025BB4C1A25C7CE73530671469A04EB48F622343C9586C122
      930F00B339801130101088367B7C8A0818038A0DAC12ADE534420B803CC856D2
      58011E06CE56CC46D0C0C026300008CE0221368075206F4096E048C27AD29E70
      51FC7FEC7FB2C103C6C11A0F8293DA834084684DC93E84445B2C22A2B1800B80
      B520CB20E01161BD81B191A706B7CC28C888ED2FF4C702403029BD58A7D582BC
      BF244CA275793C3F33001F731C9F013C7BF4D37AEC7E06C97D08893D64C05020
      20A5FB24145F438CCA18F57E228122479148723518B4547114F45F3A43DD0634
      ADC67444E1188231BE14FC1FBB09A0DADF75F7C8142D87066D4AB135D6C0C0A5
      DC7BE71C2A7958DFB65C19D707DCB9DB60FFE000DB5BDB3877F62CDAD6E3E8E8
      10B3F91CAD3082A66D0102CE9C3E830BE7CEE2683AC5DEFE01C6E32346FA1811
      824708DC98B7DE790737DF7A1331466C6D6DE1FAF5EB78F89147F0D0D5AB180D
      87895E27BE2DD2150BA95468E8E4041058338809A03C3E79CA01A43A7CE8A6EF
      A9E06950412F0F558004CC6B3ED768C0A763BB39B300B915A847DC78029C501B
      1760A9E2D4E2D478C276628B8061A2ED86020856CC079D87DC0221306BB0D2EC
      D10046062C88022270BE32074F9805C4D8C287166D0849481D11A2E589B34DE0
      E35C1272511891CF68A47E1EA70B1B71300A000AF865362642A3E5C4141445E8
      7CF0F0B14D7E80500AAC7AFA0B5F00519B58424C429E81218001252593A5F120
      7A2E1D09A94E5E20E78674334B91189AF60693F66BDA88BAF539EF433B271122
      995E2EE883610027D9FDEA80A800A567FD3D79D772BAEDB497B1C9935CE60F58
      723C3BAEF79887883BED1DEC0D06387DFA34B6B6B7B14584C3A323CCA63304DF
      CABE2D9A36623018E0F2C50BB872C9627F3CC6C1C118D3F92495DD52761082C7
      743AC58B2FBE80E79E7B0621122E5DBC80EBD71FC3C38F3E8AAB172FC33827DE
      657DE942DB207904852DA7925BD27CF5F77A4572F54588864A49FDFA5E4C0522
      076382B66F7A8F91787C0011301C64DA558602C9168E3161CAC61210B2301058
      1022F1CCBBD61A383B87B3169595C22EAE823380B32D9C1DC05AC01A87CA5B66
      716628D39A1BFEDDF071CE567009ECD9E40BB161A76D43708308720432168E08
      B011DE382924C3213F03B01F4934BFA1089D4495DF1BA79BABCDAC895142CB92
      79164801981DBE6DE044AB61657246A43A0793B6164F7E90F09E68FA7262DB64
      4668A6A0320B49340A923F90348815A127831476541F45C156F81E94B130F58F
      31A0F1018D17C74EB6282593DB8062557896F3F26102C04976BF0AFF7106A06A
      2CA5B2891F40A7D746EEB5C6723EBE311C8F36D6C2084D0C326E3D8A23F0F6DD
      BB581A0EB1BEB18ECDCD2D6C6E6D61727884F99C9D85DE735DBDA6E5B8ECA953
      ABD8DEDCE0FC81C3234C26134CA6473C3D59CCACC0076EC8DDDD5DFCE337EEE2
      AB5FFB1A22059C3E770657AF5CC1D5ABD770F1DC596C6F9D1195A35EFDAE775F
      3B956AFF14D25156802CD16CB3527E4700602AC428E93B945BB5DC45B30447C3
      E4B304C9692C019E800A01210AC527C0D90880293A22B07FAFC5CDB7DA9457E0
      AA099CAD601D602C7858B7824165E02A11CACAC259F6E718CB893A3C049C6D79
      E71C508906B76CC30FAB01EA96199D75808385B1C48385C4B8B2D1C239034B1C
      2D221398221BC34C049CC4641C0A20E3E7D7770040CAB915665AD4D01AA1693C
      5E7BEF351020E62125A71D4F614F293D9A8558B476902C426111C1C714D5D079
      2E38CF408E954921AA01F0E843EB585D1B88525007A3B886481DBFC25E0A471F
      C0A34BEBC6A30DCA370B5B9B0830962303F158D63F010FDE07A000E0E45AA3EE
      9E8BDC05E5CF5A05A578646B61AD45943453B2464258107B29801AD6BC812266
      B33956D756B1B1B18EADED0DD4B31A93C91166752D40E0A578420D036063FD14
      B6373700004793090E0E0F319D4E107C2B5EEA90CC05CDE43A3A1CE33BDF7919
      DF7EE95B89069EBB740157AF5EC5958B97707AFB2C4EADAEA1AAAA14B6496142
      CD06E86C4712CA34B029CDC66B6068008A0E306DE77D954CC000F03250683860
      4FBF66C5A965110C8FF023C756809194D3281ECE8D8D017EB84F78F595430C07
      8633739DE46F5836D15CC5EBB632B0030118C742682BC3FB5B6E4B5BF1398C35
      B083BCDDC8F6D5E501D6D707A060E0411C8111BF028C95746C03E738A9C841CE
      A176BD38024D30C92C8AC27A922384DF1452996D68861D037340C44BEFBC8EC9
      84B53F45E2F1164134AF97B11341A23B32E558F4949D741E885EFC3E81A39F5A
      F0838FE5BA86BE0DF8DC67AE62757509911A8940A859A0A05D38FAC4FC5367A6
      0F84BA6D654C49669FA5C424B74FAC7A5361F3F26101C022ED6F8B4F8B5C97BC
      D8CB1C5B2DB6C876D9A2C62E1554D81A9ED3CD5A997D863500C10810B4D031F8
      6DDD6038A8706A7D0367CE9D8701E1F0F01093D90C6DD3C08761F201346D8B08
      60B4B4844B6BAB3086A7339F4E8E309DCD309BCF38AC4851FC07321824640FF0
      C1EE2E7677EEE1F9E79F619A1803969747D83E731A67CF9EC599D367B0BEBE81
      D5D5559C5A59672020800AC1A782CB112885BB0C2AC460535EA3D1F7935F4FFA
      2178601ED93138A8BA200143522C13306410A4549B21364746C3885FFDCD6D9C
      DAAEF0CAAB7B182D59382B42279FD6090838C3F1770B3867E43B602B2BC938BC
      4F6607DC7ECE00C6899930E0EEEA7D80213E8E23015CE893471DB20FC28A60D8
      C8AC3182AF6D8C4C240A930303A0E4D4D0784DC7549373E988BAE5A5010643C7
      E30500D6EC22BC08999E736525E4414504441FB3F0CBD8064442889601C03353
      F091F0B94FDCC0473EBA89BDC96E8E00C490FC34B9C418A059821A0A6C4344D3
      321BE9480CB1E75F7D4EFC3E0C426B5A288EE4BF07E20328FF94F6ABF02F695C
      DF9CA0FD8F19291DDBD7A0CF1A743B873A984E1AA359867C7CEB3D8C9569988F
      0E311C0CB1BCBC84EDEDD3D802A16D5A1C4D8E309BCDD1B4358294DE0EDEA30D
      1121B470CE627373135BDBDB300698CD67984CA798CFA79835354264278F868E
      34638FE3BEE2518E1177EFDEC5EDDBB710622B4924EC043A77FE2C8C03B6B7CF
      6238A8B0B6760A2BCBCB705585E160595EA80ACD10D15BD17E85C140C9F24029
      E78840DD72E719E45C9E34E34C45462A0083136D50C118A06922EED2213EF78B
      DB188D2C5E7A6507AEB280139F8165A18345BA3F0B6260D1A20486325818A48A
      BFAC199829E874DD8840F06CE25900960821AAD34FCE237E00C7B13E387E2BE9
      E18DE1B1FFD6A8F38B4D89FC8ECAD0595688115A97019CF64C9008664C0954D6
      328DB72284567C07CE409491D8E04E4C3B6914D65D39CC684078FAD337F0D8A3
      A770EFF05E321B7221565102C944244919E7DF799C7FF61729F06B021080ECF8
      B50C6C6D6366C8D324A7E541E601F4E9FF107D13A0584A07996CC9A7214ABD59
      C712A817CB940061F3C5D5BE4C4C4150D5B7AD68418310029646238C8623ACAE
      AEC1FB163E061C8EC798D57334F3397CF0684385103855D5376C0A38EBB0B1BE
      8EADCD0D586B309D4D51B735EABA46DDCCD0062FEC40C3415ECC06C9204B0345
      787D7C380651C4EECE4E2A2B1DA3C490258A311AAD603EADB1BF73881531D595
      D6A7CF8EE4E7370900AD54DB1D38A0AA90C26581C453AEE6560C68C19A9A5A8F
      DB077BF8E46736E12AC20BDFDEC570C82FDAAA4622308010C10E00E7C13F8816
      23C9CA8B91E0A2E55203117015A7B95ACB6D132D7136A83A4203B30038CBA141
      3288123D089E35BFD730B2C000FB90B4B3100C028C977904D33BCAB9F529645B
      089DC6DDB9CFE800AEEC2824B1F963C8DB42A4343B31119B0C6ABBB32940681B
      3ED72FFEEC9378F8E155DC1BDF45D462281ADA93FBD03C0036CA78DD8788D6CB
      2CD945231321A54AEB33E900326B0D2844B4734C90833B09F93E0C00F820CE3F
      B5FF47BA7FCE9347167CA333CD682F2E00413B67B68445F3779724F8368714D9
      63ED0A5060AA158241DBB688C660C918D8C1002B8365ACADADA16D1A04DFE2E0
      708C795DA39ECFE0BD471338CD33780F1F037CCB5ABEB20E2BCBAB585D5981B1
      DB3096309BCF50B773D44D8DA6ADD1FA9A29A502030222DA1423A6C8834F9839
      E41163DE07546D83F9748EB66950D72DDA19508D0A06A05A3F2BC38CA74685BB
      A813480C02C67A9838803647C5313771BC6973126E1F1CE0133F730AAE3278EE
      851D6E5AC79DD5CAB863031233820FA3C01A9F28829C65479C1306E008F096A7
      E4AE2809311080C87E09633981C80A9535C4037C60BB8AC03AB1F9357C0C7D11
      48A9D02AE8C92646169CCE10DBF22F161E7811E2482436BD5276662D94DEAB44
      0A229256A748086D8475C02F7FEAA3B87879849DA3BB000C227971F621390AF9
      D898DA24C680D6F334E75A21581F4027BC4E7290DA9D65C359031F08935D7F0F
      99013C101320BDFB625D437F3A37D9082884BF5C7ADB485DD69D7D12A1CA174D
      6641FF1724E12F438BD672D8C939AE4D48CE09E87082511509A6AAB0B4B28A41
      E5B079FA2C9A7A86B66D319FCF70703846339B61DECCD1F856CC8596138F223B
      0543CB94DF5983A5D1125656560043B0D6A0F1357CDBA0F6355A3F4708012DF9
      040E145BF627A431E9116D68316C1A3853C19A39A6E380E93862ED62F15E4C5E
      470902BA0D793BC0958402B140C2716E3E84C5224D4FC5836B204EA9DBFB633C
      F9F153A80606DF7CE69E78238453CA6029EB6D0AB719C996B451EC67A75C95B3
      2A8D0BE2CC04100986C71E33DD0F961D891A1EB6E044A0F46C923496CA8D814D
      00B966691AF5A3CE1DAD1F91CD82C83448BDEF51E88D28F73C202702A9C867C8
      FBAADDAFE1545D6FDB80CA39FCCACF7D04E7CE0FB073C8EF4E27BD4DD97E2828
      3F184C7CD4AC55B95FE48C3F7D8E243E2898B46C77D6A29D8578FBF5E95BC800
      A07F1F0A03E82F7DFACFF350F1DF72DE2BABA82CBA05FA8260A4B5A9F7B0480F
      AD6C0005E29718A497E2C8814DCC0030D671B6A131A81C8F4170E23FD071E6C6
      5570D66234DA90EABC11E7CF5F60CD5ECF319B4C303E1AA36E6AD40208BE6DB8
      784764CA4F31C83885001F5BF1481386832146C38138AED87F51B73522B568DA
      060101DE7B50F4687C8D66308431150C39ACAE79349365183BE544BE503E2D04
      288B4F7D1D3D461022B8AE400C18CAD80B56CF3A2E0049D90C40F030B8B537C6
      63374EA1AA2EE26B5FBF050241C76E5AE97CC61A9EBD478C6716448E256AB94D
      4B9635B00D88107F46242910023817612217272111748B083231B7B7B1708234
      86AB82F0354B7B4834A449B318A90252DCA1F49ECA7AFC908AC90A0C5A5D8833
      F44C61B38B9900024523E30A905840D3060C07153EFFB98F60FBB415E1075275
      A514EA0B729C860299F273DAB03E8A0E61523050009481510266CA0C2C006309
      F5D1A89DEC8FF7D16500007E7406F041E8BF3A01476010E82CDA18290CA6AD51
      687B4A0F4C69FB717D5FDC846615F2058EFDA6B313A5756BE19CE342A5E9AF4A
      A6432525CC9D308D95A525417D0E07CEEA39E6F51C755DE3707A80E96482BA9D
      A1691AD46D0D1F5A107934A16560F00D2205B4624E685AA9AD38F57950557070
      581AF1FC7D16A730AF6BAC2D7B8CAB09626DB0D76C02D881731CEE4B0D51B448
      CE792F5FB8BC4FC3E375A2652F76D31A380790332067E06200C12566D122C281
      DFDBEDBD435C7B6C0B95BB88BFFFDA7BF031A21A983461A7558D6980188AA9BA
      0C3BF66204ACE3C13ACE826D676BB8DCA09569BFC49E718ECD014B9647132BFD
      B7803141EAFD8900041D1864704C0F44CA5F6216120820651B3C8705399A90D9
      020BBD1161A524EC44C4B319292B1066D0B401CB4B437CFEA98F626D2362E768
      47841FC22C942948F917E2B66026297E05157EA2B44F9281347760C1045402A3
      E467D88866BA3CA568E7C2EF64D645EE061F66187011FDEF9B004B91221C909C
      2B250B48F5DC6C5FD5238143F2DCEA8B4FA85E5C5D574DF603746F8DCD066B2B
      B822F5D85A0B67B44A91E582A55505E32CCFAA283E07CE4F20B99F2196969633
      9D8B1751B70DDA668E593DC3BC9EE2687A8459CD4EC2A665A6503753660A414D
      078F185A018616111EE409043631EAB6453DAD316FE64CB7A74B30609BBD3659
      E975968209A8DB28112F12618D3CC3AE6AFA48C4E9D616A8140088C086A6496D
      737B770F17AE6DE2E9EA32BEF20FEFA26D0983A19111832CA014C1E3FE84F27B
      629BD43800916003213870892F70714FA92D92EE97225703369660B5DDC40F60
      AD7A2AB4580975AD46938187912125D46767A9D27F6DCF44B5E57D68BE7D509B
      3F3BEC4A1320697DE2E76EEA80D595117EED173E8AE14A8BBDA3830C2ECA2820
      A0818818009F2A12172094041E49E0359D99877F6784E77D7430195059827584
      F1DD7027788CD135010878B0A9C07D0690F2003A828B8C8425DD8FC485A3757F
      285A923A42B2664BF1CEFBDD98CDE30DF806599BA78148CE414727EAA7B55CB5
      78E01C030350940313CA087DE9551AD431180C119796712AAEA7E19F3E78D4CD
      1C755BA36D6B347E8E693DC5747688BA9DA3F1CC16027934CD8CC3843122A245
      1B2286758DCA4C40D122D411FE2E0FAE1954D90C4A3A4E56D2F79215A846C9E6
      787A162323CA7C80E4A57BAEAD58686918CBDAC544DCD91FE3CCC5357CE1E94B
      F8DB2FBF87A60D180C2CACA87FEE880C1A5663D3CEC24470B61F995CA3892248
      320B41EC2FE14C4076F6D94812DAB2C9242099A0D4C0709932F107A5DA8865AF
      2CAB36295A46F6B0271922293B963433492E0025475DE903A0082068780F89C2
      D7B5C7FADA0A7EF5A98FA05A9E637F329677C1409A0620C9C8431F0B70516156
      042A00407FE828BD12003472218739437095C5CD57C76FC6E8F7F889B3F6071E
      5C26A002804106810AC0405F34A034466F5EB47FA25C800E864926401AC8C10D
      D0594A0E744C15F66E5072C6FBFE82CE3883E22F6D43060063B2773A690349BE
      E0F4508B102D6CE49A7756EA1E2E2FAF4ACE80E48F5380F7355ADFA0F50D1ADF
      4047A2D5ED14F3A6163631C5C1E121D6960EB13718E3DEED7DF8E6145C358616
      BCE99B0169F8328A7E62B2F01BC31DD65AF06C355C801FD600DE82CD00CF4536
      C9024EED78611CD644DCDB3FC2F6E9657CE1F3171904EA88C1C01480C45E7F2A
      19818035535B2EE40127AC5018020945B1960A5F00531603C006DE4FB3FE60B2
      C390A0B906EA7F280428F728F9DF24EA9FB6A9F053D117950988B6262065E4C5
      68D2EFF3A6C5F6C61A7EEDA92741D50407D32361608572132F7F0C416664CAAC
      238FF92FA21342F71300A57E1EB39B4318838AB62106D9184638B8D3DE036806
      C0E3013200B3E0AF64016C0A1408976080F2CB21A538D120266D5B3A01CBA6CC
      76DAC952BF8817E836CD47EFF1465D4B80E016020049E621909356004E1889D1
      A62CC5180367B10583183D8C751025CB4E2CC78366AAC100A3B88434F9046D30
      40C4887A3EC1646D82DDA57D9C1A1D61BA13707BFC2A06EBE3EC085CE09151C1
      4FFE8042012A66C608F5E0895D9063FCD0F74E40A08001A9A9C420ECACC1BD83
      19B63647F8B52F5CC2DFFCDD2DCC9B16C38A0B8959089D970B132434082EEC69
      9C74EE089894926C80404C362CD37F1390878B1BA9FC1B4DB2FF21C942FACCD1
      64C1679782DA3EC5006ECAEF41159302806E2C19AAD27D4004552308A2DDEBD6
      E3ECE6297CFEE79F84378798CC8FE43499F6ABF330944EBF52F10148C53FE43E
      6231D69F84C1242720F23140067C02A1AA1CEA2384D99E7D0FD9F6EF38027F14
      00781F3DDB6101C92998055D5EB03E1895C2CF39E046A93E21A1619A00347D14
      025EBC94F7BFB5E37AA1AC56BC2853B1FF3B91490CA0DC3D921E4F20B23C3C55
      ED680350F0B0866DB436E692E03A0D3AFB0524B310013E06E66D06709583B5C0
      E6D626DEBAB38AB53306CE50CAF058F058B993A0E8F00538206DD3CE55F8CC28
      C2C271B250048FC3170173D2DB9CADB03B9E63634D40E0CBEF623269311CB25D
      CFDE6870A88FC036BE914C400FC0126B7EB03058C321411389071E45086BA09C
      7928ECCB0012C214C79F9C47853BBD819428A141F31C15504D9E99800A6D412C
      D3D8FB8211A84B2112EAA6C5F9D31BF8FC534FA0A67D4CE7B342907590109F59
      ED7F05A2B4A67D9C941D15BDBB60C0B9D18AA38B762722584B180E2D76DF0C07
      77DF3CFC1E58FBEB5FA2CF1F5622505F85F6BF2B0098A8C9CB49E809A930464A
      77CC451EF28BC9E3E9538D34058248803D49EC73B660BEABCC00488DE545478A
      13F1B86AE5A56403792109191A6466C3F7EFC88913CB480420C2816DEC60B4F1
      C58E230107C9206CDB0675DBA06EA7A8FD0CA83C303D0D436F6150B5683412A0
      9D403A44DF04484090B40D7FB2A66620B3825551EC7163D9FB9D07D410480492
      8B781854D6626F3CC3C65AC0AFFECA65FCCD97DFC1E1A1C770040EAB72C5704E
      07D68E5E9823962879EF49045C4BC46B139065F93552DDC4580681280F682C83
      94B6756E1693FE4F2A222AAA35B3BC000020004944415433A02454A5C0A7EAC9
      AAC193E0A3A3F523B1CD7FE5DC167EF9E7AE631A7731ABEB44F553B5A1E44388
      893DE4FC01A4F3E559A0B47D8E53FFA44001F1CD5287BD502454159BAE477756
      EEB5F5CE2EBAC2FFC09D80E5F7D2D03693C9D1DE70343A03E497AF02A20F4691
      D826D524F3F462B2032473355928EBFE7273BA74065A74D564E787DE7AEF418E
      3100EA087F1EC2CCBDD05A9B6CB89800C12012C958761EB71A2397D970D62122
      C2B9417AEE36E671EED6B2B6853570CE6089B6D1CC09C31157072ED98FE93D66
      F9541DDF80C920C0C43C02A4CE38DE8FCBA03B76A21BC020C21807BD22895FC9
      1983BD718DF535C2AF7EFE32FEEE2BEF627FAFC17089C15C700544063680F93E
      944EF3987EEB0A618D22FC8ECD0690687923D04DFCCEADC9BC3F4F8DA62BDDA7
      E7D7CA4F6BACD8EEE52E228C2AF828ED73250F0A009150D71E0F5F3E8D5FFACC
      A3183777316F6A68C52790D27B8809203E2CA5FD85B6D7BEBFD0EE975A041053
      89C0F4263310450BBEB7488441C5A8F9EEF7EA57011C816BB97B642720F7D185
      BDFDC359BA6A5196C9647A2F6D94B79A4742A9275427468852AA595E9E406762
      0D25127616EA7DA31E34456842CAFD973E38205DAF14FED26448118A02908C29
      F20E00892E381E5B2F03989CD1B1F336D5433046264DB106CE0D6460D010C3C1
      08C3C1106BA32D84C36D49E95DF4E4C5B2D8CD91F617C5AE3EEA422B69E79434
      55E8B6988440A7450BC245C7470DE638C2E79FBE80EDED21E6F398A6220F1108
      8187D8069D9E5C04427F8B328496C7D9F37A08FC5BF094526E838CB6F321C207
      3D47EE473A4E3F8DE1D7A1BB22684187F806C8B0DDE2781DD74F54A44F53E73E
      E7B5C723974FE3173EFD10F6EA3BA2F9D5A958507DEA097BC90C9185BF4BFD75
      283C902318107B080250AC6CB21F40F5A0415501A159A69B2F4FBE07608AE300
      40C083058092710202566FBEF1C39751F80194F6E6B867CEAE2A2750E463A44A
      8A0E81EC9001FDB240F88FDD9668E94248919C44FDE5FD3D0A4006046B5DCA3D
      B00530C4E347001026000BAD889CC38F159C9C0BF2DBA0AA505516C3E110D570
      80F5F553F0F74EA31A14437D81541F5EEF3ED13093AF0C927E45793FED44FABE
      554B85D41E590852810BB07068055C0D8D1E4E1A4CE2044F3F7D0EE7CF8E309F
      C72CF0425393434C841E2AF85E87CD4A910D1FD398FB184986DC02D10B98042E
      C0115AF9F40C1421442ECC11F818F23C265FFF624B880DA52A3D3110CF4DA8C7
      EB3D448297221E2110424B98CD3D9E78F80C9EFACC55ECCDEFA16E5A165A3563
      A36A7A4DEBA6D477536E41F13E49F607E900226E109EA1C8402B55E7FEC69583
      500087828EB3068391C1DE4DBA37DD8F6F230BBF0240EA8E1F36002C9236FD8B
      00C257BFFAD56F861862496D48D44A4EB48885CD5F6E6710C83699000329958C
      893E2D16E672290CD0E2D633607401A544F2630F4DB4705DAF9306A98820437D
      0B27808B294029954A97AC44570D30180C30A80658DF3C053AD886B343AE069C
      E8F1715FA0311904F4334D24A13BA99D0A4A29B2A9D30A1DD0814429375E6968
      40CA5ED3C16A936983C376865FFAE5B3B87C6909759D07CD84289ADD238DAA0B
      C20A6264E18EAD410C063E982CF0AD1CD38A00FBACE5436010F031C27B2AFE78
      204D1B09BE8DFCE7B9047920DEB74DE3F4A394F7CA5EFBE089AF2F4C64DE7A7C
      F4FA397CE6672E636FBA83A6F5D2E5A44E40620B31B10D65396AF39760AAEF24
      B302294B4F01D915C188CDFD5E4D0C660AE2CC4872E1AC81AB06B8F94AFBC3D9
      D1EC2D3000D46000E874D00F0300FA3C7991E64FE813BC6F76EEEDDC8A923F0D
      A1445C6E29240D94695C4C0912E5B0C97242848EB7B47723E51DE9F5D246EAB2
      072A0E4A544DBF94E72DCC8045DB756140D78CC77C69B5B98DE4B3271BDF74E9
      BF6AE4ECC4323273921136E0B03EBA80D9CE084BCBC77D95065D3690CF74FC7B
      BA4CEA9C85164AAF30A6ED597B495B410520E68E0D83D9BCC5C17C865FF8C5D3
      78E8DA723207D4BC4802132073E3A0272048557514344A732206701A6E284C8A
      16498B2BEDE7759E413890980E316B78A5F6514D1301A7A0F71A19E0EAC6E3A7
      6E9CC7CFFED405EC1CED70AD0968166B7E2F49B989BB2D45BF52FB53EE17A47D
      A7ABCDB585BA3A4A695C8AFBC8EFF9DCC34185664AB8F52ABE0D60060680160B
      C602746BF4FDF3978E830FD9E3EFD0CD02D45A0023004BDEB7F58D1B4FFE34CF
      0160924D9C87F1AAD634E9A173B9644A2F38212028F57E8DEBDB44A78B5CFFE2
      93D3809D84D54C1E0B60F9382783859C0C23B63D4A5F7E1E0782CC5E12B32045
      6CCABF4BFCB733B536153E1062876D147B1B6216F910E1DB064DDB2284889DF1
      5D8CCEEEA2A98FE70348842C9B07BD464B8C20DDBC6EE73D0D4C115B666F3D8C
      ED1ED38B8268575046E243441B021E7F741DB359C4DD9D06CE2900F221B9922D
      403D98EA5877BA9FF60B94DFD3EB86468BF5B82C58904CBEEE7615F2CE7E8512
      88919FE3531FBF848F7FE434760F77113C5743CE40491D56ABE76465575C2731
      5BE43108381EEFCFB9FE5ABD205700E6EBE508812A44630C565680E9BDA5F137
      FEE8E00F63886F03380430C10216F0619A00B4E0AFD4FE1E82442F7DFBDBAFEC
      1F1C8C55E323D1FE320C42C9FE27D1323ACF3A09FAA572DBA9958B46BFDF4D26
      55DF2B9042FD3DD3CEB24A9D3FDD76EC1A8BB6C92BA1BC018AF8E952E9F8E277
      00D9650F40016D3040351860756D0576EF224016C3FBC4743A4EF1BED097DFA5
      CF65E71FB2694048196D6ACB277BBEA3D143A2F451BCD6F3C663E76882CF7C76
      13371E5F435D2BFD95F729D49F029F2F88034E3B7650AAACFB4576DAA53A7B91
      8737970C454B72E9B993F952ECA71A5F7F2B293C433264645EC0677FEA123EFA
      C42676C6BB3236DF2413492B02070518A5FC9A9B9FDE17891FA0B80E65E1D7E9
      E02979FC63A70F508C9DFC98C48CE5799C33A886C01BCFFB977D13DE01D08005
      BF64006979104E40157CFDD3E9649BE2669AAFFEAFAFFC0F6320CE25B5B77866
      D52069B2241D249565D60E1389F3C05138133FC85D751653BCD83CB8475124D1
      344010B977BA0204908F4CDB4B3FA5A27A9473A5B9033A47021CC3320B6FD788
      FAB3C6C87C860EC3E100C3D1086BD519B4075B188E8062A842D70188FE972E1B
      406F9D7F578F4BD9D9805CB3BEABD154EBB2C006A4894DA5CB356DC0DDF1049F
      FCD953F8E893A7309B67202139794C5A310B529073670F7D21A8856D4D25E557
      0F7F14D08A19B892E6956B03F91ED4B64E0021E77AEAA7AFE1B147D771E7600F
      5E6B0010414B78A77793427CCAE2B4850BE647DA27328B4D6C8322A73C13D8E6
      2F3A835695D6B900F8DCCA06F8FB684868E715DD7C89BE0DC40364E1EF2400E9
      F2619B00C0F1ECBF0ADDB2600300835BB76E8DAF3FFEC4473636364E59290A69
      D50CD0D3480C3727D3303AA278B1FA728CBC342B76B52B73F895D26B65203105
      9C7529B38ED37DC5041053C05A8764A6185308C871E71DDF4B441EA8A4365EEE
      54CA3C72EA27A5CEC29D3C249340052D4F0D2E85A188B54D083C92B0695A1822
      DC7A6F072B9777E15BE2E1C1263B054B0D5F460390FB59EF41907DA402139A4E
      95F045F978712EF55428B0E891C5175024CC1A8F871F5A45058BF76ED5699465
      4A5156BB578F21D95E602615EDC00EB2E21962E7863A00966EBDF7D7C37F005C
      B91711F8C59F7D08D7AE2E6167BC9FDB34D1F47CEE9CAB82D43F55EB2BA824F0
      11C1E5997FB5EF10D214746AF6490346D27D0AD52120036256E3ACC1EA5AC49D
      7F5ABEF5AD2F8D7F9F62BC03E0009C07A0F4FF813080452AAD64004AFFE7C5DF
      EC4FFFE48FFF703299F8A4D595EE4B4889A701D378AED4422B5E7E9A94128A8E
      BD3BD215DD1F59083B37AD83A8A9FB7BD973BAB4BE389EB2A097BDB06B57533A
      828AE34B9A6F40508F1D8B5B2C6E50590A0B87B50655E550551586C301965796
      B13CBF0A3FAB301A1E7706EA0D751841192D28E558D78B166550E2EF896243B5
      5CD67A89A5C9EBE0387AECD06B027BDBEFEE4FF0E42756F0333FBD81B62DEC61
      14EF5C4D086509C842A5CC43AFD7710EEA6F12FFD7FA7C3CEB2ED27963B14EBD
      BFD0F205FFDD67AEE2D2E501EE1CEC64E73451725CC6F2D9A96027A48C258A89
      A0D711408F8669BFB059157E36B7626EF7C40C42EA6225EB0249609F08C34100
      8CC59BDFC033C1FBDB603953C1EF2400E9F2A33200A0E83BC567DF2958D60548
      7FF3F99C420CFEFA63D71F77CECAB4CF8B73F155F3AB6D96E6764F1735E0B25B
      E2C493F8B996FE62679E4D8E3ED6F806B6E2EFCE69A8ADF84D5882952AB569DA
      32750076EE30DF4D3F0558E91E77DE9CC804316DF86709FBA4D4516104447972
      4A52761010030F316EBD475B37A8E71187CD1E065B07F02D77CE8EDD5FB44C87
      F6F75A8FD00590329DD69A8C1A9D345B637A8D9F2FA20093B2F8642345C264E6
      71F5CA32968743DC7C77969D82C5C51318156FB96429591BEA797B2D526ACCE2
      19FBC727DF3801DE7351927FF7D9AB3873DE61673CE6A84CC92092F6CF343D5F
      2F0BA7320BA5FEBA632AE0A9C71B70052CA5FD72C3DC67F243E4E7CD2C38469E
      5C75651998EDAFCD9EFDBF677FD4CCDA1F001883B57F3912B0B37CD800B00804
      342A50AEA7D18137DF7E7BE7CC9933E72F5CBA743679EF81D4F8C9D9160B6A2D
      EA88CA8B49E7D1C29FCEA859C1C0D211706353928DAB2AF6F05BAD796F65161B
      050A5B98006527161028A445B557B791F45EA910FC6C23262048DEFF280E349D
      332E4A81502D124AC292780E031F027CD30020ECDCAC31BC7C1B5C44B20B007D
      ED5F3CC2B1CF42F940D935CF1F60F3F12270B6300C72E313BA9EFCC290288E35
      008EE62D2E5F1EE1D4F21037DF99A57D3AAA4A85A8B70942973B541F79DFAEC0
      CAB6987F5BF4E73DA17216BFF2D443D83C6DB07B7884C4BE483CFA259D47BE46
      F247156C298384E44788F047A11DCAEAA0F512F44D925432A6909E31FB0AB229
      A0E30D860360B452E1B52F0F9E7DE3D9C33F03B007A6FF0BBDFFBA7C9800507E
      EF0341591BC0169F1500FBCA77BEF3C6E3D7AFDFD8DADC5AB5266B144A6122A1
      79FA04A56DAD39F956C7F8F3A5AC359D30A07559B0BB61C14A18804B63F6F331
      455810D2816DBEBF2CFCBDF79A988A3616DF2F9B7A042087F9BAC94E42F344DB
      E7B8BACE2A2CD5630A53C98700EF5B346D0B3F05C6F136869B13B43249689900
      D46100A516EF9900E8AD678D49C835A7F26F86E442E8D601D0FD8CBC1336358E
      7797C9CCE3D2C5256C9E1AE1ED776688516BFB6530D21397AC4FEB1294AA3D3D
      5B7983C89A381D1C8BDF659BF73C82EE579EBA82B50DC2EEF8909FA4649E7A4F
      C5BD74C27A0A14823299211864202919A2C97D199919F03D0B5A1993F74BE1F0
      ECB8342662B464D14E57FCB3FFB9F983F951F35DB0F01F82B57F8307680200F7
      3703EC824F6504295FE0D9679F7DF5A31FFFF8C74FADAF2FB170A5B790841C89
      5AE53048BAA8E6DA0B4D57C14D1ADC3A3863612BAEFCC335FF0C3B01D569E8CA
      3C019372139C4E54D1D1FAA5DA2C2545BDFCC8631780DC79A8CC64646DCE9DA8
      CB0C54FBEB2423FADC6C7F72817F2E2611117D83A60DB006B8FBF60CA32BB7B8
      0EBD3A03CB9691F57E839D0402C7B61B03433DCA6F32F5CF7CA0CBCCA4FB83DD
      5EE54DF108C4A399C7B9F3239CDE5CC2CD9B33C428C37D6DF71E4BF592529913
      6330C784338142B13D2348FEF39EB0B2E4F0F9A7AE60B416B077344D75224AF7
      4F661399D2271750A1F1B91FE8FE7A1E4A429DB57E16FEFC20310B3FBF21E8D8
      CB12C754290C2A83A5558737BFBEFCEDD7FE61FC2580EE213BFFE63841FB030F
      06008EF5AD62FB223048BF3DFBCC375FBDF1E4934F6E6CAC2FE79E27431ED4A6
      4241BD8872E74AF9F7390FBF4C0662AFBF8149022EC2AD40600BCD9F98821393
      A1170530B930052FF9DD664A2842ACF749323351A1F9796E804CFDA1F41EECC0
      D2A8422C40210A83E01AF56C12F8E0D374E9F51898991D0CD7A7689BCC02CAD6
      28194047639698D6DB376F20614085764F3F1120198C28DBA8DC8BC0D372F798
      803584C9ACC599D3439C3BB38477DE992384C5A5DE0C90C6C44817E956FC82F6
      1393D39DCBBE93048BFF5A1FB1B63AC0E77FE12ADC528B83C91C3A2F65396827
      87390B6DAF8EC3B42F65ED0CA4AABD296D1DD2A3351220F7A9E0596604C2C870
      7568BF2834BFE4CEC000CBCB067EB6E29FF97DFF5F6607F39701EC83EDFF2998
      FEE7B4C1DEF26103C0A26DA6F7576EEB000111996F7CFDEBAF5CBD76EDDAD933
      67D719D1F3D0CA9CD65A7489A495D949C3C5276C9A4138310009E7199BB30F8D
      64003A6B8AF09F6326A0FB99C207A0B1358AC785BF48B7633B3D0BBF3200B5F7
      7369B332BB51E3C9AA3978E2109D769AA0D38DF1F1217AA4DAF23120782E230E
      03DC7DABC1E8CA1D2046B41E49D817354AC7242876E8FB05501E5F640996ADC1
      3E2CFE8D3ABF6510501F000B85F2867C8DE9BCC5E656858BE79671F3DD399A56
      EA02946FBBA3F5F97B16B85EB3F4BE77C81A80D61336D70778FAE72F82060DC6
      D379021DD2B654415FF499A87C11FE2B584727690C48541EC87E115D22E9706C
      23AC978F4AF9142813AF789CC0A03218AD58BCF9D5E517BFFFF77BFF15C02E18
      000E91B57FB29EFBCB870500C0F1BED583FE856642B97FFAFEC2F3CFBFB6B67E
      6AEBF2E52B6753D3278E5520703A8116EE40CAA36721CFA3F39C0CAB2D2706C9
      CC40E70CB0D97450CDAF9F52124C696DD9B14B5B39160D8EE4102AECFDA42154
      2BC424F88919703A5CCE468B3A4457CB4885DC09B4E8688C3C9761EBD11C5A4C
      690FC3CD238E08C40542DE11E89319C0B1C64B2D9B41404BF1A7F320B3A3FEA9
      3A1ADD28B0E7176804044EAD0F70E5FC326EBE57A369180432AF2F99567183B9
      8B74F72B40A01C01D93484D35B03FCF2CF5F80B7350EA735571E56EDAEE72BCE
      99087B69B797AC42DB1B486D9D6F2453FEF47612AB6013DD086BD10B266591AE
      C3F92051DA626919688F56EB67FE63FD07F3A3F6BBE86AFF136D7F5D1E0400F4
      BF9F6412F401A2FC6E5E7DE5953788C83DF4D02397AD3526370050BE550393A8
      A7CE1693C2781201E8527B9B0081A7AE76807AFE4B0048BE032E156E4079CEB9
      02945267482D24D84E94D80B0B7C313E8074B49D0A7681F29214C4FB880F2065
      DE71305913A202A79148AE04FFB56D0BEB0C76DF8E185CBA036B2422206FBD43
      E955684F6001409701A47E8972FFACD953A31A7D3736F7BCA275494382494855
      24542C7810D1EA9AC3439797F1DE7B0DE6F3C82050BEFE6E6B143756088CF61B
      1534D9ADAE09E7CF8EF04B4F9DC33CD698CC3C97265736516879F4C0BBDCA7F4
      F427E5545C3FD561CCD091C080BDFA3C1BB3E9E840A0F4F413210DB682E45EC4
      088C0606C3A50ADFFFCBD1D77EF8ECE19F01B4070600B5FD5B2C08FD95CB8709
      0040B76BDDEFF772BD8FE16979FD073F78EF8D377E78EBB1C7AE3FB6B4B45445
      53A0AA36B491D2D245FE0057F2CD5A9DE3FFACC95DA2FE457E80CC03600AAFBF
      0247FA0E93AACE026557D525DF7A8EF96AEE424C133BA4504F0C29AFFEB80330
      8F800C51330021DB190C340A00F525C87EDEF35452681CF6C747189DDF9771F3
      5D5A5FD2AE52F83BFECDA295FAA640679BBE8712240C7771BD8239D6BAC5893A
      6A5ACE660C66B5C768C5E291AB2BB8F55E83E92C76CC01D5E6A5562F9BA2BCA6
      29B63735E1F2F965FCE2E74E63EAE798CD3D7486E904DE2AF028427E25334017
      1CB288F7994A66092AE46938AF0038A1681070FFC9410A8350440022983D3A6B
      B0B444387AEFD4C1B37F30F9BDB66EDF0087FEFADAFFBECB83028093D6175111
      42E79575B6617777F7E86B5FFD87972E5CB870F1CC99331B3CE384742CE2F01F
      009918C264BA9E404046072AD57759B0CB14E1AAE70074924F60D350DD324189
      6FB593135074E272A0507618654ADF195404CE2E0321A7026BDC3F16E1C0627B
      04FF1621E6000519F8C2331585C0ED7EF00E0167EEA21AB492BF8E9422BC88AE
      2D4A1C3A09044A53A24FF6D5739F713A9F38830675B6F71B9ECD3A837913301C
      028F3CB48ADBB75A4CA75C8918403F22D911F272BDDCA76908D72EAFE0A99FDB
      C6783EC7BCE1504947C08BF7D2C3A64EDB2AB520793979F49E1E4BBDFBD19467
      A117E5CB9450A6960D33C5BD900C80E3F6E6EDA3A181AB4678E18FCC97EEBE7E
      F4F7C8B67FA9FDFB72756CF9B001409EE87DB7F501A10481D85F27A2F0AD175F
      7C6D6F6F77F6E8A38F5E1B54035B9E294D018E5CA8B3F4EA1BB1F95DCFF9C7CC
      C0009A1854687C53808432002336ABB1B6FB44EAF591DE42B22DC587A10EA2D2
      0C889901946C40859CC08DAE9A3EB2AA539B1F544E6291CFABE6806F5B585361
      E7ED164B57778048F0A1D0FE3DC129B16CA1A0F78F295B90B1571C6EC74F6CB4
      271F732EE8A41CA687A199465B63503711B602AE3FB282BB775B1C1D4558CBED
      0EEAF6723D47C7F616A1A91BC2C35757F0B9CF6E626F3243E3430728FA5A9E9B
      2983B5260165A79E169595E2A525FD2FDE4DCA0190AE9D4031D12D031DE7A1F7
      12D3FDF8341C3C82D38B8795C168C9E09DE756BFF7F27F3FFC7DA2781B5DEDAF
      9EFFFB0A3FF0600000B83F13E8DF54AFA93AC21FCB6DEFBDFBEEDD175E78E1FB
      172F5EBCBCB9B9B5D6117C513B9D893C9405187B2CCCA72640760A9AC254E034
      E2EC182CF2009250C8A314CEAE631D38BB8AA171DD10B33DA9E13D2450E021B0
      541C1329143E815C3B20CF5FA71EE1984D871011024715DAF100B338C668EB88
      4D81889EE6CEFDB0C30EEE0304E91874F7210D1192E936B491A2CDD4E9FEC77A
      02517181E23D1A18346D041CF0F8232BD8D9F5181F4638DBD3D03A645656CB8E
      D53484EB8FACE2D39F3A859DA329DA36C835E9FE7F7A3E053723029FA83EE56B
      429F31331FB5F3B329AE268CD6BB6016A8A7CAD7234018A1FA1A22F1FC94C325
      427BB43C7BE6F7FCFF353B9C7F072CFCFBE0ACBF391614FE38697950000014FD
      EB03ECDBD7FEF184BF50CFE7CDF3CF3DF7EADB6FBE75F7D2C50B97D7D6374646
      04BF0F00C90FA063004CD70968C08940C6147900C689C950241329CB800240E1
      D0291EC02051969CAE4C6A430A1390696534BE9F7C00D041223A2A4C87418B99
      90845FF3050821A93A1D6F400960344BD05A60FF2D0B7B66176ED44AF9AD42C8
      B14031F7C1A1DCD613FC3E2B200145836ED110A5EB5DEAD6BB6CE702F983C0C9
      424DCB8ECFC71F5DC5FEAEC7FE41842B7BB0D2ED22339088437D37AEAFE1933F
      BD867B87B3945F70E2429D8F4CDF3BF3F051778F12EDF4BB6110D7E3618C443C
      52D43FF7246148D97724661F728813040C86801B587CFB4F06FFE3DD570EFF12
      99FA8F91ABFF7C20ED0F3C5800003EB8F0F71333170A7FB14E3B3B3BFB5FFFC7
      7F7C69369DF90B172F5D585A5E76063A60C5A438BEFA019C2D32FE124390C420
      F4C70AE47C019D2BD0760040EF56357DA69C798A69F99D00CD16496050704E0D
      F175AB0449766024107939372570603F01653F8180052B94EC588CC44CA03203
      ECBD0D2C5FDD011117E704169B0365CB95E6C0070582AC830199FA039D4D02A0
      39C94584BC102CFE9E6F4A3BBF3140EB035A8AB8FEE82A0EC71EFB7B91270F29
      BA7BD926BE053E7A63059FF8E965DC1DCF24C1AAB0F98B7DA9E49F02DAB95366
      41550DDE11F6E250451E0306232A5E169733D73A0B42FF4999826AFD98055FEE
      2B123070C07025E09D674FBDFAF29726BF4F14DF0303C0FBE6FC9FB43C680000
      DE1F04547916AFBEC304CAE98C743D4D70F0D65B6FDEFA5F5FF9F2B7D6D74F6D
      9E3D7F616B5855D674E83F12B54F790086BDFF30A63B3AD015F302BA228428C2
      DF9D428C1FAD209D1D3A98C1A108E748AEBFA670860E4BD0A212EA280C88D143
      9D88A9400A499660319E402F9D4B77C774DD64B7CE86D8DFABB17C710C04CA23
      A9170872E74F7FEB81C5FD4287FC95B2222C6D0C64213172222ACF4BF9FD157B
      153DDAC0878826785C7F7419D349C4EE2E339D748FB26708C0273EB6828F7C6C
      1977F6E7C5E8F1ECE1EF0CE736C73B20759A561C7DC5C3E6B6961D4DF66B942F
      32874615FEE5B9CAE7A556981F12ED870C23362E62B8EC71746BF5E09BBFDBFE
      7633AB35E65F26FD7C20C75FB9FC380000F86020A09F7D2028853EF4BE2B1084
      57BEF39DD7FFFE2B5FFECEDADAA9F573E7CF6F0D8743937201524E00537B6338
      EF5F6B01669381CD0424EFBFCD0C40B59576E6135E71BA79816EB52363A1BDB5
      E3A5641F09EFF088C7EC1748D100A583C5FEB9F3E624220D3326BB520020044E
      0498DF19C10FC7186C4CB9CA2D65A14EC2BCC01C28D717EDD76107251390B9FA
      90A64AD39DCBB021252149E1B04EA7E8780D9299C0D579031E7B7819F53CE0DE
      BD285384410A78023FF589553C7E631977F6E64980F51FA90D9E6EFAA42E9A35
      3DB3FA14D8435FD6D293A529E94D0296C40A8B7365BA9FB57E8795680D011331
      1C0650580ACFFFFEE00FF7DE3AFA2A58F077F1CF48FA59B4FCB80000B83F0894
      6FB26F0684DEFA222008007C08A179F9E5977EF095BFFBDB9796969656B7B7B6
      379757971D3BF3CAA8809A043A2DB8CD29C03A7EC0581867D2F7AEF633BD1B37
      4577284D0019C2910A9866C79D6A6C165A39A6483849558028FB0452ED44E92E
      DD8952F81C2196E040A98C5A0C11556571F0F600EEDC2EECA0E5FA7B45CB2CA2
      F309200A16D011F405A6C1314660B4EB17E92E1D7B180045D9CD266AAC172561
      1365373260219FB7018F3EBC84D012EEDD65AF3E45E0677E66190F5F1FE1CEFE
      8C5B4599C6828E46547ED176EB8E3E2D07A325D0D213993EA82844A492B5E9F6
      D3B50BBAAFF7D0AD18248E3FE3311C44D86A80EF7D71F5AFDFF8FAF8FF050FF6
      51EAAF5E7FA5FE3FB100001C0701EA6D2FDBE62487A00ABE3A3BCA82A30A04ED
      775E7EF9F5BFFACBFFF9C26C3A8DEB1B1B5B5B5B9B43D72BF6C1597E16C622FB
      0052FC5FFC001269C80050F6FCC4DFD29F7E4DA4306A78479382BA1182540929
      390351086FCE144C4C218D2328B53FC920214AFE023E0F3A1D378A3F60F74D60
      746D17C6C4FB82407ADC421EFB26C122D3A0F399F62794E9C3E5EFD4A121D934
      D0273105E3CABE026E934006B336E09187974144B8B713F0E94FAFE0CA4343DC
      D99B43ED7DE5F139C2A25EFEFC4F5BAD0465BD60EEB80A5AC54B4966813C2351
      0E8B9AA263A7FBE06EAC429E4DC40C0481220801838A508D2CDEFA87F5175FFA
      D2F83F03F116801D7463FEF7CDF7BFDFF2E30600E018A9EC80B22EFABD74CB94
      BE80A4F59185BFBF1E0084D77FF0839B5FFEDBBFFDF6F3CF3DF7F6D268697D6B
      7B6B6D6579C5A668412735B84C1B36892DB073B1D4FCC5ED9ACE4746B2649F2B
      23C8933A46D1FE0A0465E420270771F247284791E94C30ADC7892E000013D649
      4441540528A4093C525AB1E40900C90C6016C2C7C64830CD08E3BB114B97F685
      35C8BDF7347B47C0F5AF10FE852CA0C708D279D2CBA104A43DA5DE7B9F244A36
      BFE05293E67BE3679ACE032E5F5AC2638F2C6175D3E1DE410D9D9005BD63BA4B
      4FA00B70EA3C94D1510F99B56446A1AC00C2F8D5C4D1C16C92AE4EDC7D634751
      6416A2F503D5815B3960B004EC7C77E38D6FFDE1FC777DDBBE01D6FC7BC863FD
      35DDF79F2DFCC0BF0E0000DD665874E37D52167B9F0A04E584077D20F060BBC8
      03F007FBFBE367BEF98DEF7EE98B5F7C617F6FCFAFAEAD6D9C3EBD3DAADC809D
      7F2627FFA048078631E248CC518084594930935F3F3562360390849065390343
      675C40CC833C3A6306342A202A22470172642115870467131A18660426330065
      27442C58E160099389C7E8DC38399A8E354E4FD0CBDF4B4721F47BFFB30706D9
      879AD9004F8B76FC9A592D9479F226034101083AC06EDE7A98014F4B96C2B6E5
      5D9BE23C28FC12698FACD5FBB9F9FC8C062983AFB8E7CE55126865BD66444193
      E1813E515E4149322211828CFB88442CFC23E0F0E6C6DD177ECFFFCEE460F632
      58F0D5EED7421FFF22EAAFCBBF1600E8D2C7E3454CA00F02A1F854EAD3997700
      B90C797F9B07D0FEE09FFEE9DDBFFEABBFFCF6DFFCF55F7FDF58BB3A1C54CBDB
      DBA707292260C451A8438A8D8C3730C82090876CC99D8AC026AE2A22A79A3EE6
      413FA29B936D9FAB03A1B0F7F31881A86023D9206555204A97D63062D78C20D9
      816D577D9B04E30CDA7B4B98B53596CF1D651058C000CACE5EFEA6F263B3DC1C
      FBFD7E80602CE5770A350D0A5B5ABDE7267B594ACD6A90FD083A4EA36965A8B6
      E97526D3ED5A1974F2FFB92A71BE494394EE97CABD0BC4EA78FCC98073FC95E6
      6B7B748B952800709366C18F04380B0C47C0ECDEFAC173BF1D7FE7E0CEE45964
      E1D7909FF6EF7FB1F607FEF50100584800D342BD750582453E01F50BF485BE04
      04FDBD01E02793C9D1B3CF7CF3B5FFF6677FF6E2FFFC8B3F7F6D3A391A0E46A3
      D5CDADEDC16058E582221A0634AA058EDFA9768C72CE61D6BE26DB9AC93BAF4E
      2564EDAF2C41D380253D18D2293402906AF0AB6F418ED16C413D1E0A2632890A
      95F746E214740EB3DBCB68CC1CC333D30E08A8F0F7851DBA6E8EAFEBF785FE80
      FE393B6C20A6F7678B0B75B4A931C5710A087A81829A979ABFC72C4A612FBE16
      6D688A7D51B477BE61039B00A83842043EC21493EFF68B902A19537B9FB337BD
      147DE5776F2D305C02EABDB5C9B3BF157E67FFDDC937913DFE2AFC1F68A4DF07
      597E120000382EF8C062E12F99401F0CCAA840DBFB54E12F3F75BD05D01E1D1D
      4D9E7FFEF91F7CE98B5FFCD69FFEC91FBF72B0BF5F5583C1EAC6A9F5C1686989
      4B0126FED9BF752A6E56055BBF16998089B2EBF62294A7FF747499E6FB279B90
      D585460092232B8184FA021414A8001AE6C8D9F626B93542E51CA6EF2CC1BB1A
      C32D06815082803E6249794D677312A69209F485DDA20726A6385E841A36A6BA
      81CA06FAD740E77A0453B2830EA56716D7BD4BC383BC8AB086FE43B15D41A4D4
      ECBA8FB6B13106868280976AFC9ED05357F8B3773F22C227B0D6013ECE32EDF7
      E353B3677F1BFF71F7ADC93F8035FF8E7C4ED0ADF0FB2FA6FEBAFCA400802E27
      B1012A3EFB607012082C62024DEFAFC6024098CFE7D3175F78E1F52F7DF1FF79
      F1B7FECFFFE3D9E79E7D767F5ED7CB80196E6C6DB9CA39296A6504D6B37450D1
      F22266D071DC2C9026D9EC4490D62F283B38760FA0A8219001A4B4E5536DC458
      84099521A47D5351297568A7FB555A5B551566EFACA235354667269A89BAB067
      2DF2F223CB530601149ABEF7DDC87E7DB6C0C70A2390F534C45B85B4F799AECD
      35A53228A4FB4B4376E41CF941BA8EBF8279C8EFD618188AB08687EDF279F57B
      04C48401500402345F0089E62B304728D557732F4701AC087FBD7B6AFCDC6FD1
      EFEDBC79F455B0D6578FBF26FB94F1FE1F49F8D3B3FE842DFD7B32C567B95E56
      1AD6EF65C9F1727252FD1B167FA313D6FB7F03399F7E56BFFE9BBFF953FFEEE9
      A79FF8E4273EB1F5C4134F8CACB3C76E9A08C996EF6A69F5F24BBDFF34FA2F97
      FF8E329087F7E10940B90C3847063C05C4E0E1A374A610D092078580103D420C
      F091358C8F1E3106F8E079A870F4689B06F3798D7A3EC7D1E10493C91493C329
      76EFED215C7B1DCB8FBC075F13CF8C8BACBD4BED9E04BF68A1933A1315DD94D2
      7F45EF2D34A529F6338250063CE9216BF4C5F4FD7E0CA5DC69D1FD769EA5BCB6
      4064492C345929652C2A8A769E4D43C040840EE8099DBA02AAF90D00E700B704
      4C6F9DDA7FE177C3EFEDBD337D062CF8AAF9D5E3AFA3FC7E24BBBFFB467E3297
      45F7751210E89F2DFECAB2E37D20A88AF511BAC0506E1B15DB749F0AC701C17D
      FE0B5FB8F1739FFBF9473FF6F18F9CB97EFDFACAF9B36707EA2B50671F470154
      B38B0D5F0CDC517B3D4419EB4F5CFCC31367F2A9A047E25CF8E8BDCC1D1011A3
      471B03283200C418E063E0092BC92386804041460806F8B641DD34F04D83E96C
      8EC994016072788483BD233467DEC0CA936FC3B711C1172FBFD0DA8B40A043DF
      16F0B7633D96BADBFAE0D0F13BA4FF2D341C776C6C465FB04DD7625B0856E97B
      9F01F46FB67B9C6A792A7EE1711EEAE46D0BE6D6D5F60A0E00E02AA01A1A8CDF
      5C7FF7C5FFE4FFD3C1EDC90B608DDF17FE0FC5E977D2F3FCA42E3F2A109460D0
      999004C7055985BD048312101601C1A077CE748D5FFF8DDFFCD8673FF7D9876E
      DC78F2F4238F3CB4B27E6ADD559533290F40855701204D19C5C37F7946648F96
      0278166542F0ACD55B44C4D0142CC2A30D5C1884014026588D1E3E7A40008128
      C28796470AB60DBCF798CDE7A8EB1AD3C91C93C3234C27331CEC1D62B27C136B
      9F7C13145BF8260BE431CFBEBC7DFD9E1A6941CB15CAB2BBF41942EFB73E18E8
      45131090CBFE8D13D8C8B1FBE901D6492C26050F4C0628C30600D4A9AA053B80
      22CA1F455245D0FB55856058F3574387DB2FAC7DF7A53F69FFCB6C3CFD2EB2CD
      7F000EF729EDFFD0857FD1F3FEA42EF703025D5FF4E77AEB25109480A0823C2C
      3E4B60E80344B97D11182C3245ECE38F3F7EF6539FFED4434F3CF9E4F9C71E7D
      64FBDCF9F3A3CDCD8DE1EAEA9AD319903300B0F6F69110A3470CCC0822057822
      5060EF311FD7A20D5C48D4470F8A05F59739047CF48955F0E4A22D620898370D
      DA964D82D9648AC9D114D3A319C6074718C75B58FDD49B70A32942C3CEC1FB81
      403956EAB8F6BEFF7262AFEEFDD0D1EA3DED6DD2F42DBC4EE07B3AE6B74DE72A
      2149E87E4286EC3CD59F399497D3ED09399557818A68C15F6FBBB1801B00D60C
      F1C6DF2E7FFD7B7F31FFAF6D53BF89AEF097367F39ADD7FF2F0140977F291000
      C77D052543E8B3831218FA425EAE1FF30F9CF0678B73F6598905607FFD377EE3
      63CBABA3A5C79F78E2DCCAEAEAD2B9736757B7363746C3A561B5B6BA56B9AA32
      0C0E42E563404048C54093A6974AC121C6E40FA0820104F10D84E0650AB1166D
      F0689A16F56C86D9748EE9D114D3E90CB3C91C7B931D0C3EF2438CCEEDC1D794
      128692F09B2CEC8BBCFC9D06EA6BDD7FE952C86C92E152839B0C03A5781B0CD0
      DB3D2FC78042855DC3A8BAC48EB00327087AB10E208DE977067023A03D5AAE5F
      FB6FA33FFFE1D7C67F09C43BC8197EE5841EEAF0FBD0357FF1D8FF26970F0204
      FAD9FFB3BDF53E20F405B6EAADEBF73E38DC0F004A80B10B3EFBF7A07FE53D9A
      A7BFF0F493CE397BEEFCD98D33E7CE6CC410CC85CB1736AD3536528073D66D9E
      DE5A565B3FC4607896E54083A1B3CB2B4B2E2420604762E0FDD0B62DDAA6C178
      EF301E8E27349BCD50CF1ACC6735C687636BAEBC6B563F7A8B1D945E3CD785A0
      9F94F4732C5AD06FA40FD8033BB6F7FD76921D54F32FF869F189E5E42799281D
      5F05F584BFD8E744AD0FC038C00D0DC63F3CF5CECB7F1CFE74EFE6E439B0D0EB
      DF21BA35FD7EA42CBF0FB2FC5B05005DFE3940A09FEF07068BFC07A543518556
      29BFC3715F401F34FAC7BBE2DC7D105804048B00010B3EFBAC67D1BB58B494EF
      40EFA18C8E8C8CB1AB973FB57CEDC67F08D746EB73171AA4C92E8D615AAB26C0
      49BE81721DBDF58537799F3B7EBF8EABCC403DF532D56046821396453F1D0B89
      9602AE9B4E107C0DF1D9018030C23BFFB8FC8DEFFEF9ECCFEA69FD3A58DBEF23
      0BFF14DD249F0742FBCBE5DF3A00E8F27E9DFBA4CF52584A212BC1E124D3A1AF
      C5FB1ABE2FF87D13609149D00703B360BDC30A8AEF283E51FC7EBFF7548A43F9
      3EF4FECB70E83260964E9D1D5EBCF11F0637CE7E6CB64531707521D570727402
      02749941C72C28B6756EAEFFBDB8CB139230172EEF23E70B977E144257FAEB1F
      54EBC300D601D5C0E2F09DD57BDFFFEFF88BF75E9EFE2310EE2217F318A3EBE9
      6FF02125F97C90E57F1700D0A5DFA1FBBF9DB4BE080C16B185BE2676E802C549
      1ABDEF80ECFF6616ECFB7E0C6091F02F7A96456CE0A4A50F0225135802B00C60
      649DDBB8FCB3CB371EFBF7E1C9E533F3616C280D2B5E28F4A6BB1DC57EE9C64E
      5AD773DCE786177FE92DF78B3494DB7BC28D62FDFD343ED02DB26287809F8FC2
      BBDF58FAE60FFEAAFE8BD9E1FC75B0B0EF237BF935B5B7EFE97FE0C20FFCEF07
      00E5A260B0E819DF0F0CCAF593FEEC82CFBEA62E857B9159B1885D98FBACF7C1
      6091F6EF6BFE9215BC2F73467E677A1E8D7C2808AC80D9C0CACAD6E0F263BF3A
      FAE4A5FFAFBD6BEB8DE286C29FEDBDCD6E2E74930041851228D0A2222A1554F5
      B152FF74D527A4AAA817B5B4D0D2A2560192D0A481DC36D9CB5CEC3ECC7AF6CC
      59CFEE2640B259E693269EF16C3CF6AECF778ECFD8C777FD2559EA20F291745B
      6A0DA4B4BE20E7DD27265F3AB997AAF01108A0CF02184200C9989E5D1F56EB0B
      19BFDB070AD8FACB5BFEFB1BF3F5CB7F9A0F006D57F1EDA2E7E86BC13DBBEF58
      841F986C0270E1B064C0D3AC03700F1F0669ED2C0DEF229041650DAACF28ED03
      B23B1C25264A0235C4445005E4CCDC52E5C3CB5F893B0B1FFB17840862276156
      8C016A0D746B41092295925A3A2D03DE187EC30CBC4CCF50CC20002AE4007A0B
      ADD8678400840264A180BDE795CD67F7C4BDB55FDADF4561B08158D8ADB9BF8F
      DE9CFE64B93AA9E2B1093FF0EE1100C53032E0D7C2714DF3B90052A11D643D00
      69ADAD489ECC38A7E5F33AF0CF0C6B2305779C5B454A1D9F25F42C81292444A0
      EAE76E963F59FA527D36BBD45A142A8466F16913C1272400F4AEC1F25229A939
      D7FAA37462E3220387999F08373D67267EAA3C113BF88451D8DFF05EAD7E2BEE
      AFFEECDFF79B9D55C4E67E03BDF7FA56F0ED1A946337F939DE6502A018C9C264
      D759E440F35D42CBAF871DF6F35916092D8FE70F6B0387AB13D2F2EC1B0FEB18
      B496C054F7F0A42ACC2FDEAADCBEF0B9F9B47E2DB8248B3E4C3C452171E4D9A1
      415278372F7910BFE7C8B7274E86EB663A85BE7BC21D7E2E0B20C9770C038404
      64D7D46FAC54FE7DF1937CB0F243FBBEDFF257116BF9067A0EBE03F43CFC56EB
      9F88C9CF9113801B4721047EED12580B4E085C6807DD1F9497F5BCACFABA90D5
      19A9F562E73D50E7E0146242A801F0942ACEBFB754BA71F10B79A77ECDBF5C9A
      0E3CADE3F9B1F6BD3880D4500048BF4A4CB2056B1469059FCC676FF53582697B
      9B6439FAA8796FEFD9D79DA20044CD72B8F3B4B4B2FA23BEDF7CDC79E8B7FC35
      C4DADD6A7D6BEA53C1E75ADF59D5E3444E00C331E83BB2DDEF301A7798B06639
      ED46B13E5CF51B25CFC2E91F733CCBFA26ECABC20A6232A016412DCE173367CE
      7B57EA37C4CD0B77C56D6FA1355FAC18A1431D5B0540123C3311F6512D00729F
      56D090B4AF212EB31FFD4E3E7A2F1EDB0BE840A2BD55D9DD7CA41EAD3FD4BF6D
      2DB7FF3408ED965C4DF4B43D77F071C17FED401E6F0A39011C1EA37E67A398DE
      AFFB9941C23FA8CC5131684840C9802E9CB2FE811A493D405455519E9DBB5ABD
      3A775DDF9CFF084BDE597F41AA2016D6A8B73C36A5F18F4000CE067013BFFB87
      8EF713482441868C56E86C7B7B2F9FE8E5ED27C53F361E1F3C0EDA7A13D076A1
      8E15784B022EC1A7D3795DDC7462C809E0CDE030DFE361B4F261F38FF26C8E51
      3B2727013BB1C9BE2D28231E1A78481C85F615222A95A9F2A257378BE76E556F
      CC5CEC5C993AAFEBA5195393CA8F2D03A223AD19DEB7D28F0E05466D90D5EC22
      5D8E811DD31711EC2BBFB181ADD67A75E5C5AFEDDF0FFED36BCD6D7F15D056C0
      696ACFAD73CF0A3E8D627DA2E3FC41C809E0EDE16D0AE93810002DD396CB89C0
      928187B4BFC0EB9E77AD05E9CD9EF72E7A0BE6FDE945B3307FBD7CA534D3992F
      543B5EA12C942C0052DAA0A748EFE14706FD0248E2F19B9499806468116FFC2C
      0023A14320F4A1C366B11D342A3BDB4FA3E59DE77ABDBDA5D6B79F3597B589F6
      016305BC8358B3532D6F0F3B838F6E5A33D6826F9113C0F1E34D7DE7E3F4DBD9
      4ECE2745D125D5F6B0FE8264666137EDAEA79055A5E419285D9E9E2BD7673F28
      5DAA9C310B28B5BCDA9C9CAECD15670B15512D544C59A8A82425849101A0C294
      03506805E8523CB60FA41F05D20FDB68B576C2DDC646B8A73BE576D028BCDA5D
      0B571AEBED4D1D8A7618E83D20DA472F845C1BB1E05381EFA0A7E95D66FEA910
      7C8B71EA443926E3F7A043033AE3912FA3E6E1D95C61D968AC062551AC16A7E4
      4CA1243D214D592853544A488D500AA9A5524AE828320680140598488651A48D
      D13280167E14A0E51F448D28F21B486F32C3E3425221E7C2CE859E6BFB5321F8
      1693D0E1DE358CF36FC6DF18D894CE6CA42B228B030E5708363E959ACFB8E475
      C9DA5ECE6E2AC32348A72245B383EF4949B53D6FFBA9C13877A61C93013E1AE7
      6440574F66C55EA02B2AF982295B267F5E56F8F8644769F46F31E7DA73920B3C
      5FA27B2A05DF2227801CC70D6A197042902CED8B9C84F4022B90FF775900F4E0
      E1E37928797E4E0FC3CA9C18E40490631CC0E716B8165365093D157EDA9FA9B0
      F2313A156C7ECEC7F21325F01C3901E41847702B810B381FF30F23007ACD857B
      62B5FB28C80920C769C22833275D70CE0ACE01FC0FF873CBA773F26F9F000000
      0049454E44AE4260822800000080000000000100000100200000000000000801
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000111090101150A0201180C0300090404000A0505000B0505000B0606000A05
      05000A0504011A0D0301170C0201140A01011008010000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000112090101170C03000B0506000E070A000804
      0E0000001200000016000000190000001C0000001F0000002000000020000000
      1F0000001D0000001A00000016000000120009040E0110080A000D0706011B0E
      0301150B01000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000113090200120904000D07080000000F000000160000001F00000028000000
      310000003900000040000000460000004A0000004D0000004F0000004F000000
      4D0000004A00000046000000410000003A000000320000002900000020000000
      170000000F0010080900150A0401180C02000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000001000000
      0100000001000000010000000100000001000000010000000100000001000000
      0100000001000000010000000100000001000000010000000100000001000000
      010000000100000001000000010002010100070301000E070101160B03000C06
      080000000F000000190000002500000033000000410000004D0100005D020704
      6F0720118C042B169D0A4324B6094D29C506522BCA01552CCB01552BCB06532C
      CA084E29C60B4525B9052E189F0721128E040A06720201015F0000004F000000
      420000003400000026000000190000000F000F0807011C0E0300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0100000001000000010000000100000001000000010000000200000002000000
      0200000003000000030000000300000004000000040000000400000004000000
      0400000004000000040000000500000005000000050000000500000004000000
      04000000040001000400060204000C0604000804070005030B00000014000000
      21000000310000004300000055030A0672062C179D08542CC906743CE6028544
      FB018C47FF008D49FF008C48FF008B48FF008B48FF008B49FF008B49FF008B49
      FF008B48FF008C48FF008E49FF018D49FF028746FC07773EE9095A2FCE07311A
      A2040E0775000000560000004300000031000000200000001200110809011E10
      0300000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000100000001000000010000000100000002000000
      0200000003000000030000000400000004000000050000000500000007000000
      07000000080000000800000009000000090000000B0000000B0000000B000000
      0B0000000C0000000C0000000D0000000D0000000D0000000C0000000C000000
      0C0000000B0000000B0000000E000000110000001A000000280000003B000000
      500206046B062E18A1076433D9048644F9008C47FF008A47FF008B47FF008B48
      FF008C4AFF008D4BFF008D4BFF008D4CFF008E4DFF008E4DFF008E4DFF008E4D
      FF008E4DFF008E4CFF008D4BFF008D4BFF008C49FF008B48FF008B48FF008C48
      FF038846FB076936DD07341CA60408056C0000004C0000003600000022000000
      1200110908011E0F020000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0100000001000000020000000200000003000000030000000400000005000000
      0600000008000000090000000A0000000C0000000D0000000F00000010000000
      1200000013000000150000001600000018000000190000001A0000001B000000
      1C0000001C0000001C0000001D0000001D0000001D0000001D0000001C000000
      1C0000001D0000001F0000002600000032000000450000005B040C077E084624
      BF057F41F2008B47FF008A46FF008B48FF008B49FF008D4AFF008D4CFF008E4C
      FF008F4EFF008F4FFF00904FFF009050FF009151FF009151FF009151FF009151
      FF009151FF009150FF009050FF008F4FFF008F4EFF008E4DFF008E4BFF008D4A
      FF008B49FF008B48FF008C48FF058244F5084F2AC105120A7A0000004E000000
      350000001F0000000F00190D05011C0E01000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000001000000010000000200000002000000
      0300000004000000050000000600000008000000090000000C0000000E000000
      100000001300000016000000180000001C0000001F0000002100000024000000
      270000002A0000002D0000003000000032000000340000003600000037000000
      390000003A0000003A0000003B0000003B0000003B0000003A0000003A000000
      3B0000003F00000047000000560000006A03080487074724C7048443F8008B46
      FF008A46FF008A47FF008C49FF008D4BFF008E4CFF008E4DFF008F4EFF00904F
      FF009150FF009251FF009252FF009252FF009352FF009353FF009353FF009353
      FF009353FF009252FF009252FF009251FF009151FF009050FF00904FFF008F4E
      FF008E4CFF008D4BFF008B49FF008A47FF008C47FF038846FA09532CC5040E08
      72000000480000002C0000001700090409012111020000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000001000000010000000200000002000000030000000500000006000000
      080000000A0000000D0000001000000013000000170000001B00000020000000
      24000000290000002D00000033000000380000003C0000004100000045000000
      490000004E0000005100000055000000570000005A0000005C0000005E000000
      5F00000061000000610000006200000062000000620000006200000063000000
      68000000710000008000000093073119C2057F41F6008B46FF008946FF008A47
      FF008C49FF008D4BFF008E4CFF008F4EFF00904FFF009050FF009150FF009251
      FF009252FF009353FF009353FF009353FF009354FF009354FF009454FF009454
      FF009454FF009354FF009353FF009353FF009353FF009252FF009251FF009150
      FF00904FFF008F4EFF008E4CFF008D4BFF008C49FF008A47FF008B47FF048445
      F6093F21B00203025D0000003B00000020000A050D001A0D04011C0E01000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000100000001000000
      0100000002000000030000000500000007000000090000000C0000000F000000
      13000000170000001D00000022000000290000002F000000360000003D000000
      440000004B00000051000000580000005E00000063000000680000006E000000
      7200000076000000790000007D0000007F000000820000008300000085000000
      8700000087000000880000008800000088000000880000008A0000008F000000
      99000000A5030D07BC066333EC008C47FF008945FF008A47FF008C48FF008C4A
      FF008E4CFF008E4DFF008F4EFF00904FFF009150FF009150FF009151FF009151
      FF009251FF009251FF009251FF009252FF009252FF009252FF009252FF009253
      FF009252FF009353FF009353FF009353FF009353FF009352FF009252FF009251
      FF009151FF009050FF00904FFF008F4DFF008E4CFF008C4AFF008B48FF008A46
      FF008C48FF08703BE206170D80000000460000002800000012001C0E05011F10
      0100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000001000000010000000200000003000000
      0500000006000000090000000D00000010000000150000001B00000021000000
      280000003000000039000000410000004A000000530000005C00000064000000
      6C00000073000000790000007F0000008400000089272827A43F413FB5505350
      C05A5D5BC66E726FD3828983E18D9790ED96A39AF692A197F798A99DFC92A698
      FC8CA193FC8CA494FE89A493FF82A08EFF7B9B87FF70907DFF5D7968FD4B6455
      FD2F5C42FE078446FF008A45FF008945FF008A47FF008C49FF008D4BFF008E4C
      FF008F4DFF008F4EFF00904FFF00904FFF00904FFF00904FFF00904FFF00904F
      FF00904FFF009050FF00904FFF009050FF009050FF009150FF009151FF009252
      FF019251FF029252FF039253FF039253FF039353FF039353FF039353FF039352
      FF019252FF019251FF009251FF00904FFF008F4EFF008E4DFF008D4BFF008C49
      FF008A47FF008A46FF038846F809371EA5000000510000002E00000014001E0F
      0601201101000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000010000000100000002000000030000000500000008000000
      0B0000000F000000140000001B000000220000002B000000340000003F000000
      49000000540000005E00000069000000720000007A0000008300000089343433
      AB5D5D5CC2767675CDA3A4A2E8C1C3C1F8D0D3CFFED0D3CFFFCBD0CCFFC6CCC8
      FFC0C9C2FFBBC4BEFFB6C1B9FFB0BDB4FFABBBAFFFA4B6A9FF9EB3A5FF98AF9F
      FF91AB9AFF8BA795FF85A390FF7C9D8AFF70917DFF607F6CFF4C6656FF246743
      FF028B47FF008845FF008A46FF008B48FF008C49FF008D4BFF008E4CFF008F4D
      FF008F4DFF008F4DFF008F4DFF008F4DFF008E4DFF008E4DFF008E4CFF008E4C
      FF008D4CFF008E4CFF008E4CFF018F4DFF038F4EFF058F4FFF069050FF089051
      FF089051FF089152FF089152FF089153FF089253FF089253FF089254FF089354
      FF089255FF089254FF079253FF069253FF039251FF019150FF00904EFF008E4C
      FF008C4AFF008B48FF008946FF018E49FF0A522DC40203025B00000032000000
      16001E1007012111010000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0100000001000000020000000400000006000000090000000C00000012000000
      18000000200000002900000034000000400000004C0000005800000064000000
      700000007A0000008413131297515150BE818180D2B9BAB8F2DBDCDAFDE0E1E0
      FFDFDFDEFFDCDEDCFFDADCDAFFD7D9D7FFD4D7D4FFD0D4D0FFCBD1CCFFC7CEC9
      FFC1CAC3FFBBC6BEFFB5C3B9FFAFBEB3FFA9BBAFFFA3B7A9FF9CB3A4FF95AF9E
      FF8FAB99FF88A793FF80A18DFF739480FF61806DFF4A6555FF1E7146FF008D48
      FF008945FF008A46FF008B48FF008C49FF008D4AFF008E4BFF008E4CFF008E4C
      FF008E4CFF008D4BFF008D4BFF008C4AFF008C4AFF008C49FF008B49FF008C49
      FF018C49FF028C4AFF058C4BFF068D4CFF068D4CFF068E4DFF068E4EFF068F4F
      FF068F4FFF068F50FF079051FF079051FF079152FF079153FF079153FF079254
      FF079254FF079354FF089354FF089254FF089254FF089253FF079152FF049050
      FF018F4DFF008D4BFF008B48FF008946FF008D49FF096637D602060461000000
      3400000017011F10070121110100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000001000000
      020000000300000005000000080000000D000000130000001B00000023000000
      2E0000003B000000490000005700000064000000720000007E0404048C41403F
      B7797876D1BDBDBBF6DFDFDEFEE2E3E1FFE4E4E3FFE4E5E4FFE3E4E3FFE3E3E1
      FFE1E2E0FFDEE0DEFFDBDEDCFFD8DCD8FFD4D8D5FFD1D6D2FFCCD2CDFFC6CFC9
      FFC0CBC3FFBAC6BEFFB4C3B9FFADBFB3FFA7BBAFFFA1B7A8FF9AB3A3FF93AF9D
      FF8CAB97FF83A591FF779884FF638371FF4B6756FF1A7446FF008C47FF008844
      FF008A46FF008B48FF008C49FF008D4AFF008D4BFF008D4AFF008D4AFF008C4A
      FF008C49FF008B49FF008B48FF008A47FF008A46FF008A46FF018A46FF048A48
      FF058A49FF058A49FF058B49FF058C4BFF058C4BFF068D4CFF068D4DFF088D4D
      FF098E4EFF098E4EFF0A8F50FF0A9050FF0A9051FF0A9152FF0B9152FF0B9153
      FF0A9153FF0A9254FF099254FF089355FF079355FF079354FF079353FF079253
      FF079151FF058F4FFF028E4CFF008C49FF008A46FF008C48FF096D3BDE030804
      630000003300000015011F100501201101000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000010000000100000003000000
      05000000080000000C000000130000001B00000025000000310000003F000000
      4F0000005F0000006E0000007C0505058C414140BA82827FDDC2C1BDFCD6D5D1
      FFDDDDD8FFE0E0DFFFE4E3E3FFE5E5E5FFE5E6E5FFE5E6E6FFE5E6E5FFE5E5E4
      FFE3E4E3FFE1E2E0FFDDDFDEFFD9DDDAFFD5DAD6FFD1D6D3FFCDD4CEFFC6CFCA
      FFC0CCC5FFBAC8BFFFB4C3B9FFACBFB3FFA6BCAEFF9FB8A7FF97B3A2FF91B09D
      FF87A994FF7B9D89FF688976FF4F6B5BFF1B7447FF008C48FF008844FF008946
      FF008B47FF008C49FF008C49FF008C4AFF008C49FF008C49FF008B48FF008A47
      FF008946FF008945FF008844FF008844FF018845FF048846FF058947FF058947
      FF048A47FF048A48FF058A4AFF078B4AFF088B4BFF088C4CFF088C4DFF088D4E
      FF088E4FFF088F4FFF098F4FFF098F51FF099051FF099052FF0A9052FF0A9152
      FF0A9154FF0A9254FF0B9255FF0B9354FF0C9354FF0A9355FF099355FF079355
      FF079353FF079152FF069050FF058E4EFF028D4AFF008A47FF008D48FF096C3A
      DC0306045E0000002F00000011011E1004000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000001000000020000000400000006000000
      0B00000011000000180000002400000031000000400000005200000063000000
      7400000083232322A7666664D4ADACA8FBC1C0BBFFC9C8C4FFD1D0CCFFD9D8D4
      FFDFDFDAFFE3E3E2FFE5E6E5FFE7E7E7FFE8E9E8FFE8E9E8FFE8E9E8FFE6E7E6
      FFE4E6E5FFE2E4E3FFDFE2DFFFDBDFDCFFD7DCD8FFD2D8D4FFCDD5CFFFC6D1CA
      FFC0CCC4FFBAC9BEFFB3C4B9FFACC0B2FFA5BCADFF9EB8A7FF95B4A1FF8DAF9B
      FF81A48FFF6D907BFF557361FF227148FF008C48FF008843FF008945FF008A47
      FF008B48FF008C49FF008C48FF008B48FF008A47FF008946FF008945FF008844
      FF008743FF008742FF008743FF038744FF048745FF048845FF048946FF048948
      FF068948FF078A49FF078B4BFF078C4CFF078C4DFF099052FF0C9458FF088E4F
      FF098F50FF098F51FF099051FF099051FF0A9152FF0A9152FF0A9153FF0A9254
      FF0B9254FF0B9254FF0B9255FF0B9355FF0B9355FF0B9356FF0B9355FF0B9355
      FF0A9354FF079254FF069253FF069151FF068F4FFF048D4BFF018B47FF008E49
      FF0A6437D20202025400000029000B060E022715030000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000010000000200000004000000080000000D000000
      150000001F0000002D0000003D00000050000000640000007501010187393938
      BA848381EDAAA9A5FFB2B1ADFFBAB9B5FFC2C1BDFFCBCAC6FFD3D2CEFFDBDAD6
      FFE2E1DEFFE5E5E4FFE8E8E7FFEAEAE9FFEAEBEAFFEBEBEAFFEAEBE9FFE9EAE8
      FFE6E8E6FFE3E6E4FFE0E3E0FFDCE0DDFFD8DDD9FFD2D9D5FFCED6D0FFC7D2CA
      FFC0CEC5FFB9C9BEFFB1C4B9FFAAC1B3FFA3BDADFF9CB8A7FF93B39FFF87AB96
      FF769883FF5D7D6AFF2F6B4BFF018E49FF008843FF008945FF008A46FF008B47
      FF008B48FF008B47FF008A47FF008A46FF008945FF008843FF008742FF008641
      FF008641FF018642FF038643FF048744FF048745FF048847FF058947FF078A49
      FF068B4AFF078C4CFF078D4DFF088D4EFF0A9355FF07733CFF025B23FF0C9459
      FF099151FF0A9252FF0A9253FF0A9254FF0A9254FF0A9254FF0A9254FF0B9354
      FF0A9254FF0A9355FF0A9355FF0B9356FF0C9356FF0C9356FF0B9356FF0B9356
      FF0B9456FF0B9355FF0A9355FF079253FF069151FF058F4FFF058D4CFF038B49
      FF00904CFF0A4C2ABB0000004700000021000A060A0224140100000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000010000000300000005000000090000000F00000019000000
      2600000036000000490000005E00000073000000863A3938BD858482F59D9C98
      FFA3A29FFFACABA7FFB3B2AFFFBBBAB6FFC4C3BFFFCDCBC8FFD5D4D0FFDDDCD8
      FFE4E4E0FFE8E7E6FFEAEBEAFFECECECFFECEDEDFFECEDEDFFECEDECFFEAECEA
      FFE8EAE9FFE5E7E6FFE2E5E2FFDDE2DFFFD8DEDAFFD3DAD5FFCED7D1FFC7D3CC
      FFBFCEC5FFB9CABEFFB1C5B8FFAAC2B2FFA2BDADFF9AB9A6FF8FB19CFF7FA28D
      FF678874FF416851FF058C4BFF008743FF008844FF008946FF008B47FF008B47
      FF008A47FF008946FF008845FF008844FF008642FF008541FF008540FF008541
      FF028541FF048643FF038743FF038745FF058847FF068A48FF068A4AFF068B4B
      FF078D4DFF088E4EFF078F4FFF0A9557FF067139FF005118FF00531BFF025C24
      FF0E955CFF0B9455FF0B9456FF0B9456FF0B9457FF0B9557FF0C9557FF0C9557
      FF0C9557FF0C9556FF0C9456FF0C9456FF0B9456FF0B9456FF0B9456FF0C9456
      FF0C9457FF0B9457FF0A9456FF0B9355FF099254FF069152FF05904FFF058D4C
      FF048A49FF02914EFE092F1A980000003B000000180220120500000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000100000003000000050000000A000000110000001C0000002B000000
      3D000000540000006A00000080262625AE777673EE92928EFF979693FF9E9D99
      FFA5A39FFFADACA8FFB4B4B0FFBDBBB8FFC6C4C0FFCECDCAFFD7D5D2FFDFDEDA
      FFE6E6E1FFEAEAE9FFECEDECFFEDEEEEFFEFF0EFFFEFF0EFFFEEEFEDFFECEDEC
      FFEAECEAFFE7EAE8FFE3E6E4FFDFE4E0FFD9DFDBFFD4DCD7FFCED7D2FFC8D4CC
      FFBFCFC5FFB8CBBFFFB0C7B9FFA8C2B2FFA0BDACFF96B8A4FF88AA96FF72947F
      FF51705EFF0F854BFF008945FF008843FF008945FF008A46FF008A46FF008945
      FF008945FF008843FF008742FF008641FF008540FF00843FFF00853FFF038542
      FF038643FF038744FF038846FF058947FF068A49FF068B4BFF078D4CFF088E4E
      FF088F50FF089051FF0C975AFF076F37FF00531AFF00541CFF00551CFF00561D
      FF025D24FF10975DFF0D9759FF0D975AFF0D985AFF0D975AFF0D975AFF0C975A
      FF0C9759FF0C9759FF0C9659FF0C9658FF0C9658FF0D9558FF0D9557FF0B9557
      FF0B9457FF0C9457FF0C9557FF0B9457FF0A9356FF0A9354FF079152FF059050
      FF058E4CFF058C4BFF07894CF4050F096E0000002E0000000F02291703000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0100000002000000050000000A000000120000001E0000002E00000043000000
      5C000000740D0D0C9361615FDF8D8C89FF8F8F8BFF93928FFF989793FF9F9E9A
      FFA5A5A0FFADADA9FFB6B5B0FFBEBDB9FFC7C6C1FFD0CFCBFFD9D8D4FFE1E0DB
      FFE9E8E4FFECECEBFFEFEFEEFFF0F1F1FFF1F2F1FFF1F2F1FFF0F1F0FFEEF0EE
      FFECEEECFFE9EBE9FFE4E8E5FFDFE5E2FFDAE1DCFFD5DDD8FFCED9D2FFC7D5CD
      FFBED0C5FFB8CCC0FFAEC8B8FFA7C3B2FF9EBDABFF92B4A0FF7EA18CFF62816F
      FF23764CFF008C48FF008743FF008944FF008945FF008945FF008945FF008844
      FF008743FF008641FF008540FF00843FFF00833EFF00843FFF028441FF038642
      FF038744FF048746FF068947FF068A4AFF078C4CFF078E4EFF088F4FFF089051
      FF0A9152FF0E995CFF076D36FF00541BFF00561DFF00571EFF01581EFF01591F
      FF015920FF035E25FF12985FFF0E9A5DFF0E9A5DFF0E9A5DFF0E9A5DFF0E9A5D
      FF0D995CFF0D985BFF0D985BFF0D985AFF0D975AFF0D9759FF0D9659FF0D9659
      FF0D9658FF0C9558FF0C9558FF0C9557FF0C9457FF0A9456FF0A9354FF089152
      FF058F4FFF058D4CFF048E4DFF0C683DD50100004B0000002001170D08022415
      0100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000001000000
      020000000400000009000000110000001D0000002E0000004600000060000000
      7A292928AE82827FF78E8E8AFF8E8E8BFF91908DFF94938FFF999894FF9F9E9A
      FFA6A5A1FFAEADA9FFB7B6B1FFBFBEBAFFC9C8C3FFD2D1CDFFDAD9D5FFE3E2DD
      FFEAEAE6FFEEEEEDFFF1F1F1FFF2F2F2FFF2F3F3FFF2F3F3FFF2F3F2FFF0F1F0
      FFEDEFEEFFEAEDEBFFE6EAE7FFE1E6E3FFDBE2DEFFD5DED9FFCFDAD3FFC7D5CD
      FFBFD1C6FFB7CDBFFFAEC8B8FFA5C3B1FF9BBCA8FF8BAE9AFF71927EFF446E57
      FF02904DFF008742FF008843FF008945FF008945FF008844FF008843FF008642
      FF008541FF00843FFF00833EFF00833DFF01843FFF038541FF038642FF038744
      FF058846FF068948FF068B4BFF078D4DFF088E4FFF089051FF0A9252FF0A9354
      FF0E9A5EFF066A33FF00551CFF01571EFF015820FF015A20FF015B21FF015C22
      FF015D22FF015E23FF026026FF149961FF109F62FF109E61FF109D61FF109D60
      FF109D5FFF109C5FFF0F9B5EFF0F9A5DFF0D995DFF0D995CFF0E985BFF0D985B
      FF0D975AFF0D9659FF0D9659FF0B9558FF0B9558FF0C9558FF0A9456FF0A9355
      FF099152FF058F4FFF048D4BFF069453FF0A311D990000003600000013032D19
      0300000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000100000002000000
      03000000070000000F0000001B0000002D00000045000000610000007D4A4A49
      C98F8E8CFE908F8EFF91908DFF908F8DFF91908EFF959490FF999894FF9F9F9B
      FFA7A6A2FFAFAEABFFB8B6B2FFC0BFBBFFCAC9C4FFD3D2CEFFDCDBD7FFE5E4DF
      FFECECE7FFF0F0EFFFF2F3F3FFF4F4F4FFF5F5F5FFF5F6F5FFF4F4F3FFF2F3F2
      FFEFF1F0FFEBEEECFFE7EBE8FFE2E7E3FFDCE4DFFFD6DFD9FFCFDBD3FFC7D7CE
      FFBED2C6FFB6CEBFFFAEC9B8FFA4C2B0FF97B9A5FF81A38FFF607E6CFF15824D
      FF008945FF008743FF008844FF008844FF008843FF008743FF008641FF008540
      FF00843FFF00833DFF00833DFF00833EFF038441FF038642FF038644FF058846
      FF068A49FF068B4BFF078E4EFF088F50FF099151FF0A9354FF0A9456FF109A60
      FF056930FF00571EFF015820FF015A20FF015C21FF015D22FF015E23FF015E24
      FF016024FF016025FF016125FF026327FF149A61FF12A266FF12A164FF12A064
      FF11A063FF119F63FF109F62FF109E61FF109D60FF0F9C5FFF0E9A5EFF0E9A5C
      FF0E995BFF0D985BFF0D975AFF0E975AFF0D9659FF0B9558FF0C9558FF0A9457
      FF099355FF089152FF058F4FFF048E4DFF0B854DED030604590000002401190E
      0900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000100000003000000
      060000000C0000001700000029000000410000005E0000007D595957D691918F
      FF939390FF939290FF93928FFF92918FFF93938FFF969591FF9A9996FFA09F9C
      FFA8A7A3FFB0AFACFFB9B8B3FFC2C0BCFFCCCAC5FFD4D3CFFFDEDCD8FFE7E5E1
      FFEEEDE9FFF2F2F1FFF4F4F4FFF7F7F7FFF6F7F7FFF6F7F7FFF6F7F6FFF2F4F3
      FFF0F2F1FFEEF0EEFFE8ECEAFFE3E8E5FFDDE4E0FFD6E0DAFFCFDCD4FFC7D7CE
      FFBDD3C6FFB5CEBFFFADCAB8FFA2C1AFFF91B39FFF759583FF3E7256FF01914D
      FF008641FF008843FF008843FF008843FF008742FF008641FF008540FF00843F
      FF00833EFF00823DFF00833EFF028440FF038542FF038644FF058847FF068A49
      FF068C4CFF088E4EFF089051FF099252FF0B9455FF0B9657FF119B61FF05662F
      FF00581FFF015B21FF015C22FF015D24FF015E25FF016025FF016126FF016226
      FF016327FF016427FF016527FF016528FF016629FF179A62FF14A66AFF13A468
      FF12A467FF12A366FF12A266FF12A164FF119F63FF109E62FF109D60FF109C5F
      FF0F9B5EFF0E9A5DFF0E995BFF0D985BFF0D975AFF0D9659FF0B9559FF0B9557
      FF0A9456FF099254FF089051FF048D4EFF059554FF0C4328AB00000038000000
      13032E1B03000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000100000004000000
      090000001300000021000000390000005700000077595958D7908F8DFF959492
      FF969694FF969593FF959491FF939290FF94938FFF969692FF9B9A96FFA1A09D
      FFA8A7A4FFB1B0ACFFB9B9B4FFC3C1BDFFCDCBC7FFD5D4D0FFDFDEDAFFE7E7E2
      FFF0EFEBFFF3F3F2FFF6F6F6FFF8F8F8FFF8F9F8FFF8F8F8FFF7F8F7FFF5F6F5
      FFF1F3F2FFEEF1EFFFE9EDEBFFE4EAE6FFDDE5E1FFD6E1DBFFCFDDD5FFC6D9CE
      FFBDD3C6FFB5CFBFFFABCAB7FF9EBFACFF88A996FF668372FF13854EFF008844
      FF008742FF008843FF008743FF008742FF008641FF00853FFF00833EFF00833D
      FF00823CFF00833DFF028340FF038542FF038645FF058947FF068B4AFF068D4D
      FF088F4FFF089051FF0A9354FF0B9557FF0C9658FF139C62FF05642CFF005820
      FF015C22FF015D24FF015F24FF016125FF016327FF016428FF026529FF02662A
      FF02662AFF02672BFF02672BFF02672BFF02682BFF02672BFF179962FF16A96E
      FF14A66BFF14A66AFF14A569FF13A468FF12A467FF12A265FF11A064FF109F62
      FF109D60FF109C60FF0E9B5EFF0E995CFF0E985BFF0D985BFF0D975AFF0C9658
      FF0B9557FF0A9457FF099254FF089050FF058E4EFF0D8A51F203060458000000
      2202190F08000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000010000000200000006000000
      0C000000190000002D0000004A0000006C454544C28C8C8AFF939391FF989795
      FF9A9997FF989796FF979694FF959492FF959491FF979693FF9C9B97FFA2A09D
      FFA9A8A4FFB1B0ADFFBAB9B5FFC3C2BDFFCDCDC7FFD6D5D1FFDFDFDAFFE8E8E3
      FFF1F0ECFFF5F4F4FFF8F8F8FFF9F9F9FFFAFAFAFFF9FAF9FFF8F9F9FFF6F7F7
      FFF3F4F3FFEFF2F0FFEAEEEBFFE4EAE7FFDDE6E1FFD7E2DBFFCFDED5FFC6D9CE
      FFBED4C7FFB4CFBFFFAAC9B6FF98BAA7FF7D9D8AFF46755CFF01924EFF008641
      FF008742FF008742FF008642FF008540FF00843FFF00833EFF00833DFF00823C
      FF00833DFF028440FF038542FF038744FF058947FF068B49FF078D4DFF088F4F
      FF089152FF0B9354FF0C9658FF0C975AFF129B62FF04612AFF015A21FF015C23
      FF015E25FF016026FF016228FF016429FF02652AFF02672AFF02672BFF02692C
      FF026A2DFF026B2EFF026B2EFF026C2EFF026C2EFF026B2EFF01692DFF189962
      FF18AC72FF16A96EFF15A86DFF14A76CFF14A66AFF13A569FF12A467FF12A266
      FF11A064FF109E61FF109D61FF0F9C5FFF0E9A5DFF0E995CFF0D985BFF0D975A
      FF0C9658FF0B9557FF0A9456FF089153FF078E4EFF069758FF0C3D25A3000000
      3200000010042E1B020000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000010000000300000008000000
      11000000210000003A0000005C1D1D1D98848381FE8F8F8DFF979694FF9C9B98
      FF9D9D9AFF9C9B99FF999896FF969693FF979693FF989793FF9C9B97FFA2A19E
      FFA9A8A5FFB2B1ADFFBBBAB5FFC5C3BFFFCECDC9FFD7D6D2FFE0E0DCFFEAE9E5
      FFF2F2EDFFF6F6F5FFF8F8F8FFFAFAFAFFFBFBFBFFFBFBFBFFF9FAFAFFF7F8F7
      FFF4F6F5FFF0F3F1FFEBEFECFFE5EBE8FFDEE7E1FFD7E2DBFFCFDFD6FFC7DACE
      FFBDD5C6FFB3CFBFFFA8C7B4FF91B2A0FF72907EFF1D8051FF008A46FF008641
      FF008742FF008641FF008641FF00853FFF00833EFF00833EFF00823DFF00833D
      FF00843EFF038541FF038744FF048847FF068A49FF068D4DFF088F4FFF099152
      FF0B9456FF0C9658FF0D985BFF139B62FF046029FF015A22FF015D24FF015E25
      FF026227FF026329FF02652AFF02672BFF02682DFF026A2EFF026B2FFF026D30
      FF026E31FF026E31FF036F31FF036F32FF036F32FF036F31FF036F31FF026C2F
      FF199862FF1AAF76FF16AB71FF16AA6FFF15A96EFF14A76CFF14A66AFF13A569
      FF12A366FF12A164FF119F62FF109D61FF109C5FFF0E9A5DFF0E985CFF0D985B
      FF0D975AFF0B9658FF0B9557FF099355FF089051FF079050FF0E7F4DE5010100
      480000001B032717050000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000010000000400000009000000
      1500000028000000460000006B686766E6898886FF929190FF9A9A98FF9F9F9D
      FFA0A09EFF9F9E9CFF9C9B98FF989895FF979694FF999894FF9D9C98FFA3A29E
      FFAAA9A5FFB2B1AEFFBBBAB6FFC3C3BFFFCECECAFFD8D7D3FFE1E1DDFFEAEAE5
      FFF3F2EEFFF7F7F6FFF9F9F9FFFCFCFCFFFDFDFDFFFDFDFCFFFBFBFBFFF8F9F8
      FFF5F7F6FFF0F3F2FFECF0EDFFE5ECE8FFDFE7E2FFD8E4DDFFCFDFD6FFC6DACE
      FFBDD5C6FFB3CFBEFFA4C4B0FF8AA896FF5C7B69FF059251FF008641FF008641
      FF008641FF008540FF008540FF00843FFF00843EFF00833DFF00833DFF00833D
      FF028441FF038744FF038947FF078A49FF078D4DFF089050FF099153FF0B9456
      FF0D975AFF0D995CFF149A62FF035E27FF015A23FF015D25FF026027FF026329
      FF02652BFF02662CFF02682EFF036A30FF036C31FF036E32FF037033FF037033
      FF037134FF037234FF047334FF047334FF047234FF037233FF037133FF037133
      FF026F30FF189860FF1DB37AFF18AE73FF17AD72FF16AB70FF15A96EFF14A86C
      FF14A66AFF13A468FF12A266FF11A063FF109E61FF109D60FF0E9A5EFF0E995C
      FF0D985BFF0D975AFF0B9558FF0B9456FF099253FF088F50FF0B9B5CFE092014
      7C00000028021D110A0000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000001000000050000000B000000
      180000002F000000502524249881807DFF8B8B88FF959492FF9D9D9BFFA2A2A0
      FFA3A3A1FFA2A19FFF9F9D9BFF9A9996FF999795FF9A9995FF9D9C99FFA3A29F
      FFAAA9A5FFB2B1AEFFBBBBB7FFC5C4BFFFCFCECAFFD8D8D4FFE1E1DDFFEBEAE6
      FFF4F3EFFFF8F8F7FFFAFAFAFFFDFDFDFFFDFDFDFFFDFDFDFFFCFCFCFFF9FAF9
      FFF5F7F6FFF2F4F2FFECF1EEFFE6ECE8FFDFE8E3FFD7E4DDFFCFE0D6FFC6DACE
      FFBCD5C6FFB2CFBDFF9FBEACFF809E8EFF3A7B5AFF00904CFF008540FF008641
      FF008540FF008540FF00843FFF00843EFF00833DFF00833DFF00833DFF018440
      FF038643FF038946FF068A49FF078D4DFF088F50FF099254FF0B9557FF0D975A
      FF0F9A5EFF149861FF035C26FF015B24FF025D26FF026128FF02642BFF03662D
      FF03682FFF036A31FF036D32FF036F33FF047135FF047236FF047337FF047437
      FF047538FF047638FF047638FF047638FF047638FF047537FF047537FF047336
      FF037235FF027032FF17955CFF1FB57CFF19B075FF18AE74FF17AC72FF16AB70
      FF15A86DFF14A76BFF13A569FF12A366FF11A064FF109E62FF109D60FF0E9A5E
      FF0E995CFF0D985BFF0D9759FF0A9558FF0A9456FF089152FF0A9557FF0F5736
      BE000000350000001105321E0100000000000000000000000000000000000000
      000000000000000000000000000000000100000002000000050000000C000000
      1A00000033000000564E4D4CC7838280FF8D8C8AFF989795FFA1A09EFFA5A5A4
      FFA6A6A4FFA4A4A2FFA09F9DFF9C9C99FF9A9996FF9A9996FF9D9C99FFA3A29F
      FFAAA9A5FFB3B2AEFFBBBBB7FFC5C5C0FFCFCFCBFFD8D8D5FFE2E2DEFFEBECE7
      FFF5F4F0FFF8F8F8FFFBFBFBFFFDFDFDFFFEFEFEFFFEFEFEFFFDFDFDFFF9FAFA
      FFF6F8F7FFF1F4F2FFECF1EEFFE5ECE8FFDDE7E3FFD6E4DCFFCDDFD4FFC4DACE
      FFBAD5C5FFAECDBBFF98B7A6FF769282FF1A8554FF008844FF008540FF008640
      FF008541FF008540FF00843EFF00833EFF00833DFF00833EFF00843FFF028643
      FF038845FF058A49FF078D4DFF079050FF0A9354FF0A9557FF0D985BFF0F9B5F
      FF149660FF025B26FF025C25FF025E28FF02612AFF02642DFF03672FFF036931
      FF036D33FF047035FF047337FF047539FF047739FF04783AFF047A3BFF057B3D
      FF057B3DFF057C3EFF067C3FFF067C3EFF057A3EFF057A3DFF05793CFF04783B
      FF047739FF047537FF037133FF16935AFF21B67EFF1AB176FF19AF75FF18AD73
      FF16AC70FF15A96EFF14A76CFF13A569FF12A366FF11A064FF109E62FF109C5F
      FF0E9A5DFF0E985CFF0D985BFF0C9658FF0A9457FF099154FF089152FF128A55
      EC020302490000001A063A230300000000000000000000000000000000000000
      000000000000000000000000000000000100000002000000050000000C000000
      1B000000340000005971706DF0858481FF8F8F8CFF9A9A98FFA3A3A1FFA9A8A6
      FFA9A9A7FFA7A6A4FFA2A29FFF9D9D9AFF9B9997FF9B9A97FF9E9D99FFA3A29F
      FFAAA9A5FFB3B1AEFFBCBBB7FFC6C5C0FFCFCFCBFFD9D9D5FFE2E2DEFFECECE7
      FFF5F5F0FFF9F9F8FFFCFCFCFFFDFDFDFFFEFEFEFFFDFDFDFFFBFCFCFFF8F9F9
      FFF5F7F6FFF0F4F2FFEAF0EDFFE3EBE6FFDAE6E0FFD3E2DAFFCADCD2FFBFD7CA
      FFB6D2C2FFA8C7B5FF8EAD9CFF628070FF069253FF008540FF008540FF008641
      FF008540FF00843FFF00833FFF00843EFF00833EFF00843EFF028642FF048845
      FF048A49FF078D4CFF088F50FF0A9254FF0A9557FF0E985CFF0F9D61FF169460
      FF025A26FF025D27FF025F2AFF03632CFF03672FFF036931FF036D33FF047036
      FF057438FF05773AFF057A3BFF057C3DFF067E3FFF077F40FF078141FF088243
      FF088243FF088243FF088243FF088343FF088142FF078042FF077F41FF067E40
      FF067B3FFF057A3DFF05783AFF037437FF169059FF23B881FF1AB278FF19B176
      FF18AE74FF16AC71FF15AA6FFF14A76CFF13A569FF12A366FF11A063FF109E61
      FF0F9C5FFF0E9A5DFF0D985BFF0D975AFF0B9557FF0A9355FF089051FF109E61
      FE0819106F00000023031E120700000000000000000000000000000000000000
      000000000000000000000000000000000100000002000000050000000C000000
      1A00000033000000577A7977FD868582FF91908EFF9D9C9AFFA6A6A4FFACABAA
      FFACACAAFFA9A9A6FFA4A3A1FF9F9E9BFF9B9A97FF9B9A97FF9F9E9AFFA3A29F
      FFAAA9A5FFB3B2AEFFBCBBB7FFC6C5C1FFD0CFCBFFD9D9D5FFE3E2DEFFECEBE7
      FFF4F4EFFFF8F8F7FFFBFBFBFFFDFDFDFFFDFDFDFFFBFCFCFFF9FAFAFFF5F7F6
      FFF1F4F2FFEBF0EEFFE5ECE8FFDEE7E2FFD6E3DBFFCEDFD5FFC5DACEFFBCD5C7
      FFB5D2C1FFA9C7B5FF8DAB9BFF4F7E66FF019451FF00843FFF008540FF008540
      FF00843FFF00843FFF00843FFF00843FFF00843EFF008641FF048745FF048A48
      FF068C4CFF088F50FF099354FF0B9658FF0E9A5DFF129F64FF16935FFF025A26
      FF025E28FF03612BFF03632EFF046830FF046A33FF056F36FF057238FF06763B
      FF067A3EFF077D3FFF077F41FF088143FF098345FF0A8546FF0A8748FF0A8748
      FF0B8849FF0B8849FF0A8849FF0B8749FF0A8748FF098547FF098346FF088244
      FF088043FF077E41FF077C3FFF06793DFF047539FF168E57FF27BA84FF1CB37A
      FF1AB177FF19AF74FF16AD72FF15AA6FFF14A76CFF13A569FF12A266FF119F63
      FF109E61FF0E9B5FFF0E995CFF0D985BFF0C9759FF0A9456FF099253FF0B9B5E
      FF0D3E289F0000002C0321140B00000000000000000000000000000000000000
      000000000000000000000000000000000000000001000000040000000B000000
      1800000030000000527B7A78FE878684FF939290FF9F9E9CFFA9A8A6FFAEADAC
      FFAEAEACFFABAAA9FFA5A5A2FF9F9F9CFF9C9C98FF9C9B97FF9F9E9AFFA3A29F
      FFAAA9A5FFB3B2AEFFBCBBB7FFC5C5C1FFCFCFCAFFD8D8D4FFE1E1DDFFEBEAE6
      FFF3F3EEFFF6F7F6FFF8F9F9FFF8F9F9FFF8F9F9FFF6F7F7FFF4F5F4FFEEF1F0
      FFE9EEECFFE4EAE7FFDFE7E3FFD9E4DEFFD2E1D8FFC8DBD1FFC0D7CAFFB8D3C5
      FFAECCBBFF9BBCAAFF809F8DFF337F5BFF008E4AFF00843FFF008540FF008440
      FF00843FFF00843FFF00843FFF00843FFF008540FF028744FF048948FF048C4B
      FF088F50FF099356FF0D985CFF0E9B60FF14A168FF15905DFF025A26FF025E2A
      FF03622DFF036530FF046933FF056D36FF067138FF06763CFF077A40FF087E41
      FF088143FF098446FF0A8648FF0C884AFF0D8A4CFF0D8C4DFF0E8C4EFF0E8D4F
      FF0E8D4FFF0E8D4FFF0F8D4EFF0E8C4EFF0E8C4DFF0D8A4CFF0D8A4AFF0B8749
      FF0A8647FF0A8345FF088043FF087E40FF077B3FFF05783BFF158D54FF2ABB87
      FF1EB57CFF1CB379FF1AB076FF17AC72FF15A96EFF14A76BFF13A468FF12A164
      FF109F62FF109D60FF0E9A5DFF0D995CFF0D975AFF0A9456FF0A9354FF0A9658
      FF146844CB000000330000001006372201000000000000000000000000000000
      0000000000000000000000000000000000000000010000000300000009000000
      1400000029000000497C7B79FE878785FF949391FFA0A09EFFAAA9A8FFB0B0AE
      FFB0B0AFFFADACAAFFA6A6A4FFA1A09DFF9D9C99FF9D9C97FF9F9E9AFFA3A29F
      FFABA9A5FFB2B1AEFFBBBAB6FFC5C4BFFFCECDC9FFD7D7D3FFDFDFDBFFE7E7E3
      FFEFEFEAFFF1F2F1FFF2F3F3FFF2F3F2FFF0F2F1FFECEFEEFFE7EBE9FFDDE3E0
      FFD0DAD5FFC2CFC8FFB4C5BBFFA4BCAEFF95B2A2FF8AAB98FF80A691FF77A28B
      FF71A086FF65937AFF527B65FF168052FF008944FF00853FFF008440FF00853F
      FF008440FF00853FFF008540FF008540FF008743FF038947FF048D4BFF079152
      FF0B9558FF0C995DFF0F9D62FF14A36AFF168E5CFF015A27FF025F2BFF03622E
      FF046631FF056A35FF066F38FF06733CFF07793FFF087E42FF098145FF0A8547
      FF0C8849FF0D8B4CFF0F8D4EFF109050FF119252FF119353FF129354FF129354
      FF129455FF129655FF129555FF129455FF129354FF119253FF109150FF0F8F4F
      FF0D8C4CFF0C894AFF0B8647FF098344FF087F42FF077C40FF06773CFF148851
      FF2CBB88FF20B57DFF1DB37AFF1CB178FF18AD73FF16A96EFF14A66AFF12A366
      FF12A064FF119E61FF0F9B5FFF0E995CFF0D985BFF0C9658FF0A9355FF0A9355
      FF128556E30100004000000015073D2602000000000000000000000000000000
      0000000000000000000000000000000000000000010000000200000007000000
      10000000210000003D7D7C7AFE898886FF959492FFA2A1A0FFACABAAFFB1B1AF
      FFB1B1B0FFAEADACFFA8A7A5FFA1A19EFF9E9D9AFF9D9C97FF9E9D9AFFA2A19E
      FFA9A8A4FFB1B0ADFFB9B9B5FFC2C2BDFFCBCBC6FFD3D3CFFFDBDBD6FFE3E3DD
      FFE8E9E5FFE8EAE8FFE4E7E4FFDADDDBFFCACFCCFFBCC3BDFFAAB5AEFF9EACA3
      FF94A69BFF8BA295FF859F90FF819F8EFF7D9E8DFF7A9E8BFF749D88FF709C84
      FF6A9A82FF608E75FF4A715CFF0D8A52FF008641FF008440FF008540FF008540
      FF008540FF008641FF008641FF008742FF018A46FF058E4EFF059354FF0A9759
      FF0C9A5DFF0F9E63FF13A46CFF158A59FF015927FF025E2CFF04622FFF046633
      FF066C37FF06723AFF07773EFF097C41FF0A8145FF0B8548FF0C884AFF0E8B4D
      FF109050FF129353FF129555FF149756FF149858FF169A59FF179B5BFF179C5C
      FF179C5CFF179D5CFF169C5BFF159A5BFF159A5AFF149858FF139656FF129354
      FF119152FF0F8F4FFF0E8B4CFF0C8749FF0B8446FF0A8143FF087D40FF06783C
      FF12864EFF2DBB88FF20B67EFF1EB47BFF1CB078FF1AAE75FF17AA70FF14A66A
      FF12A265FF109F63FF119D60FF0E9A5DFF0E985CFF0D9659FF0B9456FF0A9254
      FF159A64F9020302500000001907412803000000000000000000000000000000
      0000000000000000000000000000000000000000010000000208080805000000
      0B00000019000000307D7C7AFE898886FF969593FFA3A2A1FFADADABFFB2B2B1
      FFB3B2B1FFAFAEADFFA8A8A5FFA2A19FFF9D9C99FF9C9B96FF9E9D99FFA1A19D
      FFA8A7A3FFAFAEABFFB6B6B2FFBEBEBAFFC7C7C3FFD1D1CDFFD8D9D5FFD7D8D5
      FFCCCECBFFBEC1BEFFAEB3AFFFA3AAA5FF9CA49EFF98A29CFF95A29AFF90A197
      FF899D91FF839A8CFF7B9686FF71907EFF688D78FF618972FF5B876FFF56856B
      FF508166FF44755AFF325B44FF059356FF00843FFF00853FFF008540FF008541
      FF008641FF008642FF008743FF008B47FF049150FF069455FF07975AFF0C9B5E
      FF0E9E64FF15A66EFF118655FF015928FF035F2DFF036231FF056734FF066D39
      FF06733CFF097840FF0A7D44FF0B8447FF0D894BFF0E8E4EFF0F9151FF129553
      FF139756FF159959FF189B5BFF199D5DFF1A9F5EFF1BA260FF1CA361FF1CA362
      FF1CA463FF1CA463FF1BA463FF1BA361FF1AA060FF199E5EFF179D5DFF159A5A
      FF149858FF139554FF119151FF0F8E4EFF0E8A4AFF0C8547FF0A8143FF097D40
      FF06773CFF10834BFF2EBA87FF21B67FFF1EB37BFF1CB078FF1AAD74FF18AA71
      FF15A66BFF12A064FF109E61FF0F9B5FFF0E995CFF0D975AFF0C9557FF0A9153
      FF11A168FE08140E640000001D05321F04000000000000000000000000000000
      000000000000000000000000000000000000000000000000010A0A0A03121211
      0800000011000000227E7D7BFD8B8A87FF969693FFA3A3A1FFAEADACFFB3B2B1
      FFB3B2B1FFB0AFADFFA9A8A5FFA1A09EFF9D9C99FF9B9A96FF9C9B97FF9E9E9B
      FFA5A4A0FFADACA9FFB7B6B3FFC4C4C1FFCBCBCAFFC4C4C3FFB8B9B7FFABADAA
      FFA3A7A2FFA0A5A1FF9FA4A0FF989F9AFF909992FF859088FF7A887FFF728378
      FF6B8073FF647D6EFF5E7A6AFF577764FF517660FF57816AFF608A72FF67937B
      FF6A967EFF648E77FF496E59FF069858FF00843FFF008540FF008541FF008641
      FF008743FF008944FF008E4BFF009250FF069455FF07985AFF0A9B5FFF0E9F64
      FF15A770FF118152FF015928FF025E2DFF046331FF056735FF066E3AFF07743E
      FF097C41FF0A8146FF0C864AFF0E8B4DFF109050FF119453FF139856FF169C5A
      FF189F5DFF1BA15FFF1DA361FF1EA664FF20A767FF21A868FF21A96AFF22AA6C
      FF22A96CFF22AA6BFF21A96BFF20A968FF1FA867FF1EA765FF1CA563FF1AA25F
      FF189F5DFF169C5BFF149857FF129353FF118F4FFF0F8B4BFF0C8547FF0B8244
      FF087D40FF06783CFF0E7F46FF2EB886FF21B67FFF1FB37BFF1CB077FF1AAC74
      FF19AA71FF15A66CFF12A165FF109D5FFF0E9A5DFF0D975AFF0C9558FF099254
      FF11A369FF0D281A7B0000002003211406000000000000000000000000000000
      000000000000000000000000000000000000000000000000010C0C0C0231302F
      040000000B000000177F7E7BFD8A8986FF969693FFA4A3A1FFAEADACFFB3B2B1
      FFB3B2B1FFAEAEACFFA8A7A5FFA09F9EFF9B9A97FF999894FF999895FF9F9E9B
      FFACABA8FFBBBCBAFFBFBFBEFFB5B6B4FFA9AAA7FFA2A4A1FFA1A3A1FF9FA19E
      FF959894FF888D89FF7C817CFF757C76FF6F7871FF69756CFF637268FF728478
      FF889A8FFF94A69CFFA4B8ACFFB4C9BDFFBED4C7FFBCD4C5FFB4D1C0FFAECDBC
      FFA4C5B2FF8DAE9BFF5A7E6AFF049A59FF00843FFF008541FF008742FF008743
      FF008A47FF00904EFF009251FF019555FF07985BFF079C60FF0E9F65FF10A36B
      FF0F7247FF014A1FFF025025FF035427FF045A2CFF05612FFF066633FF076D36
      FF09733AFF0A773DFF0B7E41FF0D8445FF0E8848FF11904EFF179E5CFF1BA25F
      FF1DA663FF20A866FF22AA6AFF24AD6DFF25AF71FF26B074FF27B175FF28B276
      FF28B275FF27B276FF27B175FF26B174FF25B073FF23AE70FF1EA765FF189C58
      FF179954FF159450FF128E4EFF108A4AFF0F8646FF0D8142FF0B7C3EFF09763A
      FF087137FF066D34FF056730FF0B6D38FF28AF7CFF22B67FFF1EB27AFF1CAF76
      FF1AAC73FF18AA6FFF16A56CFF13A166FF0E9B5EFF0D985BFF0C9659FF0A9254
      FF12A469FF0C2E1F860000002204221506000000000000000000000000000000
      000000000000000000000000000000000000000000000000000F0F0E01383837
      033A3A39060000000E7F7E7BFD898886FF969593FFA3A2A1FFADADABFFB2B1B0
      FFB2B1B0FFADADABFFA6A5A3FF9E9D9BFF989895FF999895FFA4A3A0FFB5B5B3
      FFB7B6B4FFA9A9A8FFA0A1A0FF9FA09EFF9E9E9CFF929391FF848582FF787A77
      FF727571FF6C706CFF6D726EFF8B918CFFA4ABA6FFBFC6C1FFD6DDD9FFDAE1DC
      FFD6DFDAFFD3DED7FFCFDCD5FFCADAD0FFC3D8CCFFBDD5C7FFB6D2C1FFAFCFBD
      FFA4C6B3FF8CAE9BFF557E69FF029C5AFF00853FFF008641FF008743FF008C49
      FF009250FF009352FF009555FF03995AFF099C61FF09A066FF11A46BFF11A26B
      FF0F8D59FF12905CFF179562FF1A9966FF1D9D6BFF21A370FF25A775FF28AC7A
      FF2DAF7DFF31B382FF34B787FF38BB8BFF3CBE8EFF3DBD8CFF1CA260FF1FA866
      FF22AB6BFF25AD6FFF28B173FF2AB376FF2BB57AFF2CB67CFF2DB87EFF2DB97E
      FF2DB97EFF2DBA80FF2DB97FFF2BB87EFF2AB77BFF29B478FF3ABB86FF51CAA0
      FF4DC89BFF49C498FF46C194FF41BE8FFF3CBB8BFF38B786FF34B482FF2FAF7D
      FF2AAD78FF25AA74FF22A56FFF1EA26BFF20AB75FF25B882FF22B47EFF1EB179
      FF1CAE75FF1AAB72FF17A86EFF15A56CFF13A166FF0E995CFF0C9759FF0A9354
      FF11A469FF0A31208A0000002304231607000000000000000000000000000000
      0000000000000000000000000000000000000000000000000013131301434241
      0158585603191919087E7D7BFD898886FF959593FFA2A1A0FFABABA9FFB0B0AF
      FFAFAFAEFFABAAA9FFA2A19FFF9C9B9AFFA1A09EFFB1B1AFFFB0AFAEFFA1A1A0
      FF9C9B99FF9D9D9BFF949492FF858482FF777673FF70716DFF6C6D69FF81837F
      FFA1A39EFFC3C6C2FFDCDFDDFFE0E3DFFFE0E4E1FFE0E5E2FFDFE4E0FFDDE3DF
      FFDAE2DDFFD5E0D9FFD1DED6FFCCDDD2FFC5D9CEFFBFD7CAFFB8D3C2FFB1D0BE
      FFA6C6B4FF8DAE9BFF527E68FF009D5AFF008540FF008743FF008E4BFF009352
      FF009554FF009757FF00995AFF049C60FF09A166FF0CA46CFF13A871FF15AD77
      FF1AB07DFF22B582FF28B989FF2EBC8EFF33C093FF39C398FF3FC79CFF46CBA1
      FF4ACEA5FF4FD1A9FF55D3ACFF59D5B0FF5ED8B2FF5BD3ABFF20AA68FF24AC6E
      FF28AF71FF2AB277FF2CB67BFF2EB87FFF2FBA81FF31BC83FF32BD84FF33BE86
      FF33BF88FF32BE88FF32BE88FF31BE86FF30BD84FF2EBB81FF4CC99BFF7AE0C4
      FF74DEBFFF6FDDBCFF6BDBB8FF65D9B5FF5FD6B1FF59D3ACFF53D0A8FF4DCEA3
      FF46CA9DFF3FC798FF39C594FF33C190FF2DBE8AFF28BA86FF25B782FF20B37D
      FF1EAF78FF1CAC74FF19AA71FF16A76EFF16A46BFF12A066FF0D985BFF0B9455
      FF10A569FF0732228C0000002304231607000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000004F4E4C
      01636260026F6F6D047E7D7BFD888786FF949391FFA09F9EFFA9A8A7FFADADAC
      FFABABA9FFA6A6A4FFA4A4A2FFAEAEADFFABABA9FF9C9C99FF969694FF979796
      FF8C8C8AFF7A7976FF70706EFF6B6A68FF7F807CFF9FA09BFFC4C5C0FFD4D5D0
      FFDBDDD7FFDEE0DEFFE1E3E2FFE2E5E3FFE3E6E3FFE2E6E4FFE0E6E2FFDFE5E2
      FFDCE4E0FFD8E2DCFFD3DFD8FFCEDED5FFC7DBCFFFC1D7CBFFBBD5C5FFB2D0BE
      FFA7C8B5FF90B09DFF567E6BFF019E5CFF008641FF008F4CFF009554FF009655
      FF009858FF009A5BFF009E5FFF08A065FF0BA56BFF0FA971FF14AD77FF19B17D
      FF1DB583FF28B989FF2CBD8EFF31C093FF3AC398FF3EC89DFF45CBA1FF4CCEA5
      FF51D0AAFF54D3ADFF5BD6B1FF60D8B5FF65DAB7FF62D5B0FF23AE6EFF28B375
      FF2BB579FF2EB77DFF30B981FF33BD86FF35BF89FF36C08AFF37C18CFF37C28E
      FF38C38FFF38C490FF38C590FF37C48FFF35C28DFF32C08BFF52CEA3FF82E4CA
      FF7BE1C5FF77DFC1FF71DEBEFF6CDBB9FF67D9B5FF60D6B2FF59D3ADFF53D0A7
      FF4CCCA2FF45CA9DFF3EC797FF38C393FF31C08DFF2CBC88FF27B985FF23B580
      FF21B27BFF1EAF77FF1AAC73FF18A86FFF17A56DFF14A369FF129F65FF0C9557
      FF12A56BFF0932218A0000002104241706000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      006D6C6A01777675027D7C7AFD868683FF92918FFF9E9D9BFFA5A5A3FFA7A7A6
      FFA8A7A6FFACACAAFFADACABFF9A9A98FF91908FFF939391FF878684FF747270
      FF6C6B68FF706E6DFF8B8B89FFB0AFACFFC0C0BBFFC8C8C3FFD0D0CBFFD7D8D3
      FFDDDFD9FFE1E3E1FFE3E6E4FFE4E7E6FFE5E9E6FFE5E9E6FFE4E9E6FFE1E7E4
      FFDEE6E2FFDBE4DFFFD6E2DBFFD0E0D6FFCADDD2FFC2D9CCFFBCD6C6FFB4D2C0
      FFA8C9B7FF92B29FFF5B816DFF04A05FFF008D4AFF009555FF009757FF00995A
      FF009B5CFF009E60FF00A165FF09A56BFF0BA971FF10AD77FF17B07CFF1DB483
      FF22B888FF2CBC8EFF30C093FF37C398FF3EC89DFF44CBA2FF4ACEA5FF52D1AA
      FF57D3AEFF5BD6B2FF61D9B5FF66DBB8FF6CDCBCFF68D7B5FF27B274FF2CB67A
      FF30B97FFF33BC84FF35BD88FF37BF8CFF38C18EFF3AC491FF3BC694FF3DC796
      FF3DCA97FF3DCB98FF3CCA99FF3BC997FF3AC896FF38C694FF58D1A9FF89E6CE
      FF84E4CBFF7FE2C7FF79E0C3FF73DDBFFF6EDCBAFF68D9B6FF60D6B1FF59D2AB
      FF52CFA6FF4BCCA1FF43C99BFF3CC596FF35C291FF2FBF8BFF2BBC87FF26B782
      FF22B47EFF20B07AFF1CAD75FF19A972FF17A76EFF14A46BFF13A268FF119D62
      FF12A76DFF0C3021860000002005251806000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000007E7D7B017D7C7AFD858482FF8F8F8DFF999997FFA0A09EFFA5A4A3
      FFAFAFAEFFA09F9DFF8E8E8CFF8D8D8BFF878684FF73716EFF696866FF757471
      FF91918EFFAAA9A6FFB1B1ADFFB9B9B5FFC1C1BCFFCACAC5FFD2D2CDFFD9DAD5
      FFE0E1DDFFE3E5E3FFE6E8E6FFE8EAE8FFE8EBE9FFE8EBE8FFE6EBE8FFE5EAE6
      FFE1E8E3FFDCE6E1FFD8E3DCFFD2E1D9FFCCDED3FFC5DACEFFBED7C9FFB5D3C1
      FFAACBB8FF94B5A2FF638471FF06A467FF009555FF009758FF009A5BFF009C5E
      FF009E61FF00A165FF00A56AFF0CA970FF0DAC76FF15B17BFF18B482FF22B888
      FF26BC8DFF31C093FF35C498FF3CC89DFF44CBA2FF4ACEA6FF4FD0AAFF56D3AE
      FF5CD6B2FF61D8B6FF67DAB9FF6BDCBCFF73DEBFFF6EDAB8FF2AB579FF2FB97F
      FF33BC84FF36BF88FF38C28DFF3AC290FF3CC593FF3EC896FF3FC999FF40CD9C
      FF41CE9EFF40CE9FFF40CE9EFF3FCD9EFF3ECD9DFF3CCB99FF5DD5AEFF8FE8D2
      FF8AE7CFFF85E5CCFF80E2C8FF7AE0C3FF75DEBEFF6EDBBAFF66D8B5FF5FD5B0
      FF58D2AAFF51CEA4FF48CBA0FF41C89AFF3AC494FF32C08EFF2DBD8AFF29B985
      FF25B581FF21B27CFF1FAF78FF1BAB74FF18A870FF15A56DFF13A26AFF11A066
      FF1AB079FF0E2C1E7D0000001D05251805000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007B7B78FD83827FFF8C8B89FF939391FFA09F9DFFAAA9A8
      FE929290FF878684FF898886FF777573FF686764FF73716FFF8D8C89FF9D9C98
      FFA3A29FFFACABA7FFB3B2AFFFBABAB6FFC3C3BEFFCCCBC6FFD4D4CFFFDBDCD7
      FFE3E4DFFFE6E7E5FFE9EBE9FFEBECEBFFEAEDECFFEAEDEBFFE9EDEAFFE7ECE9
      FFE4EAE7FFDFE7E3FFDBE5DFFFD5E3DAFFCEDFD5FFC6DBCFFFBFD8CAFFB7D4C3
      FFADCDBAFF97B8A5FF6E8A79FF07AB75FF009959FF009A5CFF009D5FFF009F62
      FF00A265FF00A569FF01A86EFF0EAC75FF0EB07BFF17B480FF1AB886FF26BD8D
      FF29BF92FF34C398FF3BC79DFF3ECBA1FF4ACEA6FF4ED0AAFF55D4ADFF5BD5B2
      FF61D8B5FF67DAB8FF6BDDBCFF71DEBEFF78E0C2FF72DBBBFF2DB77CFF32BB83
      FF36BE89FF38C28DFF3BC591FF3EC895FF40C998FF41CB9BFF42CC9EFF43CEA0
      FF44CFA2FF44CFA3FF44D0A4FF43D1A4FF42D0A3FF40CEA0FF62D8B4FF96EAD5
      FF90E9D2FF8CE7CFFF86E4CCFF80E2C8FF7BE0C2FF74DDBEFF6CDBB9FF65D7B4
      FF5ED4AEFF55D1A8FF4DCDA3FF46CA9DFF3EC797FF35C291FF30BF8CFF2CBB88
      FF27B783FF23B37EFF20B079FF1CAC75FF19AA72FF16A66EFF14A46BFF12A167
      FF21B481FF0F21186B0000001A0C4E3503000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007A7976FD807F7CFF868584FF949492FFA2A2A0FF8A8987
      FF82827FFF81807EFF6A6865FF6B6967FF83827FFF92928EFF979693FF9E9D99
      FFA5A39FFFADACA8FFB4B4B0FFBCBBB8FFC5C4C0FFCDCDC9FFD5D5D1FFDDDED9
      FFE4E6E0FFE9EAE8FFEBEDEBFFECEEEDFFEEF0EEFFEDF0EEFFEBEFECFFE9EDEB
      FFE6ECE8FFE2EAE5FFDCE6E1FFD7E5DCFFCFE0D6FFC9DDD1FFC0D8CBFFB9D5C4
      FFAECFBCFF9CBCAAFF779584FF11A575FF009C5EFF009D5FFF00A063FF00A266
      FF00A56AFF00A86EFF01AC72FF0FB079FF0FB37FFF18B785FF20BB8CFF29BF91
      FF2CC296FF38C79CFF3ECAA0FF42CCA4FF4DCFA8FF52D2ADFF59D5B0FF61D7B4
      FF65DAB8FF6BDBBBFF70DEBEFF76DFC1FF7DE1C5FF76DDBDFF2FBC80FF35BE88
      FF38C18CFF3AC492FF3CC995FF3FCB99FF41CD9CFF43CDA0FF45CFA1FF46D1A4
      FF46D1A6FF47D1A8FF46D2A9FF46D3A9FF45D3A8FF43D2A5FF65DAB9FF9CECD8
      FF95EAD5FF92E9D2FF8CE6CEFF86E5CBFF81E2C7FF7ADFC1FF72DDBDFF6BD9B7
      FF64D6B1FF5AD3ACFF52CFA5FF49CCA0FF42C89AFF39C494FF32C08EFF2EBD8A
      FF29B985FF26B480FF22B27CFF1DAE77FF1AAB73FF17A76FFF15A56CFF13A369
      FF26B181FC0306044E000000150E4E3502000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000767573FD7A7977FF868683FF9B9A99FE858583FF7D7D7B
      FF787775FF656462FF7B7A77FF8D8C89FF8F8F8BFF93928FFF989793FF9F9E9A
      FFA5A5A0FFADADA9FFB6B5B0FFBDBDB9FFC6C6C1FFCFCFCAFFD8D8D3FFE0E0DA
      FFE8E8E3FFEBECEAFFEDEFEDFFEFF1F0FFF0F2F0FFF0F2F0FFEEF1EFFFECF0ED
      FFE8EEEAFFE4EBE7FFDFE8E2FFD9E6DEFFD1E2D8FFCBDED3FFC2DACCFFBAD6C6
      FFB0D0BEFFA0C1AEFF7F9F8DFF1F9F75FF00A267FF00A064FF00A367FF00A56B
      FF00A86FFF00AC72FF01AF78FF11B37EFF10B784FF1CBA89FF24BE90FF2CC295
      FF2EC59AFF3DC99FFF41CCA3FF47CFA7FF51D2ACFF58D4B0FF5DD7B3FF65D9B7
      FF69DBBAFF6FDDBEFF75DFC1FF7AE1C4FF81E2C8FF7ADEC0FF31BC84FF37C08C
      FF3AC391FF3DC695FF40CA9AFF42CB9DFF44CE9FFF46D0A3FF47D0A6FF47D2A9
      FF49D3AAFF49D5ABFF49D6ABFF49D5ADFF48D4ADFF46D3AAFF69DDBDFFA0EDDB
      FF9AEBD7FF97EAD5FF91E8D2FF8CE5CEFF86E4CAFF7FE1C4FF77DEC0FF70DCBB
      FF68D8B5FF5FD4AFFF57D2A9FF4DCDA3FF45C99DFF3CC697FF35C290FF30BE8C
      FF2ABB87FF28B682FF23B37DFF1EAF79FF1CAC75FF18A971FF16A76EFF16A66E
      FF2CA67CEF0201013D000000110F4C3501000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000737270FD777775FF91918FFE807F7CFF777774FF747371
      FF6A6966FF878684FF8E8E8AFF8E8E8BFF91908DFF94938FFF999894FF9F9E9A
      FFA6A5A1FFAEADA9FFB6B6B1FFBEBEBAFFC8C8C3FFD1D1CCFFD9D9D4FFE2E2DC
      FFE9EAE5FFEDEEECFFF0F1F0FFF2F2F1FFF1F3F2FFF1F3F2FFF0F3F1FFEEF1EF
      FFEBEFECFFE6EDE9FFE1EAE5FFDBE7E0FFD4E3DAFFCCDFD5FFC4DBCEFFBBD6C8
      FFB2D1BEFFA4C5B2FF89A997FF349474FF00AA70FF00A367FF00A56BFF00A86F
      FF00AB73FF00AF76FF01B27BFF12B682FF12B988FF20BD8DFF26C093FF2EC499
      FF30C89DFF40CBA3FF45CEA6FF49D0AAFF54D3AEFF5AD6B2FF60D8B6FF67D9B9
      FF6EDCBCFF73DEBFFF79E0C3FF7DE2C7FF85E4CAFF7FE0C2FF34BD88FF39C28D
      FF3CC893FF3EC998FF41CB9CFF44CDA0FF46D0A2FF47D2A6FF49D4A9FF4AD5AC
      FF4AD5AFFF4BD5AFFF4AD6AFFF4AD7AFFF49D7AFFF48D5ADFF6CDFBEFFA4EEDC
      FF9FECD9FF9AEBD7FF96E9D4FF90E7D0FF8AE5CCFF84E2C8FF7DE0C3FF74DDBD
      FF6DDAB7FF63D6B2FF5BD2ABFF51CFA5FF48CBA0FF3FC899FF38C393FF33C08E
      FF2DBC89FF2AB784FF24B480FF20B17BFF1CAD76FF19A973FF17A770FF1AAB75
      FF298564D20000002B0416100C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000006F6E6CFD838280FE81807DFF6F6E6CFF6E6D6AFF72716E
      FF8F8F8CFF908F8EFF91908DFF908F8DFF91908EFF959490FF999894FF9F9F9B
      FFA7A6A2FFAFAEABFFB7B6B2FFBFBFBBFFC9C9C4FFD2D2CDFFDBDBD6FFE4E4DE
      FFEBECE6FFEFF0EFFFF2F3F2FFF3F4F3FFF4F5F4FFF4F6F4FFF2F4F3FFF0F3F1
      FFEDF1EFFFE8EEEBFFE3EBE6FFDDE8E1FFD6E5DCFFCEE0D5FFC6DCD0FFBDD8C9
      FFB4D2C0FFA7C9B5FF8FAF9DFF4C8B72FF01B781FF00A56AFF00A86FFF00AB73
      FF00AE76FF00B17AFF02B47FFF13B886FF13BC8BFF22BF90FF28C396FF30C79C
      FF33CAA0FF42CDA5FF48CFA9FF4ED2ADFF58D4B0FF5CD7B4FF63D9B7FF6BDBBB
      FF71DDBFFF77DFC2FF7CE1C5FF81E2C8FF88E4CBFF82E1C4FF34C08AFF3AC391
      FF3DC896FF40CB9BFF43CD9FFF45CEA2FF47D0A5FF48D3A9FF4AD4ABFF4BD6AD
      FF4CD5B0FF4CD6B1FF4CD7B2FF4BD8B1FF4AD8AFFF48D6ADFF6EDFC0FFA7EEDD
      FFA2EDDBFF9EECD9FF9AEAD6FF94E8D2FF8EE6CEFF88E3CAFF80E1C5FF78DEC0
      FF71DBBAFF67D7B4FF5ED4AEFF54D0A8FF4BCDA2FF41C99BFF3BC595FF35C190
      FF2FBC8BFF2AB886FF27B581FF21B27CFF1DAE78FF1AAA74FF18A871FF23B582
      FF1F5944AA00000022092C1F0700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000006D6C6AFD868583FE71716EFF6B6A68FF777674FF91918F
      FF939390FF939290FF93928FFF92918FFF93938FFF969591FF9A9996FFA09F9C
      FFA8A7A3FFB0AFACFFB8B8B3FFC1C0BCFFCBCAC5FFD3D3CFFFDDDCD7FFE6E5E0
      FFEDEDE8FFF1F2F0FFF3F4F3FFF6F7F6FFF6F7F7FFF6F7F6FFF5F7F5FFF1F4F3
      FFEFF2F0FFEBF0ECFFE5ECE8FFDEE9E3FFD7E5DDFFCFE1D7FFC8DDD1FFBED8CA
      FFB5D3C2FFAACBB8FF95B6A3FF678A77FF06BC8BFF00A86EFF00AB72FF00AE76
      FF00B17AFF00B47EFF00B782FF12BB89FF13BE8FFF22C193FF2BC599FF32C99E
      FF37CBA2FF45CFA7FF49D0ABFF51D3AEFF5BD5B2FF60D7B6FF67DABAFF6FDCBD
      FF74DEC0FF79E0C3FF7FE2C7FF84E4CAFF8BE5CDFF84E2C6FF35C28DFF3BC693
      FF3FC999FF41CB9CFF44D0A2FF46D1A6FF48D2A8FF4AD4ABFF4AD5AEFF4CD6AF
      FF4DD9B1FF4DD9B1FF4DDAB1FF4CD9B1FF4BD8B1FF49D7AFFF70E0C1FFAAEEDE
      FFA5EEDCFFA2EDDAFF9DEAD7FF97E9D4FF92E7D0FF8CE4CCFF84E2C8FF7DDFC2
      FF75DCBDFF6BD8B6FF61D5B0FF57D2AAFF4ECEA3FF44CA9CFF3DC697FF36C192
      FF31BD8CFF2CBA87FF27B683FF23B27EFF1FAF7AFF1BAC76FF17A971FF2DBF8F
      FF142E23770000001A0E412E0400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000007C7C7901787775FB777673FF676764FF797876FF908F8DFF959492
      FF969694FF969593FF959491FF939290FF94938FFF969692FF9B9A96FFA1A09D
      FFA8A7A4FFB1B0ACFFB9B9B4FFC2C1BDFFCCCBC7FFD5D4D0FFDEDEDAFFE7E7E1
      FFEFEFEAFFF2F3F2FFF5F6F6FFF7F8F8FFF8F9F8FFF8F8F7FFF6F8F7FFF4F6F5
      FFF0F3F1FFEDF1EEFFE6EDE9FFE0EAE4FFD9E6DFFFD1E2D8FFC9DED2FFBFD9CB
      FFB6D3C2FFADCEBBFF9BBDA9FF7A9887FF1CAE85FF00AE76FF00AD76FF00B07A
      FF00B47EFF00B681FF00B986FF11BC8CFF15C091FF1EC396FF2DC69BFF33CAA1
      FF3BCDA4FF46CFA9FF4AD2ADFF53D3B0FF5DD6B4FF62D9B8FF69DBBBFF72DDBE
      FF77DFC2FF7CE1C5FF83E3C9FF87E4CCFF8DE6CFFF87E2C7FF36C38EFF3CC996
      FF40CA9AFF43CC9FFF45D0A3FF47D2A8FF49D3ABFF4BD5ACFF4CD7B0FF4DD7B1
      FF4ED8B2FF4ED9B3FF4CD9B4FF4CD9B2FF4BD9B1FF49D7B0FF70E0C2FFADEFDF
      FFA8EEDCFFA4EDDBFF9FEBD8FF9BEAD5FF95E8D2FF8FE6CEFF87E3C9FF80E0C3
      FF77DDBEFF6DD9B8FF64D6B2FF5AD2ACFF50CFA5FF46CB9EFF3FC699FF38C293
      FF32BE8DFF2DBA88FF28B783FF23B37FFF1FB07BFF1AAC77FF1AAB75FF36B58C
      F7050706450000001213533C0100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000BDBDBC05777775FC6D6C6AFF706F6DFF8C8C8AFF939391FF989795
      FF9A9997FF989796FF979694FF959492FF959491FF979693FF9C9B97FFA2A09D
      FFA9A8A4FFB1B0ADFFB9B9B5FFC2C2BDFFCCCDC7FFD5D5D1FFDFDFDAFFE8E8E3
      FFF0F0ECFFF4F4F4FFF7F8F8FFF8F9F9FFF9FAFAFFF9FAF9FFF8F9F8FFF5F7F6
      FFF2F4F3FFEEF2F0FFE8EEEAFFE2EAE5FFD9E7E0FFD3E3D9FFCBDED3FFC1D9CB
      FFB8D4C4FFAECEBCFF9FC2AEFF87AA96FF3B987AFF00BA86FF00AF78FF00B37C
      FF00B681FF00B984FF00BB89FF11BF8EFF16C294FF1FC598FF2EC99EFF35CBA2
      FF3DCEA7FF47D1AAFF4CD2AEFF56D5B2FF5FD7B5FF64D9B9FF6CDCBCFF74DEBF
      FF79DFC3FF7EE2C7FF85E4CAFF89E5CDFF8FE7CFFF88E3C9FF36C591FF3CCA98
      FF40CC9DFF43CEA2FF46D1A6FF47D4AAFF4AD6ADFF4CD6B0FF4DD6B0FF4FD8B2
      FF50D8B3FF50D9B5FF4FD9B4FF4ED9B4FF4CD8B2FF4AD6B1FF71E0C3FFB0F0DF
      FFA9EEDDFFA5EDDBFFA2ECD8FF9CEAD6FF97E9D2FF91E6CFFF8AE3CBFF83E1C6
      FF79DEBFFF6FDBB9FF66D7B3FF5CD3ADFF51D0A6FF47CC9FFF41C79AFF39C294
      FF33BE8EFF2EBB89FF28B885FF24B380FF20B17CFF1BAD77FF22B481FF2E8566
      CE000000270B2F220B0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000009D9D9B03797876F96A6967FF858482FF8F8F8DFF979694FF9C9B98
      FF9D9D9AFF9C9B99FF999896FF969693FF979693FF989793FF9C9B97FFA2A19E
      FFA9A8A5FFB1B1ADFFBABAB5FFC3C3BFFFCDCDC9FFD7D6D2FFE0E0DCFFE9E9E4
      FFF1F2EDFFF5F6F5FFF8F8F8FFFAFAFAFFFBFBFBFFFAFBFBFFF9FAFAFFF7F8F7
      FFF3F6F4FFEFF3F0FFEAEFECFFE3EBE7FFDCE8E0FFD4E3DAFFCCDFD5FFC2DACD
      FFBAD5C4FFAFCFBDFFA4C7B2FF8EB29DFF608A75FF05C89AFF00B17BFF00B580
      FF00B883FF00BB87FF00BD8BFF0CC191FF18C496FF19C79BFF31CAA0FF34CDA4
      FF3FCFA8FF45D1ACFF50D4B0FF58D6B3FF5FD8B7FF67DABAFF6EDCBDFF76DEC1
      FF7CE0C5FF81E2C8FF88E4CCFF8CE6CFFF91E8D1FF8AE4CAFF37C794FF3DCB9B
      FF41CD9FFF44D0A4FF46D2A8FF48D5ADFF4BD6AFFF50D7B1FF51D7B2FF52D9B3
      FF52DAB5FF53DAB6FF52DAB5FF51DAB4FF4ED8B3FF4AD7B0FF72E1C3FFB0EFE0
      FFABEEDEFFA8EDDCFFA4ECD9FFA0EAD7FF99E9D4FF93E7D0FF8CE4CCFF85E2C6
      FF7BDEC0FF71DBBBFF68D8B5FF5DD4AEFF53D0A7FF4ACCA1FF43C99BFF3AC395
      FF34BE90FF30BC8AFF2AB985FF25B581FF20B27DFF1BAD78FF32C395FF193C2F
      880000001B104432050000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000006E6E6BFC777774FF898886FF929190FF9A9A98FF9F9F9D
      FFA0A09EFF9F9E9CFF9C9B98FF989895FF979694FF999894FF9D9C98FFA3A29E
      FFAAA9A5FFB2B1AEFFBBBAB6FFC3C3BFFFCECECAFFD7D7D3FFE1E1DDFFEAEAE5
      FFF2F2EEFFF7F7F6FFF9F9F9FFFCFCFCFFFDFDFDFFFDFDFCFFFAFBFBFFF8F9F8
      FFF5F7F6FFF0F3F1FFEBF0EDFFE4ECE8FFDDE8E1FFD6E4DCFFCDDFD5FFC3DACD
      FFBAD5C4FFB0CFBDFFA5C9B4FF94B9A4FF779985FF1FB28DFF00B885FF00B783
      FF00BA87FF00BD8AFF00BF8DFF07C293FF19C698FF1AC99CFF2FCBA1FF33CEA6
      FF3FD0A9FF45D2ADFF52D4B1FF5AD6B4FF5FD8B8FF6ADABBFF70DDBEFF77DFC2
      FF7EE1C6FF84E2CAFF89E5CDFF8FE7CFFF93E8D2FF8BE5CBFF37C895FF3DCA9C
      FF40CDA1FF44D2A5FF47D3ABFF49D5ADFF4DD7B0FF50D9B2FF54DAB3FF56DBB5
      FF56DBB6FF56DBB6FF53DBB6FF52DBB4FF4FD9B2FF4BD8B0FF72E0C3FFB2EFE1
      FFADEEDDFFAAEDDCFFA6ECDAFFA0EBD8FF9BE9D4FF95E7D0FF8EE4CDFF86E2C8
      FF7DDFC1FF73DBBBFF69D8B5FF5ED4AEFF53D1A8FF4CCDA1FF44C99BFF3CC395
      FF35BF90FF2FBC8BFF2AB886FF25B582FF1FB27EFF20B17EFF3CB790F4050806
      410000001115553F020000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000006D6D6BFC81807DFF8B8B88FF959492FF9D9D9BFFA2A2A0
      FFA3A3A1FFA2A19FFF9F9D9BFF9A9996FF999795FF9A9995FF9D9C99FFA3A29F
      FFAAA9A5FFB2B1AEFFBBBBB7FFC5C4BFFFCECECAFFD8D8D4FFE1E1DDFFEBEAE6
      FFF3F3EFFFF8F8F7FFFAFAFAFFFDFDFDFFFDFDFDFFFDFDFDFFFCFCFCFFF9FAF9
      FFF5F7F6FFF1F3F1FFECF0EDFFE4ECE7FFDCE8E1FFD5E4DBFFCCDFD4FFC4DACD
      FFB9D4C5FFB0CFBCFFA6C9B4FF98BEA9FF83AA92FF479379FF01C99BFF00B884
      FF00BC88FF00BE8DFF00C08FFF03C394FF19C69AFF1CCA9EFF2DCCA2FF34CEA7
      FF40D1ABFF46D2AEFF54D5B2FF59D7B5FF61D9B9FF6BDBBCFF71DCBFFF78DFC3
      FF80E2C7FF85E3CAFF8AE5CDFF91E7D0FF95E8D3FF8CE5CCFF37C997FF3DCD9E
      FF40CFA3FF44D3A7FF46D4ACFF4CD6AEFF50D7B1FF53D9B4FF54DAB5FF58DBB6
      FF58DBB7FF58DBB6FF57DAB5FF53D9B5FF52D8B3FF4DD7B0FF74E0C2FFB3F0E1
      FFAEEFDEFFAAEDDCFFA6ECDAFFA1EBD7FF9CE9D4FF96E7D1FF8FE5CCFF86E2C7
      FF7DDFC1FF73DCBCFF69D9B6FF5FD5AFFF55D1A8FF4CCDA3FF42C89CFF3DC396
      FF36BF90FF2FBC8CFF2AB886FF26B582FF1EB27EFF2FBF90FF2B6E57B6000000
      210C2F2309000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000737270F4838280FF8D8C8AFF989795FFA1A09EFFA5A5A4
      FFA6A6A4FFA4A4A2FFA09F9DFF9C9C99FF9A9996FF9A9996FF9D9C99FFA3A29F
      FFAAA9A5FFB3B2AEFFBBBBB7FFC5C5C0FFCFCFCBFFD8D8D5FFE2E2DEFFECECE7
      FFF5F4F0FFF8F8F8FFFBFBFBFFFDFDFDFFFDFDFDFFFDFDFDFFFBFCFCFFF8F9F9
      FFF5F7F6FFF0F3F1FFEAEFEDFFE3EAE6FFDAE5E0FFD4E2D9FFCADCD2FFC1D7CB
      FFB6D2C2FFADCDBAFFA3C7B3FF98BFA9FF86AF98FF668A75FF15C59FFF00BC8A
      FF00BE8BFF00BF8FFF00C292FF00C595FF17C89BFF1FCA9FFF26CDA3FF38CFA7
      FF3FD1ABFF48D2AFFF53D5B3FF5AD7B6FF63D9B9FF6BDBBDFF73DDC0FF7ADFC4
      FF80E2C8FF87E3CBFF8CE6CEFF92E7D1FF97E9D4FF8DE5CCFF36C997FF3CCD9F
      FF40CFA3FF42D3A8FF47D5ADFF4CD8B0FF52D8B2FF54D8B4FF57DAB6FF58DBB8
      FF58DBB8FF59DBB8FF58DAB6FF55D8B4FF52D8B3FF4ED8B0FF75E1C3FFB4F0E1
      FFAEEEDEFFABEDDDFFA6ECDAFFA1EAD7FF9DE9D5FF95E7D1FF8FE5CDFF86E2C8
      FF7CDFC2FF73DCBCFF69D9B5FF5DD5AFFF55D1A9FF4DCDA3FF44C89CFF3CC396
      FF36BF91FF2EBC8CFF2AB886FF26B683FF20B380FF41C69EFC0C171259000000
      14175B4403000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000777674F3858481FF8F8F8CFF9A9A98FFA3A3A1FFA9A8A6
      FFA9A9A7FFA7A6A4FFA2A29FFF9D9D9AFF9B9997FF9B9A97FF9E9D99FFA3A29F
      FFAAA9A5FFB3B1AEFFBCBBB7FFC6C5C0FFD0CFCBFFD9D9D5FFE2E2DEFFECEBE7
      FFF5F4EFFFF8F8F7FFFBFBFBFFFCFCFCFFFDFDFDFFFBFCFCFFF9FAFAFFF5F7F6
      FFF1F4F2FFECF0EEFFE6ECE8FFDFE7E2FFD6E1DCFFCEDDD5FFC4D8CDFFBAD2C4
      FFB0CDBCFFA5C7B4FF9BC1ABFF91BBA4FF84B097FF709C83FF3F967BFF01CDA1
      FF00BE8CFF00C191FF00C393FF00C597FF0EC99CFF21CBA0FF22CDA4FF3AD0A8
      FF3DD1ACFF4AD4B0FF4FD6B4FF5CD8B7FF63DABAFF69DCBDFF75DDC1FF79E0C4
      FF80E2C8FF89E4CCFF8DE5CFFF92E8D2FF99E9D5FF8EE6CDFF35CA98FF3BCDA0
      FF3ED1A4FF42D4ABFF45D6AEFF4BD8AFFF50D9B3FF55D9B6FF58DBB7FF59DBB7
      FF59DCB7FF59DCB7FF56DBB7FF54D9B6FF50D8B4FF4BD8AFFF73E0C2FFB4F0E1
      FFAFEFDEFFABEDDCFFA7ECDAFFA2EBD7FF9CE9D5FF96E7D1FF8EE5CDFF85E3C8
      FF7CDFC2FF72DCBCFF67D8B5FF5ED5AFFF55D0A9FF4BCDA2FF44C89CFF3DC396
      FF34BF91FF2FBB8CFF2AB987FF24B583FF32C194FF337D65C300000024061712
      0A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007B7A77FD868582FF91908EFF9D9C9AFFA6A6A4FFACABAA
      FFACACAAFFA9A9A6FFA4A3A1FF9F9E9BFF9B9A97FF9B9A97FF9F9E9AFFA3A29F
      FFAAA9A5FFB3B2AEFFBCBBB7FFC6C5C1FFCFCFCAFFD8D8D4FFE2E1DDFFEBEAE6
      FFF3F3EEFFF7F7F6FFF9F9F9FFF9F9F9FFF9F9F9FFF6F7F7FFF4F5F5FFEFF1F0
      FFEAEDECFFE4E9E7FFDDE5E1FFD5DFD9FFCDDAD2FFC3D4CBFFBAD0C3FFB1CBBC
      FFA9C7B6FFA3C4B1FF9BC1ACFF94BEA7FF8DB8A2FF82AC95FF688C77FF19C8A6
      FF00C293FF00C292FF00C495FF00C699FF06CA9CFF21CBA1FF23CEA5FF35D0A9
      FF3DD2ACFF49D4B1FF4FD6B4FF5DD8B8FF62DABBFF6BDCBEFF73DEC1FF7BE0C5
      FF82E2C9FF88E4CCFF8EE6CFFF93E7D2FF98E9D5FF8FE6CEFF35C999FF39CE9F
      FF3DD2A4FF41D5AAFF45D5AEFF4AD8B0FF50DAB3FF54DAB4FF57DBB6FF59DDB7
      FF5ADCB7FF57DAB6FF56DAB5FF53D9B3FF50D8B2FF4BD6B0FF73E0C2FFB5F0E0
      FFAFEEDEFFABEDDCFFA7ECDAFFA1EBD7FF9BE9D4FF95E7D0FF8DE5CCFF84E2C8
      FF7BDFC1FF70DCBBFF67D8B5FF5ED4AFFF55D0A8FF4CCCA2FF43C79CFF3CC396
      FF34BF90FF2DBB8CFF2AB987FF27B786FF48C9A3FA0E19145800000014134333
      0400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007C7B79FE878684FF939290FF9F9E9CFFA9A8A6FFAEADAC
      FFAEAEACFFABAAA9FFA5A5A2FF9F9F9CFF9C9C98FF9C9B97FF9F9E9AFFA3A29F
      FFAAA9A5FFB2B1AEFFBBBAB6FFC5C4C0FFCECEC9FFD7D7D3FFDFDFDBFFE8E7E3
      FFEFEFEBFFF1F2F1FFF3F4F4FFF2F3F3FFF0F2F1FFEDEFEEFFE9ECEBFFE3E7E5
      FFDEE3E0FFD8DFDBFFD1DAD5FFCAD6D0FFC2D1C9FFB8CCC1FFB0C7BAFFA8C3B4
      FF9DBCABFF93B6A3FF8AB29DFF84B098FF7EAC94FF75A68DFF67967DFF448D75
      FF03D5AEFF00C393FF00C596FF00C79AFF00CA9DFF1DCCA2FF24CFA6FF2CD1AA
      FF3FD2ADFF45D4B1FF51D7B4FF58D8B7FF63DABBFF6BDCBEFF70DEC2FF7CE0C6
      FF82E2CAFF88E4CCFF90E6D0FF94E7D3FF99E9D5FF8FE6CFFF34CA99FF39CEA0
      FF3BD1A4FF3FD3ABFF42D6ADFF48D9B1FF4DDAB4FF51DAB6FF55DAB7FF57DBB7
      FF57DAB7FF56DAB7FF56DAB6FF53D9B4FF4FD9B1FF4BD6AEFF73DFC1FFB4EFE0
      FFAEEEDDFFAAECDCFFA6ECD9FFA0EAD7FF9AE9D4FF93E7D0FF8BE5CCFF82E2C6
      FF79DFC0FF6FDBBAFF66D8B5FF5ED3AEFF53CFA7FF4BCBA1FF43C69BFF39C295
      FF33BE90FF2DBB8CFF26B787FF40C99EFF2F6D58B30000001F0E30250918523F
      0100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007C7C79FE878785FF949391FFA0A09EFFAAA9A8FFB0B0AE
      FFB0B0AFFFADACAAFFA6A6A4FFA1A09DFF9D9C99FF9D9C97FF9E9E9AFFA2A19E
      FFAAA8A4FFB2B0ADFFBAB9B5FFC3C2BEFFCCCBC6FFD4D4D0FFDBDBD7FFE2E2DE
      FFE8E8E4FFE8E9E8FFE8E9E9FFE6E7E6FFE3E5E4FFDEE1E0FFD8DCDAFFCDD3D0
      FFC2C9C5FFB3BEB8FFA5B4ABFF98AAA0FF8AA093FF7F998BFF769583FF6E917D
      FF678F79FF628C75FF5E8C73FF5A8B71FF578C70FF548B6EFF4E8568FF447359
      FF25B698FF00CCA1FF00C698FF00C89BFF00CB9EFF0FCDA2FF26CFA6FF25D1AA
      FF3BD2ADFF42D5B1FF50D7B5FF55D9B8FF63DBBCFF69DDBFFF71DEC2FF79E0C6
      FF82E2CAFF88E4CDFF8DE6D0FF95E8D3FF99E9D5FF8EE6CEFF33CA99FF38CEA0
      FF3BD0A4FF3DD4A8FF40D7ACFF44D9B1FF4ADAB3FF4FDAB4FF52DAB5FF53DAB6
      FF54DAB6FF53DAB5FF52DAB4FF4FD9B2FF4CD7B0FF47D6ACFF70DFBFFFB2EFE0
      FFADEDDDFFA9EDDBFFA4ECD9FF9EE9D6FF99E8D3FF91E6CFFF89E4CAFF7FE1C5
      FF76DEBFFF6DDBB9FF65D6B3FF5AD2ADFF53CEA6FF4ACAA0FF41C69AFF38C194
      FF31BE90FF2BBB8BFF30BE90FF4DB998EE060A083F000000101B5B4603000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007D7C7AFE898886FF959492FFA2A1A0FFACABAAFFB1B1AF
      FFB1B1B0FFAEADACFFA8A7A5FFA1A19EFF9D9C99FF9C9B96FF9E9D99FFA2A19E
      FFA8A7A3FFAFAEABFFB7B7B2FFBEBEBAFFC5C5C0FFCCCCC8FFD2D3CFFFD8D8D4
      FFDCDCD8FFDBDCDAFFD5D7D4FFCACCCAFFBBBEBCFFACB1ADFF9DA49FFF919A94
      FF88938CFF818F86FF7B8C81FF778B7FFF748A7EFF6F897BFF6A8878FF648774
      FF608572FF5C856FFF57836CFF528168FF4D7F65FF487E62FF447B5EFF3D7256
      FF366951FF11D7B7FF00C99CFF00C99CFF00CB9FFF02CDA2FF24D0A6FF26D1AA
      FF2ED3AEFF44D5B1FF4BD8B5FF56D9B8FF5EDABBFF6BDDBFFF70DEC2FF78E0C6
      FF82E2CAFF87E4CDFF8DE6D0FF93E7D3FF99E8D5FF8EE6CEFF32C897FF37CDA0
      FF3AD0A3FF3CD4A9FF3DD7ACFF40D7AFFF44D9B1FF4ADAB3FF4EDAB5FF4EDAB4
      FF4FDAB5FF4FDAB3FF4DD9B2FF4BD7B1FF47D7AEFF43D6ABFF6EDEBFFFB1EFE0
      FFABEDDCFFA6EDDAFFA2EBD8FF9CE9D5FF95E8D2FF8EE6CEFF85E3C9FF7DE0C3
      FF74DDBEFF6DD9B9FF61D6B2FF59D1ACFF50CDA5FF48C99FFF3FC599FF37C193
      FF31BE8FFF29BB8CFF52D2ADFF1C382D7D00000018164838061A513F01000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007D7C7AFD898886FF969593FFA3A2A1FFADADABFFB2B2B1
      FFB3B2B1FFAFAEADFFA8A7A5FFA1A09EFF9D9C98FF9B9B96FF9C9B98FF9F9E9B
      FFA5A4A0FFABAAA7FFB1B0ACFFB7B7B3FFBEBDBAFFC5C4C1FFCBCBC7FFC7C8C6
      FFBCBDBBFFADAFADFF9FA29FFF959894FF8D918EFF898E8AFF868D88FF828A85
      FF7B8680FF76847BFF708076FF68796FFF617669FF5A7364FF567061FF506F5E
      FF4B6E5AFF466C57FF416B54FF3D6952FF3A6950FF37684EFF33684CFF2F6448
      FF2A5C41FF2E7D64FF06DDB9FF00CA9DFF00CCA0FF00CDA2FF13CFA6FF28D2AA
      FF27D4AEFF40D5B1FF47D7B6FF55D9B9FF5ADABCFF67DDBEFF6FDEC2FF78E0C6
      FF7EE1CAFF87E4CDFF8BE5D0FF92E7D3FF97E9D5FF8EE5CEFF31C696FF35CB9D
      FF38D0A3FF3AD3A7FF3CD5AAFF3DD7ACFF40D7AFFF44D8B3FF47D9B4FF49D9B4
      FF4AD9B4FF49D8B3FF49D7B2FF44D6AEFF41D6ABFF3ED4A9FF6BDEBDFFAEEFDF
      FFA8EDDBFFA4ECD9FF9FEBD7FF99E9D4FF92E7D0FF8BE5CCFF83E2C8FF7BDFC2
      FF72DBBDFF68D8B7FF60D4B0FF57D0AAFF4ECDA3FF44C89DFF3CC398FF36BF92
      FF2CBD8DFF4ACFA9FF377460B7000000220818130A1D5A460200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007E7D7BFD8B8A87FF969693FFA3A3A1FFAEADACFFB3B2B1
      FFB2B2B1FFAFAEACFFA8A7A5FFA0A09EFF9B9A97FF999894FF999894FF9A9A97
      FF9F9F9AFFA5A4A1FFAEACA9FFB8B8B5FFBCBBBAFFB3B3B2FFA6A7A6FF9A9B99
      FF939490FF8E908EFF8C8E8CFF868985FF7F827FFF767A76FF6D726EFF676D68
      FF626B64FF5D6960FF58655CFF536359FF4F6156FF586E61FF627B6CFF6B8677
      FF738E7FFF799785FF7B9D8AFF7CA28DFF81A891FF7CA78EFF7DAB91FF76A68A
      FF6B9C80FF5F8A71FF35AD93FF00D8B4FF00CCA0FF00CEA2FF02D0A6FF27D1AB
      FF28D3ADFF31D5B1FF4AD7B4FF4ED9B8FF5CDABBFF5FDCBEFF70DEC2FF74E0C5
      FF7EE2C9FF82E3CCFF8BE5CFFF90E7D2FF95E8D4FF8AE3CBFF39C08EFF3BC394
      FF3EC899FF3ECA9CFF42CCA1FF43CFA4FF44D1A7FF45D3A9FF46D2A9FF48D3AA
      FF49D3AAFF48D1A9FF48D1A8FF46D0A4FF44CDA2FF43CB9FFF6CDAB7FFABEFDD
      FFA5ECDAFFA0EBD8FF9BEAD5FF96E8D2FF8FE6CFFF88E4CBFF81E1C5FF78DDC0
      FF6EDABAFF66D6B3FF5DD2ADFF55CFA7FF4ACBA1FF41C69BFF39C296FF31BE90
      FF42CAA1FF4CA58BDF040705330000000F1F604B030000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007F7E7BFD8A8986FF969693FFA4A3A1FFADADACFFB2B1B0
      FFB2B2B0FFAEADABFFA6A5A3FF9E9D9BFF989794FF949390FF93938FFF979793
      FFA2A19EFFAEAEACFFB0AFAEFFA5A4A4FF989897FF91918FFF8E8F8EFF8A8B8A
      FF82827FFF767875FF6C6D6BFF666865FF626460FF5D615DFF595D59FF6C726D
      FF878E89FF969D98FFA9B2ABFFBDC6C0FFC9D3CCFFC8D3CBFFC1D0C7FFBCCCC2
      FFB5C9BCFFAEC5B7FFA8C2B1FFA0BDACFF9ABBA7FF92B6A0FF8AB49BFF83AF95
      FF7AA98DFF6E9C81FF5B836BFF2EC4AAFF00D6B0FF00CEA3FF00D0A6FF0FD2A9
      FF2AD4ADFF29D5B1FF43D7B4FF4DD9B8FF57DBBBFF60DCBFFF67DEC1FF75E0C5
      FF79E1C9FF82E3CBFF88E5CFFF90E7D1FF94E8D4FF98E9D6FF99EBD8FF9FECD9
      FFA2EDDBFFA5EEDEFFA7EEDFFFAAEFE0FFACF0E0FFAEF0E1FFAFF1E1FFAFF1E1
      FFAFF1E1FFAEF0E1FFADF0E0FFACEFE0FFAAEEDFFFA8EEDEFFA7EEDCFFA5EDDB
      FFA2ECD9FF9DEBD7FF99E9D4FF93E7D1FF8DE5CDFF85E2C9FF7BE0C2FF74DCBD
      FF6BD9B7FF63D4B2FF59D1ABFF4FCDA5FF46C99FFF3EC59AFF35C195FF3FC69D
      FF59C3A5F00C14114F0000001319493A051D5644010000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007F7E7BFD898886FF969593FFA3A2A0FFACACAAFFB1B1B0
      FFB0B0AFFFABABA9FFA3A2A0FF9A9997FF92928FFF92918EFF9A9996FFA7A7A5
      FFA7A7A5FF999997FF8F8F8EFF8D8C8BFF898988FF7F7E7DFF71716FFF676765
      FF626260FF5D5D5BFF60615EFF838481FFA0A29FFFBFC1BEFFDADCDAFFDFE1DF
      FFDCDFDDFFDADEDBFFD7DCD9FFD3D9D5FFCFD7D2FFCBD4CDFFC4D1C9FFBECEC4
      FFB8CABEFFB1C7B9FFAAC3B4FFA2BEADFF9CBBA9FF94B7A2FF8DB39DFF86B096
      FF7EAC91FF76A589FF6A997EFF56826BFF1DCEB3FF00D6B1FF00CFA5FF00D1A9
      FF22D4ADFF2AD5B0FF34D7B4FF4CD8B7FF51DABBFF5CDCBEFF63DDC1FF6CDFC4
      FF79E1C8FF7CE3CBFF85E4CDFF8CE6D0FF92E7D3FF96E9D5FF9BEAD7FF9EEBDA
      FFA3EDDCFFA7EDDDFFA9EEDEFFABEFDFFFACF0E0FFAEF0E1FFAFF1E2FFAFF1E2
      FFAFF1E2FFAFF0E2FFAEF0E0FFADF0DFFFABEFDFFFA9EEDDFFA6EDDCFFA2ECDA
      FF9FEBD7FF9AE9D5FF95E7D2FF8FE5CEFF87E3CAFF80E0C5FF78DDC0FF70DABA
      FF68D6B4FF5DD3AEFF53CFA9FF4ACBA2FF42C89DFF39C398FF3EC79DFF5FCCAE
      F515231D60000000151B4C3D06205B4801000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007E7D7BFD898886FF959492FFA1A1A0FFAAAAA8FFAEAEAD
      FFACACABFFA6A5A5FF9D9C9AFF949392FF979794FFA4A3A1FFA09F9EFF91918F
      FF8A8A88FF898987FF807F7EFF72706FFF656462FF605F5DFF5B5B59FF767573
      FF9B9A97FFC2C2C0FFDEDFDEFFE2E3E1FFE3E4E2FFE4E5E3FFE2E4E2FFE2E3E1
      FFE0E2E0FFDCE0DDFFD9DEDBFFD6DCD7FFD1D8D3FFCDD6D0FFC8D2CBFFC1CFC6
      FFBBCBC0FFB3C6BBFFACC3B5FFA5BFAFFF9EBBAAFF96B7A3FF8FB39EFF89AF98
      FF81AC92FF7AA88DFF72A186FF659479FF517D66FF1FD0B6FF00D7B3FF00D1A8
      FF07D3ACFF2AD4B0FF32D7B3FF39D8B6FF52D9B9FF54DCBEFF63DDC0FF67DFC3
      FF73E1C7FF7BE2CAFF7FE4CDFF88E5D0FF8CE7D2FF94E8D4FF98E9D7FF9CEAD8
      FF9FEBDAFFA2EDDCFFA7EDDDFFA8EEDEFFAAEFDFFFABEFE0FFABEFE0FFABF0E0
      FFACEFE0FFACEFE0FFABEFDFFFAAEFDEFFA8EEDDFFA6EDDBFFA3ECDAFF9FEAD8
      FF9BE9D5FF95E8D3FF90E7CFFF8AE3CCFF83E1C7FF7CDEC2FF74DBBCFF6BD8B7
      FF61D5B1FF58D0ABFF4ECDA5FF46C9A0FF3BC599FF42C9A0FF64D0B2F7172923
      6A000000171D4F4008225E4C0100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007D7C7BFD878685FF939291FF9F9E9DFFA7A6A5FFA9A9A7
      FFA6A6A4FF9E9E9DFF9B9B99FFA1A1A0FF9C9C9AFF8C8B8AFF858583FF838382
      FF787776FF676664FF5F5E5CFF5B5A58FF747370FF9A9995FFC4C3C0FFD6D5D1
      FFDDDDD8FFDFE0DFFFE3E3E3FFE4E5E5FFE5E6E5FFE5E6E5FFE5E6E4FFE4E5E4
      FFE2E4E3FFE0E2E0FFDCDFDDFFD8DDDAFFD4DAD5FFD0D6D2FFCBD4CDFFC3CFC8
      FFBDCCC2FFB7C8BDFFB0C3B7FFA8BFB0FFA1BCACFF9AB8A5FF92B39FFF8BB09A
      FF84AC94FF7DA98FFF77A58AFF6E9D82FF639276FF537E67FF1FCFB5FF00DBBA
      FF00D2AAFF13D4AEFF2FD6B3FF35D8B5FF43D9B9FF54DCBCFF5ADDC0FF66DFC2
      FF6AE0C5FF77E2C9FF7EE3CCFF83E5CEFF8BE6D1FF8EE7D3FF95E8D5FF99EAD7
      FF9CEBD9FF9FECDAFFA0EDDCFFA4EDDDFFA8EEDDFFA9EEDEFFA9EEDEFFA9EEDE
      FFA9EEDEFFA9EEDEFFA7EEDDFFA6EEDCFFA4EDDCFFA2ECDAFF9FEBD8FF9BE9D6
      FF98E8D3FF92E6D1FF8CE4CDFF86E2C9FF7EDFC4FF76DCBEFF6CD9B9FF64D6B3
      FF5BD2ADFF52CEA7FF4ACBA2FF3DC69CFF4DCEA8FF66CEB1F317282165000000
      170B1B1608266350010000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007D7C7AFD868583FF91908EFF9B9A99FFA1A19FFFA2A1A0
      FF9F9E9DFFA1A19FFF9F9E9DFF8B8A89FF80807EFF80807EFF747371FF62615F
      FF5B5A58FF62615FFF858381FFAFAEAAFFC1C0BBFFC9C8C4FFD1D0CCFFD9D8D4
      FFDFDFDAFFE3E3E2FFE5E6E5FFE7E7E7FFE8E9E8FFE8E9E8FFE8E9E7FFE6E7E6
      FFE4E6E5FFE2E4E3FFDFE2DFFFDBDFDCFFD7DCD8FFD1D8D4FFCDD5CFFFC6D1CA
      FFBFCCC4FFB9C9BEFFB2C4B9FFABC0B2FFA4BCADFF9DB8A6FF94B4A1FF8EB09B
      FF87AC96FF80A890FF7AA68CFF73A187FF6B9B7FFF629175FF547E66FF37C3AB
      FF00E1C2FF00D4ADFF1FD6B0FF35D7B4FF36D9B8FF44DABBFF58DCBEFF5BDEC1
      FF69E0C4FF6DE1C8FF75E2CAFF81E4CDFF84E5CFFF8BE6D1FF8EE8D4FF94E9D6
      FF9AEAD7FF9BEBD9FF9EEBD9FFA1ECDBFFA2ECDCFFA3EDDCFFA6EEDDFFA6EEDD
      FFA6EDDCFFA5EDDCFFA5EDDBFFA3ECDAFFA1EBD9FF9EEAD8FF9BE9D6FF97E8D3
      FF93E6D0FF8DE4CDFF87E2CAFF7FE0C4FF76DDBFFF6FDABAFF67D6B5FF5DD3AF
      FF55CFA9FF4BCCA4FF40C99EFF58D4B1FF67C1A7FF27352F97000000152A5A4A
      07316D5901000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007C7B79FD848381FF8D8D8BFF959493FF9A9997FF9D9C9B
      FFA3A2A1FF929190FF7F7F7DFF7C7B7AFF747372FF62605FFF595856FF6A6966
      FF8D8C89FFAAA9A6FFB2B1ADFFBAB9B5FFC2C1BDFFCBCAC6FFD3D2CEFFDBDAD6
      FFE2E1DEFFE5E5E4FFE8E8E7FFEAEAE9FFEAEBEAFFEBEBEAFFEAEBEAFFE9EAE8
      FFE6E8E6FFE4E6E4FFE1E3E1FFDDE0DDFFD9DDDAFFD4D9D5FFCFD6D1FFC9D2CB
      FFC1CEC6FFBBC9BFFFB4C4BAFFAEC1B4FFA7BDAFFF9FB8A9FF98B4A2FF90B19D
      FF8AAC97FF83A992FF7DA58EFF77A28AFF729F84FF6A997DFF619075FF547C65
      FF3FA993FF0AE7CBFF01D7B3FF25D6B2FF35D8B6FF36DAB9FF45DBBDFF5CDDBF
      FF5FDEC2FF6BE0C5FF6FE1C8FF76E3CBFF82E5CEFF85E6D0FF8AE7D2FF90E8D3
      FF92E9D5FF98EAD7FF9CEAD8FF9DEBD9FF9EEBDAFFA0EBDAFFA0EBDAFFA0EBDA
      FFA0EBDAFFA0EBDAFF9EEBD9FF9DEAD8FF9AE9D6FF97E9D4FF94E8D2FF90E6D0
      FF8AE4CDFF84E2C9FF7EDFC4FF77DDC0FF6FDABBFF67D7B6FF60D3B0FF56D0AB
      FF4ACDA5FF48CCA4FF6ADCBDFF61A992FF4D6154FF2D363085315E4F063C7461
      0100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007A7A77FD81807DFF888785FF8E8D8BFF979695FF9D9C9B
      FF858482FF787776FF777775FF666462FF595755FF686764FF8A8986FF9D9C98
      FFA3A29FFFACABA7FFB3B2AFFFBBBAB6FFC4C3BFFFCDCBC8FFD5D4D0FFDDDCD8
      FFE4E4E0FFE8E7E6FFEBEBEAFFEDECECFFEDEDEDFFECEDEDFFECEDECFFEBECEB
      FFE9EAE9FFE6E7E6FFE3E5E3FFDFE2DFFFDBDEDBFFD6DAD7FFD1D7D2FFCBD3CD
      FFC4CEC8FFBECAC1FFB8C5BCFFB1C2B6FFA9BDB1FFA2B9ABFF9BB5A4FF94B19F
      FF8DAC99FF86A994FF80A58FFF7AA18AFF749F86FF6E9B80FF68987CFF629076
      FF58836AFF4B8E79FF1EDEC7FF03DFBFFF31D7B4FF35D9B8FF36DABAFF49DCBE
      FF5CDEC0FF5FDFC3FF6AE1C7FF71E2C9FF74E4CBFF80E4CDFF86E6D0FF89E7D2
      FF8EE8D4FF91E8D5FF93E9D6FF96E9D6FF9AEAD7FF9BEAD7FF9BEAD8FF9BEAD8
      FF9BEAD8FF9BEAD7FF99E9D6FF97E8D5FF95E8D4FF91E6D1FF8DE5CFFF88E3CC
      FF83E1C8FF7DDFC4FF76DCBFFF70DABBFF69D7B6FF5FD4B1FF53D0ABFF4BCDA5
      FF5AD4B0FF73DABFFF558572FF506558FF596E60FF557A697F477A6701000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000787774FD7C7B79FF80807EFF8B8B89FF959594FF7D7C7A
      FF737371FF706F6DFF5B5A57FF5F5D5CFF807F7CFF92928EFF979693FF9E9D99
      FFA5A39FFFADACA8FFB4B4B0FFBDBBB8FFC6C4C0FFCECDCAFFD7D5D2FFDFDEDA
      FFE6E6E1FFEAEAE9FFEDEDECFFEEEEEEFFF0F0EFFFF0F0EFFFEFEFEEFFEDEDED
      FFEBECEBFFE9EAE8FFE4E6E5FFE1E4E2FFDCDFDCFFD8DCD9FFD3D7D4FFCED4CF
      FFC7CFC9FFC0CBC3FFB9C6BDFFB3C2B7FFACBDB2FFA5BAACFF9EB5A6FF97B1A0
      FF91AC9BFF8AA995FF83A591FF7DA18CFF789F88FF729C83FF6E9980FF69977C
      FF649378FF5E8C73FF577F68FF3BB8A2FF14EAD1FF3CDBBDFF35D9B7FF36DBBB
      FF4BDCBEFF5DDEC0FF60DFC3FF69E1C7FF72E2C9FF73E3CBFF7BE4CDFF84E4CF
      FF88E6D0FF8AE7D2FF8EE7D3FF91E8D4FF91E9D5FF92E9D5FF94E9D5FF96E9D5
      FF96E9D5FF95E8D4FF94E7D2FF91E7D1FF8EE5CFFF8AE3CDFF86E2CAFF81E1C7
      FF7BDEC3FF75DCBFFF6DD9BAFF64D6B5FF5BD3B0FF52CFAAFF58D1AEFF74E1C4
      FF6DB7A2FF5A7667FF546C5EFF596F61FF5D7264FF5977697E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000737270FD757573FF7E7E7CFF8F8F8DFE797976FF6F6F6D
      FF686766FF585755FF767572FF8D8C89FF8F8F8BFF93928FFF989793FF9F9E9A
      FFA5A5A0FFADADA9FFB6B5B0FFBEBDB9FFC7C6C1FFD0CFCBFFD9D8D4FFE1E0DB
      FFE9E8E4FFECECEBFFEFEFEEFFF1F1F1FFF2F2F1FFF2F2F1FFF1F1F1FFEFF0EF
      FFEDEEEDFFEAEBEAFFE7E8E6FFE3E5E3FFDEE1DFFFDADDDAFFD5D9D5FFCFD5D1
      FFC9D0CBFFC3CCC6FFBBC6BFFFB5C3B9FFAEBEB3FFA8BAADFFA1B5A7FF9AB1A2
      FF93AC9CFF8DA997FF87A693FF80A18EFF7B9F8AFF759C85FF719A82FF6D987F
      FF6B977DFF68957CFF669479FF618B73FF578E79FF32CCB7FF46E9D1FF44DCBE
      FF38DBBAFF43DCBEFF5CDEC0FF60DFC2FF64E0C6FF6FE1C8FF73E3CAFF75E4CC
      FF7CE4CDFF84E5CFFF87E6D0FF88E7D1FF8AE7D2FF8BE7D2FF8DE7D2FF8CE7D1
      FF8BE6D1FF8AE5D0FF87E5CFFF84E4CDFF82E2CBFF7EE1C8FF7ADFC5FF74DDC0
      FF6EDABDFF68D8B8FF62D6B4FF58D2AFFF5BD4B1FF74E1C3FF77CAB2FF56806E
      FF506A5CFF6C8577FE698172FE5B7062FF5D6F63FF5D76687E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000006F6E6CFD72716FFF878685FE757471FF6A6968FF656463
      FF605F5DFF868582FF8E8E8AFF8E8E8BFF91908DFF94938FFF999894FF9F9E9A
      FFA6A5A1FFAEADA9FFB7B6B1FFBFBEBAFFC9C8C3FFD2D1CDFFDAD9D5FFE3E2DD
      FFEAEAE6FFEEEEEDFFF1F1F1FFF3F2F2FFF3F3F3FFF3F3F3FFF3F3F3FFF1F1F1
      FFEEEFEFFFECEDECFFE9EAE8FFE4E6E4FFE1E2E0FFDBDEDCFFD6DAD7FFD1D5D2
      FFCBD1CCFFC5CCC6FFBEC7C0FFB7C3BAFFB1BEB4FFABBAAFFFA4B5A9FF9DB1A3
      FF96AD9DFF8FA998FF8AA694FF84A290FF7E9F8BFF799C86FF749A84FF709881
      FF6F9881FF6D9880FF6E9A80FF6F9B82FF709A82FF6B907AFF5D9884FF77CFBC
      FF6CEBD6FF4FE1C6FF41DCBDFF51DDBEFF60DEC1FF62DFC4FF68E1C6FF70E1C8
      FF74E3CAFF75E3CBFF79E4CCFF7FE4CDFF83E4CDFF84E5CDFF83E4CDFF82E4CD
      FF81E4CCFF7FE3CBFF7FE1C9FF7CE0C6FF79DFC4FF75DEC1FF70DCBEFF69D9BA
      FF61D7B6FF5DD5B3FF68D8BAFF80E4CAFF80CDB6FF6B9684FF587363FF526F5F
      FF5B7667FF5E7769FF768B7FFE67796DFE5B6B60FF6073677E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000006B6A67FD7B7A78FE767573FF646461FF61605FFF6B6A67
      FF8F8F8CFF908F8EFF91908DFF908F8DFF91908EFF959490FF999894FF9F9F9B
      FFA7A6A2FFAFAEABFFB8B6B2FFC0BFBBFFCAC9C4FFD3D2CEFFDCDBD7FFE5E4DF
      FFECECE7FFF0F0EFFFF3F3F3FFF4F4F4FFF6F5F5FFF6F6F5FFF5F4F4FFF3F3F3
      FFF1F1F1FFEDEEEEFFEAEBEAFFE6E7E5FFE2E4E2FFDDDFDDFFD9DBD8FFD3D7D3
      FFCDD1CDFFC6CDC8FFC0C8C1FFB9C2BBFFB3BEB6FFADBAB1FFA7B6AAFFA0B1A4
      FF99AEA0FF92A99AFF8DA696FF87A291FF829F8DFF7D9C88FF789A85FF749882
      FF739983FF729983FF749D84FF77A088FF7AA48CFF7EA68FFF82A892FF7F9F8D
      FF7A9E8EFF79BDADFF7DE6D2FF68EBD4FF5AE2C8FF5EDEC2FF5FDDC1FF60DEC2
      FF65DFC5FF6DE0C7FF71E1C8FF70E1C8FF70E1C8FF73E1C8FF76E1C8FF79E0C7
      FF77E0C6FF78DFC5FF75DEC3FF71DCC0FF6CDABDFF68D9BAFF68D8BAFF71DCBE
      FF81E4CAFF8EE2CCFF7CB9A7FF6F9382FF738D7DFF7E9988FF7D9987FF748E7E
      FF60796AFF5F7568FF63776BFF77887EFE5B6A5FFF6271667E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000676765FD7D7C7AFE676764FF5F5E5DFF72716FFF91918F
      FF939390FF939290FF93928FFF92918FFF93938FFF969591FF9A9996FFA09F9C
      FFA8A7A3FFB0AFACFFB9B8B3FFC2C0BCFFCCCAC5FFD4D3CFFFDEDCD8FFE7E5E1
      FFEEEDE9FFF2F2F1FFF4F4F4FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7F6FFF4F4F4
      FFF2F2F2FFF0F0EFFFEBECECFFE7E8E7FFE3E4E3FFDEE0DEFFDADCDAFFD4D7D4
      FFCED2CFFFC9CDC9FFC1C9C2FFBBC3BDFFB5BEB7FFAFB9B2FFA8B5ABFFA3B2A6
      FF9BADA0FF96A99BFF90A697FF8AA293FF859F8FFF809C8AFF7B9A87FF789885
      FF779984FF769985FF789D86FF7BA18BFF7FA68FFF86AD97FF8EB39EFF95B7A3
      FF9BBAA9FF9EBAABFF92A89BFF8AAEA1FF82C0B1FF7DDBC9FF7DECD9FF83EDD7
      FF7BE6CFFF70E2CAFF6BE1C6FF6CDFC5FF6EDFC3FF6BDEC1FF6ADEC1FF6CDEC2
      FF6BDDC2FF6EDEC3FF72DFC5FF7AE2CAFF84E9D0FF8AE8D3FF8BDAC5FF7EB9A6
      FF769F8FFF769081FF839F8FFF88A492FF88A492FF88A392FF859F8EFF809889
      FF788E7FFF65796EFF5B6D62FF6A7A6FFF6B786FFE626F667E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000007676740171716EFC6E6E6BFF5E5D5BFF757472FF908F8DFF959492
      FF969694FF969593FF959491FF939290FF94938FFF969692FF9B9A96FFA1A09D
      FFA8A7A4FFB1B0ACFFB9B9B4FFC3C1BDFFCDCBC7FFD6D4D0FFDFDEDAFFE8E7E2
      FFF0EFEBFFF3F3F2FFF6F6F6FFF8F8F8FFF9F9F8FFF9F8F8FFF8F8F8FFF6F6F6
      FFF3F3F3FFF1F1F0FFECEDEDFFE9EAE8FFE5E5E4FFDFE1DFFFDBDDDAFFD5D8D6
      FFCFD2CFFFCACECBFFC3C9C3FFBDC3BEFFB7BEB8FFB1BAB3FFABB6ADFFA5B1A7
      FF9EAEA2FF98A99DFF93A698FF8DA294FF899F90FF839C8BFF7F9A89FF7C9887
      FF7A9986FF799986FF7C9D88FF7FA18DFF84A792FF8BAE9AFF93B6A2FF9FBFAC
      FFA8C6B4FFB1CCBCFFB8D0C3FFBDD2C7FFC1D1C8FFB4C0B9FFA4B4ADFF98B4AB
      FF98BFB3FF96C5B9FF92D1C1FF93D7C6FF96DDCCFF8DDECEFF8DDDCDFF97DBCA
      FF95D6C5FF8ECDBBFF8ABEAFFF88B4A5FF81A496FF819C8EFF7F9889FF8DA998
      FF92AE9DFF93AE9DFF93AF9EFF92AD9CFF90AA99FF8DA595FF889F8FFF83988A
      FF7F9285FF77897DFF607066FF5F6C64FF747E76FD636E677F00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000BBBAB90571706EFC646461FF6B6A68FF8C8C8AFF939391FF989795
      FF9A9997FF989796FF979694FF959492FF959491FF979693FF9C9B97FFA2A09D
      FFA9A8A4FFB1B0ADFFBAB9B5FFC3C2BDFFCDCDC7FFD6D5D1FFE0DFDAFFE9E8E3
      FFF1F0ECFFF5F4F4FFF8F8F8FFF9F9F9FFFAFAFAFFFAFAF9FFF9F9F9FFF7F7F7
      FFF5F4F4FFF2F2F2FFEEEEEDFFE9EAEAFFE5E6E5FFE1E2E0FFDCDDDBFFD7D8D6
      FFD1D3D1FFCACECBFFC5C9C5FFBEC3BFFFB9BFB9FFB3BAB4FFADB6AEFFA7B1A8
      FFA0ADA3FF9BA99EFF95A69AFF90A295FF8C9F92FF879C8DFF829A8AFF7F9888
      FF7E9988FF7D9A89FF7F9D8AFF84A290FF89A895FF8FAF9CFF99B7A6FFA3C0B0
      FFAFCABAFFBAD3C4FFC5DBCFFFCEE1D6FFD6E6DDFFDAE5DEFFDDE6E1FFDDE5E1
      FFDBE3DFFFD6DEDAFFCAD2CEFFBFC8C3FFB5C1BAFFACBAB3FFA8B7AEFFA5B6AC
      FFA3B7ABFFA5BBAFFFA8BFB1FFA9C1B2FFA8C0B2FFA5BFB0FF9AB6A5FF9DB8A7
      FF9DB8A8FF9DB6A6FF99B3A3FF97AF9FFF93AA9BFF90A597FF8B9F91FF86988B
      FF819286FF7C8B80FF738177FF59645DFF6A736CFFB3B6B48300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000009A9A980372726FF9636361FF858482FF8F8F8DFF979694FF9C9B98
      FF9D9D9AFF9C9B99FF999896FF969693FF979693FF989793FF9C9B97FFA2A19E
      FFA9A8A5FFB2B1ADFFBBBAB5FFC5C3BFFFCECDC9FFD8D6D2FFE1E0DCFFEAE9E5
      FFF2F2EDFFF6F6F5FFF8F8F8FFFAFAFAFFFBFBFBFFFBFBFBFFFAFAFAFFF8F8F8
      FFF6F6F6FFF3F3F2FFEFEFEFFFEBEBEBFFE6E7E6FFE2E2E0FFDDDEDCFFD7D9D7
      FFD2D4D1FFCCCECCFFC6CAC5FFBFC4BFFFBABFBAFFB4BAB5FFAFB6AFFFA8B1A9
      FFA2ADA4FF9DA89FFF98A59BFF93A297FF8E9F93FF8A9C8FFF869A8CFF82998A
      FF81998AFF819A8AFF839E8CFF88A292FF8DA897FF94B0A0FF9EB8A8FFA8C1B2
      FFB3CCBDFFBFD5C8FFCADDD1FFD5E5DCFFDEEBE3FFE5EFE9FFE9F1EEFFEBF3F0
      FFEBF2EFFFE9F1EDFFE7EEEAFFE0EAE4FFDAE6DFFFD2E1D9FFCDDDD4FFC6D9CF
      FFC1D5C9FFBDD3C6FFB9D0C1FFB6CEBFFFB4CCBDFFB0C9BAFFA2BBACFFA3BBAB
      FFA2BAABFFA0B7A8FF9CB3A5FF9AAFA1FF96AA9CFF93A598FF8E9F92FF88988C
      FF839287FF7E8B81FF79847BFF68716AFF616963FF979C977E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000696967FC767673FF898886FF929190FF9A9A98FF9F9F9D
      FFA0A09EFF9F9E9CFF9C9B98FF989895FF979694FF999894FF9D9C98FFA3A29E
      FFAAA9A5FFB2B1AEFFBBBAB6FFC5C3BFFFCFCECAFFD8D7D3FFE2E1DDFFEBEAE5
      FFF3F2EEFFF7F7F6FFF9F9F9FFFCFCFCFFFDFDFDFFFDFDFCFFFBFBFBFFF9F9F9
      FFF7F7F7FFF3F3F3FFF0F0EFFFECECECFFE7E7E7FFE3E3E2FFDDDEDCFFD8D9D7
      FFD3D4D1FFCECFCDFFC7CAC6FFC1C4C0FFBBBFBBFFB5BBB5FFB0B6B0FFAAB1AA
      FFA4ADA5FF9FA8A0FF9AA59CFF95A198FF919E94FF8C9C90FF899A8DFF86998C
      FF85998BFF849A8CFF879E8FFF8BA394FF92AA9AFF99B1A2FFA2BAABFFADC4B5
      FFB9CDC0FFC2D6CBFFD0E0D7FFD9E7DFFFE1ECE6FFE9F0ECFFECF3F0FFF0F6F3
      FFF1F6F3FFF0F6F2FFECF3F0FFEAF1EDFFE3EDE7FFDCE9E2FFD6E5DDFFCFE0D5
      FFCADCD0FFC3D8CDFFBFD4C7FFBBD0C2FFB7CDBFFFB3C9BBFFA5BCADFFA6BBAD
      FFA4BAACFFA3B7A9FF9FB3A6FF9CAFA2FF99AA9EFF95A599FF909F93FF8A978D
      FF859288FF808B82FF7A837BFF757C76FF626863FF6E756F7D00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000006B6A68FC81807DFF8B8B88FF959492FF9D9D9BFFA2A2A0
      FFA3A3A1FFA2A19FFF9F9D9BFF9A9996FF999795FF9A9995FF9D9C99FFA3A29F
      FFAAA9A5FFB2B1AEFFBBBBB7FFC5C4BFFFCFCECAFFD9D8D4FFE2E1DDFFECEAE6
      FFF4F3EFFFF8F8F7FFFAFAFAFFFDFDFDFFFDFDFDFFFDFDFDFFFCFCFCFFFAFAF9
      FFF7F7F7FFF5F4F4FFF1F1F0FFEDECECFFE8E8E7FFE3E4E3FFDEDFDEFFD9DAD7
      FFD3D5D2FFCECFCDFFC8CAC7FFC1C4C1FFBCC0BBFFB6BBB6FFB1B6B0FFABB1AB
      FFA6ADA6FFA1A9A1FF9CA59DFF97A199FF939E95FF8E9B91FF8B998EFF88988C
      FF88998DFF889A8DFF8B9E91FF8FA396FF95AA9CFF9DB1A4FFA6BBAEFFB1C4B8
      FFBCCDC3FFC9D7CFFFD3E0D9FFDDE8E2FFE6EEE9FFECF2EFFFF0F5F2FFF3F7F4
      FFF3F7F5FFF2F6F4FFF0F5F1FFECF2EFFFE6EEEAFFE0EBE4FFD9E6DEFFD2E1D7
      FFCDDCD3FFC7D8CEFFC3D3C9FFBED0C4FFB9CCC1FFB7C9BDFFA8BCAFFFA8BBAE
      FFA7BAAEFFA5B7ABFFA2B3A7FF9FAFA3FF9BAA9FFF97A49AFF939E95FF8C978E
      FF879289FF828A83FF7C837CFF767C76FF6B716BFF6E736E7D00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000072716FF5838280FF8D8C8AFF989795FFA1A09EFFA5A5A4
      FFA6A6A4FFA4A4A2FFA09F9DFF9C9C99FF9A9996FF9A9996FF9D9C99FFA3A29F
      FFAAA9A5FFB3B2AEFFBBBBB7FFC5C5C0FFD0CFCBFFD9D8D5FFE3E2DEFFECECE7
      FFF5F4F0FFF8F8F8FFFBFBFBFFFDFDFDFFFEFEFEFFFEFEFEFFFDFDFDFFFAFAFA
      FFF8F8F8FFF5F5F4FFF1F1F1FFEDEDECFFE8E8E8FFE4E4E3FFDEDFDEFFD9DAD9
      FFD4D5D3FFCFD0CDFFC9CBC8FFC2C4C2FFBDC0BCFFB7BBB7FFB2B7B1FFADB2AC
      FFA7ADA7FFA3A8A2FF9EA59EFF99A19AFF959E96FF919B92FF8E9990FF8B988E
      FF8B988EFF8B9B8FFF8F9F93FF92A398FF99AA9EFFA0B2A6FFAABBB0FFB6C6BB
      FFC0CFC6FFCDD9D2FFD6E1DBFFDFE8E3FFE7EEEBFFEEF3F1FFF2F6F4FFF5F8F7
      FFF5F8F7FFF5F8F5FFF2F6F3FFEDF3F0FFE8EFEBFFE2EAE6FFDCE6E1FFD5E1DA
      FFCFDCD5FFCAD7D0FFC5D4CBFFC1D0C6FFBDCCC3FFB9C9BEFFABBCB0FFABBBB0
      FFAABAAFFFA7B7ACFFA5B2A9FFA1AEA4FF9EA9A0FF9AA49BFF959E96FF8E9790
      FF89918AFF838A83FF7D837DFF777C77FF727771FF6F736E7600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000777674F3858481FF8F8F8CFF9A9A98FFA3A3A1FFA9A8A6
      FFA9A9A7FFA7A6A4FFA2A29FFF9D9D9AFF9B9997FF9B9A97FF9E9D99FFA3A29F
      FFAAA9A5FFB3B1AEFFBCBBB7FFC6C5C0FFD0CFCBFFDAD9D5FFE3E2DEFFEDECE7
      FFF5F5F0FFF9F9F8FFFCFCFCFFFDFDFDFFFEFEFEFFFEFEFEFFFDFDFDFFFAFAFA
      FFF8F8F8FFF5F5F5FFF1F1F1FFEEEDECFFE9E8E8FFE4E4E3FFDFDFDEFFD9DAD9
      FFD4D5D4FFCFD0CDFFCACAC7FFC3C5C2FFBEC0BCFFB8BBB8FFB4B8B3FFAFB3AE
      FFAAAEAAFFA6ABA5FFA2A8A1FF9DA39DFF9AA19AFF969E96FF929C94FF919A92
      FF8F9A91FF909C92FF919E95FF96A39AFF9BAA9FFFA4B3A9FFADBCB3FFB8C6BD
      FFC3D0C8FFCFDAD4FFDAE2DDFFE2E9E5FFEAF0EDFFF0F4F1FFF4F7F5FFF6F9F7
      FFF6F9F8FFF5F8F7FFF4F7F5FFEFF3F1FFEAF0EDFFE4EBE7FFDEE6E1FFD8E2DC
      FFD2DDD6FFCDD8D2FFC8D4CDFFC3D1C8FFBFCCC4FFBCC9BFFFADBCB1FFAEBBB1
      FFACB9B0FFAAB6ADFFA7B2AAFFA3AEA6FFA0A9A1FF9CA49CFF969E96FF909790
      FF8B918BFF858A84FF7F837DFF787C78FF737772FF7175707400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007B7A77FD868582FF91908EFF9D9C9AFFA6A6A4FFACABAA
      FFACACAAFFA9A9A6FFA4A3A1FF9F9E9BFF9B9A97FF9B9A97FF9F9E9AFFA3A29F
      FFAAA9A5FFB3B2AEFFBCBBB7FFC6C5C1FFD1CFCBFFDAD9D5FFE4E2DEFFEDECE7
      FFF5F5F0FFF9F9F8FFFCFCFCFFFEFEFEFFFFFFFFFFFEFEFEFFFDFDFDFFFBFBFB
      FFF8F8F8FFF5F5F5FFF2F2F1FFEEEDEDFFEAE9E8FFE5E5E5FFE2E1E0FFDDDDDC
      FFDADBD9FFD8D8D7FFD5D6D4FFD3D4D2FFD1D2D0FFCFD0CEFFCED0CDFFCCCFCC
      FFCDCFCCFFCACDCAFFC8CBC8FFC6CAC6FFC4C8C4FFC2C6C2FFC0C5C1FFBDC3BF
      FFB7BEB9FFB7BEB9FFB0BAB3FFB2BCB4FFB4BEB7FFB7C2BBFFBCC7C0FFC3CDC7
      FFCAD3CEFFD4DCD7FFDDE4DFFFE5EAE7FFECF1EEFFF1F4F2FFF6F8F7FFF6F8F7
      FFF7F9F8FFF6F8F7FFF4F7F6FFF0F4F1FFECF1EEFFE6EBE8FFDFE7E2FFDAE2DD
      FFD4DED8FFCFD8D2FFCBD5CEFFC6D1C9FFC2CDC6FFBEC9C1FFB0BBB3FFB0BAB2
      FFAEB9B1FFACB6AEFFA9B2ABFFA5AEA7FFA1A9A2FF9DA49DFF989E97FF919791
      FF8C918BFF868A84FF7F837EFF797C78FF747772FF7577737E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007C7B79FE878684FF939290FF9F9E9CFFA9A8A6FFAEADAC
      FFAEAEACFFABAAA9FFA5A5A2FF9F9F9CFF9C9C98FF9C9B97FF9F9E9AFFA3A29F
      FFAAA9A5FFB3B2AEFFBCBBB7FFC6C5C1FFD1CFCBFFDAD9D5FFE3E2DEFFEDECE7
      FFF5F5F0FFF9F9F8FFFCFCFCFFFEFEFEFFFFFFFFFFFEFEFEFFFDFDFDFFFBFBFB
      FFF9F9F9FFF7F6F6FFF4F4F4FFF2F2F2FFF0EFEFFFECECEBFFE9E9E8FFE6E6E5
      FFE1E1DFFFDBDCDBFFD8D9D7FFD6D7D5FFD4D5D3FFD2D3D1FFD0D2D0FFD0D1CF
      FFCED0CDFFCFD2CFFFCFD2CFFFD1D3D0FFD2D5D2FFD2D5D2FFD3D6D4FFD4D8D5
      FFD7DBD8FFD9DCD9FFDBDFDDFFDCE0DDFFDDE2DFFFDEE3E0FFE1E5E2FFE4E8E5
      FFE7EBE8FFE7EBE8FFEBEFECFFEFF2F0FFF1F4F2FFF4F7F6FFF7F9F8FFF8F9F8
      FFF7F9F8FFF7F9F7FFF5F7F6FFF2F4F2FFEDF1EEFFE8ECE9FFE1E7E3FFDCE2DE
      FFD6DED8FFD1D9D3FFCCD5CFFFC9D1CAFFC4CDC7FFC0CAC2FFB2BBB4FFB2BAB3
      FFB0B9B2FFAEB6AFFFABB2ACFFA7AEA7FFA3A9A3FF9EA49EFF999E98FF939791
      FF8D918CFF878A85FF80837EFF7A7C78FF757773FF7577747E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007C7C79FE878785FF949391FFA0A09EFFAAA9A8FFB0B0AE
      FFB0B0AFFFADACAAFFA6A6A4FFA1A09DFF9D9C99FF9D9C97FF9F9E9AFFA3A29F
      FFABA9A5FFB3B1AEFFBCBBB7FFC6C5C0FFD0CFCBFFDAD9D5FFE3E2DEFFEDECE7
      FFF5F5F0FFF9F9F8FFFCFCFCFFFEFEFEFFFFFFFFFFFEFEFEFFFDFDFCFFF6F6F6
      FFEFEFEFFFE6E5E5FFDDDDDBFFD4D4D3FFCCCBCAFFC7C6C4FFC1C2C0FFBEBFBD
      FFBDBEBCFFBCBDBBFFBEBFBEFFBFC0BEFFC3C4C2FFC5C6C3FFC7C8C5FFC9CBC7
      FFCBCDCAFFCCCECBFFCDCECCFFCED0CDFFCED0CEFFCFD2CFFFD0D4D0FFD2D5D1
      FFD1D4D1FFD1D5D2FFCFD4D0FFD0D4D1FFD0D5D1FFD0D5D1FFD1D6D2FFD3D9D4
      FFD5DAD7FFD9DEDBFFDDE2DEFFE2E7E4FFE8ECEAFFEDF0EEFFF3F5F4FFF7F9F8
      FFF9FAF9FFFAFBFAFFF7F8F7FFF3F6F4FFEEF1EFFFE9EDEAFFE3E7E4FFDEE3DE
      FFD7DEDAFFD2D8D4FFCED5D0FFCAD1CBFFC6CDC8FFC2CAC3FFB3BBB5FFB4BAB4
      FFB2B9B3FFB0B6B0FFACB2ACFFA9AEA8FFA5A9A3FFA0A49EFF9A9E98FF949792
      FF8E918CFF878A85FF81837FFF7B7C79FF757773FF7678747E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007D7C7AFD898886FF959492FFA2A1A0FFACABAAFFB1B1AF
      FFB1B1B0FFAEADACFFA8A7A5FFA1A19EFF9E9D9AFF9D9C97FF9F9E9AFFA3A29F
      FFAAA9A5FFB2B1AEFFBBBBB7FFC6C5C0FFD0CFCAFFD9D8D5FFE3E2DEFFEDECE8
      FFF6F5F1FFFAFAF9FFF9F9F8FFF3F3F2FFE7E7E6FFDCDCDAFFD1D1CEFFC9C9C7
      FFC4C4C2FFC3C2C0FFC3C3C0FFC7C6C4FFCAC9C8FFCDCDCCFFCECECCFFD0D0CD
      FFD2D1D0FFD4D4D2FFD5D4D2FFD4D4D2FFD3D3D1FFD3D3D1FFD4D3D1FFD4D4D0
      FFD5D5D1FFD5D5D2FFD5D6D3FFD5D6D3FFD6D7D4FFD6D7D5FFD7D8D5FFD9D8D6
      FFD9DAD7FFD9DBD9FFDBDDD9FFDCDEDAFFDEE0DDFFDFE2DFFFE0E3DFFFDFE3DF
      FFDFE2E0FFE0E4E1FFE0E4E1FFDFE3E0FFDEE2E0FFDEE2DFFFDEE3E0FFE0E4E1
      FFE3E7E5FFE9ECEBFFEEF0EEFFF2F4F3FFF3F5F4FFF0F2F0FFE8EBE9FFE0E5E2
      FFDADFDBFFD4D9D5FFCFD5D0FFCBD1CCFFC8CDC9FFC3CAC4FFB5BBB6FFB5BAB5
      FFB3B9B4FFB1B6B0FFADB2ADFFAAAEA9FFA5A9A4FFA1A49FFF9B9E99FF949792
      FF8E918DFF898A86FF82837FFF7B7C79FF767773FF7778747E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007D7C7AFD898886FF969593FFA3A2A1FFADADABFFB2B2B1
      FFB3B2B1FFAFAEADFFA8A8A5FFA2A19FFF9E9D99FF9D9C97FF9F9E9AFFA3A29F
      FFAAAAA5FFB2B1AEFFBBBBB7FFC6C5C0FFD2D1CDFFDEDDDAFFEAE9E5FFECECEA
      FFE6E6E3FFDCDBD9FFD1D1CFFFCACAC8FFC8C8C5FFCBCBC8FFCFCFCDFFD2D1D0
      FFD2D1D0FFD2D1CFFFD2D1CEFFCFCDCAFFCDCCC9FFCCCBC7FFCDCCC9FFCECDCA
      FFCFCDCBFFD0CECCFFD0CFCCFFD1D0CDFFD1D0CEFFD2D1CFFFD3D2CFFFD3D3D0
      FFD5D4D1FFD5D5D2FFD5D6D2FFD6D6D3FFD6D7D3FFD6D7D4FFD7D7D5FFD8D8D5
      FFD9D9D6FFDAD9D6FFDADAD7FFDADBD7FFDADCD8FFDADCD8FFDADDD9FFDBDDDA
      FFDBDDDAFFDCDEDBFFDCDFDBFFDEE1DDFFE1E4E0FFE3E6E3FFE5E8E5FFE5E8E6
      FFE6E9E7FFE4E7E5FFE2E6E3FFE1E5E2FFE4E7E4FFE8EBE9FFECEEECFFEDF0EE
      FFE8EBE8FFDDE0DEFFD4D8D5FFCED2CEFFC9CDCAFFC4CAC4FFB6BBB6FFB6BAB5
      FFB5B9B4FFB2B6B1FFAFB2AEFFABAEA9FFA7A9A4FFA2A49FFF9C9E99FF959793
      FF8F918DFF898A86FF82837FFF7C7C79FF777773FF7878757E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007F7E7BFD8B8A87FF969693FFA3A3A1FFAEADACFFB3B2B1
      FFB3B2B1FFB0AFADFFA9A8A6FFA2A19FFF9E9D9AFF9D9C97FF9F9E9AFFA2A29F
      FFABAAA5FFB4B4B0FFC3C1BEFFD5D4D1FFDFDFDDFFDDDDDBFFD5D5D3FFCDCDCB
      FFCBCAC8FFCFCFCDFFD4D4D3FFD4D3D2FFD2D1CFFFCDCCC9FFC8C6C4FFC7C4C1
      FFC8C6C2FFC8C7C3FFCAC8C4FFCBC9C5FFCCCAC5FFCCCBC8FFCDCCC8FFCECCCA
      FFCFCDCBFFCFCECBFFD0CFCCFFD0CFCDFFD1D0CEFFD3D0CEFFD2D2CFFFD4D3D0
      FFD4D4D0FFD5D4D1FFD5D5D2FFD6D6D2FFD6D6D3FFD7D7D3FFD7D7D4FFD8D8D5
      FFD9D8D5FFD9D9D6FFDADAD6FFDADAD7FFDADBD7FFDBDCD8FFDBDCDAFFDCDDDA
      FFDCDDDBFFDCDEDBFFDCDFDBFFDDDFDBFFDDDFDBFFDDE0DBFFDDE0DCFFDEE0DC
      FFDFE0DDFFE0E3E0FFE4E6E4FFE7E9E6FFE7EAE8FFE7E9E7FFE3E6E3FFE2E5E3
      FFE5E8E5FFE9EBEAFFE9EAE9FFE1E3E0FFD2D6D3FFC9CCC9FFB8BBB8FFB7BAB6
      FFB5B9B5FFB3B6B1FFB0B2AEFFABAEA9FFA7A9A5FFA3A4A0FF9D9E9AFF969793
      FF90918DFF898A86FF83837FFF7C7C79FF777773FF7979767E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007F7E7BFD8A8986FF969693FFA4A3A1FFAEADACFFB3B2B1
      FFB3B3B1FFAFAFADFFA9A8A6FFA2A19FFF9E9D9AFF9D9B98FF9F9E9AFFA7A6A3
      FFB9B8B4FFCECECCFFD7D7D5FFD2D2D0FFCACAC8FFCAC9C7FFD1D1CFFFD5D4D3
      FFD1D0CDFFC9C8C6FFC2C0BDFFC1BFBBFFC2C0BDFFC3C2BEFFC4C3BFFFC6C3C1
      FFC7C5C2FFC8C6C2FFC9C8C3FFCAC8C4FFCCC9C6FFCCCBC7FFCDCCC8FFCDCCC9
      FFCECDCAFFCFCDCBFFD0CFCCFFD0CFCCFFD1CFCDFFD2D0CEFFD4D1CFFFD4D2CF
      FFD4D3D0FFD5D4D1FFD5D5D1FFD5D5D3FFD6D6D4FFD6D7D4FFD7D7D5FFD8D7D5
      FFD8D8D5FFD9D8D6FFDAD9D6FFDADAD7FFDADBD7FFDBDCD8FFDBDCD9FFDCDDD9
      FFDCDDDAFFDDDEDBFFDDDEDBFFDDDFDBFFDDDFDCFFDDDFDCFFDDDFDCFFDEDFDD
      FFDDE0DDFFDEE0DCFFDEE0DDFFDFE0DEFFDFE0DDFFE0E1DFFFE5E6E4FFE6E8E6
      FFE7E9E7FFE3E5E4FFE0E2E0FFE2E4E2FFE6E7E5FFE1E3E1FFCDCFCCFFBFC1BD
      FFB8BAB7FFB4B6B2FFB0B2AFFFACAEAAFFA8A9A5FFA3A4A0FF9D9E9AFF979793
      FF91918DFF8A8A86FF83837FFF7C7C7AFF777774FF7979767E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007F7E7BFD898886FF969593FFA3A2A1FFADADABFFB2B2B1
      FFB3B2B1FFAFAFADFFA9A8A6FFA2A19FFF9E9D9BFFA2A19EFFB1B0ADFFC8C8C6
      FFD0D0CEFFC8C7C6FFC5C4C2FFCCCCCAFFD3D2D1FFCDCCCAFFC2C1BEFFBBBAB6
      FFBDBBB8FFBDBCB9FFBFBDBAFFC1BEBBFFC2C0BCFFC3C1BDFFC3C2BEFFC4C3C0
      FFC7C4C1FFC8C5C2FFC9C7C3FFCAC8C4FFCBC9C5FFCCCAC6FFCDCBC8FFCDCCC8
      FFCECCC9FFCFCDCAFFCFCECBFFD0CECCFFD1CFCDFFD2D0CEFFD3D1CEFFD3D2CF
      FFD4D2D0FFD5D4D0FFD6D4D1FFD6D5D2FFD6D6D3FFD7D6D4FFD7D7D4FFD7D7D5
      FFD8D8D5FFD9D8D6FFDAD9D6FFDADAD6FFDBDAD7FFDCDBD7FFDCDCD8FFDBDCD8
      FFDDDDDAFFDDDDDAFFDDDDDBFFDDDEDBFFDDDFDBFFDDDEDCFFDEDFDCFFDEDFDC
      FFDEDFDCFFDEDFDCFFDEDFDDFFDFE0DDFFDFE0DDFFE0E0DDFFDFE0DEFFE0E0DE
      FFE0E0DEFFE2E4E1FFE6E7E5FFE5E6E4FFDFE0DEFFDCDEDCFFE0E1DFFFDEDFDD
      FFCECFCDFFBCBDBAFFB3B4B1FFADAEAAFFA8A9A5FFA3A4A0FF9E9E9AFF979793
      FF91918EFF8A8A87FF848380FF7D7C7AFF787774FF7A79767E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007E7D7BFD898886FF959593FFA2A2A1FFACACAAFFB2B1B0
      FFB2B2B0FFAEAEADFFA8A7A5FFA4A4A2FFAEAEABFFC5C5C2FFCAC9C8FFC1C0BE
      FFC2C1BEFFCECECBFFCCCBC8FFC1BFBCFFB7B4B1FFB9B7B3FFBAB8B3FFBBB9B6
      FFBCBAB7FFBCBBB8FFBEBCB9FFBFBDBAFFC1BFBBFFC2C0BCFFC3C2BDFFC4C2BE
      FFC5C3C1FFC7C4C1FFC8C6C2FFC9C8C3FFCBC8C4FFCCC9C5FFCCCAC7FFCDCBC8
      FFCDCCC8FFCECDCAFFCFCDCBFFCFCFCCFFD0CFCDFFD1D0CDFFD2D0CEFFD3D1CF
      FFD4D2CFFFD4D3D0FFD5D4D0FFD6D5D1FFD6D5D2FFD6D6D3FFD7D6D4FFD7D7D5
      FFD7D7D6FFD8D8D6FFD9D8D6FFDAD9D7FFDBDAD7FFDBDBD7FFDBDCD8FFDCDCD9
      FFDCDCD9FFDCDDD9FFDDDDDAFFDEDDDBFFDDDDDBFFDEDDDBFFDDDEDBFFDDDFDB
      FFDEDEDCFFDEDFDCFFDEDFDCFFDEDFDCFFDFDFDCFFDEE0DCFFDFE0DDFFDFE0DE
      FFDFE0DDFFE0E0DDFFE0E0DEFFE1E1DEFFE4E3E2FFE4E4E3FFDFDFDEFFD7D7D5
      FFDADBD9FFDADBDAFFCACAC9FFB4B4B2FFAAAAA6FFA4A4A0FF9E9E9AFF979794
      FF91918EFF8A8A87FF848380FF7D7C7AFF787774FF7A79767E00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007E7D7BFD888786FF949392FFA1A09FFFABAAA9FFB1B0AF
      FFB1B0AFFFAEAEACFFB1B1AFFFC2C1C0FFC5C5C3FFBBBAB8FFBEBDBBFFCACAC8
      FFC5C4C2FFB6B4B1FFB4B2AEFFB6B3B0FFB7B5B1FFB8B6B1FFB9B7B3FFBAB8B5
      FFBBB9B5FFBCBAB7FFBDBCB8FFBFBCB9FFC0BDBBFFC1BFBCFFC2C1BCFFC3C2BE
      FFC4C3BFFFC6C3C1FFC7C5C2FFC9C7C2FFCAC7C4FFCBC9C5FFCCCAC6FFCCCBC8
      FFCDCCC8FFCECCC9FFCFCDCBFFD0CECCFFD0CFCCFFD0CFCCFFD2D0CDFFD2D1CE
      FFD4D1CFFFD4D3D0FFD5D4D0FFD6D4D1FFD6D5D2FFD7D6D2FFD7D6D4FFD8D6D4
      FFD8D7D5FFD8D8D6FFD9D8D6FFDBD8D7FFDBDAD7FFDBDBD8FFDBDBD8FFDCDCD8
      FFDCDCD9FFDCDCD9FFDCDDDAFFDDDCDBFFDEDDDCFFDDDDDBFFDEDDDBFFDEDDDB
      FFDEDDDBFFDEDEDBFFDFDFDCFFDFDFDCFFDFDFDCFFDFDFDCFFDFDFDCFFDFDFDC
      FFDFE0DDFFDFE0DDFFE0E0DEFFE0E0DEFFE0E0DFFFE0E0DFFFE1E0DFFFE2E2E1
      FFDBDCDAFFD1D2D0FFD3D4D3FFD3D4D2FFBCBDBAFFA8A9A5FF9E9E9BFF989794
      FF91918EFF8B8A87FF848380FF7D7C7AFF787774FF7A79767D00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007D7C7AFD878784FF939290FFA09F9DFFA9A9A7FFAFAEAD
      FFB2B2B1FFBDBDBCFFC6C5C3FFB8B7B5FFB6B6B4FFC6C5C2FFC1BFBCFFB1AFAB
      FFB1AFACFFB2B0ACFFB3B1AEFFB4B3AFFFB6B4B0FFB8B5B1FFB8B7B2FFB9B8B3
      FFBBB8B5FFBCBAB6FFBCBBB7FFBDBCB8FFBFBDBAFFC1BEBBFFC2C0BCFFC2C1BD
      FFC4C2BEFFC5C3C0FFC6C4C1FFC8C5C2FFC9C7C3FFCBC8C4FFCCCAC5FFCCCBC7
      FFCDCBC8FFCECCC9FFCFCDCAFFCFCECBFFCFCECCFFD0CFCCFFD1D0CDFFD2D0CE
      FFD3D1CFFFD4D2CFFFD5D3D0FFD6D4D0FFD6D4D1FFD6D5D2FFD7D6D3FFD7D6D4
      FFD8D7D4FFD8D7D6FFD9D8D6FFDAD8D6FFDAD9D7FFDBDAD7FFDCDAD8FFDBDBD8
      FFDCDCD8FFDCDCD9FFDCDCD9FFDDDCDAFFDCDCDAFFDCDDDAFFDDDDDBFFDEDDDC
      FFDEDDDBFFDEDDDCFFDEDEDCFFDEDEDCFFDEDEDCFFDFDEDDFFDEDFDDFFDFDFDD
      FFDFDFDDFFDFDFDDFFDFDFDEFFDFE0DEFFDFDFDEFFE0E0DEFFE0E0DEFFE1E0DE
      FFE1DFDEFFE0DFDEFFD4D5D3FFCBCBC9FFD0D0CEFFC7C7C5FFA8A8A5FF999995
      FF92918EFF8B8A87FF848380FF7D7C7AFF787774FF7A7A777D00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007D7C7AFD868683FF92918FFF9E9D9BFFA8A7A5FFB3B2B1
      FFC5C4C3FFBBBBB9FFB0AFADFFBBBBB9FFBFBEBBFFAFADA9FFAFACA8FFB0AEAA
      FFB1AFABFFB2AFACFFB2B1ADFFB4B2AEFFB6B3AFFFB7B4B1FFB8B6B1FFB9B7B3
      FFBAB8B4FFBBB9B5FFBCBAB7FFBDBCB8FFBEBCB9FFC0BDBAFFC1BEBBFFC2C0BC
      FFC3C1BDFFC4C2BEFFC5C3C0FFC7C5C1FFC8C6C3FFC9C8C3FFCBC9C4FFCCCAC6
      FFCCCBC7FFCDCCC8FFCECCC9FFCFCDCAFFCFCECCFFD0CFCCFFD1CFCDFFD2D0CD
      FFD2D0CEFFD4D1CFFFD4D2CFFFD5D4D0FFD5D4D1FFD6D4D2FFD7D5D3FFD7D6D3
      FFD7D6D4FFD8D7D5FFD8D7D6FFD9D8D6FFDAD8D7FFDBD9D7FFDBD9D7FFDCDAD7
      FFDCDBD8FFDCDBD8FFDCDBD8FFDCDCD9FFDCDCD9FFDCDCD9FFDDDCDAFFDDDDDA
      FFDEDDDAFFDEDDDBFFDEDDDCFFDEDDDCFFDEDDDCFFDEDEDCFFDEDEDCFFDEDFDD
      FFDFDFDDFFDFDFDDFFDFDFDDFFDFDFDDFFDFDFDDFFDFDFDDFFE0E0DDFFE0E0DE
      FFE0E0DEFFE1E0DFFFDFDFDDFFDADAD9FFC8C8C7FFC5C5C3FFCACAC8FFACABA9
      FF959491FF8B8A87FF848380FF7D7C7AFF787774FF7C7B787D00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007C7C79FD858482FF90908DFF9C9B9AFFAEAEACFFC2C2C0
      FEB0B0ADFFADADAAFFBEBEBBFFB3B0ADFFACA9A4FFADAAA6FFAEACA7FFAFADA8
      FFB0AEAAFFB1AFABFFB2B0ACFFB3B1ADFFB4B2AFFFB6B3B0FFB7B4B1FFB8B6B2
      FFBAB7B3FFBAB8B4FFBBBAB6FFBCBBB7FFBDBCB8FFBFBCB9FFC0BDBBFFC1BFBC
      FFC2C1BCFFC3C1BEFFC4C3BFFFC6C4C1FFC8C5C2FFC8C6C2FFCAC8C4FFCBC9C5
      FFCCCAC7FFCDCCC8FFCDCCC8FFCFCDCAFFCFCECBFFD0CECCFFD0CFCCFFD1D0CD
      FFD2D0CEFFD3D1CFFFD4D2CFFFD4D3D0FFD5D4D0FFD6D4D1FFD6D5D2FFD7D6D3
      FFD7D6D4FFD8D7D4FFD8D7D5FFD8D8D6FFD9D8D6FFDAD8D7FFDAD9D7FFDBD9D7
      FFDCDAD7FFDCDAD8FFDCDAD8FFDCDBD8FFDCDBD8FFDDDCD9FFDDDCD9FFDDDCD9
      FFDEDCDAFFDDDDDAFFDEDDDBFFDEDDDBFFDEDDDBFFDFDDDCFFDFDEDCFFDEDEDC
      FFDFDEDCFFDFDEDCFFDFDFDDFFE0DEDDFFE0DFDCFFE0DFDDFFE0DFDDFFE0DFDD
      FFE0DFDDFFE0DFDDFFE0E0DEFFE0E0DEFFDDDDDBFFCCCCCAFFBEBDBBFFC5C5C3
      FEAFAEABFF8F8E8BFF848380FF7D7C7AFF787774FF7D7C797D00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007C7B78FD848380FF8E8E8CFFA3A3A1FFBCBBB9FFAAA9A6
      FFADACAAFFBAB9B7FFA9A6A2FFAAA7A3FFABA8A4FFACAAA5FFADABA6FFAEACA7
      FFAFAEA9FFB0AFAAFFB2AFABFFB3B1ADFFB3B1AEFFB5B2AFFFB6B4B0FFB8B5B1
      FFB9B7B2FFBAB8B3FFBBB9B5FFBCBAB7FFBDBBB8FFBEBCB9FFBFBDBAFFC1BEBB
      FFC2C0BCFFC2C1BDFFC4C2BEFFC5C3C0FFC7C4C1FFC8C5C2FFC9C7C3FFCBC8C4
      FFCCCAC5FFCCCBC7FFCDCCC8FFCECDC9FFCFCDCBFFCFCECBFFD0CFCCFFD1CFCD
      FFD2D0CDFFD2D0CEFFD3D1CFFFD4D2CFFFD4D3D0FFD5D4D0FFD6D4D2FFD7D5D2
      FFD7D6D3FFD7D6D4FFD8D7D4FFD8D7D5FFD8D7D6FFD9D8D6FFD9D8D6FFDAD8D7
      FFDBD8D7FFDBD9D7FFDBDAD7FFDCDAD7FFDCDAD8FFDCDBD8FFDCDBD8FFDDDCD8
      FFDDDCD9FFDDDCD9FFDDDCDAFFDDDCDAFFDDDDDAFFDEDDDBFFDEDDDBFFDFDDDC
      FFDEDDDCFFDFDDDCFFDFDDDCFFDFDEDCFFDFDEDCFFDFDFDCFFDFDFDDFFE0DFDD
      FFDFDFDDFFE0DFDDFFE0DFDDFFE0DFDDFFE0DFDDFFDEDDDCFFCFCECDFFB9B9B7
      FFBEBEBCFFABAAA8FF878684FF7D7C7AFF787774FF7F7E7B7D00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007A7977FD82817EFF949491FFB5B4B3FEA7A6A3FFABAAA7
      FFB4B3B0FFA6A39FFFA8A5A1FFA9A6A3FFAAA8A4FFACA9A4FFADAAA6FFADABA7
      FFAEACA7FFB0AEA9FFB1AFABFFB2B0ACFFB3B1ADFFB4B2AEFFB6B3AFFFB7B4B1
      FFB8B6B2FFB9B7B2FFBAB8B4FFBBBAB5FFBCBAB7FFBDBCB8FFBEBCB9FFC0BDBA
      FFC1BFBBFFC2C0BCFFC3C2BDFFC4C2BFFFC5C3C1FFC7C5C2FFC8C6C2FFC9C8C3
      FFCBC9C4FFCCCAC7FFCDCCC8FFCECCC9FFCFCDCAFFCFCDCAFFD0CECCFFD0CFCC
      FFD1D0CDFFD2D0CEFFD3D0CFFFD4D2CFFFD4D3CFFFD5D3D0FFD6D4D1FFD6D5D2
      FFD6D6D2FFD7D6D4FFD7D6D4FFD7D7D4FFD8D7D5FFD8D7D5FFD9D8D6FFD9D8D6
      FFD9D8D6FFDAD8D6FFDBD9D7FFDBD9D7FFDBD9D7FFDCDAD7FFDCDAD8FFDCDBD8
      FFDCDBD8FFDCDBD8FFDCDCD8FFDDDCD9FFDDDCD9FFDDDDDAFFDDDCDBFFDEDDDB
      FFDEDDDBFFDEDDDBFFDEDDDBFFDFDDDCFFDFDDDCFFDFDEDCFFDFDEDCFFDFDEDC
      FFDFDEDCFFDFDFDCFFE0DFDCFFE0DFDDFFE0DFDDFFE0DFDDFFDFDEDCFFD0CFCE
      FFB4B4B1FFBABAB7FEA09F9DFE7F7E7CFF787774FF82817E7D00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000797976FD848381FFAAA9A8FEA1A09DFFA5A4A1FFB2B1AE
      FFA4A19DFFA7A4A0FFA7A5A1FFA8A6A2FFAAA7A3FFABA7A4FFACAAA5FFADABA6
      FFAFACA7FFAFADA9FFB0AEAAFFB1AFACFFB2B0ACFFB3B1ADFFB4B2AFFFB6B4B0
      FFB7B5B1FFB8B6B2FFB9B8B3FFBBB9B5FFBBBAB6FFBCBBB7FFBDBCB9FFBFBDB9
      FFC1BEBBFFC2C0BCFFC3C1BCFFC3C2BEFFC4C3BFFFC6C4C1FFC7C5C2FFC9C7C3
      FFCAC8C4FFCBCAC5FFCCCBC7FFCDCBC8FFCECDC9FFCFCDCAFFCFCECBFFD0CFCC
      FFD0CFCCFFD1D0CDFFD2D0CEFFD3D1CFFFD4D2CFFFD4D3D0FFD5D4D0FFD6D4D0
      FFD6D5D2FFD7D6D3FFD7D6D4FFD7D6D4FFD7D7D4FFD8D7D4FFD8D7D5FFD8D7D5
      FFD8D8D5FFD9D8D6FFDAD8D6FFDAD8D6FFDBD8D7FFDBD9D7FFDBD9D7FFDBDAD7
      FFDCDAD8FFDCDAD8FFDCDBD8FFDCDBD8FFDCDCD8FFDDDCD9FFDDDCDAFFDDDCD9
      FFDDDCDAFFDDDCDAFFDEDDDAFFDEDDDBFFDEDDDBFFDFDDDCFFDEDDDCFFDEDDDC
      FFDFDEDCFFDFDEDCFFDFDEDCFFDFDEDCFFDFDEDDFFE0DEDCFFE0DFDDFFDFDEDC
      FFCBCBC9FFB0AFACFFB7B6B4FE92928FFE787774FF8584817D00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000797876FD989795FEA1A09CFF9A9996FFABA9A6FFA19F9A
      FFA5A29EFFA6A39FFFA7A4A0FFA8A5A1FFA9A6A2FFAAA8A3FFABA9A4FFACAAA5
      FFAEACA7FFAFACA8FFB0ADA9FFB0AFABFFB1AFACFFB3B0ADFFB3B2AEFFB5B3AF
      FFB7B4B0FFB8B6B1FFB9B7B2FFBAB8B3FFBBB9B5FFBCBAB7FFBDBBB8FFBEBCB9
      FFC0BDBAFFC1BEBBFFC2C0BCFFC3C1BDFFC4C2BFFFC5C3C0FFC6C4C1FFC8C6C2
      FFC9C8C3FFCBC8C4FFCCCAC6FFCCCBC7FFCECCC8FFCFCDCAFFCFCDCAFFCFCECC
      FFD0CFCCFFD1CFCDFFD1D0CDFFD3D0CEFFD4D1CFFFD4D3CFFFD4D4D0FFD5D4D0
      FFD6D4D1FFD6D5D2FFD6D5D2FFD7D6D3FFD7D6D4FFD7D6D4FFD7D6D4FFD8D7D4
      FFD8D7D5FFD8D7D5FFD8D7D6FFD9D8D6FFDAD8D6FFDAD8D6FFDAD9D7FFDBD8D7
      FFDBD9D7FFDBD9D7FFDCDAD7FFDCDBD8FFDCDBD8FFDCDBD8FFDCDCD8FFDDDBD9
      FFDDDCD9FFDDDCD9FFDDDCD9FFDDDCDAFFDDDCDAFFDDDDDAFFDDDDDBFFDEDDDB
      FFDEDDDBFFDFDDDCFFDFDDDCFFDFDDDCFFDFDDDCFFDFDEDCFFDFDEDCFFE0DFDD
      FFDEDDDBFFC0BFBDFFACABA8FFB0AFADFE7D7D79FF8989867D00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000007D7C79FDA5A5A2FE9A9996FFA5A4A1FF9E9C98FFA3A19C
      FFA4A19EFFA5A39EFFA6A49FFFA7A4A0FFA8A6A1FFA9A7A2FFABA8A3FFACA9A5
      FFADABA6FFAEACA7FFAFADA8FFB0AEA9FFB1AFABFFB2B0ACFFB3B1ADFFB4B2AF
      FFB6B3AFFFB7B4B1FFB8B6B2FFB9B8B3FFBAB8B4FFBBBAB6FFBCBAB7FFBDBCB8
      FFBFBDB9FFC0BDBBFFC1BFBCFFC2C0BCFFC3C2BDFFC4C3BFFFC6C3C1FFC7C5C2
      FFC8C6C3FFCAC7C4FFCBC9C5FFCCCAC6FFCDCBC8FFCDCCC8FFCECDCAFFCFCDCB
      FFD0CECCFFD0CFCCFFD1CFCDFFD2D0CDFFD3D1CEFFD4D2CFFFD4D2CFFFD5D3D0
      FFD5D4D0FFD6D4D1FFD6D5D1FFD6D5D2FFD7D5D3FFD6D6D3FFD7D6D3FFD7D6D4
      FFD8D6D4FFD8D7D4FFD8D7D4FFD8D7D5FFD8D7D6FFD8D8D6FFD9D8D6FFD9D8D6
      FFDAD8D6FFDAD8D7FFDBD9D7FFDBDAD7FFDBD9D7FFDCDAD7FFDCDAD8FFDCDAD8
      FFDCDBD8FFDCDCD8FFDCDCD9FFDDDCD9FFDDDCD9FFDDDCD9FFDDDCDAFFDDDDDA
      FFDEDDDAFFDEDDDBFFDEDDDBFFDEDDDBFFDFDDDBFFDFDDDCFFDFDEDCFFDFDEDC
      FFDFDEDDFFDAD9D7FFAEAEABFFAAA9A7FF989794FE8E8E8B7D00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000009998950191908DFB9D9C99FF9B9A97FFA2A19DFFA19E99FFA3A09C
      FFA4A19DFFA5A29EFFA6A39FFFA6A4A0FFA7A5A1FFA9A6A1FFAAA7A4FFABA8A4
      FFACA9A6FFADABA7FFAEACA7FFAFADA9FFB0AEAAFFB2AFABFFB3B0ADFFB4B2AE
      FFB5B3AFFFB6B4B0FFB8B5B1FFB9B7B2FFBAB8B3FFBBB9B5FFBCBAB6FFBDBBB7
      FFBEBCB9FFBFBDBAFFC1BEBBFFC2C0BCFFC2C1BCFFC4C2BEFFC5C3BFFFC6C4C1
      FFC8C5C2FFC8C7C3FFCAC8C4FFCCC9C5FFCCCBC6FFCDCCC8FFCECCC9FFCFCDCA
      FFCFCECBFFD0CFCCFFD1CFCDFFD1D0CDFFD2D0CDFFD3D1CFFFD4D2CFFFD4D2D0
      FFD4D3D0FFD5D4D0FFD5D4D0FFD6D4D1FFD6D4D2FFD6D5D2FFD6D5D2FFD7D6D3
      FFD7D6D3FFD7D6D4FFD8D6D4FFD7D7D4FFD8D7D4FFD8D7D5FFD8D7D5FFD8D8D5
      FFD9D8D6FFD9D8D6FFDAD8D6FFDAD8D6FFDAD8D7FFDBD9D7FFDBD9D7FFDCDAD7
      FFDCDAD8FFDCDBD8FFDCDBD8FFDCDBD8FFDCDBD8FFDDDCD8FFDDDCD8FFDDDCD9
      FFDDDCD9FFDDDCDAFFDDDCDAFFDDDCDAFFDEDDDBFFDFDDDBFFDEDDDCFFDFDDDC
      FFDFDDDCFFDEDDDCFFC3C3C1FFA5A4A2FFA9A9A6FC9393907F00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000CDCCCB05989895FC9B9A97FFA1A09DFF9A9691FFA19F9AFFA2A09B
      FFA3A19CFFA4A19DFFA5A39EFFA6A49FFFA7A4A0FFA8A6A2FFA9A7A3FFABA7A4
      FFACA9A5FFACAAA6FFAEABA7FFAFADA8FFB0AEA9FFB1AFABFFB2B0ACFFB3B1AD
      FFB4B2AFFFB6B3B0FFB7B4B1FFB8B6B1FFBAB7B3FFBAB8B4FFBBB9B5FFBCBAB7
      FFBDBCB8FFBEBCB9FFC0BEBAFFC1BFBBFFC2C0BCFFC3C1BDFFC4C2BFFFC5C3C0
      FFC7C4C1FFC8C5C2FFCAC7C3FFCAC8C4FFCBCAC6FFCDCBC7FFCDCCC8FFCECDC9
      FFCFCDCBFFD0CECCFFD0CFCCFFD0CFCCFFD1D0CDFFD3D0CEFFD3D1CFFFD4D2CF
      FFD4D2CFFFD4D3CFFFD5D3D0FFD5D4D0FFD5D4D0FFD6D4D1FFD6D4D1FFD6D4D2
      FFD6D5D2FFD7D5D3FFD7D6D3FFD7D6D4FFD7D6D4FFD7D6D4FFD8D7D4FFD8D7D5
      FFD8D7D5FFD8D7D6FFD9D7D6FFD8D8D6FFD9D8D6FFD9D8D6FFDAD8D6FFDBD9D7
      FFDBD9D7FFDBD9D7FFDBDAD7FFDCDAD8FFDCDBD8FFDCDBD8FFDCDBD8FFDCDBD8
      FFDCDBD9FFDDDCD9FFDDDCD9FFDDDCD9FFDDDCDAFFDDDDDBFFDEDDDBFFDEDDDB
      FFDEDDDBFFDEDDDCFFD8D7D5FFA4A4A1FFA5A5A2FFC8C8C68200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000B5B5B203A4A39FF79C9B97FFA09E9BFF9A9792FFA19E99FFA19F9A
      FFA2A09BFFA3A19DFFA4A29EFFA6A39EFFA7A4A0FFA7A5A1FFA9A6A2FFAAA7A3
      FFABA8A4FFACA9A5FFADABA6FFAFACA7FFB0ADA9FFB0AFAAFFB2AFABFFB3B0AC
      FFB3B1AEFFB5B2AFFFB6B4B0FFB8B5B1FFB9B7B2FFBAB8B3FFBBB9B5FFBCBAB6
      FFBDBBB8FFBDBCB9FFBFBDBAFFC1BDBBFFC2BFBCFFC2C1BDFFC3C2BEFFC4C3BF
      FFC6C3C1FFC7C4C2FFC8C6C2FFC9C8C3FFCBC8C5FFCCCAC6FFCCCBC7FFCDCCC9
      FFCFCDCAFFCFCECBFFD0CFCCFFD0CFCCFFD1CFCDFFD2D0CDFFD2D0CEFFD2D1CE
      FFD3D1CFFFD4D1CFFFD4D2CFFFD4D3CFFFD4D3D0FFD5D3D0FFD5D4D0FFD6D4D0
      FFD6D4D1FFD6D5D2FFD6D5D2FFD7D5D3FFD6D6D3FFD7D6D3FFD7D6D4FFD7D6D4
      FFD8D6D4FFD8D7D5FFD8D7D5FFD8D7D5FFD8D7D5FFD9D7D6FFD9D8D6FFD9D8D6
      FFDAD8D6FFDAD8D6FFDAD9D7FFDBD9D7FFDBDAD7FFDCDAD7FFDCDAD8FFDCDAD8
      FFDCDAD8FFDCDBD8FFDDDCD8FFDDDCD9FFDDDCD9FFDDDCDAFFDDDCDAFFDDDCDA
      FFDDDCDBFFDEDCDAFFDDDCDAFFABABA8FFA1A19EFFC3C3C17B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000009D9C99FB9D9C98FF999793FF9A9894FFA09E98FFA19E99
      FFA2A09BFFA3A19CFFA4A19DFFA5A39EFFA6A49FFFA7A4A0FFA8A6A1FFA9A7A2
      FFABA7A4FFABA9A4FFADABA5FFAEACA7FFAFADA7FFB0AEAAFFB1AFABFFB2B0AC
      FFB3B1ADFFB3B2AEFFB6B3AFFFB7B5B1FFB8B6B1FFB9B7B3FFBAB8B4FFBBB9B6
      FFBCBAB7FFBDBCB8FFBEBCB9FFBFBDBAFFC1BEBBFFC2C0BCFFC3C1BDFFC3C2BE
      FFC5C3C0FFC6C4C1FFC7C5C2FFC9C6C3FFCAC8C3FFCBC9C4FFCCCAC7FFCDCBC8
      FFCECCC9FFCECDC9FFCFCECBFFD0CFCCFFD0CFCDFFD0CFCDFFD1D0CDFFD2D0CD
      FFD2D0CEFFD3D0CFFFD3D1CEFFD4D2CFFFD4D2CFFFD4D2CFFFD4D3CFFFD5D3D0
      FFD5D4D0FFD5D4D0FFD6D4D1FFD6D4D2FFD6D5D1FFD6D5D2FFD6D6D3FFD7D6D3
      FFD7D6D3FFD7D6D4FFD7D6D4FFD7D6D4FFD8D7D4FFD8D7D5FFD8D7D5FFD8D7D6
      FFD9D8D6FFD9D8D6FFD9D8D6FFDAD8D6FFDAD8D7FFDBD9D7FFDBD9D7FFDBD9D7
      FFDBD9D7FFDCDAD8FFDCDBD8FFDCDBD8FFDCDBD9FFDDDBD8FFDCDCD9FFDDDCD9
      FFDDDCD9FFDDDCDAFFDDDCDAFFB3B2AFFFA09F9CFFACABA97C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000009F9E9AFB9E9D9AFF969592FF9A9792FFA09D98FFA19F99
      FFA1A09AFFA3A19BFFA4A19DFFA4A29EFFA6A39EFFA7A4A0FFA7A5A1FFA9A6A2
      FFAAA7A3FFABA9A4FFACAAA5FFADABA6FFAFACA8FFAFADA9FFB1AEAAFFB1AFAC
      FFB2B1ACFFB4B1AEFFB5B3AFFFB6B3B0FFB8B5B1FFB8B7B2FFBAB7B3FFBAB9B4
      FFBBBAB6FFBDBBB8FFBDBCB8FFBEBDBAFFC0BDBBFFC1BFBBFFC2C0BDFFC3C1BD
      FFC4C2BEFFC5C3C0FFC7C4C1FFC8C6C2FFC8C7C3FFCAC8C4FFCCC9C5FFCCCBC7
      FFCDCCC8FFCDCCC9FFCFCDCAFFCFCECBFFCFCECCFFD0CFCCFFD0CFCCFFD1CFCD
      FFD1D0CDFFD1D0CDFFD2D0CDFFD3D0CEFFD3D1CEFFD3D1CFFFD4D2CFFFD4D2CF
      FFD4D3D0FFD4D3D0FFD4D3D0FFD5D4D0FFD6D4D1FFD6D4D1FFD6D5D2FFD6D5D2
      FFD6D5D2FFD7D5D3FFD7D6D3FFD7D6D3FFD7D6D4FFD7D7D4FFD8D6D4FFD8D7D5
      FFD8D7D5FFD8D7D5FFD8D8D5FFD9D7D6FFD9D8D6FFD9D8D6FFDAD8D6FFDAD8D7
      FFDBD9D7FFDBD9D7FFDBDAD7FFDCDAD8FFDCDAD8FFDCDBD8FFDCDBD8FFDCDBD8
      FFDDDCD8FFDDDCD9FFDDDCD9FFB2B1AFFF9E9E9AFFACABA87B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000A1A19EEA9F9E9BFF9B9A97FF96938EFF9F9D97FFA09E98
      FFA29F99FFA2A09BFFA3A19CFFA4A19DFFA5A39EFFA6A49FFFA7A4A0FFA7A6A1
      FFAAA7A2FFABA8A4FFACA9A4FFADAAA6FFAEACA7FFAFACA8FFB0AEA9FFB1AFAB
      FFB2B0ACFFB3B1ADFFB4B2AEFFB6B3AFFFB7B4B0FFB8B5B2FFB9B7B3FFBAB8B3
      FFBBB9B5FFBCBAB7FFBCBBB8FFBEBCB9FFBFBDBAFFC1BEBBFFC2BFBCFFC2C1BC
      FFC3C2BEFFC5C2BFFFC5C4C0FFC7C5C1FFC8C6C3FFC9C7C3FFCBC8C4FFCBCAC5
      FFCCCBC7FFCDCCC8FFCECCC9FFCECDCAFFCFCDCAFFCFCECBFFD0CECCFFD0CFCC
      FFD0CFCCFFD0CFCDFFD1CFCDFFD1D0CDFFD2D0CDFFD2D0CEFFD3D0CEFFD3D1CF
      FFD4D1CFFFD4D2CFFFD4D2CFFFD4D3D0FFD4D3D0FFD5D3D0FFD5D4D0FFD5D4D0
      FFD6D4D1FFD6D4D2FFD6D5D2FFD7D5D3FFD6D6D3FFD7D6D4FFD7D6D3FFD7D6D4
      FFD7D6D4FFD7D7D4FFD8D7D5FFD8D7D5FFD8D7D5FFD8D7D6FFD9D8D6FFD9D8D6
      FFDAD8D6FFDAD9D7FFDAD9D7FFDBD9D7FFDBD9D7FFDBDAD8FFDCDAD7FFDCDAD8
      FFDCDBD8FFDDDBD8FFDCDBD8FFABAAA7FF9D9D99FFAEADAA6B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000A6A5A3A9A09F9DFFA4A4A1FF8F8E88FF9E9C96FFA19E98
      FFA19E9AFFA29F9AFFA3A09CFFA4A19DFFA4A29EFFA6A39FFFA7A5A0FFA8A6A1
      FFA9A6A2FFAAA7A3FFACA8A4FFACAAA5FFADABA6FFAFACA8FFAFAEA8FFB0AFAA
      FFB1B0ABFFB2B1ACFFB3B1AEFFB5B3AFFFB6B3B0FFB7B5B1FFB8B7B2FFBAB8B3
      FFBAB8B4FFBBBAB5FFBCBAB7FFBDBCB8FFBEBCB9FFC0BDBAFFC1BFBBFFC2C0BC
      FFC3C1BDFFC4C2BEFFC4C3BFFFC6C4C1FFC8C5C2FFC8C6C3FFC9C8C3FFCAC8C5
      FFCCCAC5FFCCCBC7FFCCCBC8FFCDCCC8FFCECCC9FFCFCDCAFFCFCDCBFFCFCECB
      FFD0CECCFFD0CFCCFFD0CFCCFFD0CFCCFFD1CFCDFFD1D0CDFFD1D0CDFFD2D0CE
      FFD2D0CEFFD3D1CEFFD4D1CFFFD3D2CFFFD4D2CFFFD4D2CFFFD4D3D0FFD4D3D0
      FFD5D4D0FFD5D4D0FFD6D4D1FFD6D4D1FFD6D4D2FFD6D5D2FFD6D5D2FFD7D6D3
      FFD7D6D3FFD7D6D4FFD7D6D4FFD7D6D4FFD8D7D4FFD8D7D4FFD8D7D5FFD9D7D6
      FFD9D8D6FFD9D8D6FFDAD8D6FFD9D8D6FFDAD8D7FFDBD8D7FFDBD9D7FFDBD9D7
      FFDCDAD8FFDCDAD8FFD6D5D2FF9F9F9BFF9C9B97FEAFAFAD2A00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000A5A4A15BA1A09EFFA3A29FFF96948FFF9A9792FFA09D98
      FFA19E99FFA19E9AFFA2A09BFFA3A19CFFA4A19EFFA5A39EFFA6A49FFFA7A5A1
      FFA8A6A1FFAAA7A3FFABA8A4FFABA9A4FFADABA6FFAEACA7FFAFADA8FFB0AEA9
      FFB1AFAAFFB2B0ACFFB3B1ADFFB4B2AFFFB5B3AFFFB7B4B0FFB8B5B1FFB9B7B2
      FFBAB8B3FFBBB9B5FFBCBAB6FFBCBBB8FFBEBBB8FFBFBDB9FFC0BDBBFFC2BFBC
      FFC2C1BCFFC3C2BDFFC4C2BFFFC5C3C0FFC6C4C1FFC7C5C2FFC8C7C3FFCAC8C4
      FFCBC8C5FFCBC9C5FFCCCAC6FFCCCBC7FFCDCCC8FFCDCCC9FFCECDC9FFCFCDCA
      FFCFCDCBFFCFCECBFFCFCECBFFD0CECCFFD0CFCCFFD0CFCCFFD0CFCDFFD1CFCD
      FFD1D0CDFFD2D0CDFFD2D0CEFFD2D1CEFFD3D1CEFFD3D1CFFFD4D2CFFFD4D2CF
      FFD4D2CFFFD4D3D0FFD5D4D0FFD5D3D0FFD5D4D0FFD6D4D1FFD6D4D1FFD6D5D1
      FFD6D5D2FFD6D5D3FFD7D5D3FFD7D6D3FFD7D6D4FFD7D6D4FFD8D7D4FFD8D7D5
      FFD8D7D5FFD8D7D5FFD8D8D6FFD9D8D6FFD9D8D6FFDAD8D6FFDAD8D7FFDBD9D7
      FFDBD9D7FFDBD9D7FFC4C3C0FF9C9B97FFA09F9CDB0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000A6A5A202A6A5A3E3A3A3A0FFA7A7A4FF908D89FF9E9C96
      FFA19E99FFA19E9AFFA29F9AFFA3A09CFFA4A19DFFA5A29EFFA6A39FFFA7A4A0
      FFA8A5A1FFA9A7A2FFAAA7A3FFACA8A4FFACAAA5FFAEABA6FFAFACA7FFAFADA9
      FFB1AEABFFB1AFACFFB2B0ADFFB3B2AEFFB4B3AFFFB7B3B0FFB7B5B1FFB8B6B1
      FFB9B7B3FFBAB8B4FFBBB9B6FFBCBAB7FFBDBBB8FFBEBCB9FFC0BDBAFFC1BEBB
      FFC2C0BCFFC2C0BCFFC3C1BDFFC4C2BFFFC5C3C0FFC6C4C1FFC8C5C2FFC9C7C3
      FFC9C7C3FFCAC8C4FFCBC9C5FFCCC9C5FFCCCAC7FFCCCBC7FFCDCCC8FFCECCC9
      FFCECDC9FFCFCDCAFFCFCDCBFFCFCDCBFFCFCECBFFD0CECCFFD0CFCCFFD0CFCC
      FFD0CFCDFFD0CFCCFFD1D0CDFFD1D0CDFFD1D0CDFFD2D0CEFFD3D0CEFFD3D1CF
      FFD4D1CFFFD3D2CFFFD4D2CFFFD4D2CFFFD4D3D0FFD5D4D0FFD5D4D0FFD6D4D1
      FFD5D4D1FFD6D5D2FFD6D4D2FFD6D5D2FFD7D6D3FFD7D6D3FFD7D6D4FFD7D6D4
      FFD8D6D4FFD7D7D4FFD8D7D5FFD8D7D5FFD8D7D5FFD9D8D6FFD9D8D6FFDAD8D6
      FFDAD9D7FFD5D4D2FFA8A7A4FF9B9A97FFAAAAA7670000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000A7A7A453A4A4A1FEA7A6A4FF9E9D99FF96928E
      FF9F9D98FFA19E99FFA19E9AFFA2A09BFFA4A19CFFA4A29EFFA5A39EFFA7A4A0
      FFA7A5A1FFA8A6A2FFAAA7A3FFABA9A4FFACA9A5FFADABA6FFAEACA7FFAFADA9
      FFB0AEA9FFB1AFABFFB2B0ACFFB3B1ADFFB4B2AEFFB5B3AFFFB7B4B0FFB8B5B1
      FFB8B7B2FFB9B8B3FFBBB8B5FFBCBAB6FFBCBBB7FFBDBCB8FFBEBCB9FFBFBDBA
      FFC1BEBBFFC2BFBCFFC3C1BDFFC3C2BDFFC4C3BFFFC6C3C1FFC7C4C2FFC7C5C2
      FFC8C6C2FFC9C7C3FFCAC7C4FFCAC8C4FFCBC9C4FFCCCAC6FFCCCAC7FFCCCBC8
      FFCDCCC8FFCECCC9FFCECDCAFFCFCDCAFFCFCDCAFFCFCDCBFFCFCECBFFD0CECC
      FFCFCECCFFD0CFCCFFD0CFCCFFD0CFCCFFD0CFCDFFD1CFCDFFD1D0CDFFD2D0CD
      FFD2D0CEFFD3D0CFFFD3D1CEFFD3D1CFFFD4D2CFFFD4D3CFFFD4D3D0FFD5D3D0
      FFD4D4D0FFD5D4D1FFD5D4D0FFD6D4D1FFD6D4D2FFD6D5D2FFD6D5D3FFD7D6D3
      FFD7D6D4FFD7D6D4FFD7D6D4FFD8D7D4FFD8D7D5FFD8D7D5FFD9D7D6FFD9D8D6
      FFD8D7D5FFBABAB7FF9B9A97FFA09F9CD3B5B4B1010000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000A9A8A6A6A7A6A4FFAFAEACFF999793
      FF979490FFA09D99FFA19F9AFFA3A09BFFA4A19CFFA4A29DFFA5A39FFFA6A4A0
      FFA7A4A0FFA8A5A1FFA9A7A2FFABA7A3FFACA9A4FFACAAA5FFAEABA7FFAFACA8
      FFB0ADA9FFB1AEAAFFB1B0ABFFB3B1ACFFB3B1ADFFB5B3AFFFB6B3B0FFB7B4B1
      FFB8B6B2FFBAB7B3FFBAB8B3FFBBB9B5FFBCBAB6FFBDBBB7FFBDBCB8FFBEBCBA
      FFC0BDBAFFC1BFBBFFC2C1BCFFC2C1BDFFC3C2BEFFC4C3BFFFC4C3C0FFC5C4C0
      FFC7C4C1FFC8C5C2FFC8C6C3FFC8C7C3FFCAC8C3FFCBC8C4FFCBC9C5FFCCCAC5
      FFCCCAC7FFCDCBC8FFCDCCC8FFCDCCC8FFCECCC9FFCECDC9FFCFCDCAFFCFCDCA
      FFCFCDCBFFCFCDCBFFCFCECCFFD0CECCFFD0CFCCFFD0CFCCFFD0CFCCFFD1CFCD
      FFD1CFCDFFD2D0CDFFD2D0CEFFD2D0CEFFD2D1CEFFD3D1CFFFD3D1CFFFD4D2CF
      FFD4D2CFFFD4D3D0FFD4D3D0FFD5D4D0FFD5D4D0FFD6D4D1FFD6D4D1FFD6D5D2
      FFD6D5D3FFD7D5D3FFD7D6D3FFD7D6D4FFD7D6D4FFD8D7D4FFD8D7D5FFD7D7D5
      FFC3C2C0FFA09F9CFF9C9B99F6B2B1AE30000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000A9A8A604AEAEABC4AAA9A6FFB3B2B0
      FF989692FF97958FFFA09E98FFA2A09BFFA3A19CFFA4A19DFFA5A39EFFA6A49F
      FFA7A4A0FFA7A6A1FFA9A7A2FFAAA7A3FFABA8A4FFACAAA6FFADABA6FFAEACA7
      FFAFACA8FFB0AFAAFFB1AFABFFB2B0ACFFB3B1ADFFB4B1AFFFB5B3AFFFB7B3B0
      FFB8B4B1FFB9B7B2FFBAB8B3FFBBB8B4FFBBBAB5FFBCBAB6FFBDBBB8FFBEBCB9
      FFBFBDBAFFC0BEBAFFC1BFBCFFC2C0BCFFC3C1BDFFC3C2BEFFC3C2BEFFC4C3BF
      FFC5C3C0FFC6C4C1FFC7C5C1FFC8C5C2FFC8C5C3FFC9C7C3FFCAC8C3FFCBC8C4
      FFCBC9C5FFCCCAC5FFCCCBC7FFCDCBC7FFCDCCC8FFCDCCC8FFCDCCC8FFCECCC9
      FFCECDCAFFCECDCAFFCFCDCAFFCFCDCBFFCFCECBFFD0CECCFFCFCECCFFD0CECC
      FFD0CFCCFFD0CFCDFFD0CFCDFFD1D0CDFFD2D0CDFFD2D0CDFFD2D0CEFFD3D1CE
      FFD3D1CFFFD4D2CFFFD4D2CFFFD4D3D0FFD4D3D0FFD5D3D0FFD5D4D0FFD5D4D1
      FFD6D4D2FFD6D5D2FFD6D5D2FFD7D5D3FFD7D6D4FFD7D6D4FFD6D5D3FFC6C5C2
      FFA3A29FFF9C9B97FDACABA84C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000AAA9A712B0AFACCAADACAA
      FFB7B6B4FFA09E9AFF96938DFFA09D98FFA3A09CFFA4A19DFFA4A29EFFA6A39F
      FFA6A49FFFA8A5A1FFA9A6A1FFAAA7A2FFABA8A4FFACA9A5FFADAAA6FFAEABA7
      FFAFADA7FFB0AEA9FFB1AFAAFFB2AFABFFB3B0ADFFB3B1AEFFB4B2AFFFB7B3B0
      FFB7B5B1FFB8B6B1FFB9B7B3FFBAB8B3FFBBB9B4FFBBBAB6FFBDBAB8FFBDBCB8
      FFBEBDB9FFBFBDBAFFC0BEBBFFC1BFBCFFC2C0BCFFC2C1BCFFC3C1BDFFC3C2BE
      FFC4C2BFFFC4C3BFFFC5C3C0FFC7C4C1FFC7C4C2FFC8C5C2FFC8C6C3FFC9C7C3
      FFC9C8C3FFCBC8C4FFCBC9C5FFCCCAC5FFCCCAC7FFCCCBC7FFCDCBC8FFCDCCC8
      FFCDCCC8FFCDCCC8FFCECCC9FFCECCC9FFCFCDCAFFCFCDCAFFCFCDCBFFCFCDCB
      FFCFCECCFFD0CECCFFD0CFCCFFD0CFCCFFD0CFCDFFD0D0CDFFD1CFCDFFD2D0CD
      FFD2D0CEFFD3D0CEFFD3D1CFFFD3D2CFFFD4D2CFFFD4D2CFFFD4D3D0FFD4D3D0
      FFD5D4D0FFD6D4D1FFD6D4D1FFD6D5D2FFD6D5D2FFD4D3D0FFC0BFBDFFA4A3A0
      FF9C9B98FCAAAAA7610000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000ACABA90AB4B3B1
      B6AFAFADFFB7B7B5FFAEADA9FF93908CFF9D9B96FFA2A09CFFA4A19EFFA5A49E
      FFA6A49FFFA7A5A0FFA8A6A1FFAAA7A3FFAAA7A3FFABA8A4FFACA9A5FFADACA6
      FFAFACA7FFAFADA8FFB0AEA9FFB1AFABFFB2B0ACFFB3B1ADFFB4B1AEFFB6B3AF
      FFB7B4B0FFB8B5B1FFB8B7B2FFB9B7B2FFBAB8B4FFBBB9B5FFBCBAB6FFBCBBB7
      FFBDBCB8FFBEBCB9FFC0BDBAFFC0BEBAFFC1BFBBFFC1BFBCFFC2C0BCFFC2C1BD
      FFC3C1BDFFC3C2BDFFC4C2BFFFC4C3BFFFC5C3C0FFC7C4C1FFC7C4C2FFC7C5C2
      FFC8C6C2FFC9C7C3FFCAC8C3FFCAC8C4FFCBC9C4FFCCCAC5FFCCCAC6FFCCCBC7
      FFCDCBC8FFCDCBC8FFCDCCC8FFCDCCC8FFCDCCC8FFCECCC9FFCECDC9FFCECDCA
      FFCFCDCAFFCFCDCAFFCFCECBFFCFCECCFFCFCFCCFFD0CFCCFFD0CFCCFFD0CFCD
      FFD1CFCDFFD1D0CDFFD2D0CEFFD3D0CEFFD3D1CEFFD3D1CFFFD4D1CFFFD4D2CF
      FFD4D3D0FFD5D3D0FFD5D4D0FFD5D3D0FFCDCCCAFFBDBCB9FFA1A09DFF9E9D99
      F7ACABA949000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000AAA9A6
      01B4B4B186B2B2B0FCB5B5B3FFBDBDBAFF9E9C98FF979590FFA09F99FFA5A29E
      FFA6A49EFFA7A4A0FFA8A5A1FFA8A6A2FFAAA7A3FFABA8A4FFACAAA5FFADABA6
      FFAEACA7FFAFADA7FFB0ADAAFFB1AFAAFFB1AFABFFB3B0ACFFB3B2ADFFB4B2AE
      FFB6B3AFFFB7B4B0FFB8B6B1FFB9B7B2FFBAB7B3FFBAB8B4FFBBBAB5FFBCBAB6
      FFBCBBB8FFBEBCB8FFBDBCB9FFBEBDB9FFC0BDBAFFC0BDBBFFC1BEBCFFC2BFBC
      FFC2C0BCFFC3C1BDFFC3C2BDFFC3C2BDFFC4C2BFFFC5C3C0FFC5C3C0FFC6C3C1
      FFC7C4C1FFC8C5C2FFC8C6C2FFC9C7C3FFC9C7C3FFCBC8C4FFCBC9C5FFCBC9C5
      FFCCCAC6FFCCCAC7FFCCCAC7FFCCCBC7FFCDCBC8FFCDCCC8FFCDCCC8FFCECCC9
      FFCECCC9FFCECDCAFFCECDCAFFCFCDCAFFCFCDCBFFCFCECBFFD0CECCFFD0CFCC
      FFD0CFCCFFD0CFCDFFD1CFCDFFD1D0CDFFD1D0CDFFD2D0CEFFD3D1CEFFD3D1CF
      FFD4D2CFFFD4D2CFFFD1D0CDFFC6C5C3FFB0B0ADFF9E9D9BFFA2A19DD6B4B3B0
      2F00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000B5B4B239B7B7B5DDB7B7B4FFC0C0BEFFB9B8B5FF9A9994FF9B9893
      FFA3A19BFFA6A3A0FFA7A5A1FFA8A6A2FFA9A7A3FFAAA8A3FFACA9A4FFADABA5
      FFAEABA6FFAFACA8FFAFADA9FFB0AEAAFFB2AFABFFB2B0ACFFB3B1ADFFB4B2AE
      FFB5B2AFFFB6B3AFFFB7B4B1FFB8B5B2FFB9B7B3FFBAB8B3FFBAB9B4FFBBBAB6
      FFBCBAB7FFBCBBB7FFBDBCB8FFBDBCB8FFBEBCB9FFBFBCBAFFBFBDBAFFC0BEBA
      FFC1BEBBFFC2BFBCFFC2C0BCFFC3C0BDFFC3C1BDFFC3C2BDFFC4C2BEFFC4C3BF
      FFC5C3C0FFC6C4C1FFC6C4C1FFC7C5C2FFC8C5C3FFC8C7C2FFC9C7C3FFCAC8C4
      FFCBC8C4FFCCC9C5FFCBC9C5FFCCCAC6FFCCCAC6FFCCCBC7FFCCCBC7FFCCCCC8
      FFCDCCC8FFCDCCC8FFCDCCC9FFCECCC9FFCECDC9FFCFCDCAFFCFCDCBFFCFCECB
      FFCFCECCFFD0CECCFFD0CFCCFFD0CFCDFFD0CFCDFFD1D0CDFFD2D0CDFFD2D0CE
      FFD0CECCFFC8C7C3FFBAB9B7FFA7A7A4FF9F9F9BFEAAAAA795B5B4B205000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000B3B2AF06BAB9B77EBABAB8F5BBBBB9FFC6C6C5FFB9B8B5
      FF9E9B97FF9A9893FFA3A09CFFA7A5A0FFA8A7A2FFABA7A4FFACA9A4FFACAAA4
      FFADAAA7FFAEACA7FFAFACA8FFB1ADA9FFB1AFAAFFB1B0ABFFB3B0ACFFB3B1AD
      FFB4B2AEFFB5B3B0FFB7B3B1FFB8B4B1FFB8B7B2FFB9B8B3FFBAB8B4FFBBB9B5
      FFBBBAB6FFBCBAB6FFBCBBB7FFBDBAB8FFBDBBB8FFBDBCB8FFBEBCB9FFBFBCBA
      FFBFBDBAFFC1BEBAFFC1BEBBFFC2BFBCFFC2C0BCFFC2C1BDFFC3C1BDFFC3C2BD
      FFC4C2BEFFC4C3BFFFC5C3C0FFC6C3C1FFC6C4C1FFC7C4C2FFC8C5C2FFC8C6C3
      FFC9C7C3FFCAC8C3FFCAC8C4FFCBC8C4FFCBC9C5FFCCC9C6FFCCCAC5FFCCCBC7
      FFCCCBC7FFCCCCC8FFCDCBC8FFCDCCC8FFCDCCC8FFCECCC9FFCECDC9FFCECDCA
      FFCFCDCBFFCFCDCBFFCFCECCFFD0CECCFFD0CFCCFFCFCECBFFCDCBC9FFC6C5C2
      FFBFBEBBFFAEAEABFFA1A19EFFA6A6A3C6B3B2B0380000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000B5B5B219BCBBBA9BBEBDBCFABFBEBD
      FFCACAC8FFC1BFBDFFA8A6A3FF999893FFA19E9AFFA8A5A0FFABA8A3FFACA9A5
      FFACAAA6FFAEABA7FFAFACA8FFB0AEA8FFB1AFAAFFB1AFABFFB2B0ACFFB3B1AC
      FFB3B1AEFFB5B2AFFFB6B3B0FFB7B5B0FFB8B6B1FFB8B7B2FFB9B7B3FFBAB8B3
      FFBAB9B4FFBBB9B4FFBCB9B6FFBCBAB7FFBCBAB7FFBCBBB7FFBDBBB8FFBDBCB8
      FFBEBCB9FFBFBCBAFFC0BDBAFFC0BEBAFFC1BEBBFFC2BFBCFFC2C0BCFFC2C1BD
      FFC2C1BCFFC3C2BDFFC4C2BEFFC4C2BFFFC5C3C0FFC6C3C1FFC6C4C1FFC7C4C2
      FFC7C5C2FFC8C6C3FFC9C7C3FFC9C8C3FFCAC8C4FFCAC8C4FFCBC9C5FFCBC9C5
      FFCBC9C5FFCCCAC7FFCCCAC6FFCCCBC7FFCDCBC8FFCDCCC8FFCDCCC8FFCDCCC9
      FFCECDC9FFCECDCAFFCECCCAFFCCCBC7FFC8C6C3FFC7C5C2FFBEBDBAFFB2B1AE
      FFA6A5A2FFA8A8A4DDB3B2B05700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000B9B8B51AC0C0BD
      8EC3C2C1F5C3C2C1FFCACAC8FFCECDCBFFBCBBB7FFA4A29EFF9D9A96FFA4A19D
      FFA9A7A2FFAEAAA6FFAFACA7FFAFADA8FFB0AEA9FFB1AEAAFFB1B0ABFFB2B0AC
      FFB3B1AEFFB4B2AEFFB5B3AFFFB6B4B0FFB7B4B1FFB8B6B1FFB8B7B2FFB8B7B2
      FFB9B7B3FFBAB8B3FFBAB8B4FFBAB9B4FFBBB9B5FFBCBAB6FFBCBAB7FFBCBBB7
      FFBDBBB8FFBEBCB8FFBDBCB9FFBFBCBAFFBFBDBAFFC0BEBAFFC1BEBBFFC1BFBC
      FFC2C0BCFFC2C0BCFFC2C1BCFFC3C1BDFFC3C2BEFFC4C3BFFFC5C2BFFFC5C3C0
      FFC6C4C1FFC7C4C2FFC8C5C2FFC8C6C2FFC8C7C3FFC9C7C3FFCAC8C3FFC9C8C4
      FFCAC8C5FFCBC8C5FFCBC9C5FFCCC9C6FFCCCAC6FFCCCBC7FFCDCBC8FFCCCAC6
      FFCAC8C5FFC7C4C1FFC5C3C0FFC6C5C3FFBFBFBDFFB2B1AFFFABAAA6FFADACA9
      CFB6B5B357000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00BCBBB90EBFBEBC6BC8C8C6D2C7C7C4FEC9C9C7FFD2D1D0FFCFCFCDFFBFBEBC
      FFADAAA7FFA09D98FFA4A19CFFA9A6A2FFADAAA6FFAFADA8FFB1AEABFFB2AFAC
      FFB3B0ACFFB3B2ADFFB4B3AEFFB5B3AFFFB7B3B0FFB6B4B1FFB7B5B1FFB8B6B1
      FFB8B6B2FFB9B7B3FFB9B7B3FFBAB8B3FFBAB8B4FFBBB9B4FFBBBAB5FFBCB9B6
      FFBCBAB7FFBCBAB7FFBDBBB8FFBDBCB8FFBDBCB8FFBFBCB9FFBFBDBAFFBFBDBA
      FFC1BDBBFFC1BFBBFFC2BFBCFFC2C0BCFFC2C1BCFFC3C1BDFFC3C2BEFFC4C2BE
      FFC4C3BFFFC5C3C0FFC6C4C1FFC7C4C1FFC8C5C2FFC8C5C2FFC8C7C3FFC9C7C3
      FFC9C8C3FFC9C8C4FFCAC8C4FFC9C7C3FFC8C6C2FFC6C3C0FFC3C0BEFFC6C5C3
      FFC9C8C7FFC7C7C5FFBFBEBBFFB2B2B0FFB1B1AEF8B5B4B29FBAB9B740000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000C5C4C232C8C7C68BCDCDCBE8CCCCCBFFCDCDCC
      FFD4D4D2FFD8D7D6FFCCCBC9FFC1C0BDFFB3B1AEFFA6A4A0FFA5A29EFFAAA7A3
      FFAEACA8FFB1AFAAFFB2B1ADFFB5B2AEFFB4B3AFFFB5B3AFFFB6B4B0FFB7B4B1
      FFB8B4B1FFB8B6B1FFB8B6B1FFB9B6B2FFB9B7B3FFBAB8B3FFBAB8B4FFBBB8B5
      FFBBB9B5FFBBB9B6FFBCBAB7FFBCBAB7FFBDBBB8FFBDBCB8FFBDBCB8FFBEBCB9
      FFBFBDB9FFBFBDBAFFC0BDBBFFC1BFBBFFC2BFBCFFC2C0BCFFC2C1BCFFC3C1BD
      FFC3C2BDFFC4C2BEFFC4C3BFFFC5C3C0FFC6C4C1FFC6C4C1FFC6C4C1FFC6C4C0
      FFC4C2BEFFC0BEBCFFC1C0BCFFC8C7C4FFCDCCCBFFCDCDCBFFCECDCBFFC4C3C2
      FFBCBBB9FFB9B8B6FDBAB9B7C5BDBCB96BC0BFBD0B0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000C8C7C539CCCCCA
      81D1D1D0D2D0D0CFFCD1D1CFFFD3D3D1FFD7D7D6FFDCDCDBFFD8D7D6FFCACAC8
      FFBFBEBBFFB1B0ADFFA9A6A2FFA8A6A1FFABA9A4FFAEACA7FFB1AFABFFB3B0AD
      FFB4B2AEFFB6B3AFFFB6B4B0FFB8B5B1FFB8B6B1FFB9B6B2FFB9B7B3FFB9B8B3
      FFBAB8B4FFBAB8B4FFBBB9B4FFBCB9B5FFBBBAB6FFBCBAB7FFBCBAB7FFBDBBB8
      FFBDBCB8FFBEBCB9FFBEBDB9FFC0BDBAFFC0BDBAFFC0BDBBFFC0BEBAFFBFBEBA
      FFC0BEBBFFBFBEBAFFBFBEBAFFBEBCB8FFBCBAB6FFBDBBB8FFC4C2C0FFCECDCA
      FFD0D0CDFFD6D6D4FFD5D4D3FFCDCDCBFFC7C7C4FFC4C3C2FFC1C1BFF6C1C1BF
      B2C2C1BF6FC3C2C0120000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000C6C5C30BCBCBC957D0D0CE8CD6D6D4D6D5D5D4FAD6D6D4FFD6D6D5
      FFD8D8D7FFDCDCDBFFDFDFDEFFDCDCDAFFD2D1CFFFCACAC7FFC5C4C2FFBFBDBB
      FFB8B7B3FFB2B0ACFFADABA7FFAAA8A4FFABA9A5FFADAAA7FFAEABA8FFB0ADA9
      FFB1AEAAFFB1AFAAFFB2B0ACFFB3B1ADFFB4B3AEFFB4B2AEFFB3B1ADFFB4B2AE
      FFB5B3AEFFB5B3AEFFB4B2AEFFB4B2ADFFB5B3AEFFB8B5B2FFBDBBB8FFC2C1BE
      FFC7C6C4FFCCCCC9FFCFCECCFFD4D4D2FFDAD9D8FFD9D9D8FFD5D5D4FFD0D0CE
      FFCECECCFFCDCDCBFFCBCBC9F7CACAC9C3C8C7C57AC8C8C53B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000C4C3C001CFCECD3CCECECC
      6FD9D9D898D8D8D7D1D7D7D6F0D6D6D4FFD5D5D3FFD4D4D2FFD3D3D1FFD4D4D3
      FFD6D6D4FFD7D7D6FFD8D8D7FFDADAD8FFD7D7D6FFD4D4D2FFD1D0CFFFCFCECC
      FFCECECBFFCDCDCBFFCBCAC9FFC9C8C6FFC9C8C6FFCCCCCAFFCDCDCBFFCECDCB
      FFCECDCBFFD1D1CFFFD3D2D1FFD6D6D5FFD7D7D5FFD5D5D4FFD4D4D2FFD2D2D1
      FFD0D0CEFFCFCFCDFFD0D0CEFFD0CFCEFFCFCFCEFECFCFCEF2CFCFCECBCECECC
      85CCCBC96BCCCCC9200000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000CAC9C710CECECC45CDCCCA69CBCBC979CFCFCD
      8FD3D2D1BAD1D1D0DAD0D0CEEACECECDF6CDCDCCFDCCCCCBFFCCCCC9FFCBCBC8
      FFCACAC8FFC9C8C7FFC8C8C6FFC8C8C5FFC8C8C5FFC8C8C5FFC7C7C5FFC8C8C5
      FFC8C8C5FFC8C8C6FFC9C9C7FFCACAC8FBCBCBC9F7CCCCCAEECDCDCCDCCECECD
      B0CBCAC87FCBCAC87ACCCCCA6BCDCCCB3D000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000C6C6C30AC9C9C72AC9C9C7
      2BC9C8C639C8C7C54EC8C7C54EC8C7C54FC8C7C54FC7C7C550C7C7C44DC8C8C6
      2FC9C8C630C9C9C7250000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFF0007FFFFF
      FFFFFFFFFFFFFFFFFFFFFE000007FFFFFFFFFFFFFFFFFFFFFFFFF0000000FFFF
      FFFFFFFFFFFFFFC00000000000003FFFFFFFFFFFFFFFE0000000000000000FFF
      FFFFFFFFFFFC000000000000000003FFFFFFFFFFFFE0000000000000000000FF
      FFFFFFFFFE000000000000000000007FFFFFFFFFF0000000000000000000001F
      FFFFFFFF80000000000000000000000FFFFFFFFE000000000000000000000007
      FFFFFFF8000000000000000000000003FFFFFFE0000000000000000000000001
      FFFFFFC0000000000000000000000000FFFFFF00000000000000000000000000
      FFFFFE000000000000000000000000007FFFFC00000000000000000000000000
      3FFFF8000000000000000000000000003FFFF000000000000000000000000000
      1FFFE0000000000000000000000000000FFFC000000000000000000000000000
      0FFF80000000000000000000000000000FFF8000000000000000000000000000
      07FF800000000000000000000000000007FF0000000000000000000000000000
      03FF000000000000000000000000000003FF0000000000000000000000000000
      03FF000000000000000000000000000001FE0000000000000000000000000000
      01FE000000000000000000000000000001FE0000000000000000000000000000
      01FF000000000000000000000000000000FF0000000000000000000000000000
      00FF000000000000000000000000000000FF0000000000000000000000000000
      00FF800000000000000000000000000000FF8000000000000000000000000000
      00FFC00000000000000000000000000000FFC000000000000000000000000000
      00FFE00000000000000000000000000000FFF000000000000000000000000000
      00FFF80000000000000000000000000000FFFC00000000000000000000000000
      00FFFC0000000000000000000000000000FFFC00000000000000000000000000
      00FFFC0000000000000000000000000001FFFC00000000000000000000000000
      01FFFC0000000000000000000000000001FFF800000000000000000000000000
      01FFF80000000000000000000000000003FFF800000000000000000000000000
      03FFFC0000000000000000000000000003FFFC00000000000000000000000000
      07FFFC0000000000000000000000000007FFFC00000000000000000000000000
      0FFFFC000000000000000000000000000FFFFC00000000000000000000000000
      0FFFFC000000000000000000000000001FFFFC00000000000000000000000000
      1FFFFC000000000000000000000000003FFFFC00000000000000000000000000
      7FFFFC000000000000000000000000007FFFFC00000000000000000000000000
      FFFFFC00000000000000000000000001FFFFFC00000000000000000000000003
      FFFFFC00000000000000000000000007FFFFFC0000000000000000000000000F
      FFFFFC0000000000000000000000001FFFFFFC0000000000000000000000003F
      FFFFFC0000000000000000000000003FFFFFFC0000000000000000000000003F
      FFFFFC0000000000000000000000003FFFFFFC0000000000000000000000003F
      FFFFF80000000000000000000000003FFFFFF80000000000000000000000003F
      FFFFF80000000000000000000000003FFFFFFC0000000000000000000000003F
      FFFFFC0000000000000000000000003FFFFFFC0000000000000000000000003F
      FFFFFC0000000000000000000000003FFFFFFC0000000000000000000000003F
      FFFFFC0000000000000000000000003FFFFFFC0000000000000000000000003F
      FFFFFC0000000000000000000000003FFFFFFC0000000000000000000000003F
      FFFFFC0000000000000000000000003FFFFFFC0000000000000000000000003F
      FFFFFC0000000000000000000000003FFFFFFC0000000000000000000000003F
      FFFFFC0000000000000000000000003FFFFFFC0000000000000000000000003F
      FFFFFC0000000000000000000000003FFFFFFC0000000000000000000000003F
      FFFFFC0000000000000000000000003FFFFFFC0000000000000000000000003F
      FFFFFC0000000000000000000000003FFFFFFC0000000000000000000000003F
      FFFFFC0000000000000000000000003FFFFFF80000000000000000000000003F
      FFFFF80000000000000000000000003FFFFFF80000000000000000000000003F
      FFFFFC0000000000000000000000003FFFFFFC0000000000000000000000003F
      FFFFFC0000000000000000000000003FFFFFFC0000000000000000000000003F
      FFFFFC0000000000000000000000007FFFFFFC0000000000000000000000007F
      FFFFFE0000000000000000000000007FFFFFFF000000000000000000000000FF
      FFFFFF000000000000000000000001FFFFFFFF800000000000000000000003FF
      FFFFFFC00000000000000000000007FFFFFFFFE0000000000000000000000FFF
      FFFFFFF8000000000000000000001FFFFFFFFFFC000000000000000000007FFF
      FFFFFFFF00000000000000000001FFFFFFFFFFFFC0000000000000000007FFFF
      FFFFFFFFF000000000000000001FFFFFFFFFFFFFFE00000000000000007FFFFF
      FFFFFFFFFFC000000000000003FFFFFFFFFFFFFFFFF80000000000003FFFFFFF
      FFFFFFFFFFFF800000000003FFFFFFFFFFFFFFFFFFFFFE00000000FFFFFFFFFF
      FFFFFFFFFFFFFFFF8003FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF280000003000000060000000010020
      0000000000802500000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000008040200080408000703120006031B000402
      200004021E000804170009050D000A0505000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0100000001000000020000000200000003000000030000000300000003000000
      0300030103000703080005021E010A054A022E1789024B27B5035E31CE016535
      D7026434D502582EC4033F21A3021D0F6D00040231000C060F00100802000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000100000003000000060000000A000000
      0E00000013000000180000001D00000020000000230000002400000024000000
      250000003502170C7202592EC9018545F9008C4AFF008E4DFE00904FFF009151
      FE009151FE00904FFF008E4DFE008C4AFE02773EE9033D1F9E01060339000E07
      0B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000002000000050000000C00000016000000230000003300000044000000
      53030303630A0A0A721A1C1A842326249022282495212824971C241F980F1813
      A4034C27D3008946FD008C4AFF008F4DFF009050FF009151FF009252FF009252
      FF009353FF009353FF009252FF009150FF008F4EFF008C4AFF02793EEB032513
      79000A051700150B010000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000100000003000000
      09000000160000002B00000046030303632828278D5D5D5CB4898A88D1AAACAA
      E7BDC1BDF5C0C8C2FDB4C1B8FEA4B7AAFF93AD9CFE7F9F8CFE547A64FF107F47
      FE008A47FE008D4AFF008E4CFE008D4CFE008D4BFF008D4BFE028D4CFF048E4E
      FE068F50FE079051FF089153FE079254FE069253FF049151FE018E4DFE008947
      FC033F21A0000A051E00170C0100000000000000000000000000000000000000
      0000000000000000000000000000000000000000020000000800000018000000
      360000005D2B2B2A99787775D0C3C2BFF4E2E2E2FEE6E7E6FFE4E5E3FEDDDFDD
      FED2D7D3FFC3CEC7FEB2C3B8FE9FB8A8FF8AAB97FE5C826CFE0C8247FF008A46
      FE008C49FE008B48FF008946FE008844FE028846FF048948FE068B4AFF088D4E
      FE088E4FFE098F50FF0A9052FE0A9153FE0B9254FF0A9355FE089254FE059050
      FF028B49FE044424A4000B061800000000000000000000000000000000000000
      00000000000000000000000000000000030000000F0000002C0101015D353433
      AC878683EDB4B3B0FFCBCAC6FFE0DFDBFFEAEAE9FFECEDECFFE9EAE9FFE0E4E1
      FFD4DBD6FFC3D0C8FFB0C5B7FF9AB8A6FF729480FF16814BFF008945FF008A46
      FF008845FF008642FF018541FF038744FF058948FF078C4CFF088D4FFF03652C
      FF077A3FFF0B9456FF0B9456FF0B9456FF0B9456FF0C9456FF0B9456FF0A9355
      FF079151FF048C4BFD042F1A8301130A0B000000000000000000000000000000
      000000000000000000000000030000001000000038151515846D6D6BE493928F
      FFA2A19DFEB7B6B2FFCFCECAFEE5E4E0FEEFF0EFFEF1F2F2FFEEEFEEFEE4E8E5
      FED6DED9FFC3D3C9FEADC7B7FE8EB09CFF35825BFE008844FE008944FF008742
      FE00843FFE018440FF038744FE068A49FE088E4FFF0A9052FE04662DFF00581F
      FE015B21FE0A7F45FF0F9C5FFE0E9B5EFE0E9A5CFF0D985BFE0D9659FE0C9558
      FF0B9456FE089152FE068449F3020F0841021C10020000000000000000000000
      0000000000000000010000000A0000003121202091888886F793928FFE969591
      FFA4A39FFEBAB9B5FFD3D2CEFEEAE9E5FEF5F5F4FEF6F7F7FFF2F3F2FEE7ECE9
      FED7E1DBFFC2D5CAFEAAC7B6FE709781FF068747FE008743FE008641FF00833E
      FE01833FFE038745FF068B4BFE099151FE0C9255FF04672EFE005D23FF016025
      FE016327FE016528FF0C854AFE13A468FE12A266FF119F62FE0F9C5FFE0E995C
      FF0D9759FE0B9457FE079051FF065430B301140C100000000000000000000000
      000000000000000003000000190D0D0C69848381F69B9A99FF989895FF989794
      FFA6A5A1FFBCBBB7FFD5D5D1FFEDEDE8FFF8F8F8FFFAFBFAFFF5F7F6FFE9EEEB
      FFD8E3DCFFC2D7CAFFA2C1AFFF398962FF008642FF008540FF00833EFF00833E
      FF038744FF068C4CFF0A9253FF0D9357FF04662EFF016026FF02652AFF02692D
      FF026C2FFF026E31FF026E30FF0E8A4FFF17AB70FF14A76CFF12A367FF109F62
      FF0E9A5DFF0D975AFF0A9456FF088C50F70210093D031B100100000000000000
      00000000000000000500000026454543B6949492FFA4A3A2FE9E9E9BFE9A9996
      FFA6A6A2FEBDBCB8FFD7D6D2FEEFEFEBFEFBFBFBFEFDFDFDFFF7F8F8FEEBEFEC
      FED7E4DDFFBFD7C9FE93B1A0FE10864CFF008540FE00843FFE00833DFF028643
      FE068C4CFE0A9355FF0E9358FE04652FFE02622AFF036930FE037035FF047538
      FE04783AFE05793BFF04783AFE047538FE0F8C51FF1AAF75FE16AB70FE13A569
      FF119F63FE0E9A5EFE0C975AFF099254FE083D258A031F130500000000000000
      000000000000000005000000285F5F5DD49B9A98FFABABA9FFA3A2A0FF9C9B98
      FFA7A6A2FFBDBDB8FFD7D7D3FFEFEFEBFFFAFAFAFFFAFBFAFFF1F4F3FFE2EAE6
      FFCEDFD5FFB6D2C2FF769E89FF008945FF00843FFF00843FFF018541FF058C4B
      FF0A9456FF10945BFF056631FF03652FFF056F37FF06793DFF088143FF0A8647
      FF0B8849FF0B8849FF0A8647FF098244FF077C3FFF118D54FF1EB27AFF17AD72
      FF13A569FF109F62FF0E995CFF0A9456FF0B663EC4031A100F00000000000000
      0000000000000000030000001B626160CF9F9E9DFFB0B0AEFEA6A6A4FE9D9C98
      FFA6A5A1FEBABAB6FFD2D2CEFEE3E4DFFEDCDEDCFEC6CCC8FFADBBB3FE94AC9E
      FE7B9F8BFF69977EFE377F5CFE008540FF008540FE008641FE038D4CFF0A975A
      FE10955EFE056532FF056834FE07763EFE0A8346FF0E8C4DFE129454FF159858
      FE169A5AFE159B5AFF149757FE119252FE0D8A4BFF098043FE128C53FE21B37C
      FF19AD73FE13A468FE0F9C5FFF0C9659FE0D824FE703180F1A00000000000000
      0000000000010101011010100B636260C6A1A09EFFB2B1B0FEA7A6A4FE9B9A96
      FFA6A6A2FEB7B7B5FFB5B5B3FEA0A3A0FE8B908CFE808B83FF84958AFE88A092
      FE8AAA97FF84AA95FE3B8A65FE008540FF008844FE00904EFE08995CFF0F935D
      FE056132FE066836FF0A7840FE0F864BFE139454FF19A05EFE1FA766FF23AC6D
      FE25AE70FE24AD6FFF21AA6AFE1CA060FE169656FF118A4CFE0B7E42FE12854E
      FF20B27BFE1AAC73FE13A267FF0D985BFE0F9159F602110B2700000000000000
      000000000000000000474745026E6D6CC09F9E9CFFAEAEACFEA5A4A2FEA3A3A0
      FF9E9E9CFE888886FF888985FEA4A6A1FEC5C8C5FEDBE0DDFFDBE3DEFED0DED6
      FEC0D7C9FFAAC9B7FE429570FE008945FF009453FE029A5CFE0DA46BFF17AC78
      FE27B585FE36BF92FF45C89EFE52D0A9FE4BC89AFF26AF71FE2DB67CFF31BC84
      FE33BE88FE33BF88FF32BD86FE71DCBCFE66D7B4FF56D0A9FE46C89CFE36C08E
      FF29BA86FE20B27BFE19A970FF12A065FE0E955BF802130C2900000000000000
      00000000000000000000000000807F7DBF979795FFA5A5A4FE969593FF7F7E7C
      FF848380FFA7A7A3FFC8C8C3FFDCDDD8FFE6E8E6FFE7EBE8FFE2E8E4FFD7E3DC
      FFC5DBCEFFAECDBBFF4B9B79FF009656FF009D5FFF04A56AFF12AF7AFF23B98A
      FF35C498FF48CDA4FF58D4AFFF66DAB8FF5DD1AAFF30BA81FF38C18CFF3CC695
      FF3FCB9BFF3FCD9DFF40CB9CFF89E6CEFF7EE1C6FF6EDBBAFF5BD3ACFF46CA9E
      FF33C18FFF26B782FF1DAE77FF16A56DFF159C67F604170F2400000000000000
      000000000000000000000000007C7B78BE8F8F8DFE81817FFE797875FE8E8D8A
      FFA2A19DFEB6B5B1FFCDCCC8FEE2E2DDFEECEEECFEEEF0EFFFE8EDEAFEDCE7E1
      FECADED3FFB4D1C0FE5EA589FE009F63FF00A56AFE06AE76FE18B886FF2CC296
      FE40CBA2FE53D2ADFF65D9B7FE73DFC0FE68D6B2FF37C18BFE3EC998FF44CEA0
      FE47D1A7FE47D4AAFF49D4AAFE98EAD6FE8EE7CFFF7DE0C4FE69D9B6FE52CFA6
      FF3CC596FE2DBC88FE21B17CFF18A971FE1A9366E7051D141600000000000000
      00000000000000000000000000797976BE767673FE83827FFE90908DFE959490
      FFA3A39FFEB8B8B4FFD1D1CCFEE7E7E2FEF2F3F2FEF4F5F4FFEEF2F0FEE2EBE6
      FECFE1D7FFB8D5C4FE7EA894FE01AC74FF00AD75FE07B581FE1EBF90FF33C89E
      FE49D0A9FE5CD6B4FF6EDCBDFE7DE1C6FE71DAB8FF3CC693FE43CDA0FF48D2A8
      FE4BD6AFFE4CD8B1FF4DD8B1FEA2EDDBFE99E9D5FF89E4CBFE75DDBDFE5DD3AD
      FF44C99CFE32BE8DFE25B481FF1BAB75FE1B7857C0092B1F0A00000000000000
      00000000000000000000000000848381BF81817EFF989795FF969593FF979693
      FFA5A4A0FFBBBAB6FFD4D4CFFFEBEBE7FFF6F7F7FFF8F9F9FFF3F6F4FFE7EDE9
      FFD3E3DAFFBCD6C7FF98BAA6FF15AC7EFF00B47EFF05BC89FF1FC597FF38CCA4
      FF4ED3AEFF63D9B8FF76DEC1FF85E4CAFF76DCBDFF3ECA9AFF46D1A6FF4CD5AE
      FF4FD8B2FF4FD9B4FF4FD8B3FFA9EEDDFFA0EBD8FF91E6CFFF7DDFC2FF64D6B2
      FF49CCA0FF36C091FF28B784FF1EAF7AFF174B39810E392A0200000000000000
      00000000000000000000000000787775BD92918FFFA1A09EFE9C9B99FE999895
      FFA6A5A2FEBCBCB8FFD6D6D2FEEEEEEAFEFAFAFAFEFCFCFCFFF6F8F7FEE9EFEC
      FED6E4DCFFBED7C8FEA2C5B1FE42AA8AFF00BA86FE02C08FFE1EC89CFF3ACFA8
      FE52D5B2FE68DABBFF7BE0C4FE8BE5CDFE79DFC0FF3ECD9FFE47D4ABFF51D8B2
      FE56DBB6FE54DAB5FF52D9B3FEADEEDEFEA4ECD9FF96E7D1FE81E0C4FE67D8B4
      FF4DCDA3FE39C193FE29B886FF28B082F70B251C2F0000000000000000000000
      00000000000000000000000000807F7CBC989896FFA9A8A6FEA2A19EFE9C9A97
      FFA7A6A2FEBDBDB8FFD7D7D3FEEFEFEAFEFAFAFAFEFAFAFAFFF1F4F2FEE2E9E5
      FECCDBD3FFB3CEBFFE9BC1ACFE72A48CFF0AC094FE00C394FE1ACB9FFF3AD0AA
      FE53D6B4FE6ADBBDFF7DE1C6FE8EE6CFFE7BE0C3FF3CCFA1FE47D6ADFF54D9B4
      FE59DBB7FE56DAB5FF52D8B3FEAFEEDEFEA6ECD9FF96E7D1FE80E1C5FE66D8B4
      FF4ECDA3FE38C193FE29B887FF247158AA0E3226070000000000000000000000
      00000000000000000000000000838381BE9E9D9BFFAFAEADFFA5A5A2FF9D9C98
      FFA6A5A2FFBBBAB6FFD2D2CEFFE4E4E0FFE7E8E8FFDADDDBFFC3CAC6FFAAB8B0
      FF92A99CFF7EA08DFF6D9981FF5E9277FF2F9C7DFF00C89BFF0FCCA1FF31D2AB
      FF4FD7B5FF68DCBEFF7DE1C7FF8FE6D0FF7BE0C3FF39CFA2FF41D7ADFF4DDAB4
      FF54DAB6FF52D9B4FF4ED7B0FFADEEDDFFA3EBD8FF92E6CFFF7BE0C2FF63D6B2
      FF4BCBA1FF35C092FF35B48BF20E261E2D000000000000000000000000000000
      00000000000000000000000000858482BEA0A09EFFB2B1B0FEA6A6A4FE9A9996
      FFA09F9BFEB1B1AEFFB9B8B6FEADAEABFE979996FE808581FF707973FE69786F
      FE6A7F72FF698676FE658A75FE5F8C73FF518368FE1FBB9AFE02CDA3FF25D2AC
      FE49D7B5FE63DCBEFF7AE1C7FE8CE5D0FE7DDFC3FF45CEA3FE4BD5ADFF51D9B4
      FE56D9B6FE54D8B3FF53D6AFFEA6EDDBFE9CEAD5FF8AE4CCFE75DCBEFE5DD2AE
      FF44C89DFE39C196FD1D46396F17463703000000000000000000000000000000
      00000000000000000000000000858482BEA09F9DFFAFAEADFEA09F9DFE989794
      FF9B9A98FE8F8E8DFF787876FE797977FE949593FEB2B4B1FFC9CDCAFED2D7D3
      FECBD4CEFFBBCCC1FEA9C2B3FE96B7A3FF82AD93FE649A80FE14C6A5FF10D2AB
      FE39D7B4FE59DBBDFF71E0C6FE85E4CEFE94E8D5FFA0ECDAFEA8EEDEFFACF0E0
      FEAEF0E1FEADEFE0FFA8EEDDFEA0EBD8FE93E7D1FF80E0C5FE6AD8B6FE51CEA7
      FF41C79EFE2D6755931741340800000000000000000000000000000000000000
      00000000000000000000000000838280BE999896FFA2A2A1FF959593FF807F7E
      FF706F6DFF858481FFB5B4B0FFDBDAD6FFE5E5E4FFE7E8E7FFE5E6E5FFDDE1DE
      FFD2D8D4FFC2CEC6FFB0C3B7FF9DB8A7FF8AAE98FF78A48AFF5C957AFF1CC4A6
      FF20D7B3FF45DABAFF63DFC3FF79E3CBFF8AE6D1FF97E9D6FF9FECDAFFA4EDDC
      FFA6EDDDFFA4EDDBFF9EEAD8FF95E7D2FF85E2C9FF71DABBFF5AD1ADFF4ECCA6
      FF3D7362B2204438090000000000000000000000000000000000000000000000
      000000000000000000000000007C7B79BE8C8B89FE858483FE6C6B69FE7A7977
      FF9E9D99FEB5B4B0FFCCCBC7FEE1E0DCFEECEBEBFEEEEEEEFFEBECEBFEE3E5E3
      FED8DCD8FFC9D1CBFEB7C5BBFEA4BAACFF92AE9CFE80A48FFE719C83FF619077
      FE36B299FE32DABBFF49DCBDFE66E0C5FE79E3CCFF88E6D1FE91E8D4FF96E9D6
      FE97E9D6FE95E8D4FF8DE5CFFE81E1C7FE70DABCFF5DD4B1FE5EC4A6FE5B8473
      FE5472638F000000000000000000000000000000000000000000000000000000
      00000000000000000000000000737370BE767573FE6F6E6CFE8A8986FE94938F
      FFA3A29EFEB8B7B3FFD0CFCBFEE6E6E1FEF1F1F1FEF4F3F3FFF0F0F0FEE8E9E8
      FEDCDFDCFFCED3CFFEBDC6BFFEACBAB0FF9AAFA1FE89A593FE7A9D88FF709881
      FE6F9980FE68A38CFF67C5AFFE5DDEC4FE62E0C4FF6EE1C8FE79E3CBFF7EE3CC
      FE80E3CBFE7CE0C7FF73DDC1FE70DCBEFE6FCBB0FF73AB96FE5E7A6BFE697E71
      FE5E70658E000000000000000000000000000000000000000000000000000000
      00000000000000000000000000777775BF71706EFF949391FF949391FF969592
      FFA5A4A0FFBBBAB5FFD4D3CEFFEBEAE6FFF6F6F5FFF8F8F8FFF4F4F4FFECECEC
      FFE0E1E0FFD2D5D2FFC2C8C2FFB1BAB3FFA1AFA4FF91A597FF849D8CFF7A9886
      FF7C9E89FF89AD98FFA0BFADFFADC6B9FFA9D2C7FF9FD6C8FF90D5C4FF87D2C0
      FF86CFBCFF88CAB7FF8BC0AEFF8AAE9DFF8EA998FF8CA494FF7F9486FF66756B
      FF707B738F000000000000000000000000000000000000000000000000000000
      00000000000000000000000000797876BE8E8D8BFF9D9D9BFE9A9997FE999894
      FFA6A5A1FEBCBBB7FFD6D5D1FEEEEDE9FEF9F9F9FEFBFBFBFFF7F7F7FEEFEFEE
      FEE3E3E2FFD5D6D4FEC5C8C5FEB5BBB5FFA6AFA7FE98A49BFE8C9C90FF83998A
      FE869F8FFE96AFA0FFB0C7B9FECEDFD5FEE5EEE9FFECF3EFFEE7EEEAFFD7E5DD
      FEC6D9CEFEBAD0C3FFAEC6B8FEA3BAABFE9DB2A4FF94A599FE87958AFE768078
      FF737A758E000000000000000000000000000000000000000000000000000000
      000000000000000000000000007C7C79BB969593FFA6A5A3FEA09F9DFE9B9A96
      FFA7A6A2FEBDBCB8FFD8D7D3FEF0EFEBFEFBFBFBFEFDFDFDFFF9F9F9FEF0F0F0
      FEE4E4E4FFD7D7D6FEC8C9C6FEB8BCB7FFABB0AAFE9EA59EFE939D94FF8C998F
      FE8F9F94FEA0B1A6FFBBCAC1FED8E2DCFEEDF2EFFFF4F8F6FEF1F5F2FFE3EBE7
      FED3DFD7FEC5D3CAFFB7C7BCFEAABAAFFEA4B1A8FF9AA59CFE8C948CFE7C827C
      FF7176718C000000000000000000000000000000000000000000000000000000
      0000000000000000000000000082827FBE9C9B99FFADACABFFA4A3A1FF9C9B98
      FFA7A6A2FFBEBDB8FFD8D7D3FFF1F0EBFFFCFCFCFFFEFEFEFFF9F9F9FFEFEEEE
      FFE2E2E1FFD7D8D6FFD0D1CFFFCDCECCFFCBCDCAFFCBCDCAFFCACDCAFFC9CECA
      FFC8CECAFFCCD3CEFFD5DCD8FFE4E9E6FFF2F4F3FFF7F9F8FFF4F6F5FFE8ECE9
      FFD8E0DBFFCBD4CEFFBDC7C0FFB0B9B2FFAAB1ABFF9FA59EFF8F948EFF7F827D
      FF7578738E000000000000000000000000000000000000000000000000000000
      00000000000000000000000000858482BEA09F9DFFB1B0AFFEA7A6A4FE9D9C99
      FFA7A6A2FEBEBDB9FFDBDAD6FEE9E9E5FEE4E4E2FEDAD9D8FFCFCFCDFECAC9C7
      FECBCAC7FFCDCCCAFED0CFCDFED2D1CFFFD4D4D1FED6D6D3FED7D8D5FFD9D9D6
      FEDADBD7FEDBDDDAFFDBDEDBFEDDE1DDFEE0E4E1FFE5E8E6FEEAEDEBFFEAEDEB
      FEE3E6E3FED3D7D4FFC2C7C2FEB4B9B4FEADB1ACFFA2A5A0FE92948FFE81827E
      FF7778748E000000000000000000000000000000000000000000000000000000
      00000000000000000000000000868582BEA1A09EFFB2B1B0FFA8A7A5FFA09F9B
      FFB8B7B4FFCCCCCAFFCFCFCDFFC8C7C5FFC6C4C2FFC4C3BFFFC6C4C1FFC9C7C3
      FFCCCAC6FFCECCC9FFCFCECCFFD2D0CEFFD4D2CFFFD5D4D2FFD6D6D4FFD8D7D5
      FFDAD9D6FFDBDBD8FFDCDDDAFFDDDEDBFFDDDFDBFFDEDFDCFFDFE0DEFFE2E3E1
      FFE3E4E2FFE4E6E4FFD9DBD9FFC4C6C2FFB0B2AEFFA4A5A0FF939490FF82827F
      FF7979758E000000000000000000000000000000000000000000000000000000
      00000000000000000000000000858482BE9E9E9CFFB0B0AFFEB3B3B1FEBFBEBC
      FFC0BFBCFEBCBAB7FFB8B6B2FEBBB9B5FEBDBCB8FEC1BFBBFFC4C2BEFEC7C5C2
      FECBC8C5FFCDCBC8FECFCDCBFED0CFCCFFD3D1CEFED5D3D0FED6D5D2FFD7D6D5
      FED9D8D6FEDBDAD7FFDBDCD8FEDCDCDAFEDDDDDBFFDEDDDBFEDEDEDCFFDEDFDC
      FEDFDFDDFEE0E0DEFFE1E1DFFEDCDDDBFECDCECCFFAFAFACFE949491FE83827F
      FF7979768E000000000000000000000000000000000000000000000000000000
      00000000000000000000000000838280BE9C9B9AFFB7B6B4FEB6B5B3FEB2B0AC
      FFB0ADA9FEB2B0ADFFB6B3B0FEB9B7B3FEBCBAB6FEBFBDB9FFC2C0BCFEC5C3C0
      FEC9C7C3FFCCCAC6FECECCC9FECFCECCFFD2D0CDFED4D2CFFED6D4D1FFD7D6D3
      FED8D7D5FEDAD8D6FFDBDAD7FEDCDBD8FEDCDCD9FFDDDCDAFEDEDDDBFFDEDDDB
      FEDEDEDCFEDFDEDDFFDFDFDDFEE0DFDDFEDEDDDBFFCCCCCAFEABABA8FE848380
      FF7B7A778E000000000000000000000000000000000000000000000000000000
      0000000000000000000000000082817FBEA4A4A1FEACABA8FFA9A6A2FFABA8A4
      FFAEACA7FFB1AFABFFB4B1AEFFB7B5B1FFBAB8B4FFBDBBB8FFC0BEBBFFC3C1BD
      FFC6C4C1FFCAC8C4FFCDCBC8FFCFCDCAFFD0CFCCFFD3D1CEFFD5D3D0FFD6D5D2
      FFD7D6D4FFD8D7D5FFD9D8D6FFDAD8D6FFDBD9D7FFDCDAD8FFDCDBD8FFDDDCDA
      FFDDDCDAFFDEDDDBFFDEDDDCFFDFDEDCFFDFDFDCFFDFDEDCFFC7C7C5FF9C9B98
      FE807F7C8E000000000000000000000000000000000000000000000000000000
      0000000000000000000000000091908DBE9F9E9BFFA3A19DFEA6A49FFEA9A7A2
      FFACAAA5FEAFADA9FFB2B0ACFEB5B3AFFEB8B6B2FEBBB9B5FFBEBCB9FEC1BFBC
      FEC4C2BFFFC8C5C2FECBC9C5FECDCCC9FFCFCECBFED1CFCDFED3D2CFFFD5D3D0
      FED6D5D1FED6D5D3FFD7D6D4FED8D7D5FED9D7D6FFDAD8D6FEDBD9D7FFDBDAD7
      FEDCDBD8FEDCDBD9FFDDDCD9FEDDDCDAFEDEDDDBFFDEDDDBFEDEDDDBFEB6B6B3
      FE93928F8E000000000000000000000000000000000000000000000000000000
      00000000000000000000000000A7A6A3BE9E9C97FFA2A09BFEA5A29EFEA8A5A1
      FFABA8A4FEADABA7FFB0AEAAFEB3B1ADFEB7B4B0FEBAB8B3FFBCBAB7FEBFBDBA
      FEC2C1BDFFC5C3C0FEC9C7C3FECCCAC6FFCECCC9FED0CECCFED2D0CDFFD3D1CE
      FED4D2CFFED5D3D0FFD6D4D1FED6D5D3FED7D6D3FFD7D6D4FED8D7D5FFD9D7D6
      FEDAD8D6FEDBD9D7FFDBDAD7FEDCDBD8FEDCDBD8FFDDDCDAFEDDDCDBFEC8C7C5
      FFAFAEAC8E000000000000000000000000000000000000000000000000000000
      000000000000000000000000009F9E9BBB9A9894FFA19F99FFA4A19DFFA6A49F
      FFA9A6A2FFACAAA5FFAFADA8FFB2B0ACFFB5B3AFFFB8B6B2FFBBB9B5FFBDBCB8
      FFC1BEBBFFC3C2BEFFC7C4C1FFCAC8C4FFCCCBC7FFCECDCAFFD0CECCFFD1CFCD
      FFD2D0CDFFD3D1CEFFD4D2CFFFD4D3D0FFD5D4D1FFD6D5D2FFD6D5D3FFD7D6D4
      FFD7D7D5FFD8D7D5FFD9D8D6FFDAD8D6FFDBD9D7FFDCDAD8FFDCDBD8FFCCCBC8
      FFA8A7A58B000000000000000000000000000000000000000000000000000000
      00000000000000000000000000A3A29F839C9A96FFA09D98FEA2A09BFEA5A29E
      FFA8A5A1FEABA8A4FFAEABA7FEB0AEAAFEB3B1ADFEB6B4B0FFB9B7B3FEBCBAB6
      FEBFBCB9FFC2C0BCFEC4C2BFFEC7C5C2FFCAC8C4FECCCAC6FECECCC9FFCFCDCA
      FECFCECBFED0CFCCFFD1CFCDFED2D0CEFED3D1CFFFD4D2CFFED5D3D0FFD5D4D1
      FED6D5D2FED7D5D3FFD7D6D4FED8D7D5FED8D7D6FFD9D8D6FEDBD9D7FEBBBAB7
      FFA9A9A653000000000000000000000000000000000000000000000000000000
      00000000000000000000000000A4A3A115A7A6A3E69C9A95FEA19F9AFEA4A29D
      FFA7A4A0FEA9A7A3FFADAAA5FEAFADA9FEB2B0ACFEB5B2AFFFB8B5B1FEBAB8B4
      FEBDBBB7FFC0BDBAFEC2C1BCFEC4C3BFFFC7C5C1FEC9C7C3FECBC9C5FFCCCBC7
      FECDCCC9FECECDCAFFCFCDCBFECFCECCFED0CFCCFFD1D0CDFED2D0CEFFD3D1CF
      FED4D3CFFED5D3D0FFD6D4D2FED6D5D3FED7D6D4FFD8D6D5FECECDCBFEA5A4A1
      C8ADACA903000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000AAA9A634AEADABE9A09E99FFA2A09C
      FFA6A39FFFA9A6A2FFABA9A4FFAEACA7FFB1AFAAFFB3B1ADFFB6B3B0FFB9B7B2
      FFBBB9B5FFBDBCB8FFC0BEBBFFC2C0BCFFC3C2BEFFC5C3C0FFC7C5C2FFC9C7C3
      FFCBC9C5FFCCCAC7FFCDCBC8FFCECCC9FFCECDCAFFCFCDCBFFD0CECCFFD0CFCC
      FFD2D0CDFFD3D1CEFFD3D2CFFFD4D3D0FFD6D4D1FFCBCAC7FFA8A7A4D3B0AFAC
      1A00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000AFAEAB1FB6B6B3BBADADA9
      FEA3A19CFEA6A4A0FFAAA8A3FEADABA6FEB0ADA9FEB2B0ACFFB4B2AEFEB7B5B1
      FEBAB8B3FFBCBAB6FEBDBBB8FEBFBDBAFFC1BEBBFEC2C0BCFEC3C2BEFFC5C3C0
      FEC7C5C1FEC9C6C3FFCAC8C4FECBC9C6FECCCAC7FFCDCBC8FECDCCC9FFCECDCA
      FECFCECBFED0CFCCFFD1CFCDFECECCCAFEBBBAB7FCAAA9A79EB2B1AE0F000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000B4B4B101B8B7B5
      50C0BFBEC8B7B6B3FEAEACA8FEA9A6A2FEAEABA7FEB1AFAAFFB3B1ADFEB5B3AF
      FEB8B6B1FFB9B8B3FEBBB9B5FEBCBAB6FFBDBBB8FEBFBCB9FEC0BEBBFFC2C0BC
      FEC3C1BDFEC5C3BFFFC6C4C1FEC8C6C2FECAC8C4FFCAC8C5FECCCAC6FFCCCBC7
      FECBCAC7FEC9C8C5FFBEBDBAFBB2B1AFB5B3B2AF3A0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00BDBCBA02C0C0BD34C7C7C58FCBCBC9DEC3C2BFFEBDBCB8FFB7B5B1FFB0AEAA
      FFB3B0ACFFB6B3B0FFB8B6B1FFB9B7B3FFBBB8B4FFBCBAB6FFBDBBB8FFBEBCB9
      FFC0BDBAFFC1BFBBFFC2C0BCFFC2C1BDFFC3C1BEFFC9C8C5FFCBC9C7FFC7C7C4
      FEC3C2C0D4BDBCBA83BBBAB82500000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000CACAC821CDCDCB5ED2D2D091D5D5D4
      BBD0D0CEE3CACAC7F3C6C5C3FCC3C2C0FEC2C1BEFEC1C0BDFEC2C1BEFFC3C2BF
      FEC5C4C2FEC8C7C5FCCBCBC9F2CFCFCDE2D1D1D0B9CDCDCB8DCBCAC857C7C7C5
      1900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000CCCBC909CAC9C71BC8C8C625C8C8C533C7C6C43DC7C6C43DC7C7C4
      33C7C7C422C9C9C61BCBCBC90700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000FFFFFFF803FF00
      00FFFF8000007F0000FFF80000003F0000FFC00000000F0000FE000000000700
      00FC00000000070000F800000000030000F000000000010000E0000000000100
      00E000000000000000E000000000000000E000000000000000E0000000000000
      00E000000000000000F000000000000000F800000000000000F8000000000000
      00F800000000000000F800000000000000F800000000010000F8000000000100
      00F800000000030000F800000000030000F800000000070000F8000000000F00
      00F8000000001F0000F8000000001F0000F8000000001F0000F8000000001F00
      00F8000000001F0000F8000000001F0000F8000000001F0000F8000000001F00
      00F8000000001F0000F8000000001F0000F8000000001F0000F8000000001F00
      00F8000000001F0000F8000000001F0000F8000000001F0000F8000000001F00
      00FC000000003F0000FE000000007F0000FF00000001FF0000FFC0000007FF00
      00FFFC00003FFF0000FFFFE007FFFF0000FFFFFFFFFFFF000028000000200000
      0040000000010020000000000080100000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000502010006030A000603200212094101170C4F02130A
      42000704210007030A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000200000005000000090000000E0000001400000018000000
      1A0000001A00010022011C0E6301572DC0018144F3008E4DFF008F4EFF008F4E
      FF018346F402592EC10220105E000C060D000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000002000000
      0A0000001B0000003403030351232323773E403E954B4F4CA94D5650B6445149
      B92D3E34BC04542CD8008B48FE008E4DFF00904FFF009150FF019151FF029252
      FF029252FF019050FF008C4AFE02552CBA011008250000000000000000000000
      0000000000000000000000000000000000000000020000000F00000031131313
      6D5D5D5BB3A7A7A5E1DBDCDBFBDDE0DDFFCED4D0FFB7C5BBFF9CB5A5FF71947F
      FF14814AFF008B48FF008C49FF008A47FF028947FF058B4AFF078E4EFF088F50
      FF099152FF099254FF089254FF048F4FFF036C39D801120A2700000000000000
      0000000000000000000000000000000004000000201212116F636260D3AEADA9
      FDD1D0CCFFE9E9E8FFEDEEEDFFE4E7E4FFD0D9D3FFB4C8BCFF8EAE9BFF238252
      FF008945FF008844FF008541FF038744FF068B4AFF08884AFF026128FF0A8A4E
      FF0C9658FF0C9558FF0C9557FF0B9456FF079151FF045E33C201120A0E000000
      000000000000000000000000020000001F2B2B2A938A8A87F9989794FFB4B3AF
      FFD8D7D3FFF1F1F0FFF4F5F5FFE9EDEAFFD2DDD6FFB1CBBBFF5B9576FF008843
      FF008641FF00833EFF038745FF078E4EFF0A8B4EFF026027FF015F24FF02662A
      FF0F9559FF11A064FF0F9D60FF0E995BFF0C9558FF079152FF042F1B6B000000
      00000000000000000000000008121212628F8F8DFB9B9B98FF9B9A97FFB6B5B1
      FFDCDBD7FFF7F7F5FFFAFAFAFFEDF1EFFFD3E1D8FFA8C5B4FF1F8753FF008540
      FF00833EFF038744FF088F50FF0B8C51FF03622AFF02662CFF026D30FF037033
      FF047335FF149D63FF15A96DFF12A265FF0F9A5EFF0B9558FF086F40D302140C
      0B00000000000000000000000B3C3C3B9D9E9E9CFFA5A4A2FF9E9D99FFB7B7B2
      FFDDDDD9FFF8F9F7FFF9FAFAFFE9EEEBFFCBDDD3FF8FB19FFF028744FF00843F
      FF018642FF089051FF0D8C53FF04652FFF046E35FF067B3EFF098244FF098446
      FF088244FF077D3FFF18A168FF17AC72FF12A266FF0E9A5DFF0B9457FD041F13
      2E00000000000000000202020641414094A5A4A3FFAAA9A8FF9E9D99FFB4B4B0
      FFD0D0CCFFCACDCAFFACB6B0FF89A092FF6D957FFF448666FF008540FF008743
      FF069353FF0E8D57FF056634FF08783FFF0D8B4CFF149757FF199E5EFF199F5F
      FF169B5AFF109050FF0B8245FF1BA16AFF19AD73FF119F63FF0C9558FF073723
      5C0000000000000000141413015A595783A5A4A3FFA8A8A6FFA1A09EFF9B9B99
      FF949592FFA8ABA8FFBCC3BEFFC5D3CBFFBAD4C5FF62A485FF008A46FF019656
      FF0EA46BFF199767FF2AA577FF3AB587FF31B37BFF28B174FF2FB980FF2FBB83
      FF3CBE8AFF4FC397FF3DB687FF2AA876FF25B680FF19AA71FF0F9A5EFF073E28
      6C0000000000000000000000007D7C7A7F999997FE8F8E8DFF848381FFA4A39F
      FFCECECAFFE5E7E4FFE8ECE9FFDBE5DFFFC2D9CBFF6DAC90FF009A5BFF03A56A
      FF18B481FF33C397FF4FD0A9FF66DAB8FF50CA9DFF38C18CFF3FCA9AFF41CEA0
      FF5CD6B0FF85E4CBFF6DDBB9FF4FCEA3FF32C08DFF20B17BFF15A46BFF0C422E
      630000000000000000000000007A79777F7D7C7AFE888784FF979793FFB3B2AE
      FFD6D5D0FFEFF0EDFFF1F4F2FFE4ECE7FFC9DDD1FF89B5A0FF00A970FF04B27B
      FF22C091FF41CDA5FF5FD7B4FF77E0C2FF5DD1A9FF40CA9BFF48D2A8FF4BD6AF
      FF69DEBEFF99EAD6FF81E1C6FF60D5AFFF3DC697FF27B682FF1BAC76FF0E3426
      3B0000000000000000000000007E7D7B7F8C8C8AFF999896FF9B9A96FFB6B5B1
      FFDBDAD6FFF5F6F4FFF8F9F9FFEBF0EDFFCFE0D6FFA4C4B1FF15AE80FF03BB88
      FF25C79CFF4AD2ADFF69DBBBFF83E3C9FF63D7B1FF44D0A4FF4ED7B0FF51DAB4
      FF6EE0C1FFA4ECDAFF8EE5CDFF6BD9B7FF45C99DFF2CB987FF229D71E70A281E
      0C0000000000000000000000007E7D7B7D9C9B99FFA3A2A0FF9D9C99FFB7B6B2
      FFDDDDD9FFF8F8F7FFF9FAFAFFE8EEEBFFC9DBD1FFA4C6B3FF49AE8FFF00C191
      FF23CCA1FF4DD4B1FF6EDCBFFF89E4CDFF65D9B6FF44D4AAFF55DAB5FF57DAB6
      FF71E0C1FFA8ECDBFF91E6CEFF6DDAB8FF48CA9FFF2DBA89FF1B5E4889000000
      000000000000000000000000008483817FA4A3A2FFA9A9A7FF9E9D99FFB3B3AF
      FFD2D1CDFFD5D7D4FFBCC1BEFF9CA9A2FF7D9788FF638C76FF4C8166FF0DB891
      FF15CEA4FF46D6B3FF6CDDC0FF8AE5CEFF64D9B6FF3ED4AAFF4CD9B4FF4FD9B3
      FF6BDFBEFFA4ECD9FF8BE4CBFF68D8B5FF44C79CFF31A781E312362A15000000
      000000000000000000000000008584827FA5A5A3FFA6A6A4FF999895FF9B9A98
      FF868685FF8C8D8AFF9FA29FFFABB3AEFFACBAB2FFA0B9AAFF8BB29BFF5FA388
      FF0CCBA6FF34D6B2FF62DDBFFF82E4CCFF8BE4CDFF8CE5CDFF93E8D3FF94E8D2
      FF96E8D2FF98E9D4FF7EDFC3FF5BD2ACFF40BD96F41C46394100000000000000
      0000000000000000000000000081807E7F999897FF8F8F8DFF787876FF8F8E8B
      FFC5C4C1FFE5E5E3FFE8E9E8FFE1E3E1FFD0D7D2FFB6C7BCFF9AB6A5FF7EA68F
      FF579D82FF20CCACFF47DBBBFF6FE1C7FF8AE6D1FF9AEAD8FFA2ECDBFFA1ECDA
      FF98E8D5FF84E1C8FF66D6B5FF54C2A0FF3A6555720000000000000000000000
      000000000000000000000000007676737F787876FE7A7977FF969591FFB2B1AD
      FFD5D4D0FFEEEEECFFF2F2F1FFE9EAE9FFD8DBD8FFC0C9C2FFA5B7ABFF8BA795
      FF759B84FF67977FFF57BCA3FF5DDAC0FF6BE1C7FF7DE4CDFF85E5CFFF84E3CC
      FF78DEC3FF6FD4B7FF69AE96FF627C6EFE5B71655F0000000000000000000000
      000000000000000000000000007878767F838280FF969593FF9A9995FFB5B4B0
      FFDBD9D5FFF5F4F3FFF8F8F8FFEFEFEFFFDDDFDDFFC7CBC7FFAEB8B0FF97A79B
      FF839B8BFF7D9C89FF92B2A0FFB3CCBEFFBBDCD2FFAEDDD1FF9ED5C6FF98CDBB
      FF95BEADFF92AD9DFF8BA192FF708075FF717C745F0000000000000000000000
      000000000000000000000000007A7A777D999997FFA0A09DFF9D9C98FFB7B6B2
      FFDEDDD8FFF9F9F7FFFCFCFCFFF2F2F2FFE0E1E0FFCBCCCAFFB4B8B3FFA0A7A0
      FF8F9B92FF8C9D91FFA4B7ABFFCEDCD4FFEEF3F0FFF1F5F3FFDDE8E2FFC6D6CC
      FFB1C3B7FFA4B4A9FF95A197FF7F8780FF7075705E0000000000000000000000
      000000000000000000000000008382807FA2A2A0FFA8A7A5FF9E9E9AFFB8B7B2
      FFDEDDD9FFF9F9F7FFF3F3F3FFE3E3E2FFD8D8D6FFD1D1CFFFCECFCDFFCED0CD
      FFCED1CEFFCED3CFFFD2D8D4FFDFE4E1FFEDF0EEFFF3F5F4FFE6EAE7FFCFD7D2
      FFBAC3BCFFADB3ADFF9CA19BFF848782FF7678735F0000000000000000000000
      000000000000000000000000008585827FA6A6A4FFABAAA9FFA3A29FFFC3C2BF
      FFD4D3D1FFCBCAC8FFC8C6C3FFCBC9C6FFCCCBC7FFCFCECBFFD2D1CEFFD5D4D1
      FFD7D7D4FFD9D9D6FFDBDCD8FFDCDEDBFFDFE1DEFFE0E2E0FFE4E6E3FFE1E3E1
      FFCDD0CCFFB3B5B2FF9FA19CFF868783FF7878755F0000000000000000000000
      000000000000000000000000008484817FA4A3A1FFB5B5B3FFBCBBB8FFB9B8B4
      FFB8B6B2FFBCBAB7FFC1BFBCFFC6C4C0FFCBC9C5FFCECCC9FFD1CFCDFFD4D3CF
      FFD6D5D3FFD8D7D6FFDBDAD7FFDCDCD9FFDDDDDBFFDEDEDBFFDEDFDCFFDFDFDD
      FFE0E0DEFFD6D6D4FFAFAFACFF878784FF7979765F0000000000000000000000
      000000000000000000000000008383807FA7A6A4FEADABA7FFACAAA5FFB0AEAA
      FFB5B3AFFFBAB8B4FFBEBCB9FFC3C1BDFFC8C6C2FFCCCBC7FFCFCECBFFD2D0CE
      FFD5D4D1FFD7D6D4FFD9D7D6FFDAD9D7FFDCDAD7FFDDDBD9FFDDDCDAFFDEDDDB
      FFDFDEDCFFDFDFDCFFD6D5D3FEA09F9CFE7F7E7B5F0000000000000000000000
      000000000000000000000000009797947FA09E9AFFA5A39EFFAAA7A3FFAEACA7
      FFB2B0ACFFB7B5B1FFBBBAB6FFC0BEBAFFC4C3BFFFCAC8C4FFCECCC9FFD0CFCC
      FFD3D2CFFFD5D4D1FFD6D5D2FFD7D6D4FFD8D7D5FFDAD8D6FFDBD9D7FFDCDBD8
      FFDCDCD9FFDDDCDAFFDEDDDBFFC6C6C4FE9B9A985F0000000000000000000000
      00000000000000000000000000A1A09D7D9D9B96FFA3A19CFFA7A5A0FFACA9A5
      FFB0AEAAFFB4B2AEFFB9B7B3FFBDBBB8FFC2C0BCFFC6C4C1FFCBC9C5FFCECDCA
      FFD0CFCCFFD2D0CEFFD4D2CFFFD5D3D0FFD6D5D2FFD7D6D3FFD8D6D4FFD9D7D5
      FFDAD8D6FFDBDAD7FFDCDBD8FFD1D0CEFFA9A8A55D0000000000000000000000
      00000000000000000000000000A3A29F439E9C98FEA29F9AFFA5A39FFFAAA7A3
      FFAEACA7FFB2B0ACFFB7B4B0FFBBB9B5FFBFBDB9FFC3C1BDFFC7C5C2FFCBC9C5
      FFCDCCC8FFCFCDCBFFD0CFCCFFD1D0CDFFD3D1CEFFD4D2CFFFD5D4D1FFD6D5D2
      FFD7D6D4FFD8D7D5FFD9D8D6FFC0BFBCFCA8A7A4260000000000000000000000
      0000000000000000000000000000000000ABAAA790A2A09CFFA4A19DFFA8A6A1
      FFACAAA5FFB0AEAAFFB4B2AEFFB9B6B2FFBCBAB7FFC0BEBAFFC3C1BDFFC6C4C0
      FFC9C6C3FFCBC9C5FFCDCBC8FFCECCC9FFCFCDCBFFD0CFCCFFD1D0CDFFD3D1CF
      FFD4D3D0FFD6D4D1FFC8C7C4FEACABA871000000000000000000000000000000
      000000000000000000000000000000000000000000B4B3B061B0AFACE9A8A6A2
      FFAAA7A3FFAFACA8FFB2B0ACFFB6B4B0FFBAB8B3FFBCBAB7FFBEBCB9FFC1BFBB
      FFC3C1BDFFC5C3C0FFC8C6C2FFCAC8C4FFCCCAC6FFCDCBC8FFCECDCAFFCFCECB
      FFCCCAC8FFBAB9B7DEAFAEAB4D00000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000BCBBB90AC2C1BF
      66C0BFBDC2BDBBB8FCB8B6B3FFB2B1ADFFB5B3AFFFB8B6B2FFBAB8B4FFBCBAB7
      FFBEBCB9FFC0BEBBFFC2C0BDFFC4C2BFFFC6C4C1FFCAC9C6FFC8C7C4F9C1C0BD
      BAB8B7B45AB3B2AF050000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000CDCCCA0ED0CFCD47D2D2D076CCCCCA9AC7C6C4B6C5C4C1C5C3C2C0
      D1C4C3C0D1C5C5C2C4C8C8C6B6CDCCCA99CFCFCD73CCCBC944C7C6C40B000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00FFFFC03FFF80000FFC000007F0000003E0000001C0000001C0000000C00000
      00C0000000C0000000E0000000E0000000E0000000E0000001E0000001E00000
      03E0000007E0000007E0000007E0000007E0000007E0000007E0000007E00000
      07E0000007E0000007E0000007F000000FF800001FFC00003FFF8001FFFFFFFF
      FF28000000180000003000000001002000000000006009000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000010000000100000001000201
      030007031A0122115601331B7801321A74011C0E480007031000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0200000009000000180000002C030303400F100F541114125D0B0F0C61013B1E
      9E017E42F0008F4EFF009151FF009151FE008F4EFE01743DE1012C176A000C06
      06000000000000000000000000000000000000000000000003000000170B0B0A
      4E4F4F4E9B939393CFBDBEBDEDC5CBC6FCAABDB1FE7E9E8BFE1C814EFE008C49
      FE008B48FE028B49FE058D4CFE088F50FE099153FE089253FE048E4EFE024625
      98000E0706000000000000000000000000000000050505053E4E4D4CBBA5A4A1
      FAD8D7D3FFEEEEEEFFE7E9E7FECCD7D0FFA1BDACFF2F885AFF008944FE008641
      FF038745FE078D4DFF046C31FF077A3FFE0D985AFF0C9659FF0B9557FE079051
      FE03351D710000000000000000000000010303032F727170DF969592FFB0AFAB
      FEE0DFDBFFF7F8F7FFEEF1EFFECDDCD3FF7DAA92FF018743FF00843FFE038745
      FF099052FE056F36FF016328FF02692CFE0C884DFF13A569FF109E61FE0D975A
      FF08814AEA02130B130000000000000002292928769F9F9DFE9E9D9AFEB2B1AD
      FEE3E3DFFEFBFBFBFEEDF1EFFEC7DBCFFE46986FFE00843FFE028643FE0A9254
      FE07713AFE046D33FE067B3EFE088042FE077D3FFE109156FE18AC71FE119F63
      FE0B9658FE0637215800000000000000013535346FA8A8A6FFA1A09DFFAFAFAC
      FEC3C4C0FFABB1ADFF93A79BFE7DA38DFF1C8550FF008945FF099458FE08713E
      FF09773FFE119152FF1AA060FF1DA465FE189D5DFF0F8A4CFF149158FE1AAC72
      FF0F9B5FFF084F3087000000000000000068686660A2A2A0FF979694FF949491
      FEB4B5B0FFDBDFDCFFD9E3DDFEB7D2C3FF239461FF019C5EFF16AE7AFE37C195
      FF55D2ABFE40C08DFF35BE88FF39C592FE5BD3ABFF6AD9B7FF47C99DFE29B984
      FF17A76EFF0A57378F00000000000000007B7A785F828280FE8B8A87FEADACA8
      FEDADAD5FEF0F2F0FEE5ECE8FEC1D9CBFE37A67DFE03AD75FE25C092FE4ED1AB
      FE71DDBEFE53CEA2FE43CEA0FE49D5ACFE74E1C3FE8BE5CDFE63D6B1FE38C292
      FE1EAE79FE11553C7200000000000000007E7D7B5F939290FF999895FFB1B0AC
      FEE1E1DDFFF9FAF9FFEEF2F0FEC9DDD1FF64B598FF02BA87FF2CCAA0FE5BD7B5
      FF80E2C7FE5BD5ADFF4AD5ACFF52D9B4FE7EE3C8FF9BE9D4FF72DBBBFE41C79A
      FF26B381FD0F36292C00000000000000007F7F7C5EA3A3A1FFA09F9CFFB1B0AD
      FEDFDFDBFFEDEEEEFFD0D7D3FEA4BCAFFF76A48CFF0EBA90FF25CEA5FE5DD9B9
      FF86E3CBFE5BD7B2FF4AD8B1FF55DAB5FE7FE3C7FF9CE9D4FF71DBBBFE41C69A
      FF248162B20B241B0200000000000000008382805FA8A8A6FF9E9D9BFF9F9E9C
      FE969694FF979A97FF9DA5A0FE96A99EFF80A490FF56A185FF13CEA7FE4FD9B9
      FF7FE3CBFE7EE0C5FF7CE3C8FF81E4CAFE90E7D0FF8EE5CEFF63D5B2FE3BAE8A
      E31840341E0000000000000000000000007E7D7B5F939291FE7F7E7CFE92918E
      FECFCECAFEE9EAE9FEE4E6E4FECDD5CFFEAABFB1FE85A993FE53A186FE33CFB0
      FE63DFC4FE88E6D1FE9AEAD8FE9DEBD8FE90E6D0FE71DABCFE58B99BFE3C6354
      52000000000000000000000000000000007776745F7A7A78FE92918EFFAEADAA
      FEDDDCD8FFF5F5F4FFEEEEEEFED7DAD7FFB7C1B9FF95AA9CFF7A9A87FE77A28C
      FF84CAB6FE86DAC7FF84DBC7FF83D7C1FE7ECAB3FF7FB19DFF6B8073FE67756B
      47000000000000000000000000000000007B7A785E9A9997FE9B9A97FEB1B1AD
      FEE3E2DEFEFBFBFBFEF4F4F3FEDDDDDCFEBFC2BEFEA2AAA3FE8C9B90FE93A89A
      FEC4D5CBFEECF3EFFEE4EDE8FEC6D7CDFEADC0B4FE9CABA0FE818B82FE737873
      460000000000000000000000000000000081807E5FA6A6A4FFA1A09DFFB2B1AD
      FEE3E2DFFFEEEEEDFFE0E0DFFED4D4D2FFD0D0CEFFD0D1CEFFD0D3D0FED2D6D2
      FFDCE1DDFEECEEECFFECEFEDFFD6DCD8FEB9C0BAFFA6ABA5FF888B86FE757772
      47000000000000000000000000000000008382805FA8A8A6FFAEAEABFFC0BFBC
      FEC3C1BEFFC2C0BDFFC7C5C1FECCCBC7FFD0CFCCFFD4D3D0FFD7D6D4FEDADAD7
      FFDCDDDAFEDDDEDBFFDFE0DDFFE1E2E0FED7D8D5FFB4B5B2FF8B8B88FE787874
      470000000000000000000000000000000082817F5FA9A8A6FEAFADA9FEB0AEAA
      FEB6B4B0FEBCBAB7FEC3C1BDFEC9C7C3FECECDCAFED2D0CEFED6D4D1FED8D7D5
      FEDBD9D7FEDCDBD8FEDDDCDAFEDEDDDBFEDFDEDCFEDAD9D7FEA5A4A1FE7D7C79
      47000000000000000000000000000000009999965FA19F9AFFA7A4A0FFADAAA6
      FEB3B0ADFFB9B7B3FFBFBDB9FEC5C3BFFFCBC9C6FFD0CECBFFD3D1CFFED5D4D1
      FFD7D6D3FED8D7D5FFDAD8D6FFDBDAD7FEDCDBD9FFDDDCDAFFCECDCBFE9D9C9A
      4700000000000000000000000000000000A2A29F4F9E9B97FFA4A29DFFAAA7A3
      FEB0AEA9FFB6B3AFFFBBB9B6FEC1BFBBFFC7C5C1FFCCCAC7FFCFCECBFED1CFCD
      FFD3D1CEFED4D3D0FFD6D5D2FFD7D6D4FED9D7D5FFDAD9D7FFCFCECBFEA7A6A3
      37000000000000000000000000000000009A999705A7A5A2C0A2A09BFEA8A5A1
      FEADABA6FEB3B0ACFEB8B6B2FEBDBBB8FEC2C0BDFEC6C4C0FECAC8C4FECDCBC7
      FECECDCAFED0CECCFED1D0CDFED3D2CFFED5D4D1FED4D2D0FEB3B2AFAD000000
      000000000000000000000000000000000000000000AAAAA707B4B3B183B0AFAB
      F1ABA9A5FFB0AEA9FFB5B3AFFEBAB8B3FFBDBBB7FFC0BEBAFFC3C1BDFEC6C4C0
      FFC9C7C3FECBCAC6FFCDCBC8FFCDCBC9FEC4C2C0EBB2B1AF75A3A29F03000000
      0000000000000000000000000000000000000000000000000000000000BEBEBC
      0DC9C9C75BC6C5C39FC3C2C0D2C1BFBCF5BFBDBAFEBEBDB9FFC0BEBBFEC3C2BF
      FEC8C7C4F4CBCAC7D1C9C8C69BC0C0BD56B3B2AF090000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000A8A8A702B6B6B410B7B6B41CB6B5B31CB4B4B2
      0FA6A6A401000000000000000000000000000000000000000000000000000000
      000000000000000000FFC00F00F8000300E0000100C000010080000000800000
      0080000000C0000000C0000000C0000000C0000000C0000100C0000300C00003
      00C0000300C0000300C0000300C0000300C0000300C0000300C0000700E00007
      00F8001F00FF81FF002800000010000000200000000100200000000000400400
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000003000000080000000C0000000F011F104B014A279500522C
      A4013A1F78000D061B0000000000000000000000000000000000000004040404
      2A41414079787877B0848A85CF677C6FDB11673DE4008C49FE018D4CFF059050
      FF069152FF048146ED0127144900000000000000000000000932313187979693
      F3E1E0DEFFEBEEECFFC2D2C8FF43936AFF008742FF048846FF067F42FF046C31
      FF0E985BFF0D975AFF08854CEF01150C1E00000000131313449B9B99FEAAA9A5
      FFEAEAE7FFF2F5F3FFB5CDC0FF088645FF038845FF098349FF046C32FF06793B
      FF0A8347FF15A66BFF0E9B5EFF064D2D82000000002C2C2B47A7A6A5FFA3A3A0
      FFB6B7B4FFAEBBB3FF74A58BFF008B48FF0F975FFF1C8E5CFF1FA164FF24AC70
      FF2CAB73FF23A06BFF1AAB72FF0A6940B1000000005857563F8B8B89FE9C9C98
      FFDEDFDBFFE6ECE8FFA0C6B3FF02A66CFF2CC194FF63D8B6FF49CA9BFF45D0A4
      FF79E1C4FF67D8B4FF2EBB88FF12724DA7000000006363623F999896FFA9A8A5
      FFE9E9E6FFF1F4F2FFB8D1C3FF18B68AFF38CEA7FF79DFC4FF54D5ADFF53D9B4
      FF8BE6CEFF7EDFC2FF39C293FF15543E5F000000005959573FA6A6A4FFA1A09D
      FFAEAFACFFA9B0ABFF8BA696FF51A386FF27D1ACFF77E1C7FF6EDDBFFF71E1C3
      FF90E7CFFF73DBBCFF349C7BC60A1D1705000000005757553F878684FE949390
      FFDBDBD8FFE9EAE9FFC7D0CAFF92AF9DFF55A78CFF5BD4B9FF83E5CFFF93E8D4
      FF81DFC6FF61B196FE3751463400000000000000006362613F959492FFA9A8A4
      FFE9E9E6FFF5F5F5FFD4D6D3FFA6B0A8FF879C8EFFAEC4B7FFD2E8E1FFB6D8CC
      FF9FB8AAFF849287FF5D625E2F00000000000000005958573FA7A6A5FFAFAEAB
      FFDEDDDAFFDAD9D7FFD1D0CEFFD1D1CEFFD3D5D2FFDADDDAFFE8EAE8FFDFE3DF
      FFBABFBAFF91948FFF51514F2F00000000000000005A5A583FABAAA8FEB4B3AF
      FFB9B7B3FFC2C0BCFFCBC9C6FFD2D0CDFFD7D6D3FFDBDAD7FFDDDCDAFFDEDEDC
      FFDDDCDBFFABABA8FE5555532F00000000000000007B7B793FA19F9BFFABA8A4
      FFB3B1ADFFBCBAB7FFC6C4C0FFCECCC9FFD3D1CEFFD5D4D1FFD8D6D4FFDAD8D6
      FFDCDAD8FFD4D3D1FE7E7E7C2F00000000000000006C6B6910A3A19DE3A7A4A0
      FFAFADA9FFB8B5B1FFBFBEBAFFC7C5C1FFCCCAC7FFCFCDCAFFD1D0CDFFD4D2D0
      FFD6D5D2FFC3C2C0DA6C6B6A0900000000000000000000000094949218B6B4B2
      96B5B4B0EFB5B3AFFFB9B7B3FFBDBBB8FFC2C0BCFFC6C4C0FFCAC9C5FFC9C8C6
      ECBCBBB88F8B8B88130000000000000000000000000000000000000000000000
      0079797803A4A4A32FB6B6B454BBBAB865BABAB765B5B5B354A0A09E2E757473
      0200000000000000000000000000000000F8030000C001000080000000800000
      0080000000800000008000000080000000800100008001000080010000800100
      008001000080010000C0030000F00F0000}
    PopupMenu = pmTryIcon
    Visible = True
    OnBalloonClick = tryIconUpBalloonClick
    OnDblClick = tryIconUpDblClick
    Left = 322
    Top = 363
  end
  object pmTryIcon: TPopupMenu
    Images = ilImagens
    Left = 319
    Top = 421
    object Minimizar1: TMenuItem
      Caption = 'Restaurar'
      ImageIndex = 1
      OnClick = Minimizar1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object Fechar1: TMenuItem
      Caption = 'Sair'
      ImageIndex = 0
      OnClick = Fechar1Click
    end
  end
  object aplEventos: TApplicationEvents
    OnMinimize = aplEventosMinimize
    Left = 234
    Top = 420
  end
  object ilImagens: TImageList
    ColorDepth = cd32Bit
    Left = 23
    Top = 300
    Bitmap = {
      494C01010800C00AD80010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000003000000001002000000000000030
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000725619EA6651
      21FF725619EA5E440688755613D56A541FF9665121FF6A541FF9755613D55E44
      0688725619EA665121FF725619EA000000001A120120745A1DE263512BFF5B48
      21FB5B430CA50000003E0000003D010101380101013501010125000000220000
      00130000000E0000000800000004000000010000000000000000000000000000
      000000000001000000070000000C0000000F0000000F0000000C000000070000
      0002000000000000000000000000000000000000000000000000000000000000
      00000000000200000006000000090000000B0000000B00000009000000060000
      0002000000000000000000000000000000000000000000000000735D2CFAC5B1
      84FF97845AFF8D784DFFA89569FFC4B185FFC5B184FFC4B185FFA89569FF8D78
      4DFF97845AFFC5B184FF715A26FF000000008A691FDB9F854BFFB79C5DFF9A83
      4CFF69552CFF5D42078D00000008000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000060000
      0014000000201A4F1CCB236926FF2C6F2FFF417D43FF367639FF1A4F1CCB0000
      00200000001400000007000000000000000000000000000000000000000B0000
      0017000000223A3A4E7900009AFF00009AFF1212A2FF09099EFF37377EBA0000
      0022000000170000000B000000000000000000000000000000007F601CDDBAA6
      76FFCDB682FFCEB781FFBE9C4EFFAF8627FFAC821FFFAF8627FFBE9C4EFFCEB7
      81FFCDB682FFBAA676FF7F601CDD000000009A7C39FFD3BA7EFFD0B370FFC1A2
      59FFA3894CFF6E5A2DFF5E440688000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000E2B
      0F6A236926FF236926FF367638FF49844BFF5C915EFF6F9E70FF75A277FF5D92
      5FFF0E2B0F6A0000000000000000000000000000000000000000000000000A0A
      0A0A00009AFF00009AFF0D0DA0FF2323A8FF3A3AB2FF5050BAFF5757BDFF3D3D
      B3FF38387DA900000000000000000000000000000000130D0017896A28F0C5AF
      7DFFC6A24FFFBB902EFFE0D0ABFFFBFBFBFFADADADFFFCFCFCFFE2D2ADFFBB90
      2EFFC6A24FFFC5AF7CFF896A28F0130D00179F8038FFDAC79BFFDFC791FFCCAC
      62FFC1A25AFFA4894CFF6F5A2DFF5E4407880000000000000000000000000000
      0000000000000000000000000000000000000000000000000000143D16952369
      26FF236926FF236926FF2F7132FF427E44FF568D58FF629564FF629564FF5C91
      5EFF49844BFF143D16950000000000000000000000000000000019191B1C0000
      9AFF00009AFF00009AFF0D0DA0FF2323A8FF3232AEFF4141B4FF4141B4FF3A3A
      B2FF2323A8FF171794E60000000000000000000000006B4F0D93B09863FFD8BB
      78FFC69A35FFF0ECE4FFF6F5F5FFF7F7F7FFF8F8F8FFF9F9F9FFFAF9F9FFF5F1
      E9FFC79B36FFD8BB78FFB09863FF63490D8760470A7EAC8F4FFFE2D1ACFFE0C8
      92FFCCAC62FFC1A25AFFA48A4DFF705C2FFF5F44078800000000000000000000
      0000000000000000000000000000000000000000000000000001236926FF2369
      26FF236926FF236926FF296D2CFF3C7A3EFF49844BFF4F8851FF4F8851FF4984
      4BFF3C7A3EFF286C2BFF0000000100000000000000000000000000009AFF0000
      9AFF00009AFF00009AFF00009AFF1515A3FF2323A8FF2B2BACFF2B2BACFF2323
      A8FF1C1CA6FF05059CFF39394A560000000000000000937124D9D3B980FFD4AA
      47FFDECCA1FFEDEDEDFFEFEEEEFFF1F0F0FFF2F2F2FFF3F3F3FFF5F4F4FFF6F5
      F5FFE6D4A9FFD4AA47FFD3B980FF937124D90000000061470A7EAE9251FFE0CF
      A6FFDFC78FFFCCAC62FFC1A25AFFA58B4EFF725D2FFF5F450988000000000000
      00000000000000000000000000000000000000000000236926FF246A27FF2369
      26FF236926FF236926FF226926FF286E2CFF357739FF3B7C3FFF3B7D40FF3B7D
      40FF2D7534FF216E2AFF216F2BFF0000000000000000141495E900009AFF0000
      9AFF00009AFF00009AFF00009AFF06069DFF0D0DA1FF1515A4FF1515A5FF1515
      A5FF0606A0FF00009DFF00009EFF0000000000000000AA893FFFE4C98BFFD7A2
      28FFE9E8E8FFE8E7E7FFE8E7E7FFE8E8E8FFEAE9E9FFECEBEBFFEEEDEDFFEFEF
      EFFFF1F0F0FFD09D28FFE3C88BFFAA893FFF000000000000000061480B7EAE92
      50FFDECCA2FFDFC78FFFCCAC62FFC1A25AFFA58B4EFF735E31FF5F4509880000
      0000000000000000000000000000000000000000000020732DFF358342FF2779
      36FF207530FF207630FF1F7731FF1F7832FF257D37FF257E38FF257E39FF2580
      39FF1E7C35FF1E7D36FF1E7E37FF00000000000000000000A0FF2323AEFF1919
      ACFF0000A3FF0000A3FF0000A4FF0000A4FF0000A5FF0000A5FF0000A6FF0000
      A6FF0000A7FF0000A7FF0000A8FF0606060600000000B39144FFEBCF92FFE2B1
      40FFA9A9A9FFF3F3F3FFF1F0F0FFEEEDEDFF4D4B4BFF5A5857FF666463FFAFAD
      ADFFA09F9FFFE2B140FFEBD195FFB39144FF0000000000000000000000006148
      0B7EB09452FFDECCA2FFDFC78FFFCCAC62FFC1A25AFFA58B4EFF745F32FF7760
      2DFF866C32FF8E6E23DB130E001700000000000000001C8339FF409859FF459B
      5EFF1C853BFF1C863BFF359553FF439D5FFF439E5FFF439F60FF359855FF1B8B
      3FFF1A8C40FF1A8D41FF1A8E42FF00000000000000000000AAFF3C3CBFFF4646
      C3FF0000ADFF0000ADFF0E0EB3FF1D1DB8FF1D1DB9FF1D1DB9FF0E0EB5FF0000
      B0FF0000B1FF0000B1FF0000B2FF3E3E799100000000B59346FFEAD29BFFE6BB
      58FFFCFCFCFFFBFBFBFFFAFAFAFFF9F9F9FF565453FFF5F5F5FFF3F2F2FFF1F0
      F0FFEEEDEDFFE6BB58FFEBD49FFFB59346FF0000000000000000000000000000
      000061480B7EB29553FFDFCDA2FFDFC78FFFCCAC62FFC2A35CFFB69E66FFB19C
      6BFFB69E68FF9F864EFF92712AE6130E00170106030A199244FF329F59FF1993
      46FF199447FF34A25CFF4EAF73FF69BC8AFF69BD8AFF68BD8BFF4DB175FF32A6
      60FF169B4CFF169C4CFF169D4DFF0106030A000000000000B4FF5959CFFF0000
      B6FF0000B7FF0E0EBBFF2C2CC5FF4A4ACDFF4A4ACEFF4A4ACEFF2C2CC6FF0E0E
      BEFF0000BBFF0000BCFF0000BDFF2121A8D700000000A17D2ED7E2CA94FFEDCF
      89FFF7E9CBFFFEFEFEFFFEFEFEFFFEFEFEFF666463FFFCFCFCFFFBFBFBFFFAFA
      FAFFF2E5C7FFEDCF89FFE4CD9AFFA17D2ED70000000000000000000000000000
      00000000000062490B7EB39655FFE1CFA6FFDFC790FFD9C391FFB9A67AFF9C87
      58FFA08E64FFBCA268FF9D8449FF8F7025DB0000000015A14FFF15A250FF15A2
      51FF80CDA1FF59BF85FF66C590FF83D0A5FF91D6AFFF83D1A6FF66C792FF3DB8
      74FF13AA57FF15AC5AFF13AC59FF00000000000000000000BFFF0000C0FF0000
      C0FF8A8AE3FF4141D2FF4A4AD4FF7777DFFF7777E0FF7777E0FF4A4AD6FF2C2C
      CFFF0000C5FF0000C6FF0000C7FF3E3E7E8F00000000795F22A9CEB478FFF3DF
      B2FFEFD495FFFEFCF7FFFFFFFFFFFFFFFFFFBAB9B7FFFEFEFEFFFEFEFEFFFDFB
      F6FFEED394FFF3DFB1FFCFB67BFF775B1CA00000000000000000000000000000
      0000000000000000000062490C7EB59958FFE2CA95FFC7B17BFF91702AE76046
      09857F6223E99C8A62FFB69E68FF8B6F36FF0000000012B15CFF12B45EFF87D9
      AEFF99E0BBFFB6EACFFFC7EFDBFFA7E6C6FFBAECD2FF9DE4C0FF71D8A5FF59D2
      96FF32C87DFF17C26DFF0EC068FF00000000000000000000C9FF0000CAFFA3A3
      ECFFADADEFFFBCBCF2FFC5C5F4FF8787E7FFA5A5EEFF8787E8FF5959E0FF2C2C
      D7FF1C1CD5FF0000D0FF0000D1FF0404040400000000827E77F7B29656F1E3D1
      A6FFF5E3BAFFF2DCAAFFFAF2DFFFFFFFFFFFFFFFFFFFFFFFFFFFFAF2DFFFF2DC
      AAFFF5E3BAFFE2CFA4FFB29655F1746B5EE80000000000000000000000000000
      0000000000000000000000000000B49347FFDEC280FFB99A54FF63490C810000
      0000140E0018806324E9A3946FFF7C6531FF000000000BA359D50DC56BFF91E5
      BDFFB5EED3FFCDF4E1FFD7F7E8FFD3F6E5FFCBF4E1FFB2EFD2FF8AE7BBFF5BDD
      A1FF27D384FF0ACE72FF09AD60D500000000000000001818C1E40000D5FFB7B7
      F3FFCCCCF7FFD5D5F9FFDEDEFAFFDDDDFAFFD5D5F9FFC5C5F7FF9C9CF0FF6666
      E8FF2727DFFF0606DBFF0000DBFF0000000000000000979694FFA59F91EBB69A
      55F8E5D4ADFFF5E8CAFFF6E6C2FFF4E1B6FFF4E1B6FFF4E1B6FFF6E6C2FFF5E8
      CAFFE5D3ABFFB69955F8A19B8DEB817E7CFF0000000000000000000000000000
      0000000000000000000000000000B9984BFFE8D19DFFCFB272FFA78941F73628
      024400000000392803487F652EF97D6023EA000000000000000009D476FF5FE4
      A8FFC1F5DDFFE8FCF2FFE1FBEFFFCFF8E5FFB7F5D9FFA0F1CCFF72EBB5FF4DE6
      A1FF17DF87FF07DD7EFF000000000000000000000000000000000000DEFF9E9E
      F3FFE0E0FCFFEDEDFDFFEAEAFDFFDBDBFBFFC9C9F9FFB7B7F7FF9393F4FF5C5C
      EEFF2727E9FF0000E4FF36364A4D0000000000000000807F7EEFB6B5B4FF9791
      83EBB89D5DF1D3B981FFE8D3A7FFF2E3C2FFF2E5C7FFF2E3C2FFE8D3A7FFD3B9
      81FFBA9E5FF1999385EBA7A6A5FF6B6A69DF0000000000000000000000000000
      0000000000000000000000000000A48131D7D4BB84FFEAD197FFCDB06FFFAA89
      42F73628024400000000000000000000000000000000000000000002010205E3
      84FF36EA9DFFD7FBECFFDCFCEEFFC0FAE1FFA1F7D2FF83F5C4FF59F1B1FF0FEB
      8EFF03EB89FF0002010200000000000000000000000000000000141416160000
      E8FF9595F6FFF4F4FFFFE6E6FDFFD0D0FCFFB9B9FAFFA1A1F9FF8181F7FF4646
      F2FF0000EEFF1B1BD3E00000000000000000000000001414145FA4A2A0FFE7E7
      E7FFDBD9D4F7A29478DFA7905AE7C19F52FFA19F9DFFC19F52FFA7905AE79A8C
      6DDFCFCDC7F7E1E0E0FFA3A1A0FF0E0D0D4F0000000000000000000000000000
      0000000000000000000000000000130E0017AD8A39E3CDB378FFE6CF98FFD3BC
      8AFFAA8941F70000000000000000000000000000000000000000000000000000
      000002F390FF02F490FF04F693FF4AF9B2FF38F9AAFF02F994FF01F894FF01F9
      94FF000000000000000000000000000000000000000000000000000000000606
      06060000F3FF0000F3FF8585FAFFBBBBFDFFA9A9FCFF7A7AFBFF0101F8FF0000
      F7FF3C3C989A00000000000000000000000000000000000000001717155F7F7D
      7CDFA7A5A3FF7F7D7CDF1E1E1D6F00000000B4B1B0FF000000002827277F9290
      8EEFA7A5A3FF7F7D7CDF100E0E4F000000000000000000000000000000000000
      000000000000000000000000000000000000130E0017957425BDBE9D50FFBA99
      4EFFA17F31D90000000000000000000000000000000000000000000000000000
      00000000000000000000008E558E00E388E300E388E3008E558E000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000035354C4C0000FFFF0000FFFF0000FFFF0000FFFF3C3C9B9B0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000996565FF653232FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC65
      00FFCC6500FFCC6500FFCC6500FFCC6500FF00000000000000030000000B0000
      001B0000002801010138553F0DD2473815FF473815FF543F0ED30000003B0000
      0031000000220000001200000008000000010000001001010135644E1EE26351
      28FF635128FF635128FF635128FF635128FF635128FF635128FF635128FF6351
      28FF635128FF644E1EE201010135000000110000000000000000000000000000
      0000996565FF996565FFCC6565FFCC6565FF653232FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CC6500FFFFFFFFFFF1F1F1FFFFECCCFFFFECCCFFFFECCCFFF0CAA6FFF0CA
      A6FFFFECCCFFFFECCCFFFFECCCFFCC6500FF0000000000000000513A037A694E
      0ED74833036600000000584315F07C5805FF795606FF564215F0000000033F2B
      0259694E0ED7513A037A00000000000000000000000000000006765F2BFFB08E
      40FFB08E40FFE5E4E3FFE4E4E3FFD9D8D7FFB08E40FFB08E40FFB08E40FFB08E
      40FFB08E40FF765F2BFF00000007000000000000000000000000996565FF9965
      65FFCC6565FFCC6565FFCC6565FFCC6565FF653232FF996565FF996565FF9965
      65FF996565FF996565FF996565FF00000000CC6500FFCC6500FFCC6500FFCC65
      00FFCC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC65
      00FFFFCC99FFF0CAA6FFFFECCCFFCC6500FF00000000533A0579664F19FF7A5A
      0FFF664F19FF6B5010CD664F19FF996A01FF996A01FF664F19FF674B0EC5664F
      19FF7A5A0FFF664F19FF533A0579000000000000000000000000866B2EFFC099
      3FFFAC7700FFD7D6D5FFEFEFEDFFEEEEEDFFAC7700FFAC7700FFAC7700FFAC77
      00FFC0993FFF866B2EFF00000000000000000000000000000000996565FFCC65
      65FFCC6565FFCC6565FFCC6565FFCC6565FF653232FFFF9999FFF0CAA6FFFFCC
      CCFFFFCCCCFFFFCCCCFF996565FF00000000CC6500FFFFFFFFFFFFFFFFFFF8F8
      F8FFFFECCCFFFFECCCFFFFECCCFFFFECCCFFFFECCCFFFFECCCFFFFECCCFFCC65
      00FFFFCC99FFF0CAA6FFFFECCCFFCC6500FF00000000745512D4967835FFA977
      08FF9C6D04FF7D5D15FF8E660BFFA87605FFA67200FF92680AFF7D5D15FF9C6D
      04FFA97708FF967835FF745512D40000000000000000000000008F7232FFC79E
      3FFFB57E00FFBEBDBBFFDDDCDAFFE6E6E4FFB57E00FF513800FF6C4B00FF6C4B
      00FFC79E3FFF8F7232FF00000000000000000000000000000000996565FFCC65
      65FFCC6565FFCC6565FFCC6565FFCC6565FF653232FF32CC65FF32CC65FF32CC
      65FF00CC65FFFFCCCCFF996565FF00000000CC6500FFFFFFFFFFF8F8F8FFF1F1
      F1FFFFECCCFFFFECCCFFFFECCCFFFFECCCFFF0CAA6FFF0CAA6FFFFECCCFFCC65
      00FFF0CAA6FFF0CAA6FFFFECCCFFCC6500FF000000003E2C025580662BFFB389
      27FFB17A00FFB58411FFC7A14AFFC4A660FFC6A75FFFC7A14AFFB58411FFB17A
      00FFB38927FF80662BFF47330362000000000000000000000000997A37FFD1A8
      48FFC48E12FFB0AEADFFBDBBBAFFD3D2D0FFC48E12FF453105FF4B3606FF6247
      08FFD1A848FF997A37FF00000000000000000000000000000000996565FFCC65
      65FFCC6565FFCC6565FFCC6565FFCC6565FF653232FF32CC65FF32CC65FF32CC
      65FF32CC65FFFFCCCCFF996565FF00000000CC6500FFFFFFFFFFFFFFFFFFF8F8
      F8FFF1F1F1FFFFECCCFFFFECCCFFFFECCCFFFFECCCFFF0CAA6FFFFECCCFFCC65
      00FFF0CAA6FFF0CAA6FFFFECCCFFCC6500FF0000000000000000725414BF936F
      1EFFBF8A0FFFCAA757FFA38A51FF876C30F8876C30F8A38A51FFCAA757FFBF8A
      0FFF936F1EFF775815C800000000000000004E4D4CCF5B5958DF9B8146FFD6AF
      53FFD3A334FFD19E2AFFD19E2AFFD19E2AFFD19E2AFFD19E2AFFD19E2AFFD3A3
      34FFDBB255FF9B8146FF5B5958DF525150CF0000000000000000996565FFFF99
      99FFCC6599FFCC6565FFFF9999FFCC6565FF653232FF32CC65FF32CC65FF32CC
      65FF32CC65FFFFCCCCFF996565FF00000000CC6500FFFFFFFFFFFFFFFFFFFFFF
      FFFFF8F8F8FFF1F1F1FFFFECCCFFFFECCCFFFFECCCFFFFECCCFFFFECCCFFCC65
      00FFF0CAA6FFFFECCCFFFFECCCFFCC6500FF775914B9806524E98D6E29FFB282
      15FFD2A438FFAA9054FF7F5D14C000000008000000087F5D14C0AA9054FFD2A4
      38FFB28215FF8D6E29FF806524E9775914B97B7978FFADADACFF7E7A74FFA48A
      4DFFE2BE6CFFDFB24AFFDEAF42FFDEAF42FFDEAF42FFDEAF42FFDFB24AFFE5C1
      6EFFB19553FF7E7A74FFADADACFF7B7978FF0000000000000000996565FFFF99
      99FFFF9999FFFF9999FFFFECCCFFCC9999FF653232FFC0DCC0FF65CC99FF65CC
      99FF32CC65FFFFCCCCFF996565FF00000000CC6500FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFF8F8F8FFF1F1F1FFFFECCCFFFFECCCFFFFECCCFFFFECCCFFCC65
      00FFFFECCCFFFFECCCFFFFECCCFFCC6500FF96752DFFC79728FFD29B1EFFD59D
      1CFFD7B054FF9A7D3BF800000008000000000000000000000008997C39F8D5AE
      55FFD59D1CFFD29B1EFFC79728FF96752DFF817E7DFFEBEBEBFFAFAFAEFF8480
      78FFAC9663FFE8C87EFFE8BF62FF917538FF917538FFE8BF62FFECCC82FFB9A0
      6AFF848078FFAFAFAEFFEBEBEBFF817E7DFF0000000000000000996565FFFF99
      99FFFF9999FFFF9999FFFFECCCFFCC9999FF653232FFFFECCCFFFFFFCCFFFFFF
      CCFFFFFFCCFFFFCCCCFF996565FF00000000CC6500FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFF8F8F8FFF8F8F8FFFFECCCFFFFECCCFFFFECCCFFCC65
      00FFFFECCCFFFFECCCFFFFECCCFFCC6500FF9F7D32FFD9B257FFE1B95DFFE2B2
      42FFDCB761FF9E8039F7000000080000000000000000000000089F813BF7DFB9
      60FFE2B242FFE1B95DFFD9B257FF9F7D32FF656464DFD2D1D1FFEBEBEBFFB1B0
      B0FF88847EFFAD9B70FFEACF91FF937D4CFF937D4CFFEFD394FFBCA778FF8884
      7EFFB1B0B0FFEBEBEBFFD2D1D1FF656464DF0000000000000000996565FFFF99
      99FFFF9999FFFF9999FFFF9999FFCC6599FF653232FFFFECCCFFFFFFCCFFFFFF
      CCFFFFFFCCFFFFCCCCFF996565FF00000000CC6500FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8F8F8FFF1F1F1FFF8F8F8FFCC65
      00FFFFECCCFFFFECCCFFFFECCCFFCC6500FF7F6019B692742FE7A7883FFFD7B5
      65FFE9C36AFFBB9F5FFF876619BD0000000800000008876619BDBB9F5FFFE9C3
      6AFFD7B565FFA7883FFF92742FE77F6019B60404042F7A7876EFD4D3D2FFEBEB
      EBFFB3B2B2FF8D8A85FFB5A681FFF2DBA7FFF2DBA7FFBEAE88FF8D8A85FFB3B2
      B2FFEBEBEBFFD4D3D2FF7A7876EF0404042F0000000000000000996565FFFF99
      99FFFF9999FFFF9999FFFF9999FFCC9999FF653232FFFFECCCFFFFFFCCFFFFFF
      CCFFFFFFCCFFFFCCCCFF996565FF00000000CC6500FFF1F1F1FFFFECCCFFFFEC
      CCFFFFECCCFFFFECCCFFFFECCCFFFFECCCFFFFECCCFFFFECCCFFFFECCCFFCC65
      00FFFFECCCFFFFECCCFFFFECCCFFCC6500FF00000000000000007F631DB9BFA0
      57FFE9C36CFFE6C884FFBFA467FFA48640F7A58742F8BFA568FFE6C884FFE9C3
      6CFFBE9F56FF7F631DB90000000000000000000000000404042F7F7D7CEFD6D5
      D4FFEBEBEBFFB5B4B4FF928F8AFFC1B495FFC1B495FF928F8AFFB5B4B4FFEBEB
      EBFFD6D5D4FF908E8CFF0404042F000000000000000000000000996565FFFF99
      99FFFF9999FFFF9999FFFF9999FFCC9999FF653232FFFFECCCFFFFFFCCFFFFFF
      CCFFFFFFCCFFFFCCCCFF996565FF00000000CC6500FFCC6532FFCC6532FFCC65
      32FFCC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC65
      00FFF1F1F1FFF1F1F1FFF1F1F1FFCC6500FF000000003F2D0550AE8F49FFE4C3
      79FFECCA7CFFEFD392FFF0D598FFE9CF94FFE8CF97FFF0D598FFEFD392FFECCA
      7CFFE3C378FFAE8F49FF3F2D05500000000000000000000000000404042F8381
      7FEFD7D7D6FFEBEBEBFFB7B6B5FF979490FF979490FFB7B6B5FFEBEBEBFFD7D7
      D6FF999795FF8E8C8BFF00000000000000000000000000000000996565FFFF99
      99FFFF9999FFFF9999FFFF9999FFFF9999FF653232FFFFECCCFFFFFFCCFFFFFF
      CCFFFFFFCCFFFFCCCCFF996565FF0000000000000000CC6500FFCC6500FFCC65
      00FFCC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC6500FFFFCC
      CCFFFFFFFFFFF8F8F8FFF8F8F8FFCC6500FF00000000927124CDD7C290FFF1D7
      9EFFECD6A3FFCCB47BFFE3CD9BFFEFD392FFEFD392FFE3CD9BFFCCB47BFFECD6
      A3FFF1D79EFFD7C18FFF927124CD000000000000000000000000000000000404
      042F878584EFD9D9D8FFEBEBEBFFB9B8B7FFB9B8B7FFEBEBEBFFD9D9D8FF9A98
      96FF9B9B9AFF959392FF00000000000000000000000000000000996565FF9965
      65FFFF9999FFFF9999FFFF9999FFFF9999FF653232FFFFECCCFFFFFFCCFFFFFF
      CCFFFFFFCCFFFFCCCCFF996565FF000000000000000000000000000000000000
      0000CC6500FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFF8F8F8FFF8F8F8FFF8F8F8FFCC6500FF0000000057410A70B59854FFDCC8
      9AFFB79A58FF846621B9B2934DFFF0DAA6FFF0DAA6FFB2934DFF8B6C23C3B79A
      58FFDCC89AFFB59854FF57410A70000000000000000000000000000000000000
      00000404042F8C8A88EFDBDADAFFEBEBEBFFEBEBEBFFDBDADAFF8C8A88EF9F9D
      9BFFCCCCCCFF9F9D9BFF00000000000000000000000000000000000000000000
      0000996565FF996565FFCC9999FFCC9999FF653232FF996565FF996565FF9965
      65FF996565FF996565FF996565FF000000000000000000000000000000000000
      0000CC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC65
      00FFCC6500FFCC6500FFCC6500FFCC6500FF000000000000000057410A709473
      27CD402E0550000000009D803BE7E6D4ACFFE6D4ACFF9D803BE7000000004A36
      065D947327CD57410A7000000000000000000000000000000000000000000000
      0000000000000606042F908E8CEFDDDCDCFFDDDCDCFF908E8CEF0606042F6E6D
      6BCFA8A6A4FF6E6D6BCF00000000000000000000000000000000000000000000
      00000000000000000000996565FF996565FF653232FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC6500FFCC65
      00FFCC6500FFCC6500FFCC6500FF000000000000000000000000000000000000
      00000000000000000000876822B6B08F43FFB08F43FF876822B6000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000606062F81807EDF81807EDF0606062F000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000300000000100010000000000800100000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000C0010000F00FF00FC0010000C003C003
      C0010000E007E00780000000C003C003800000008001C0018000000080018001
      8000000080018000800000008001800080000000000080008000000080018000
      8000000080018000800000008001800180000000C003C00180000000C003C003
      80000000F00FE007C1410000FC3FF81F000000008000000000000000C4038001
      000000008001C003000000008001C003000000008001C00300000000C0030000
      0000000000000000000000000180000000000000018000000000000000000000
      00000000C0038001000000008001C003000000008001E003000000008001F003
      00000000C423F80300000000FC3FFC3F00000000000000000000000000000000
      000000000000}
  end
  object fdmListaArqCloud: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 52
    Top = 424
    object fdqryListaArqCloudLAC_NOME_ARQUIVO: TStringField
      FieldName = 'LAC_NOME_ARQUIVO'
      Size = 2000
    end
    object fdqryListaArqCloudLAC_TAMANHO: TStringField
      Alignment = taRightJustify
      FieldName = 'LAC_TAMANHO'
      Size = 100
    end
    object fdqryListaArqCloudLAC_DATA: TStringField
      FieldName = 'LAC_DATA'
      Size = 30
    end
  end
  object dsListaArqCloud: TDataSource
    DataSet = fdmListaArqCloud
    Left = 145
    Top = 422
  end
  object cxStyleRepository1: TcxStyleRepository
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clWindow
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clBlue
    end
    object cxstyl1: TcxStyle
      AssignedValues = [svColor]
      Color = clGradientInactiveCaption
    end
  end
  object cxStyleRepository2: TcxStyleRepository
    PixelsPerInch = 96
    object cxStyle2: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 10877182
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
    end
  end
  object cxStyleRepository3: TcxStyleRepository
    PixelsPerInch = 96
    object cxStyle3: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 8454143
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clBlue
    end
  end
  object ACBrMail: TACBrMail
    Host = '127.0.0.1'
    Port = '25'
    SetSSL = False
    SetTLS = False
    Attempts = 3
    DefaultCharset = UTF_8
    IDECharset = CP1252
    Left = 743
    Top = 327
  end
  object pmOpcoes: TPopupMenu
    Images = ilImagens
    Left = 24
    Top = 237
    object Agendameno1: TMenuItem
      Caption = 'Agendamento'
      ImageIndex = 4
      OnClick = Agendameno1Click
    end
    object mniN2: TMenuItem
      Caption = '-'
    end
    object mniConfiguraes1: TMenuItem
      Caption = 'Configura'#231#245'es'
      ImageIndex = 5
      OnClick = mniConfiguraes1Click
    end
    object mniEmpresa1: TMenuItem
      Caption = 'Empresa'
      ImageIndex = 3
      OnClick = mniEmpresa1Click
    end
  end
  object tmrBackup: TTimer
    Interval = 60000
    OnTimer = tmrBackupTimer
    Left = 764
    Top = 230
  end
  object conAmazon: TAmazonConnectionInfo
    TableEndpoint = 'sdb.amazonaws.com'
    QueueEndpoint = 'queue.amazonaws.com'
    StorageEndpoint = 's3.amazonaws.com'
    UseDefaultEndpoints = False
    Left = 237
    Top = 370
  end
end
