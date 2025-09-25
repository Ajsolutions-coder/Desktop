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
  Position = poMainFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pgcControle: TPageControl
    Left = 0
    Top = 0
    Width = 1094
    Height = 511
    ActivePage = tsVersao
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 1090
    ExplicitHeight = 510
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
        ExplicitWidth = 1082
        ExplicitHeight = 482
        object grpVersões: TGroupBox
          AlignWithMargins = True
          Left = 5
          Top = 2
          Width = 440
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
          ExplicitHeight = 475
          object cxgrdCadastro: TcxGrid
            Left = 2
            Top = 15
            Width = 436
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
            ExplicitHeight = 432
            object cxgrdCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              FindPanel.InfoText = 'Pesquisa R'#225'pida'
              FindPanel.Position = fppBottom
              FindPanel.ShowClearButton = False
              FindPanel.ShowCloseButton = False
              FindPanel.ShowFindButton = False
              ScrollbarAnnotations.CustomAnnotations = <>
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
                Width = 78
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
            Top = 448
            Width = 436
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
            ExplicitTop = 447
          end
        end
        object pnlMensagens: TPanel
          Left = 448
          Top = 2
          Width = 636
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
          ExplicitWidth = 632
          ExplicitHeight = 478
          object grpProgresso: TGroupBox
            AlignWithMargins = True
            Left = 3
            Top = 251
            Width = 630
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
            ExplicitTop = 250
            ExplicitWidth = 626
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
              ExplicitWidth = 622
              Height = 98
              Width = 626
            end
          end
          object grpErros: TGroupBox
            AlignWithMargins = True
            Left = 3
            Top = 369
            Width = 630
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
            ExplicitTop = 368
            ExplicitWidth = 626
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
              ExplicitWidth = 622
              Height = 90
              Width = 626
            end
          end
          object grpScript: TGroupBox
            AlignWithMargins = True
            Left = 3
            Top = 0
            Width = 630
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
            ExplicitWidth = 626
            ExplicitHeight = 247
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
              ExplicitWidth = 622
              ExplicitHeight = 230
              Height = 231
              Width = 626
            end
          end
        end
      end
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
    ExplicitTop = 510
    ExplicitWidth = 1090
    object btnAtualizar: TcxButton
      Left = 2
      Top = 2
      Width = 167
      Height = 30
      Align = alLeft
      Caption = 'Atualizar [F4]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = 'UserSkin'
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D361000000000000036000000280000002000000020000000010020000000
        000000000000C40E0000C40E0000000000000000000000000000000000000000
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
        00001D140C284F38216E795532A79A6D40D5B07C4AF4B07C4AF49A6D40D57955
        32A74F38216E1D140C2800000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000130E081B5C41
        27809E7042DBB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFF9E7042DB5C412780130E081B0000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000002D20133E815B36B3B882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFF815B36B3281C113700000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000002D20133E8D643BC4B8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFFA47445E3140E081C00000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000130E081B815B36B3B8824DFFB8824DFFB882
        4DFFB8824DFF92673DCB5C41267F2D20133F0D0905120D0905122D20133F5C41
        267F92673DCBB8824DFFA47445E31A120B24000000003827174D000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000005C412780B8824DFFB8824DFFB8824DFFB882
        4DFF6E4D2E981B130B2500000000000000000000000000000000000000000000
        00001B130B25614529871A120B24000000003827174DB8824DFF3827174D0000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000001D140C289E7042DBB8824DFFB8824DFFB8824DFF6E4D
        2E980806030B0000000000000000000000000000000000000000000000000000
        00000000000004030206000000003827174DB8824DFFB8824DFFB8824DFF3827
        174D020302040000000000000000000000000000000000000000000000000000
        000000000000000000004F38216EB8824DFFB8824DFFB8824DFF92673DCB1B13
        0B25000000000000000000000000000000000000000000000000000000000000
        000000000000000000003827174DB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFF3827174D0C0E0A1500000000000000000000000000000000000000000000
        00000000000000000000795532A7B8824DFFB8824DFFB8824DFF5C41267F0000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFF3827174D00000000000000000000000000000000000000000000
        000000000000000000009A6D40D5B8824DFFB8824DFFB8824DFF2D20133F0000
        0000000000000000000000000000000000000000000000000000000000000000
        00003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFF3827174D00000000000000003827174DB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFF3827174D0000000000000000000000003827
        174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFF3827174D00000000000000003827174DB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFF3827174D0000000000000000000000003827174DB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174D00000000000000003827
        174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFF3827174D00000000000000000000000000000000000000000000
        00000000000000000000000000002D20133FB8824DFFB8824DFFB8824DFF9A6D
        40D5000000000000000000000000000000000000000000000000000000000000
        00003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFF3827174D0000000000000000000000000000000000000000000000000000
        00000000000000000000000000005C41267FB8824DFFB8824DFFB8824DFF7955
        32A7000000000000000000000000000000000000000000000000000000000000
        00000C0E0A153827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF3827
        174D000000000000000000000000000000000000000000000000000000000000
        000000000000000000001B130B2592673DCBB8824DFFB8824DFFB8824DFF4F38
        216E000000000000000000000000000000000000000000000000000000000000
        000000000000020302043827174DB8824DFFB8824DFFB8824DFF3827174D0000
        0000040302050000000000000000000000000000000000000000000000000000
        0000000000000806030B6E4D2E98B8824DFFB8824DFFB8824DFF9E7042DB1D14
        0C28000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000003827174DB8824DFF3827174D000000001710
        0A20604428851B130B2500000000000000000000000000000000000000000000
        00001B130B256E4D2E98B8824DFFB8824DFFB8824DFFB8824DFF5C4127800000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000003827174D0000000017100A20A172
        43DFB8824DFF92673DCB5C41267F2D20133F0D0905120D0905122D20133F5C41
        267F92673DCBB8824DFFB8824DFFB8824DFFB8824DFF815B36B3130E081B0000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000120D0819A17243DFB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFF8D643BC42D20133E000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000271C1036815B36B3B882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFF815B36B32D20133E00000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000130E081B5C41
        27809E7042DBB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFF9E7042DB5C412780130E081B0000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00001D140C284F38216E795532A79A6D40D5B07C4AF4B07C4AF49A6D40D57955
        32A74F38216E1D140C2800000000000000000000000000000000000000000000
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
        00000000000000000000000000000000000000000000}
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
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360900000000000036000000280000001800000018000000010020000000
        000000000000C40E0000C40E0000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000000000000000001B1515
        2F58333353803333538015152F580000001B0000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000001A1B3252505388AA898DC6DDB8BC
        E7F3D6D9F3FAD5D8F3FAB6BAE6F3868CC6DD4F5288AA1A1B3252000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000F0F203E3D429CCE5E67E6FF7F89FAFFB0B6FAFFD2D4
        F2FFE0DFECFFDFDFECFFD1D3F1FFAFB5F8FF7C87F9FF5A63E5FF3C419CCF0F0F
        203E000000000000000000000000000000000000000000000000000000000000
        00000000000014153E6D2930C0FF202CDDFF656DE6FFC6C6E3FFEBE5DDFFF3EC
        DBFFF3ECD9FFF3ECD9FFF4EDDBFFECE7DDFFCBC9E2FF6A72E5FF1D28DCFF272D
        BEFF13153E6D0000000000000000000000000000000000000000000000000000
        00001112396B1319ACFF0000BEFF7174D7FFF4EFE3FFFFFEE3FFEAE5DBFFC3C2
        D7FFB2B3D8FFB1B2D8FFC0C0D7FFE6E2DAFFFFFEE3FFF8F3E3FF7F82D8FF0000
        BDFF1318ABFF1112396B00000000000000000000000000000000000000000808
        1A3A131796FF0000A1FF6567C8FFFFFFECFFFFFEE9FFA4A5D4FF515AD9FF4C57
        E8FF5561EEFF5560EEFF4B56E8FF4C55D9FF9799D3FFFEFAE8FFFFFFEDFF7A7B
        CCFF0000A0FF131696FF08081B3B000000000000000000000000000000021213
        6BD600018AFF2B2EA8FFFAF8F0FFFFFFF1FF7274C9FF0610CAFF222DDAFF323D
        DDFF3842DFFF3842DFFF323CDCFF232DD9FF030DCAFF5F62C5FFFFFDEFFFFFFF
        F4FF3D40ADFF000088FF12136BD60000000200000000000000000707214F0708
        78FF00007BFFB2B1D4FFFFFFFFFF9C9CCFFF0000AAFF040CBCFF0D16C4FF141D
        CAFF1821CDFF1820CDFF141CCAFF0D15C3FF040CBBFF0000AAFF8586C8FFFFFF
        FFFFC8C7DDFF00007CFF060777FF0707214F0000000000000000060745AD0000
        67FF1C1D85FFFCFBF9FFF6F5F4FF191CA0FF0000A0FF0006AAFF0007B0FF0109
        B5FF030AB8FF030AB8FF0109B5FF0007B0FF0005AAFF0001A1FF0B0E99FFEAE9
        EDFFFFFFFDFF2F2F8DFF000065FF060745AD000000000000081B11115DE01010
        6CFF6868A5FFFFFFFFFFB8B8D7FF00007FFF000295FF00059FFF0005A7FF0005
        ACFF0005AFFF0005AFFF0005ADFF0005A8FF0005A0FF000396FF00007EFFA1A1
        CBFFFFFFFFFF7D7DB0FF0E0E6AFF12125EE00000071A0303225D222270F41C1C
        72FF9292BAFFFFFFFFFFA3A3CCFF0E0E85FF010393FF00009BFF0000A4FF0000
        ABFF0002AEFF0002AEFF0000ACFF0000A6FF00009EFF000296FF0D0D88FF8E8E
        C2FFFFFFFFFFA5A6C6FF1B1B71FF222270F40303235D07073282272775FA2222
        74FF9594B9FFFFFFFFFFB0B0D3FF3E3FA4FF494AB4FF3536B5FF1E1EB4FF0E0F
        B4FF0506B5FF0406B5FF0D0EB6FF1C1DB6FF3333B7FF4748B6FF3E3FA8FF9E9F
        CCFFFFFFFFFFA7A7C5FF212173FF272775FA07073282080833822D2D79FA2E2E
        7DFF8383B0FFFFFFFFFFCBCBE1FF4A4BADFF5F60C1FF6869CDFF6C6DD4FF6869
        D6FF6566D7FF6566D7FF6868D7FF6C6CD5FF6869CFFF5F60C4FF4748B0FFBCBB
        DCFFFFFFFFFF9594BCFF2B2B7FFF2D2D79FA080833820404235D33337AF43D3E
        8DFF6262A4FFFCFBF7FFF5F4F4FF6F6FC5FF6666CBFF7171D5FF7575DBFF7575
        DDFFD9D8EFFFD9D8EFFF7575DEFF7575DDFF7071D7FF6868CFFF6565C6FFECEB
        F0FFFFFFFAFF6E6EAEFF3A3A91FF32327DF40404235D0000061B343477E04C4C
        9CFF4C4CA6FFCDCBDBFFFFFFF9FFBEBDE3FF6C6CD8FF8080E1FF8484E6FF8A8A
        E6FFF2F0EFFFF2F0EFFF8A89E7FF8484E8FF8080E4FF6B6BDCFFB1B0E3FFFFFF
        F7FFDAD9E2FF5050ADFF4B4BA2FF33337BE00000061A0000000029295FAD5656
        A9FF5858B8FF8282C6FFF8F5EAFFFCF8EEFFAFAEE8FF8686EDFF9494F0FF9999
        EFFFEBE8EAFFEBE8EAFF9999EFFF9494F1FF8586EFFFA6A5E9FFF8F5EDFFFCFA
        ECFF8D8CCCFF5656BFFF5555B1FF2A2A62AD00000000000000000F0F274F5E5E
        B2FF6969C7FF6B6CD3FFADACD5FFFAF5E5FFF7F3E8FFC1BFECFFA0A0F8FFA8A8
        F4FFE9E5E5FFE8E5E5FFA8A8F5FF9FA0F9FFBBBAEEFFF5F1E7FFFCF8E5FFB7B5
        D7FF6A6BD8FF6868CEFF5E5EB9FF0F0F284F0000000000000000000000024E4E
        91D67676D4FF7F7FDFFF8484E7FFB6B4D8FFECE8D9FFF6F1DCFFBDBCEFFFB4B5
        FAFFE6E1DFFFE6E1DFFFB4B4FAFFBBBBF0FFF6F0DDFFEFEADAFFBCBAD8FF8384
        E9FF7D7DE5FF7575DBFF505095D6000000020000000000000000000000000E0E
        1D3A7E7ECDFF8A8AEAFF9696EFFF9D9DF5FFB2B1E3FFC6C3D6FFC1C1F3FFC6C6
        FCFFE3DEDAFFE3DEDAFFC5C5FCFFC1C0F2FFC8C4D5FFB4B2E1FF9B9BF6FF9595
        F3FF8888EEFF7F7FD2FF0F0F1E3B000000000000000000000000000000000000
        00002A2A446B9898E2FFA1A1F7FFACACF8FFB8B8FEFFC1C1FFFFCFCFFFFFD3D3
        FAFFE1DBD5FFE1DBD5FFD3D3FAFFCECEFFFFBFC0FFFFB6B7FFFFABABFAFF9F9F
        F9FF9898E5FF2B2B456B00000000000000000000000000000000000000000000
        0000000000003030486DA8A8E5FFBCBCFEFFC3C3FEFFCFCFFEFFDADAFFFFDEDF
        FCFFD8D2CAFFD8D2CAFFDEDEFCFFD9D9FFFFCECEFEFFC1C1FEFFBABAFFFFA8A8
        E7FF3232496D0000000000000000000000000000000000000000000000000000
        000000000000000000001616233F8787AECFCACAF5FFDEDEFFFFE7E7FFFFEFEF
        FFFFE0DFE6FFE0DEE6FFEEEFFFFFE6E6FFFFDDDDFFFFC9C9F5FF8888AFCF1717
        243F000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000002727365275758DAAB1B1C8DDD5D5
        E7F3E8E9F6FAE8E8F6FAD4D4E7F3B1B1C9DD75758DAA27273652000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000000000000000011C1A1A
        335A3A3A56803A3A56801B1B345A0000011C0000000000000000000000000000
        00000000000000000000000000000000000000000000}
      OptionsImage.Spacing = 6
      TabOrder = 1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnSairClick
      ExplicitLeft = 905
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
