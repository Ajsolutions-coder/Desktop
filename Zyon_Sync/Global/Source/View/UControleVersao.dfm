object FrmControleVersao: TFrmControleVersao
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Controle de Vers'#227'o'
  ClientHeight = 545
  ClientWidth = 1094
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pgcControle: TPageControl
    Left = 0
    Top = 0
    Width = 1094
    Height = 511
    ActivePage = tsVersao
    Align = alClient
    TabOrder = 0
    object tsVersao: TTabSheet
      Caption = 'Vers'#245'es'
      object pnlDados: TPanel
        Left = 0
        Top = 0
        Width = 1086
        Height = 483
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        object grpVersões: TGroupBox
          AlignWithMargins = True
          Left = 5
          Top = 2
          Width = 428
          Height = 476
          Margins.Top = 0
          Align = alLeft
          Caption = 'Vers'#245'es'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          object cxgrdCadastro: TcxGrid
            Left = 2
            Top = 15
            Width = 424
            Height = 433
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            LookAndFeel.NativeStyle = True
            object cxgrdCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              FindPanel.InfoText = 'Pesquisa R'#225'pida'
              FindPanel.Position = fppBottom
              FindPanel.ShowClearButton = False
              FindPanel.ShowCloseButton = False
              FindPanel.ShowFindButton = False
              DataController.DataSource = DMControleVersao.dsLISTA_CONTROLE_VERSAO
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'CTR_ID'
                  Column = cxgrdCadastroDBTableView1CTR_STATUS
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Preview.Visible = True
              object cxgrdCadastroDBTableView1CTR_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'CTR_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMBase.ilCirculosStatus
                Properties.ImmediatePost = True
                Properties.Items = <
                  item
                    Description = 'PENDENTE'
                    ImageIndex = 0
                    Value = 'P'
                  end
                  item
                    Description = 'ATUALIZADO'
                    ImageIndex = 1
                    Value = 'A'
                  end
                  item
                    Description = 'ATUALIZADO COM ERROS'
                    ImageIndex = 2
                    Value = 'E'
                  end>
                Properties.ShowDescriptions = False
                Width = 44
              end
              object cxgrdCadastroDBTableView1CTR_ID: TcxGridDBColumn
                DataBinding.FieldName = 'CTR_ID'
                Options.Editing = False
                Width = 58
              end
              object cxgrdCadastroDBTableView1CTR_VERSAO: TcxGridDBColumn
                DataBinding.FieldName = 'CTR_VERSAO'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 95
              end
              object cxgrdCadastroDBTableView1CTR_ACAO: TcxGridDBColumn
                DataBinding.FieldName = 'CTR_ACAO'
                Options.Editing = False
                Width = 65
              end
              object cxgrdCadastroDBTableView1CTR_DT_ATUALIZACAO: TcxGridDBColumn
                DataBinding.FieldName = 'CTR_DT_ATUALIZACAO'
                Options.Editing = False
                Width = 128
              end
            end
            object cxgrdCadastroLevel1: TcxGridLevel
              GridView = cxgrdCadastroDBTableView1
            end
          end
          object ActionToolBar1: TActionToolBar
            Left = 2
            Top = 451
            Width = 424
            Height = 26
            ActionManager = actmgrLegenda
            Align = alBottom
            Caption = 'ActionToolBar1'
            Color = clMenuBar
            ColorMap.DisabledFontColor = 7171437
            ColorMap.HighlightColor = clWhite
            ColorMap.BtnSelectedFont = clBlack
            ColorMap.UnusedColor = clWhite
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            Spacing = 0
          end
        end
        object pnlMensagens: TPanel
          Left = 436
          Top = 2
          Width = 648
          Height = 479
          Align = alClient
          BevelOuter = bvNone
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 1
          object grpProgresso: TGroupBox
            AlignWithMargins = True
            Left = 3
            Top = 251
            Width = 642
            Height = 115
            Margins.Top = 0
            Align = alBottom
            Caption = 'Progresso'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object dbmmoCTR_LOG: TcxDBMemo
              Left = 2
              Top = 15
              Align = alClient
              DataBinding.DataField = 'CTR_LOG'
              DataBinding.DataSource = DMControleVersao.dsLISTA_CONTROLE_VERSAO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ScrollBars = ssVertical
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 98
              Width = 638
            end
          end
          object grpErros: TGroupBox
            AlignWithMargins = True
            Left = 3
            Top = 369
            Width = 642
            Height = 107
            Margins.Top = 0
            Align = alBottom
            Caption = 'Erros'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object dbmmoCTR_ERROS: TcxDBMemo
              Left = 2
              Top = 15
              Align = alClient
              DataBinding.DataField = 'CTR_ERROS'
              DataBinding.DataSource = DMControleVersao.dsLISTA_CONTROLE_VERSAO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ScrollBars = ssVertical
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 90
              Width = 638
            end
          end
          object grpScript: TGroupBox
            AlignWithMargins = True
            Left = 3
            Top = 0
            Width = 642
            Height = 248
            Margins.Top = 0
            Align = alClient
            Caption = 'Script'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object dbmmoCTR_SCRIPT: TcxDBMemo
              Left = 2
              Top = 15
              Align = alClient
              DataBinding.DataField = 'CTR_SCRIPT'
              DataBinding.DataSource = DMControleVersao.dsLISTA_CONTROLE_VERSAO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ScrollBars = ssVertical
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 231
              Width = 638
            end
          end
        end
      end
    end
    object tsLog: TTabSheet
      Caption = 'Log'
      ImageIndex = 1
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 1086
        Height = 483
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Padding.Left = 3
        Padding.Top = 3
        Padding.Right = 3
        Padding.Bottom = 3
        ParentBackground = False
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        object mmoLog: TcxMemo
          Left = 5
          Top = 5
          Align = alClient
          TabOrder = 0
          Height = 473
          Width = 1076
        end
      end
    end
    object tsConsoleGet: TTabSheet
      Caption = 'Console Get'
      ImageIndex = 10
      object Panel9: TPanel
        Left = 0
        Top = 0
        Width = 1086
        Height = 483
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Padding.Left = 3
        Padding.Top = 3
        Padding.Right = 3
        Padding.Bottom = 3
        ParentBackground = False
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        object mmoConsoleGet: TcxMemo
          Left = 5
          Top = 5
          Align = alClient
          TabOrder = 0
          Height = 473
          Width = 1076
        end
      end
    end
    object tsConsoleLockUpdate: TTabSheet
      Caption = 'Console Lock Update'
      ImageIndex = 2
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 1086
        Height = 483
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Padding.Left = 3
        Padding.Top = 3
        Padding.Right = 3
        Padding.Bottom = 3
        ParentBackground = False
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        object mmoConsoleLockUpdate: TcxMemo
          Left = 5
          Top = 5
          Align = alClient
          TabOrder = 0
          Height = 473
          Width = 1076
        end
      end
    end
    object tsConsolePut: TTabSheet
      Caption = 'Console Put'
      ImageIndex = 8
      object Panel8: TPanel
        Left = 0
        Top = 0
        Width = 1086
        Height = 483
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Padding.Left = 3
        Padding.Top = 3
        Padding.Right = 3
        Padding.Bottom = 3
        ParentBackground = False
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        object mmoConsolePut: TcxMemo
          Left = 5
          Top = 5
          Align = alClient
          TabOrder = 0
          Height = 473
          Width = 1076
        end
      end
    end
    object tsError: TTabSheet
      Caption = 'Error'
      ImageIndex = 3
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 1086
        Height = 483
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Padding.Left = 3
        Padding.Top = 3
        Padding.Right = 3
        Padding.Bottom = 3
        ParentBackground = False
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        object mmoError: TcxMemo
          Left = 5
          Top = 5
          Align = alClient
          TabOrder = 0
          Height = 473
          Width = 1076
        end
      end
    end
    object tsGetText: TTabSheet
      Caption = 'Get Text'
      ImageIndex = 4
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 1086
        Height = 483
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Padding.Left = 3
        Padding.Top = 3
        Padding.Right = 3
        Padding.Bottom = 3
        ParentBackground = False
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        object mmoGetText: TcxMemo
          Left = 5
          Top = 5
          Align = alClient
          TabOrder = 0
          Height = 473
          Width = 1076
        end
      end
    end
    object tsHostCommand: TTabSheet
      Caption = 'Host Command'
      ImageIndex = 5
      object Panel5: TPanel
        Left = 0
        Top = 0
        Width = 1086
        Height = 483
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Padding.Left = 3
        Padding.Top = 3
        Padding.Right = 3
        Padding.Bottom = 3
        ParentBackground = False
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        object mmoHostCommand: TcxMemo
          Left = 5
          Top = 5
          Align = alClient
          TabOrder = 0
          Height = 473
          Width = 1076
        end
      end
    end
    object tsReleaseText: TTabSheet
      Caption = 'Release Text'
      ImageIndex = 6
      object Panel6: TPanel
        Left = 0
        Top = 0
        Width = 1086
        Height = 483
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Padding.Left = 3
        Padding.Top = 3
        Padding.Right = 3
        Padding.Bottom = 3
        ParentBackground = False
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        object mmoRealeaseText: TcxMemo
          Left = 5
          Top = 5
          Align = alClient
          TabOrder = 0
          Height = 473
          Width = 1076
        end
      end
    end
    object tsSpoolPut: TTabSheet
      Caption = 'Spool Put'
      ImageIndex = 7
      object Panel7: TPanel
        Left = 0
        Top = 0
        Width = 1086
        Height = 483
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Padding.Left = 3
        Padding.Top = 3
        Padding.Right = 3
        Padding.Bottom = 3
        ParentBackground = False
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        object mmoSpoolPut: TcxMemo
          Left = 5
          Top = 5
          Align = alClient
          TabOrder = 0
          Height = 473
          Width = 1076
        end
      end
    end
    object tsScript: TTabSheet
      Caption = 'Script'
      ImageIndex = 9
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
    end
  end
  object pnlControles: TPanel
    Left = 0
    Top = 511
    Width = 1094
    Height = 34
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    ShowCaption = False
    TabOrder = 1
    object btnAtualizar: TcxButton
      Left = 2
      Top = 2
      Width = 167
      Height = 30
      Align = alLeft
      Caption = 'Atualizar [F4]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = 'UserSkin'
      OptionsImage.Glyph.Data = {
        36100000424D3610000000000000360000002800000020000000200000000100
        2000000000000010000000000000000000000000000000000000000000000000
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
        0000000000001D140C284F38216E795532A79A6D40D5B07C4AF4B07C4AF49A6D
        40D5795532A74F38216E1D140C28000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000000000130E
        081B5C4127809E7042DBB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFF9E7042DB5C412780130E081B00000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000000000002D20133E815B
        36B3B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFF815B36B3281C1137000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000002D20133E8D643BC4B882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFFA47445E3140E081C000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000130E081B815B36B3B8824DFFB882
        4DFFB8824DFFB8824DFF92673DCB5C41267F2D20133F0D0905120D0905122D20
        133F5C41267F92673DCBB8824DFFA47445E31A120B24000000003827174D0000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000005C412780B8824DFFB8824DFFB882
        4DFFB8824DFF6E4D2E981B130B25000000000000000000000000000000000000
        0000000000001B130B25614529871A120B24000000003827174DB8824DFF3827
        174D000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000001D140C289E7042DBB8824DFFB8824DFFB882
        4DFF6E4D2E980806030B00000000000000000000000000000000000000000000
        0000000000000000000004030206000000003827174DB8824DFFB8824DFFB882
        4DFF3827174D0203020400000000000000000000000000000000000000000000
        00000000000000000000000000004F38216EB8824DFFB8824DFFB8824DFF9267
        3DCB1B130B250000000000000000000000000000000000000000000000000000
        00000000000000000000000000003827174DB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFF3827174D0C0E0A15000000000000000000000000000000000000
        0000000000000000000000000000795532A7B8824DFFB8824DFFB8824DFF5C41
        267F000000000000000000000000000000000000000000000000000000000000
        000000000000000000003827174DB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFF3827174D000000000000000000000000000000000000
        00000000000000000000000000009A6D40D5B8824DFFB8824DFFB8824DFF2D20
        133F000000000000000000000000000000000000000000000000000000000000
        0000000000003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFF3827174D00000000000000003827174DB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174D00000000000000000000
        00003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174D00000000000000003827
        174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFF3827174D0000000000000000000000003827
        174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174D000000000000
        00003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFF3827174D000000000000000000000000000000000000
        0000000000000000000000000000000000002D20133FB8824DFFB8824DFFB882
        4DFF9A6D40D50000000000000000000000000000000000000000000000000000
        0000000000003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFF3827174D00000000000000000000000000000000000000000000
        0000000000000000000000000000000000005C41267FB8824DFFB8824DFFB882
        4DFF795532A70000000000000000000000000000000000000000000000000000
        0000000000000C0E0A153827174DB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFF3827174D0000000000000000000000000000000000000000000000000000
        00000000000000000000000000001B130B2592673DCBB8824DFFB8824DFFB882
        4DFF4F38216E0000000000000000000000000000000000000000000000000000
        00000000000000000000020302043827174DB8824DFFB8824DFFB8824DFF3827
        174D000000000403020500000000000000000000000000000000000000000000
        000000000000000000000806030B6E4D2E98B8824DFFB8824DFFB8824DFF9E70
        42DB1D140C280000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000003827174DB8824DFF3827174D0000
        000017100A20604428851B130B25000000000000000000000000000000000000
        0000000000001B130B256E4D2E98B8824DFFB8824DFFB8824DFFB8824DFF5C41
        2780000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000003827174D000000001710
        0A20A17243DFB8824DFF92673DCB5C41267F2D20133F0D0905120D0905122D20
        133F5C41267F92673DCBB8824DFFB8824DFFB8824DFFB8824DFF815B36B3130E
        081B000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000120D0819A172
        43DFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF8D643BC42D20133E0000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000271C1036815B
        36B3B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFF815B36B32D20133E000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000000000130E
        081B5C4127809E7042DBB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFF9E7042DB5C412780130E081B00000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000001D140C284F38216E795532A79A6D40D5B07C4AF4B07C4AF49A6D
        40D5795532A74F38216E1D140C28000000000000000000000000000000000000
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
        0000000000000000000000000000000000000000000000000000}
      TabOrder = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnAtualizarClick
    end
    object btnSair: TcxButton
      Left = 909
      Top = 2
      Width = 183
      Height = 30
      Align = alRight
      Caption = 'Sair [ESC]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = 'UserSkin'
      OptionsImage.Glyph.Data = {
        36090000424D3609000000000000360000002800000018000000180000000100
        2000000000000009000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        001B15152F58333353803333538015152F580000001B00000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000001A1B3252505388AA898D
        C6DDB8BCE7F3D6D9F3FAD5D8F3FAB6BAE6F3868CC6DD4F5288AA1A1B32520000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000F0F203E3D429CCE5E67E6FF7F89FAFFB0B6
        FAFFD2D4F2FFE0DFECFFDFDFECFFD1D3F1FFAFB5F8FF7C87F9FF5A63E5FF3C41
        9CCF0F0F203E0000000000000000000000000000000000000000000000000000
        0000000000000000000014153E6D2930C0FF202CDDFF656DE6FFC6C6E3FFEBE5
        DDFFF3ECDBFFF3ECD9FFF3ECD9FFF4EDDBFFECE7DDFFCBC9E2FF6A72E5FF1D28
        DCFF272DBEFF13153E6D00000000000000000000000000000000000000000000
        0000000000001112396B1319ACFF0000BEFF7174D7FFF4EFE3FFFFFEE3FFEAE5
        DBFFC3C2D7FFB2B3D8FFB1B2D8FFC0C0D7FFE6E2DAFFFFFEE3FFF8F3E3FF7F82
        D8FF0000BDFF1318ABFF1112396B000000000000000000000000000000000000
        000008081A3A131796FF0000A1FF6567C8FFFFFFECFFFFFEE9FFA4A5D4FF515A
        D9FF4C57E8FF5561EEFF5560EEFF4B56E8FF4C55D9FF9799D3FFFEFAE8FFFFFF
        EDFF7A7BCCFF0000A0FF131696FF08081B3B0000000000000000000000000000
        000212136BD600018AFF2B2EA8FFFAF8F0FFFFFFF1FF7274C9FF0610CAFF222D
        DAFF323DDDFF3842DFFF3842DFFF323CDCFF232DD9FF030DCAFF5F62C5FFFFFD
        EFFFFFFFF4FF3D40ADFF000088FF12136BD60000000200000000000000000707
        214F070878FF00007BFFB2B1D4FFFFFFFFFF9C9CCFFF0000AAFF040CBCFF0D16
        C4FF141DCAFF1821CDFF1820CDFF141CCAFF0D15C3FF040CBBFF0000AAFF8586
        C8FFFFFFFFFFC8C7DDFF00007CFF060777FF0707214F00000000000000000607
        45AD000067FF1C1D85FFFCFBF9FFF6F5F4FF191CA0FF0000A0FF0006AAFF0007
        B0FF0109B5FF030AB8FF030AB8FF0109B5FF0007B0FF0005AAFF0001A1FF0B0E
        99FFEAE9EDFFFFFFFDFF2F2F8DFF000065FF060745AD000000000000081B1111
        5DE010106CFF6868A5FFFFFFFFFFB8B8D7FF00007FFF000295FF00059FFF0005
        A7FF0005ACFF0005AFFF0005AFFF0005ADFF0005A8FF0005A0FF000396FF0000
        7EFFA1A1CBFFFFFFFFFF7D7DB0FF0E0E6AFF12125EE00000071A0303225D2222
        70F41C1C72FF9292BAFFFFFFFFFFA3A3CCFF0E0E85FF010393FF00009BFF0000
        A4FF0000ABFF0002AEFF0002AEFF0000ACFF0000A6FF00009EFF000296FF0D0D
        88FF8E8EC2FFFFFFFFFFA5A6C6FF1B1B71FF222270F40303235D070732822727
        75FA222274FF9594B9FFFFFFFFFFB0B0D3FF3E3FA4FF494AB4FF3536B5FF1E1E
        B4FF0E0FB4FF0506B5FF0406B5FF0D0EB6FF1C1DB6FF3333B7FF4748B6FF3E3F
        A8FF9E9FCCFFFFFFFFFFA7A7C5FF212173FF272775FA07073282080833822D2D
        79FA2E2E7DFF8383B0FFFFFFFFFFCBCBE1FF4A4BADFF5F60C1FF6869CDFF6C6D
        D4FF6869D6FF6566D7FF6566D7FF6868D7FF6C6CD5FF6869CFFF5F60C4FF4748
        B0FFBCBBDCFFFFFFFFFF9594BCFF2B2B7FFF2D2D79FA080833820404235D3333
        7AF43D3E8DFF6262A4FFFCFBF7FFF5F4F4FF6F6FC5FF6666CBFF7171D5FF7575
        DBFF7575DDFFD9D8EFFFD9D8EFFF7575DEFF7575DDFF7071D7FF6868CFFF6565
        C6FFECEBF0FFFFFFFAFF6E6EAEFF3A3A91FF32327DF40404235D0000061B3434
        77E04C4C9CFF4C4CA6FFCDCBDBFFFFFFF9FFBEBDE3FF6C6CD8FF8080E1FF8484
        E6FF8A8AE6FFF2F0EFFFF2F0EFFF8A89E7FF8484E8FF8080E4FF6B6BDCFFB1B0
        E3FFFFFFF7FFDAD9E2FF5050ADFF4B4BA2FF33337BE00000061A000000002929
        5FAD5656A9FF5858B8FF8282C6FFF8F5EAFFFCF8EEFFAFAEE8FF8686EDFF9494
        F0FF9999EFFFEBE8EAFFEBE8EAFF9999EFFF9494F1FF8586EFFFA6A5E9FFF8F5
        EDFFFCFAECFF8D8CCCFF5656BFFF5555B1FF2A2A62AD00000000000000000F0F
        274F5E5EB2FF6969C7FF6B6CD3FFADACD5FFFAF5E5FFF7F3E8FFC1BFECFFA0A0
        F8FFA8A8F4FFE9E5E5FFE8E5E5FFA8A8F5FF9FA0F9FFBBBAEEFFF5F1E7FFFCF8
        E5FFB7B5D7FF6A6BD8FF6868CEFF5E5EB9FF0F0F284F00000000000000000000
        00024E4E91D67676D4FF7F7FDFFF8484E7FFB6B4D8FFECE8D9FFF6F1DCFFBDBC
        EFFFB4B5FAFFE6E1DFFFE6E1DFFFB4B4FAFFBBBBF0FFF6F0DDFFEFEADAFFBCBA
        D8FF8384E9FF7D7DE5FF7575DBFF505095D60000000200000000000000000000
        00000E0E1D3A7E7ECDFF8A8AEAFF9696EFFF9D9DF5FFB2B1E3FFC6C3D6FFC1C1
        F3FFC6C6FCFFE3DEDAFFE3DEDAFFC5C5FCFFC1C0F2FFC8C4D5FFB4B2E1FF9B9B
        F6FF9595F3FF8888EEFF7F7FD2FF0F0F1E3B0000000000000000000000000000
        0000000000002A2A446B9898E2FFA1A1F7FFACACF8FFB8B8FEFFC1C1FFFFCFCF
        FFFFD3D3FAFFE1DBD5FFE1DBD5FFD3D3FAFFCECEFFFFBFC0FFFFB6B7FFFFABAB
        FAFF9F9FF9FF9898E5FF2B2B456B000000000000000000000000000000000000
        000000000000000000003030486DA8A8E5FFBCBCFEFFC3C3FEFFCFCFFEFFDADA
        FFFFDEDFFCFFD8D2CAFFD8D2CAFFDEDEFCFFD9D9FFFFCECEFEFFC1C1FEFFBABA
        FFFFA8A8E7FF3232496D00000000000000000000000000000000000000000000
        00000000000000000000000000001616233F8787AECFCACAF5FFDEDEFFFFE7E7
        FFFFEFEFFFFFE0DFE6FFE0DEE6FFEEEFFFFFE6E6FFFFDDDDFFFFC9C9F5FF8888
        AFCF1717243F0000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000002727365275758DAAB1B1
        C8DDD5D5E7F3E8E9F6FAE8E8F6FAD4D4E7F3B1B1C9DD75758DAA272736520000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        011C1A1A335A3A3A56803A3A56801B1B345A0000011C00000000000000000000
        0000000000000000000000000000000000000000000000000000}
      OptionsImage.Spacing = 6
      TabOrder = 1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnSairClick
    end
  end
  object actmgrLegenda: TActionManager
    ActionBars = <
      item
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = actAtualizado
                Caption = '&Atualizado'
                ImageIndex = 1
              end
              item
                Action = actAtualizadoComErro
                Caption = 'A&tualizado com erros'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actAtualizado
            Caption = '&Atualizado'
            ImageIndex = 1
          end
          item
            Action = actAtualizadoComErro
            Caption = 'A&tualizado com erros'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = actAtualizado
                Caption = '&Atualizado'
                ImageIndex = 1
              end
              item
                Action = actAtualizadoComErro
                Caption = 'A&tualizado com erros'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actAtualizado
            Caption = '&Atualizado'
            ImageIndex = 1
          end
          item
            Action = actAtualizadoComErro
            Caption = 'A&tualizado com erros'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAtualizado
            Caption = '&Atualizado'
            ImageIndex = 1
          end
          item
            Action = actAtualizadoComErro
            Caption = 'A&tualizado com erros'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actDesatualizado
            Caption = '&Desatualizado'
            ImageIndex = 0
          end
          item
            Action = actAtualizado
            Caption = '&Atualizado'
            ImageIndex = 1
          end
          item
            Action = actAtualizadoComErro
            Caption = 'A&tualizado com erros'
            ImageIndex = 2
          end>
        ActionBar = ActionToolBar1
      end>
    Images = DMBase.ilCirculosStatus
    Left = 200
    Top = 288
    StyleName = 'Platform Default'
    object actAtualizado: TAction
      Category = 'Legenda'
      Caption = 'Atualizado'
      ImageIndex = 1
      OnExecute = actAtualizadoExecute
    end
    object actAtualizadoComErro: TAction
      Category = 'Legenda'
      Caption = 'Atualizado com erros'
      ImageIndex = 2
      OnExecute = actAtualizadoComErroExecute
    end
    object actDesatualizado: TAction
      Category = 'Legenda'
      Caption = 'Desatualizado'
      ImageIndex = 0
      OnExecute = actDesatualizadoExecute
    end
  end
  object cxstylrpstryCores: TcxStyleRepository
    Left = 328
    Top = 240
    PixelsPerInch = 96
    object cxstylCor1: TcxStyle
      AssignedValues = [svColor]
      Color = clWindow
    end
    object cxstylCor2: TcxStyle
      AssignedValues = [svColor]
      Color = clGradientInactiveCaption
    end
    object cxstylCor3: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clCream
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
end
