object FrmPrincipal: TFrmPrincipal
  Left = 0
  Top = 0
  BorderIcons = [biMinimize, biMaximize]
  Caption = 'Integra'#231#227'o UP - IFood'
  ClientHeight = 749
  ClientWidth = 1370
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object statStatus: TStatusBar
    Left = 0
    Top = 730
    Width = 1370
    Height = 19
    Panels = <
      item
        Width = 500
      end
      item
        Width = 50
      end>
    ExplicitTop = 729
    ExplicitWidth = 1366
  end
  object pgMenu: TPageControl
    Left = 0
    Top = 39
    Width = 1370
    Height = 691
    ActivePage = tbFila
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1366
    ExplicitHeight = 690
    object tbFila: TTabSheet
      Caption = 'Resumo de pedidos'
      ImageIndex = 1
      object GroupBox2: TGroupBox
        AlignWithMargins = True
        Left = 393
        Top = 53
        Width = 966
        Height = 607
        Margins.Top = 0
        Align = alClient
        Caption = 'Pedidos Sistema'
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 962
        ExplicitHeight = 606
        object Panel2: TPanel
          AlignWithMargins = True
          Left = 4
          Top = 570
          Width = 958
          Height = 33
          Align = alBottom
          BevelOuter = bvNone
          Caption = 'pnlTopo'
          ShowCaption = False
          TabOrder = 0
          ExplicitTop = 569
          ExplicitWidth = 954
          object btnCancelar: TcxButton
            Left = 358
            Top = 0
            Width = 120
            Height = 33
            Align = alLeft
            Caption = 'Cancelar'
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 4
            OptionsImage.Images = DMBase.ilControles
            TabOrder = 0
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnCancelarClick
          end
          object btnImprimir: TcxButton
            Left = 478
            Top = 0
            Width = 116
            Height = 33
            Align = alLeft
            Caption = 'Imprimir'
            DropDownMenu = pmImprmir
            Kind = cxbkOfficeDropDown
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 5
            OptionsImage.Images = DMBase.ilControles
            TabOrder = 1
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object btnIniciarPreparacao: TcxButton
            Left = 118
            Top = 0
            Width = 120
            Height = 33
            Align = alLeft
            Caption = 'Status '
            DropDownMenu = pmDelivery
            Kind = cxbkOfficeDropDown
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 78
            OptionsImage.Images = DMBase.ilControles
            OptionsImage.Spacing = 8
            TabOrder = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object btnVisualizarPedido: TcxButton
            Left = 0
            Top = 0
            Width = 118
            Height = 33
            Align = alLeft
            Caption = 'Visualizar'
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 16
            OptionsImage.Images = DMBase.ilControles
            TabOrder = 3
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnVisualizarPedidoClick
          end
          object btnFechar: TcxButton
            Left = 594
            Top = 0
            Width = 122
            Height = 33
            Align = alLeft
            Caption = 'Fechar '
            LookAndFeel.NativeStyle = True
            OptionsImage.Glyph.SourceDPI = 96
            OptionsImage.Glyph.Data = {
              424D361200000000000036000000280000003000000018000000010020000000
              000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
              FF00000445FF000445FF000445FF000445FF000445FF000445FF000445FF0004
              45FF000445FF000445FF000445FF000445FF000445FF000445FF000445FF0004
              45FF000445FF000445FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00868686FF868686FF868686FF868686FF868686FF868686FF868686FF8686
              86FF868686FF868686FF868686FF868686FF868686FF868686FF868686FF8686
              86FF868686FF868686FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00000A4DFF3461A5FF3F70B4FF4B7DC1FF5789CEFF5F91D6FF6396DBFF6396
              DBFF6396DBFF6598DDFF6295DAFF6295DAFF5D90D5FF5688CDFF4C7EC2FF4374
              B8FF3765A9FF000A4DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00878787FF9A9A9AFF9D9D9DFFA0A0A0FFA3A3A3FFA5A5A5FFA7A7A7FFA7A7
              A7FFA7A7A7FFA7A7A7FFA6A6A6FFA6A6A6FFA5A5A5FFA3A3A3FFA1A1A1FF9E9E
              9EFF9B9B9BFF878787FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00001156FF3B6DB1FF4174B8FF4B7EC2FF5689CEFF5E91D6FF6396DBFF6396
              DBFF6396DBFF6598DDFF6295DAFF6295DAFF5D90D5FF5689CEFF4D80C4FF4477
              BBFF3E70B4FF001156FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00888888FF9C9C9CFF9E9E9EFFA0A0A0FFA3A3A3FFA5A5A5FFA7A7A7FFA7A7
              A7FFA7A7A7FFA7A7A7FFA6A6A6FFA6A6A6FFA5A5A5FFA3A3A3FFA1A1A1FF9F9F
              9FFF9D9D9DFF888888FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00001861FF3869AEFF3366A7FF2B5EA2FF2B5EA2FF2B5EA2FF2B5EA2FF2B5E
              A2FF497CCEFF6396DBFF3164A5FF2B5EA2FF2B5EA2FF2B5EA2FF2B5EA2FF2D60
              A4FF3869AEFF001861FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF008A8A8AFF9B9B9BFF9A9A9AFF989898FF989898FF989898FF989898FF9898
              98FFA1A1A1FFA7A7A7FF9A9A9AFF989898FF989898FF989898FF989898FF9999
              99FF9B9B9BFF8A8A8AFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00001F6AFF3A6CB0FF2C5FA3FF2B5EA2FF2B5EA2FF2B5EA2FF2B5EA2FF2B5E
              A2FF4779CAFF6093D8FF295CA0FF2B5EA2FF2B5EA2FF2B5EA2FF2B5EA2FF2E61
              A5FF3A6CB0FF001F6AFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF008B8B8BFF9C9C9CFF999999FF989898FF989898FF989898FF989898FF9898
              98FFA0A0A0FFA6A6A6FF989898FF989898FF989898FF989898FF989898FF9999
              99FF9C9C9CFF8B8B8BFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF0000226DFF3B6DB1FF28579BFF2B5EA2FF2B5EA2FF2B5EA2FF2B5EA2FF2B5E
              A2FF4274C4FF5B8ED4FF255498FF2B5EA2FF2B5EA2FF2B5EA2FF2B5EA2FF2E61
              A5FF3B6DB1FF00226DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF008B8B8BFF9C9C9CFF979797FF989898FF989898FF989898FF989898FF9898
              98FF9F9F9FFFA5A5A5FF969696FF989898FF989898FF989898FF989898FF9999
              99FF9C9C9CFF8B8B8BFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00002470FF3D6FB4FF245195FF2B5EA2FF2B5EA2FF2B5EA2FF2B5EA2FF2B5E
              A2FF3F70BEFF578ACFFF214E92FF2B5EA2FF2B5EA2FF2B5EA2FF2B5EA2FF2E61
              A5FF3D6FB4FF002470FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF008C8C8CFF9D9D9DFF969696FF989898FF989898FF989898FF989898FF9898
              98FF9E9E9EFFA4A4A4FF959595FF989898FF989898FF989898FF989898FF9999
              99FF9D9D9DFF8C8C8CFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00002672FF3E70B5FF1E498EFF2A5CA0FF2B5EA2FF2B5EA2FF2B5EA2FF2B5E
              A2FF3B6BB9FF5285CBFF1D478CFF2A5CA0FF2B5EA2FF2B5EA2FF2B5EA2FF2D60
              A4FF3E70B5FF002672FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF008C8C8CFF9D9D9DFF949494FF989898FF989898FF989898FF989898FF9898
              98FF9D9D9DFFA2A2A2FF949494FF989898FF989898FF989898FF989898FF9999
              99FF9D9D9DFF8C8C8CFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00002875FF4072B7FF183F84FF245196FF2B5EA2FF2B5EA2FF2B5EA2FF2B5E
              A2FF3766B4FF4E81C7FF173D81FF245196FF2B5EA2FF2B5EA2FF2B5EA2FF2D60
              A4FF4072B7FF002875FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF008D8D8DFF9E9E9EFF929292FF969696FF989898FF989898FF989898FF9898
              98FF9C9C9CFFA1A1A1FF919191FF969696FF989898FF989898FF989898FF9999
              99FF9E9E9EFF8D8D8DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00002A78FF4274B9FF133479FF193F84FF224F93FF28599DFF2B5EA2FF2B5E
              A2FF3463AFFF4A7DC2FF113176FF193F84FF224F93FF28599DFF2B5EA2FF2E61
              A5FF4274B9FF002A78FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF008D8D8DFF9E9E9EFF909090FF929292FF959595FF979797FF989898FF9898
              98FF9B9B9BFFA0A0A0FF8F8F8FFF929292FF959595FF979797FF989898FF9999
              99FF9E9E9EFF8D8D8DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00002C7AFF4376BBFF0C296FFF0F3074FF153A7EFF1A4387FF1D488CFF214F
              93FF3261ADFF487BC0FF0B276BFF0F3074FF153A7EFF1A4387FF1D488CFF2451
              96FF4376BBFF002C7AFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF008D8D8DFF9F9F9FFF8D8D8DFF8E8E8EFF919191FF939393FF949494FF9595
              95FF9A9A9AFFA0A0A0FF8D8D8DFF8E8E8EFF919191FF939393FF949494FF9696
              96FF9F9F9FFF8D8D8DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00002E7DFF4578BDFF477ABFFF477ABFFF477ABFFF477ABFFF477ABFFF477A
              BFFF477ABFFF477ABFFF477ABFFF477ABFFF477ABFFF477ABFFF477ABFFF1426
              69FF142669FF002E7DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF008E8E8EFF9F9F9FFFA0A0A0FFA0A0A0FFA0A0A0FFA0A0A0FFA0A0A0FFA0A0
              A0FFA0A0A0FFA0A0A0FFA0A0A0FFA0A0A0FFA0A0A0FFA0A0A0FFA0A0A0FF8D8D
              8DFF8D8D8DFF8E8E8EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00002F7FFF477ABFFF3260ACFF3260ACFF3160ACFF325FABFF325FACFF3160
              ABFF3463AEFF477ABFFF3260ACFF3260ACFF3160ABFF325FACFF3160ABFF3166
              B4FF5287D1FF002F7FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF008E8E8EFFA0A0A0FF9A9A9AFF9A9A9AFF9A9A9AFF9A9A9AFF9A9A9AFF9A9A
              9AFF9B9B9BFFA0A0A0FF9A9A9AFF9A9A9AFF9A9A9AFF9A9A9AFF9A9A9AFF9B9B
              9BFFA3A3A3FF8E8E8EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00003182FF497CC1FF3265A6FF285B9FFF285B9FFF285B9FFF285B9FFF285B
              9FFF3462AFFF4A7DC2FF2E61A2FF285B9FFF285B9FFF285B9FFF285B9FFF70A3
              EBFF84B7FCFF003182FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF008E8E8EFFA0A0A0FF9A9A9AFF989898FF989898FF989898FF989898FF9898
              98FF9B9B9BFFA0A0A0FF999999FF989898FF989898FF989898FF989898FFAAAA
              AAFFAFAFAFFF8E8E8EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00003384FF4B7EC3FF295CA0FF275A9EFF275A9EFF275A9EFF275A9EFF275A
              9EFF3A6AB8FF5184CAFF26589CFF275A9EFF275A9EFF275A9EFF275A9EFF2B5E
              A2FF4B7EC3FF003384FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF008F8F8FFFA1A1A1FF989898FF979797FF979797FF979797FF979797FF9797
              97FF9D9D9DFFA2A2A2FF979797FF979797FF979797FF979797FF979797FF9898
              98FFA1A1A1FF8F8F8FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00003586FF4D80C5FF255498FF26599DFF26599DFF26599DFF26599DFF2659
              9DFF4172C2FF598CD2FF214F93FF26599DFF26599DFF26599DFF26599DFF2B5E
              A2FF4D80C5FF003586FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF008F8F8FFFA1A1A1FF969696FF979797FF979797FF979797FF979797FF9797
              97FF9F9F9FFFA4A4A4FF959595FF979797FF979797FF979797FF979797FF9898
              98FFA1A1A1FF8F8F8FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00003689FF4E81C7FF204D91FF25589CFF25589CFF25589CFF25589CFF2558
              9CFF497BCEFF6295DBFF1D488CFF25589CFF25589CFF25589CFF25589CFF2A5D
              A1FF4E81C7FF003689FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF008F8F8FFFA1A1A1FF959595FF979797FF979797FF979797FF979797FF9797
              97FFA1A1A1FFA6A6A6FF949494FF979797FF979797FF979797FF979797FF9898
              98FFA1A1A1FF8F8F8FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF0000388BFF5083C9FF1C458AFF235599FF24579BFF24579BFF24579BFF2457
              9BFF5286DCFF6C9FE5FF184184FF235599FF24579BFF24579BFF24579BFF295C
              A0FF5083C9FF00388BFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00909090FFA2A2A2FF939393FF969696FF979797FF979797FF979797FF9797
              97FFA4A4A4FFA9A9A9FF929292FF969696FF979797FF979797FF979797FF9898
              98FFA2A2A2FF909090FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF0000398CFF5084CAFF163C7FFF1D4A8DFF23569AFF23569AFF23569AFF2356
              9AFF5B90E6FF75A8EDFF133779FF1D4A8DFF23569AFF23569AFF23569AFF295C
              A0FF5084CAFF00398CFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00909090FFA2A2A2FF919191FF949494FF969696FF969696FF969696FF9696
              96FFA6A6A6FFABABABFF909090FF949494FF969696FF969696FF969696FF9898
              98FFA2A2A2FF909090FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00003B8EFF5286CCFF0F2F72FF13397AFF1A478AFF1F5094FF225599FF2255
              99FF629AF1FF7DB0F5FF0C2A6BFF13397AFF1A478AFF1F5094FF225599FF285B
              9FFF5286CCFF003B8EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00909090FFA3A3A3FF8E8E8EFF909090FF939393FF959595FF969696FF9696
              96FFA9A9A9FFADADADFF8D8D8DFF909090FF939393FF959595FF969696FF9898
              98FFA3A3A3FF909090FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00003C90FF5387CDFF0A266AFF0C2869FF123576FF153D7FFF194285FF1C48
              8BFF67A0F8FF82B5FAFF072262FF0C2A6BFF123576FF153D7FFF174083FF214E
              92FF5387CDFF003C90FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00919191FFA3A3A3FF8C8C8CFF8D8D8DFF8F8F8FFF919191FF929292FF9393
              93FFAAAAAAFFAEAEAEFF8B8B8BFF8D8D8DFF8F8F8FFF919191FF929292FF9595
              95FFA3A3A3FF919191FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00003D91FF598DD2FF5F92D7FF699CE1FF74A7ECFF7DB0F5FF84B7FCFF84B7
              FCFF84B7FCFF82B5FAFF82B5FAFF82B5FAFF7CAFF4FF73A6EBFF6A9DE2FF6194
              D9FF5B8FD4FF003D91FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00919191FFA4A4A4FFA6A6A6FFA8A8A8FFABABABFFADADADFFAFAFAFFFAFAF
              AFFFAFAFAFFFAEAEAEFFAEAEAEFFAEAEAEFFADADADFFABABABFFA8A8A8FFA6A6
              A6FFA5A5A5FF919191FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00003E93FF5085CCFF5D91D7FF689CE1FF73A6ECFF7EB1F6FF84B7FCFF84B7
              FCFF84B7FCFF82B5FAFF82B5FAFF82B5FAFF7BAEF3FF73A6ECFF699DE2FF6093
              D9FF5388CFFF003E93FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00919191FFA2A2A2FFA5A5A5FFA8A8A8FFABABABFFADADADFFAFAFAFFFAFAF
              AFFFAFAFAFFFAEAEAEFFAEAEAEFFAEAEAEFFADADADFFABABABFFA8A8A8FFA6A6
              A6FFA3A3A3FF919191FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00003F94FF003F94FF003F94FF003F94FF003F94FF003F94FF003F94FF003F
              94FF003F94FF003F94FF003F94FF003F94FF003F94FF003F94FF003F94FF003F
              94FF003F94FF003F94FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00919191FF919191FF919191FF919191FF919191FF919191FF919191FF9191
              91FF919191FF919191FF919191FF919191FF919191FF919191FF919191FF9191
              91FF919191FF919191FFFFFFFF00FFFFFF00FFFFFF00}
            OptionsImage.NumGlyphs = 2
            TabOrder = 4
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnFecharClick
          end
          object btnEntrega: TcxButton
            Left = 238
            Top = 0
            Width = 120
            Height = 33
            Align = alLeft
            Caption = 'Entrega'
            DropDownMenu = pmEntrega
            Kind = cxbkOfficeDropDown
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 30
            OptionsImage.Images = DMBase.ilControles
            OptionsImage.Spacing = 8
            TabOrder = 5
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
        end
        object cxgrdCadastro: TcxGrid
          AlignWithMargins = True
          Left = 4
          Top = 60
          Width = 958
          Height = 480
          Margins.Top = 0
          Margins.Bottom = 0
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          LookAndFeel.NativeStyle = True
          LookAndFeel.ScrollbarMode = sbmHybrid
          LookAndFeel.SkinName = 'UserSkin'
          ExplicitWidth = 957
          object cxgrdCadastroDBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            FindPanel.InfoText = 'Pesquisa R'#225'pida'
            FindPanel.Position = fppBottom
            FindPanel.ShowClearButton = False
            FindPanel.ShowCloseButton = False
            FindPanel.ShowFindButton = False
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = DMPedidoVenda.dsLISTA_PEDIDO_ENTREGAR
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Filter.AutoDataSetFilter = True
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            FilterRow.Visible = True
            FilterRow.ApplyChanges = fracImmediately
            OptionsBehavior.IncSearch = True
            OptionsCustomize.ColumnHiding = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsCustomize.DataRowFixing = True
            OptionsCustomize.DataRowSizing = True
            OptionsCustomize.GroupRowSizing = True
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsSelection.MultiSelect = True
            OptionsSelection.CheckBoxPosition = cbpIndicator
            OptionsSelection.CheckBoxVisibility = [cbvDataRow, cbvGroupRow, cbvColumnHeader]
            OptionsSelection.ShowCheckBoxesDynamically = True
            OptionsView.NoDataToDisplayInfoText = 'N'#227'o existem dados a serem exibidos.'
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.GroupFooters = gfAlwaysVisible
            OptionsView.GroupRowStyle = grsOffice11
            OptionsView.Indicator = True
            Preview.Visible = True
            object cxgrdCadastroDBTableView1PEV_STATUS: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_STATUS'
              PropertiesClassName = 'TcxImageComboBoxProperties'
              Properties.Images = DMBase.ilCirculosStatus
              Properties.Items = <
                item
                  Description = 'ABERTO'
                  ImageIndex = 0
                  Value = 'A'
                end
                item
                  Description = 'FATURADO'
                  ImageIndex = 1
                  Value = 'F'
                end
                item
                  Description = 'CANCELADO'
                  ImageIndex = 2
                  Value = 'C'
                end
                item
                  Description = 'OR'#199'AMENTO'
                  ImageIndex = 3
                  Value = 'O'
                end
                item
                  Description = 'EM CARGA'
                  ImageIndex = 4
                  Value = 'G'
                end
                item
                  Description = 'BLOQUEADO'
                  ImageIndex = 7
                  Value = 'B'
                end
                item
                  Description = 'DIGITADO'
                  ImageIndex = 24
                  Value = 'D'
                end
                item
                  Description = 'UNIFICADO'
                  ImageIndex = 25
                  Value = 'U'
                end>
              Properties.ShowDescriptions = False
              Options.Editing = False
              Options.Focusing = False
              Width = 58
            end
            object cxgrdCadastroDBTableView1PEV_ID: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_ID'
              Options.Editing = False
              Options.Focusing = False
              Width = 75
            end
            object cxgrdCadastroDBTableView1PFD_CORRELATIORID: TcxGridDBColumn
              Caption = 'ID IFOOD'
              DataBinding.FieldName = 'PFD_CORRELATIORID'
              Visible = False
              Width = 105
            end
            object cxgrdCadastroDBTableView1PFD_DISPLAY_ID: TcxGridDBColumn
              DataBinding.FieldName = 'PFD_DISPLAY_ID'
              Width = 93
            end
            object cxgrdCadastroDBTableView1PEV_STATUS_DELIVERY: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_STATUS_DELIVERY'
              PropertiesClassName = 'TcxImageComboBoxProperties'
              Properties.Alignment.Horz = taCenter
              Properties.Items = <
                item
                  Description = 'PRONTO'
                  ImageIndex = 0
                  Value = 'P'
                end
                item
                  Description = 'ENTREGANDO'
                  Value = 'E'
                end
                item
                  Description = 'ENTREGUE'
                  Value = 'T'
                end
                item
                  Description = 'ABERTO'
                  Value = 'A'
                end
                item
                  Description = 'FINALIZADO'
                  Value = 'F'
                end
                item
                  Description = 'RETIRAR'
                  Value = 'R'
                end
                item
                  Description = 'PREPARANDO'
                  Value = 'I'
                end
                item
                  Description = 'ENTREGADOR SOLICITADO'
                  Value = 'S'
                end>
              Properties.PopupAlignment = taCenter
              OnCustomDrawCell = cxgrdCadastroDBTableView1PEV_STATUS_DELIVERYCustomDrawCell
              Options.Editing = False
              Options.Focusing = False
              Width = 147
            end
            object cxgrdCadastroDBTableView1PFD_ORDER_TIMING: TcxGridDBColumn
              DataBinding.FieldName = 'PFD_ORDER_TIMING'
            end
            object cxgrdCadastroDBTableView1PFD_ORDER_TYPE: TcxGridDBColumn
              DataBinding.FieldName = 'PFD_ORDER_TYPE'
            end
            object cxgrdCadastroDBTableView1PEV_PEDIDO_TABLET: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_PEDIDO_TABLET'
              Visible = False
              Width = 90
            end
            object cxgrdCadastroDBTableView1PFD_CREATEDAT: TcxGridDBColumn
              Caption = 'Data hora'
              DataBinding.FieldName = 'PFD_CREATEDAT'
              Width = 134
            end
            object cxgrdCadastroDBTableView1PEV_DT_EMISSAO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_DT_EMISSAO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
              Width = 83
            end
            object cxgrdCadastroDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_VALOR_TOTAL'
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_CPF_CNPJ: TcxGridDBColumn
              Caption = 'CPF/CPNJ'
              DataBinding.FieldName = 'PEV_CPF_CNPJ'
              Options.Editing = False
              Options.Focusing = False
              Width = 130
            end
            object cxgrdCadastroDBTableView1PEV_VALOR_TX_SERV: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_VALOR_TX_SERV'
              Visible = False
            end
            object cxgrdCadastroDBTableView1PEV_VALOR_DESP_FRETE: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_VALOR_DESP_FRETE'
              Visible = False
            end
            object cxgrdCadastroDBTableView1PEV_VALOR_DESCONTO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_VALOR_DESCONTO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_VALOR_ACRESCIMO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_VALOR_ACRESCIMO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_DESP_ACESSORIA: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_DESP_ACESSORIA'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_VALOR_COMPL_ADD: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_VALOR_COMPL_ADD'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_VALOR_COMPL_RET: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_VALOR_COMPL_RET'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PFD_DESC_IFOOD: TcxGridDBColumn
              DataBinding.FieldName = 'PFD_DESC_IFOOD'
            end
            object cxgrdCadastroDBTableView1PFD_DESC_LOJA: TcxGridDBColumn
              DataBinding.FieldName = 'PFD_DESC_LOJA'
            end
            object cxgrdCadastroDBTableView1PEV_CLIENTE: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_CLIENTE'
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PES_RSOCIAL_NOME: TcxGridDBColumn
              DataBinding.FieldName = 'PES_RSOCIAL_NOME'
              Options.Editing = False
              Options.Focusing = False
              Width = 184
            end
            object cxgrdCadastroDBTableView1PEV_TRANSPORTADOR: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_TRANSPORTADOR'
              Options.Editing = False
              Options.Focusing = False
              Width = 89
            end
            object cxgrdCadastroDBTableView1TRANSP_NOME: TcxGridDBColumn
              DataBinding.FieldName = 'TRANSP_NOME'
              Options.Editing = False
              Options.Focusing = False
              Width = 226
            end
            object cxgrdCadastroDBTableView1PEV_TIPO_ENTREGA: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_TIPO_ENTREGA'
              PropertiesClassName = 'TcxImageComboBoxProperties'
              Properties.Items = <
                item
                  Description = 'RECOLHER'
                  ImageIndex = 0
                  Value = 'R'
                end
                item
                  Description = 'ENTREGAR'
                  Value = 'E'
                end>
              Options.Editing = False
              Options.Focusing = False
              Width = 90
            end
            object cxgrdCadastroDBTableView1PEV_ENDERECO_APP: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_ENDERECO_APP'
              Width = 240
            end
            object cxgrdCadastroDBTableView1ENDERECO: TcxGridDBColumn
              DataBinding.FieldName = 'ENDERECO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
              Width = 314
            end
            object cxgrdCadastroDBTableView1ESP_DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'ESP_DESCRICAO'
              Width = 150
            end
            object cxgrdCadastroDBTableView1PEV_TIPO_PAGTO_APP: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_TIPO_PAGTO_APP'
              PropertiesClassName = 'TcxImageComboBoxProperties'
              Properties.Items = <
                item
                  Description = 'DINHEIRO (MOMENTO ENTREGA)'
                  ImageIndex = 0
                  Value = 'DN'
                end
                item
                  Description = 'CART'#195'O CR'#201'DITO (PAGO)'
                  Value = 'CC'
                end
                item
                  Description = 'CART'#195'O D'#201'BITO (PAGO)'
                  Value = 'CD'
                end
                item
                  Description = 'CART'#195'O M'#193'QUINA (MOMENTO ENTREGA)'
                  Value = 'CM'
                end
                item
                  Description = 'BOLETO '
                  Value = 'BL'
                end>
              Width = 167
            end
            object cxgrdCadastroDBTableView1PEV_TROCO_APP: TcxGridDBColumn
              Caption = 'Troco Para'
              DataBinding.FieldName = 'PEV_TROCO_APP'
              Width = 89
            end
            object cxgrdCadastroDBTableView1PEV_NOME: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_NOME'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_VENDEDOR: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_VENDEDOR'
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn
              DataBinding.FieldName = 'VDR_RSOCIAL_NOME'
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_DT_LANCAMENTO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_DT_LANCAMENTO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_USUARIO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_USUARIO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_SUB_TOTAL: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_SUB_TOTAL'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_VENDER_CREDITO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_VENDER_CREDITO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_FORMA_PAGAMENTO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_FORMA_PAGAMENTO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'FPG_DESCRICAO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_QTDE_ITENS: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_QTDE_ITENS'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_VALOR_COMISSAO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_VALOR_COMISSAO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_COD_PED_CLIENTE: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_COD_PED_CLIENTE'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_COD_PED_VENDEDOR: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_COD_PED_VENDEDOR'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_NATUREZA_OPERACAO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_NATUREZA_OPERACAO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'NOP_DESCRICAO'
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_NOTA_FISCAL: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_NOTA_FISCAL'
              Options.Editing = False
              Options.Focusing = False
              Width = 91
            end
            object cxgrdCadastroDBTableView1PEV_DT_ENTREGA: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_DT_ENTREGA'
              Options.Editing = False
              Options.Focusing = False
              Width = 88
            end
            object cxgrdCadastroDBTableView1NF_NUMERO: TcxGridDBColumn
              DataBinding.FieldName = 'NF_NUMERO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_DT_FATURAMENTO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_DT_FATURAMENTO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_CAIXA: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_CAIXA'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_DT_CANCELAMENTO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_DT_CANCELAMENTO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1REG_ID: TcxGridDBColumn
              DataBinding.FieldName = 'REG_ID'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'REG_DESCRICAO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_TIPO_ACRESCIMO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_TIPO_ACRESCIMO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_ACRESCIMO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_ACRESCIMO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_SALDO_FLEX: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_SALDO_FLEX'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_TIPO_TELA: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_TIPO_TELA'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_VALOR_COMISSAO_SUPERVISOR: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_VALOR_COMISSAO_SUPERVISOR'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_COMISSAO_SUPERVISOR: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_COMISSAO_SUPERVISOR'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_FECHAMENTO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_FECHAMENTO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1NF_STATUS: TcxGridDBColumn
              DataBinding.FieldName = 'NF_STATUS'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1NFE_FORMA_EMISSAO: TcxGridDBColumn
              DataBinding.FieldName = 'NFE_FORMA_EMISSAO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1NFE_COD_RETORNO: TcxGridDBColumn
              DataBinding.FieldName = 'NFE_COD_RETORNO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1NFE_MSG_RETORNO: TcxGridDBColumn
              DataBinding.FieldName = 'NFE_MSG_RETORNO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1NF_MODELO: TcxGridDBColumn
              DataBinding.FieldName = 'NF_MODELO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1NF_SERIE: TcxGridDBColumn
              DataBinding.FieldName = 'NF_SERIE'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_CLASSIFICACAO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_CLASSIFICACAO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1CLA_DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'CLA_DESCRICAO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_VALOR_DESCARTE: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_VALOR_DESCARTE'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_DELIVERY: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_DELIVERY'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_DT_HR_PRONTO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_DT_HR_PRONTO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_DT_HR_ENTREGA: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_DT_HR_ENTREGA'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_DT_HR_ENTREGUE: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_DT_HR_ENTREGUE'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_DT_HR_FINALIZADO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_DT_HR_FINALIZADO'
              Visible = False
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdCadastroDBTableView1PEV_TIPO_VALOR_SERV: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_TIPO_VALOR_SERV'
              Width = 105
            end
            object cxgrdCadastroDBTableView1PEV_TOTAL_TX_SERV: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_TOTAL_TX_SERV'
            end
            object cxgrdCadastroDBTableView1PEV_DESPESAS_FRETE: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_DESPESAS_FRETE'
            end
            object cxgrdCadastroDBTableView1PEV_TABELA_PRECO: TcxGridDBColumn
              Caption = 'Tabela'
              DataBinding.FieldName = 'PEV_TABELA_PRECO'
            end
            object cxgrdCadastroDBTableView1TBP_DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'TBP_DESCRICAO'
              Width = 129
            end
            object cxgrdCadastroDBTableView1TRANSPORTADOR: TcxGridDBColumn
              DataBinding.FieldName = 'TRANSPORTADOR'
            end
            object cxgrdCadastroDBTableView1PEV_AGUARDANDO: TcxGridDBColumn
              DataBinding.FieldName = 'PEV_AGUARDANDO'
            end
          end
          object cxgrdCadastroLevel1: TcxGridLevel
            GridView = cxgrdCadastroDBTableView1
          end
        end
        object pnlPesquisa: TPanel
          Left = 1
          Top = 14
          Width = 964
          Height = 46
          Margins.Top = 0
          Margins.Bottom = 0
          Align = alTop
          BevelOuter = bvNone
          Caption = 'pnlPesquisa'
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ShowCaption = False
          TabOrder = 2
          ExplicitWidth = 960
          object lbl1: TLabel
            Left = 10
            Top = 4
            Width = 78
            Height = 13
            Caption = 'Pesquisa R'#225'pida'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label7: TLabel
            Left = 238
            Top = 4
            Width = 31
            Height = 13
            Caption = 'Status'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label12: TLabel
            Left = 334
            Top = 4
            Width = 41
            Height = 13
            Caption = 'Situa'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label1: TLabel
            Left = 480
            Top = 4
            Width = 46
            Height = 13
            Caption = 'Tipo Data'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label8: TLabel
            Left = 583
            Top = 4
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
          object Label9: TLabel
            Left = 671
            Top = 4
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
          object edtPesquisa: TcxTextEdit
            Left = 10
            Top = 20
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.LookupItemsSorted = True
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 0
            TextHint = 'Digite valor para pesquisar (Ctrl + P)'
            Width = 224
          end
          object btnFiltrar: TcxButton
            Left = 921
            Top = 3
            Width = 40
            Height = 40
            Hint = 'F1 - Para Filtrar'
            Align = alRight
            Caption = 'Filtrar [F1]'
            LookAndFeel.NativeStyle = True
            OptionsImage.Glyph.SourceDPI = 96
            OptionsImage.Glyph.Data = {
              424D361000000000000036000000280000002000000020000000010020000000
              000000000000C40E0000C40E0000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              00000000000000000000000000000000000000000001000000040000000B0000
              0011000000160000001A0000001B0000001C0000001C00000018000000150000
              000E000000050000000100000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000504091032122749931A38
              6AC61C417DE2214B95FF1F4893FF1E4692FF1C4491FF17397AE6122D63CA0D20
              479E03070F390000000700000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000100000001000000010000000F2A558EE8619CC8FFA6C6
              E0FFD2E0EFFFA7E7FAFF6CD1F1FF44BDE6FF3F98D9FF2565B8FF2966B7FF3174
              BBFF1E427DE20000001500000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              000100000001000000030000000500000006000000153365A6FF9FE2F7FFDBF6
              FDFFF3FCFFFFABE9FAFF71D4F2FF49C0E8FF449DDAFF296DC1FF2E74C6FF419D
              E1FF275298FF0000001B00000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0001000000050000000D00000015000000190000001A396CAAFFADE7F9FFE3F8
              FDFFF7FCFFFFC1EFFBFF8FDFF6FF67CEEDFF5EAFE2FF3B7ECAFF3A80CCFF49A3
              E4FF29579BFF0000001B00000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000010000
              00030000000D231C1A695A4742E268534DFF241D1B6D4277B1FF91CBE7FFAECD
              E3FFB8C9E0FF6FADD6FF469BCEFF2E8BC5FF2B6FB9FF2155ABFF2662B4FF3B8A
              D2FF2D5B9DFF0000001A00000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000010000
              00060000001564504AF0C6B8AEFFDED4CDFF463E3976345B8EE289C6E4FFCAE4
              F2FFE8F2F9FFB6EDFCFF80DAF4FF59C9ECFF54A9E0FF3374C4FF3274C3FF3C8B
              D2FF21467CCE0000001100000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000010000
              0007070505276E5953FFD5C9BEFFE0D7D0FF4A413D78437CB6FFB3E9F9FFE3F8
              FDFFF7FCFFFFBAEDFCFF86DCF5FF5FCCECFF59ADE2FF3C82CDFF4288D1FF56AD
              E7FF3366A6FF0000001700000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000020000
              0009130F0E427C655FFFD5C8BDFFE0D7D0FF4C443F774984BCFFC0EDFAFFEAFA
              FDFFF9FCFFFFCDF3FDFFA1E5F7FF7DD8F1FF73BDE8FF4F92D5FF4E95D7FF5FB3
              EAFF386BAAFF0000001600000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000001000000020000
              000A1F1A185C846E67FFD4C7BCFFE0D7D0FF4D454077528EC2FFA1D0E9FFB5CE
              E3FFBAC9E0FF7BB2D7FF54A2D1FF3B95CAFF387CC0FF2C65B5FF3470BEFF4C99
              D8FF3A70AEFF0000001400000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000001000000030000
              000C2F2623778E776FFFD3C5BBFFE0D7D0FF4F47427640709EE498CBE7FFD0E6
              F3FFEBF3F9FFC4F0FCFF94E1F6FF6FD4EFFF69B8E7FF4587CEFF4486CCFF4C99
              D8FF2C5689CE0000000E00000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000001000000030000
              000E3C322F90957F76FFD2C4BAFFE0D7D0FF504943755394C8FFC2EEFAFFE8F9
              FEFFF8FDFFFFC6F1FCFF97E3F7FF73D5F0FF6EBBE8FF4F94D6FF559BDAFF6BBB
              ECFF437DB7FF0000001100000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000002000000060000
              00134D403CAB9D877CFFD1C3B9FFE0D7D0FF514A4574569ACBFFC6EFFBFFE9FA
              FEFFF8FDFFFFC9F2FCFF9CE4F7FF78D7F1FF73BEE9FF5498D8FF5A9FDCFF70BE
              EDFF4883BBFF0000001000000000000000000000000000000000000000000000
              00000000000000000000000000000000000000000002000000060000000F0B09
              09316C5A55E0A48D82FFD0C2B7FFE0D7D0FF544C47745A9FD0FFE3F8FCFFF3FC
              FEFFF3FDFEFFEFFBFEFFE8F9FEFFE1F7FDFFDAF4FDFFC5E9FAFFB2DFF7FFA4DD
              F6FF4B89BFFF0000000E00000000000000000000000000000000000000000000
              00000000000000000000000000010000000300000008030302173E33318D7964
              5DF8877169FF9D8479FF9A8376FF91776BFF4437327C5896BEEFA4CDE7FFC3DF
              EFFFCFE9F5FFE2F8FDFFD8F5FDFFCEF1FDFFC2EDFBFFA5D8F2FF97CEECFF81BB
              E1FF4277A4DB0000000A00000000000000000000000000000000000000000000
              00000000000000000000000000020000000809080724665751D189736BFFB29E
              94FFAE988EFFA38C80FF9E8678FF9A8173FF725F54CD3F3C3B89496478B7517E
              9DD4548BB0E55BA1D0FD5AA1D1FF5A9FD0FF579BCCFC467CA4D23C6A8DBA2A4B
              648A091015270000000300000000000000000000000000000000000000000000
              00000000000000000002000000060807061F6F5F5AD99F8B80FFC4B3A9FFC5B6
              ACFFB6A398FFAF9A8DFFAA9487FFA48E7EFF987F71FF83685CF8695448CD5B4A
              41A84F423A8D41342F842B242260030302100000000500000001000000010000
              0000000000000000000000000000000000000000000000000000000000000000
              000000000001000000040000000C5B4E49AEA08B82FFC9BAB1FFD4C8C0FFD1C3
              BBFFC1AFA4FFBAA79BFFB39F92FFAE978AFFA28B7CFF8E7465FF856B5CFF8F76
              67FF998274FF957B6EFF7D655BFF4F423EB10000001100000005000000010000
              0000000000000000000000000000000000000000000000000000000000000000
              000000000002000000072C26245B958279FFC9B9AFFFE6E3DAFFEAE8E1FFDCD1
              C9FFC8B8AEFFC3B1A6FFBCA79BFFB69F94FFAB9486FF977D6EFF836C5CFF8D74
              65FFA0887AFF9F8879FF937A6BFF7A635CFF26201E600000000A000000030000
              0001000000000000000000000000000000000000000000000000000000000000
              0001000000030000000C756761CEBDABA2FFDED7CFFFEFF0E8FFF0F1E9FFE6E2
              DAFFCFC1B7FFC9B8AEFFC2B0A3FFBAA79BFFAF998EFF9C8474FF876E5EFF8C72
              63FF9F887BFFA38D7FFF9B8172FF887063FF64534ED000000011000000050000
              0001000000000000000000000000000000000000000000000000000000000000
              000100000005221E1D459E8C84FFCFC2B8FFECEBE4FFF5FAF3FFF4F8F2FFECEC
              E4FFD7CBC1FFCFBFB4FFC6B4A9FFBEABA0FFB49F94FFA0877AFF866E5FFF8870
              61FF9A8475FFA68F83FF9F8677FF927968FF7F6962FF1D18174B000000080000
              0002000000000000000000000000000000000000000000000000000000000000
              0002000000074C434084B2A098FFDBD3CAFFF2F6EFFFF6FBF4FFF6FBF4FFF0F2
              EAFFDFD7CEFFD4C4BCFFCBB9AEFFC1AEA4FFB7A498FFA28B7FFF886F61FF866C
              5EFF968072FFA99286FFA38A7DFF967B6EFF866D63FF463B37940000000B0000
              0003000000000000000000000000000000000000000000000000000000000000
              0002000000087A6D68C5C1B2A9FFE5E2DAFFF6FAF3FFF7FBF4FFF8FAF3FFF7F7
              F0FFF6F4ECFFF2EEE7FFF9F7F0FFFAF8F1FFF9F7F0FFE8E2DAFFE3DCD4FFD2C8
              BFFFBCADA3FFB5A396FFA48B80FF997F72FF8A7163FF655651CA0000000E0000
              0003000000000000000000000000000000000000000000000000000000000000
              0002000000098F807BDECABCB2FFF0F0E7FFF9F9F2FFE0DED6FFC2BEB4FF9F97
              8CFF877C70FF84776CFF635444FF6C5E4EFF756658FF928678FFACA297FFC2BB
              B1FFDAD7CEFFEDEBE3FFEDE8E0FFBAA89CFF8C7063FF7B6A63EA0000000F0000
              0004000000000000000000000000000000000000000000000000000000000000
              000200000009A3938CF7E9E3DBFFD3CEC5FF786A5DFF685747FF6F5F51FF725F
              50FF776353FF7E6B5AFF8C7869FF98887AFFA29184FFAA9C90FFB3A699FFBCB1
              A7FFCDCAC0FFD1D2C6FFDADAD0FFEDEBE2FFD0C3B9FF86746DFA0000000E0000
              0004000000000000000000000000000000000000000000000000000000000000
              000200000007A59690F5F4F2EBFF776355FF7F6B5AFF8C7968FF8F7D6DFF8D79
              68FF8C7767FF907A6DFF9D897AFFA79588FFB19F92FFBAAA9EFFC4B6ACFFCDBF
              B7FFDDD7CEFFE5E4DDFFE9EAE2FFE6E3DBFFF2EFE8FF897770FA0000000D0000
              0003000000000000000000000000000000000000000000000000000000000000
              000100000005796E69B2D7CFC8FFDFD9CFFFA18D7EFF947E6FFF968173FF927F
              6FFF907B6AFF937F6EFF9E897AFFA89688FFB09E91FFB9A99BFFC3B4A8FFCCBF
              B4FFD9CFC6FFE7E3DCFFF2F1EAFFF6F4ECFFCFC5BEFF6B5F59B5000000090000
              0002000000000000000000000000000000000000000000000000000000000000
              0001000000020D0C0B19796E6AAFCBC1BAFFEEEAE3FFF2EEE6FFE3DCD3FFCDC3
              B7FFB7A89BFFB7A99CFF9F8B7BFFA59283FFAD9B8DFFC5B5AAFFD5CAC0FFE0D7
              CEFFEFE9E2FFF6F3ECFFECE7E0FFC1B5AEFF6D605CB20D0C0B20000000050000
              0001000000000000000000000000000000000000000000000000000000000000
              0000000000010000000300000006383331558F827ECCBEB1AAFFCFC5BDFFE1DB
              D4FFECE7E0FFEBE7E0FFF7F4EDFFFAF8F1FFF6F4EDFFEAE6DFFFEAE5DEFFDFD8
              D1FFC9BEB7FFB4A59EFF847771CD332E2B580000000A00000005000000020000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000100000002000000030000000611100F1F433D3B636D64
              609E8E827ECC90847FCFA4968FEBB2A29BFFA2938DEB8D807AD08B7D78CD685F
              5A9F3F3A3666100F0E2200000009000000050000000300000001000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000010000000100000002000000030000
              0005000000060000000600000007000000070000000800000007000000070000
              0006000000050000000300000002000000010000000100000000000000000000
              00000000000000000000000000000000000000000000}
            PaintStyle = bpsGlyph
            ParentShowHint = False
            ShowHint = True
            TabOrder = 3
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnFiltrarClick
            ExplicitLeft = 917
          end
          object cbbStatus: TJvComboBox
            Left = 237
            Top = 20
            Width = 94
            Height = 21
            Style = csOwnerDrawFixed
            Flat = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            ParentFont = False
            TabOrder = 1
            Text = 'TODOS'
            Items.Strings = (
              'TODOS'
              'ABERTOS'
              'OR'#199'AMENTOS'
              'EM CARGA'
              'FATURADOS'
              'CANCELADOS'
              'BLOQUEADOS'
              'DIGITANDO'
              'UNIFICADOS'
              '')
            ItemIndex = 0
          end
          object cbbSituacao: TJvComboBox
            Left = 334
            Top = 20
            Width = 143
            Height = 21
            Style = csOwnerDrawFixed
            Flat = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            ParentFont = False
            TabOrder = 2
            Text = 'TODOS'
            Items.Strings = (
              'TODOS'
              #192' ENTREGAR'
              'ABERTO'
              'PREPARANDO'
              'PRONTO'
              'SOLICITAR ENTREGA'
              'ENTREGANDO'
              'ENTREGUE'
              'FINALIZADO'
              '')
            ItemIndex = 0
          end
          object cbbTipoData: TJvComboBox
            Left = 480
            Top = 20
            Width = 100
            Height = 21
            Style = csOwnerDrawFixed
            Flat = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            ParentFont = False
            TabOrder = 4
            Text = 'EMISS'#195'O'
            Items.Strings = (
              'EMISS'#195'O'
              'FATURAMENTO')
            ItemIndex = 0
          end
          object edtDataInicial: TJvDateEdit
            Left = 583
            Top = 20
            Width = 85
            Height = 19
            CheckOnExit = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowNullDate = False
            TabOrder = 5
          end
          object edtDataFinal: TJvDateEdit
            Left = 671
            Top = 20
            Width = 85
            Height = 19
            CheckOnExit = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowNullDate = False
            TabOrder = 6
          end
        end
        object pnlButoon: TPanel
          Left = 1
          Top = 540
          Width = 964
          Height = 27
          Align = alBottom
          BevelOuter = bvNone
          Caption = 'pnlButoon'
          ParentBackground = False
          ShowCaption = False
          TabOrder = 3
          ExplicitTop = 539
          ExplicitWidth = 960
          object ActionToolBar1: TActionToolBar
            Left = 600
            Top = 0
            Width = 364
            Height = 27
            ActionManager = ActionManager1
            Align = alClient
            Caption = 'ActionToolBar1'
            Color = clMenuBar
            ColorMap.DisabledFontColor = 10461087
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
            ExplicitWidth = 360
          end
          object edtEntregando: TcxTextEdit
            AlignWithMargins = True
            Left = 346
            Top = 1
            Margins.Left = 1
            Margins.Top = 1
            Margins.Right = 1
            Margins.Bottom = 1
            Align = alLeft
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = 12713860
            StyleDisabled.TextColor = clBackground
            StyleDisabled.TextStyle = [fsBold]
            TabOrder = 0
            Text = 'Entregando'
            Width = 83
          end
          object edtEntregue: TcxTextEdit
            AlignWithMargins = True
            Left = 431
            Top = 1
            Margins.Left = 1
            Margins.Top = 1
            Margins.Right = 1
            Margins.Bottom = 1
            Align = alLeft
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = 16744448
            StyleDisabled.TextColor = clBackground
            StyleDisabled.TextStyle = [fsBold]
            TabOrder = 1
            Text = 'Entregue'
            Width = 83
          end
          object edtAberto: TcxTextEdit
            AlignWithMargins = True
            Left = 1
            Top = 1
            Margins.Left = 1
            Margins.Top = 1
            Margins.Right = 1
            Margins.Bottom = 1
            Align = alLeft
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.AutoSelect = False
            Properties.HideSelection = False
            Style.BorderColor = clBlack
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.TextStyle = [fsBold]
            Style.IsFontAssigned = True
            StyleDisabled.BorderColor = clBackground
            StyleDisabled.Color = clWhite
            StyleDisabled.TextColor = clNavy
            StyleDisabled.TextStyle = [fsBold]
            TabOrder = 2
            Text = 'Aberto'
            Width = 83
          end
          object edtPronto: TcxTextEdit
            AlignWithMargins = True
            Left = 169
            Top = 1
            Margins.Left = 1
            Margins.Top = 1
            Margins.Right = 1
            Margins.Bottom = 1
            Align = alLeft
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = 60138
            StyleDisabled.TextColor = clBackground
            StyleDisabled.TextStyle = [fsBold]
            TabOrder = 3
            Text = 'Pronto'
            Width = 83
          end
          object cxTextEdit1: TcxTextEdit
            AlignWithMargins = True
            Left = 516
            Top = 1
            Margins.Left = 1
            Margins.Top = 1
            Margins.Right = 1
            Margins.Bottom = 1
            Align = alLeft
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clBlack
            StyleDisabled.TextColor = clWhite
            StyleDisabled.TextStyle = [fsBold]
            TabOrder = 4
            Text = 'Finalizado'
            Width = 83
          end
          object edtPreparando: TcxTextEdit
            AlignWithMargins = True
            Left = 86
            Top = 1
            Margins.Left = 1
            Margins.Top = 1
            Margins.Right = 1
            Margins.Bottom = 1
            Align = alLeft
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = 4892159
            StyleDisabled.TextColor = clBlack
            StyleDisabled.TextStyle = [fsBold]
            TabOrder = 6
            Text = 'Preparando'
            Width = 81
          end
          object edtSolicitar: TcxTextEdit
            AlignWithMargins = True
            Left = 254
            Top = 1
            Margins.Left = 1
            Margins.Top = 1
            Margins.Right = 1
            Margins.Bottom = 1
            Align = alLeft
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clMaroon
            StyleDisabled.TextColor = clWhite
            StyleDisabled.TextStyle = [fsBold]
            TabOrder = 7
            Text = 'Ent. Solicitada'
            Width = 90
          end
        end
      end
      object pgcEventos: TPageControl
        Left = 0
        Top = 53
        Width = 390
        Height = 610
        ActivePage = tsNovos
        Align = alLeft
        TabOrder = 1
        ExplicitHeight = 609
        object tsNovos: TTabSheet
          Caption = 'Eventos Pendentes'
          object lblBuscarPedidos: TLabel
            AlignWithMargins = True
            Left = 3
            Top = 527
            Width = 376
            Height = 13
            Align = alBottom
            Caption = 'Pedido capturados  a cada 30 segundos.'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            WordWrap = True
            ExplicitWidth = 225
          end
          object cxgrdPedidos: TcxGrid
            Left = 0
            Top = 0
            Width = 382
            Height = 524
            Align = alClient
            Anchors = [akLeft, akBottom]
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            LookAndFeel.Kind = lfUltraFlat
            LookAndFeel.NativeStyle = False
            LookAndFeel.ScrollbarMode = sbmClassic
            LookAndFeel.SkinName = 'TheAsphaltWorld'
            ExplicitHeight = 523
            object cxgrdblytvwPedidos: TcxGridDBLayoutView
              Navigator.Buttons.CustomButtons = <>
              Navigator.Buttons.Insert.Visible = False
              Navigator.Buttons.Append.Visible = False
              Navigator.Buttons.Delete.Visible = False
              Navigator.Buttons.Edit.Visible = False
              Navigator.Buttons.Post.Visible = False
              Navigator.Buttons.Cancel.Visible = False
              Navigator.Buttons.Refresh.Visible = False
              Navigator.Buttons.SaveBookmark.Visible = False
              Navigator.Buttons.GotoBookmark.Visible = False
              Navigator.Buttons.Filter.Visible = False
              Navigator.InfoPanel.DisplayMask = '[RecordIndex] de [RecordCount]'
              Navigator.InfoPanel.Visible = True
              Navigator.Visible = True
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMIFOOD.dsIFOOD_EVENTOS
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              Images = DMBase.ilControles32
              OptionsCustomize.ItemFiltering = False
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsSelection.HideFocusRectOnExit = False
              OptionsSelection.InvertSelect = False
              OptionsSelection.UnselectFocusedRecordOnExit = False
              OptionsView.NavigatorOffset = 0
              OptionsView.ScrollBars = ssVertical
              OptionsView.CenterRecords = False
              OptionsView.ItemPadding.AssignedValues = [lpavBottom, lpavLeft, lpavRight, lpavTop]
              OptionsView.ItemPadding.Bottom = 0
              OptionsView.ItemPadding.Left = 0
              OptionsView.ItemPadding.Right = 0
              OptionsView.ItemPadding.Top = 0
              OptionsView.MinValueWidth = 30
              OptionsView.RecordBorderWidth = 1
              OptionsView.RecordCaption.Visible = False
              OptionsView.RecordIndent = 0
              OptionsView.SeparatorWidth = 1
              OptionsView.ShowOnlyEntireRecords = False
              OptionsView.SingleRecordStretch = srsClient
              OptionsView.ViewMode = lvvmSingleColumn
              object cxgrdblytvwPedidosPFD_ID: TcxGridDBLayoutViewItem
                DataBinding.FieldName = 'IFE_ID'
                PropertiesClassName = 'TcxLabelProperties'
                Properties.Alignment.Horz = taCenter
                LayoutItem = cxgrdblytvwPedidosLayoutItem1
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdblytvwPedidosfullCode: TcxGridDBLayoutViewItem
                DataBinding.FieldName = 'IFE_FULLCODE'
                LayoutItem = cxgrdblytvwPedidosLayoutItem7
                Options.Editing = False
              end
              object cxgrdblytvwPedidosPFD_CODE: TcxGridDBLayoutViewItem
                Caption = 'Descri'#231#227'o Status'
                DataBinding.FieldName = 'IFE_STATUS'
                PropertiesClassName = 'TcxLabelProperties'
                Properties.Alignment.Horz = taCenter
                LayoutItem = cxgrdblytvwPedidosLayoutItem3
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdblytvwPedidosPFD_CORRELATIORID: TcxGridDBLayoutViewItem
                Caption = 'Pedido'
                DataBinding.FieldName = 'IFE_ORDERID'
                PropertiesClassName = 'TcxLabelProperties'
                Properties.Alignment.Horz = taCenter
                LayoutItem = cxgrdblytvwPedidosLayoutItem4
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdblytvwPedidosPFD_CREATEDAT: TcxGridDBLayoutViewItem
                DataBinding.FieldName = 'IFE_CREATEDAT'
                PropertiesClassName = 'TcxLabelProperties'
                Properties.Alignment.Horz = taCenter
                LayoutItem = cxgrdblytvwPedidosLayoutItem6
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdblytvwPedidosItem2: TcxGridDBLayoutViewItem
                PropertiesClassName = 'TcxButtonEditProperties'
                Properties.Buttons = <
                  item
                    Action = actAceitar
                    Default = True
                    ImageIndex = 17
                    Kind = bkGlyph
                  end
                  item
                    Action = actNegar
                    ImageIndex = 4
                    Kind = bkGlyph
                  end>
                Properties.Images = DMBase.ilControles32
                Properties.ViewStyle = vsButtonsOnly
                LayoutItem = cxgrdblytvwPedidosLayoutItem5
                Options.ShowEditButtons = isebAlways
              end
              object cxgrdblytvwPedidosGroup_Root: TdxLayoutGroup
                AlignHorz = ahLeft
                AlignVert = avTop
                CaptionOptions.Text = 'Template Card'
                CaptionOptions.Visible = False
                Hidden = True
                ItemIndex = 3
                ShowBorder = False
                Index = -1
              end
              object cxgrdblytvwPedidosLayoutItem5: TcxGridLayoutItem
                Parent = cxgrdblytvwPedidosGroup_Root
                SizeOptions.Height = 48
                CaptionOptions.Visible = False
                Index = 5
              end
              object cxgrdblytvwPedidosLayoutItem1: TcxGridLayoutItem
                Parent = cxgrdblytvwPedidosGroup_Root
                AlignHorz = ahLeft
                SizeOptions.Width = 360
                Index = 3
              end
              object cxgrdblytvwPedidosLayoutItem3: TcxGridLayoutItem
                Parent = cxgrdblytvwPedidosGroup_Root
                AlignHorz = ahLeft
                AlignVert = avTop
                SizeOptions.Width = 360
                Index = 1
              end
              object cxgrdblytvwPedidosLayoutItem4: TcxGridLayoutItem
                Parent = cxgrdblytvwPedidosGroup_Root
                SizeOptions.Width = 357
                Index = 0
              end
              object cxgrdblytvwPedidosLayoutItem6: TcxGridLayoutItem
                Parent = cxgrdblytvwPedidosGroup_Root
                Index = 2
              end
              object cxgrdblytvwPedidosLayoutItem7: TcxGridLayoutItem
                Parent = cxgrdblytvwPedidosGroup_Root
                Index = 4
              end
            end
            object cxGridLevel2: TcxGridLevel
              Caption = 'Novos Eventos'
              GridView = cxgrdblytvwPedidos
            end
          end
          object pnlControlePedidos: TPanel
            AlignWithMargins = True
            Left = 3
            Top = 546
            Width = 376
            Height = 33
            Align = alBottom
            BevelOuter = bvNone
            Caption = 'pnlTopo'
            ShowCaption = False
            TabOrder = 1
            ExplicitTop = 545
            object btnBuscarPedidos: TcxButton
              Left = 0
              Top = 0
              Width = 122
              Height = 33
              Align = alLeft
              Caption = 'Buscar pedidos'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
                F40000001974455874536F6674776172650041646F626520496D616765526561
                647971C9653C00000015744558745469746C6500446F776E6C6F61643B417272
                6F773BEC8F1AD0000000B949444154785EEDD3310EC2300C85E18E88BB6503C4
                C8CA3550CEC38CC4D5488D070F564DB0FA64C98B877FE990F7455516224A0D02
                14A000EDF1A26DF23D0750006991D2000580CE9A0D3435F0E40E7B008C39726F
                856B7B015BC4E0AEFF000A77E23E7A9CC37E8146C8A137E7199E056B6E8E027E
                21EE0AA0BB383787003304D9EC380EF011C31B8F0758C4AA00663C186011CE78
                0CA0F72E0053C3C66DB3611280FF44FDA726E7E100A02000970788CC03A45680
                0214E00B87DB40073BCDC3180000000049454E44AE426082}
              TabOrder = 0
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnBuscarPedidosClick
            end
            object btnDetalharPedido: TcxButton
              Left = 122
              Top = 0
              Width = 128
              Height = 33
              Align = alLeft
              Caption = 'Detalhar Pedido'
              LookAndFeel.NativeStyle = True
              OptionsImage.ImageIndex = 16
              OptionsImage.Images = DMBase.ilControles
              TabOrder = 1
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnDetalharPedidoClick
            end
            object btnLimpar: TcxButton
              Left = 250
              Top = 0
              Width = 121
              Height = 33
              Align = alLeft
              Caption = 'Limpar'
              LookAndFeel.NativeStyle = True
              OptionsImage.ImageIndex = 21
              OptionsImage.Images = DMBase.ilControles
              TabOrder = 2
              Visible = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnLimparClick
            end
          end
        end
        object tsTodos: TTabSheet
          Caption = 'Todos Eventos'
          ImageIndex = 1
          object cxGrid1: TcxGrid
            Left = 0
            Top = 46
            Width = 382
            Height = 536
            Align = alClient
            Anchors = [akLeft, akBottom]
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            LookAndFeel.Kind = lfUltraFlat
            LookAndFeel.NativeStyle = False
            LookAndFeel.ScrollbarMode = sbmClassic
            LookAndFeel.SkinName = 'TheAsphaltWorld'
            object cxGridDBLayoutView1: TcxGridDBLayoutView
              Navigator.Buttons.CustomButtons = <>
              Navigator.Buttons.Insert.Visible = False
              Navigator.Buttons.Append.Visible = False
              Navigator.Buttons.Delete.Visible = False
              Navigator.Buttons.Edit.Visible = False
              Navigator.Buttons.Post.Visible = False
              Navigator.Buttons.Cancel.Visible = False
              Navigator.Buttons.Refresh.Visible = False
              Navigator.Buttons.SaveBookmark.Visible = False
              Navigator.Buttons.GotoBookmark.Visible = False
              Navigator.Buttons.Filter.Visible = False
              Navigator.InfoPanel.DisplayMask = '[RecordIndex] de [RecordCount]'
              Navigator.InfoPanel.Visible = True
              Navigator.Visible = True
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMIFOOD.dsLISTA_EVENTOS
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsCustomize.ItemFiltering = False
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsSelection.HideFocusRectOnExit = False
              OptionsSelection.InvertSelect = False
              OptionsSelection.UnselectFocusedRecordOnExit = False
              OptionsView.NavigatorOffset = 0
              OptionsView.ScrollBars = ssVertical
              OptionsView.CenterRecords = False
              OptionsView.ItemPadding.AssignedValues = [lpavBottom, lpavLeft, lpavRight, lpavTop]
              OptionsView.ItemPadding.Bottom = 0
              OptionsView.ItemPadding.Left = 0
              OptionsView.ItemPadding.Right = 0
              OptionsView.ItemPadding.Top = 0
              OptionsView.MinValueWidth = 30
              OptionsView.RecordBorderWidth = 1
              OptionsView.RecordCaption.Visible = False
              OptionsView.RecordIndent = 0
              OptionsView.SeparatorWidth = 1
              OptionsView.ShowOnlyEntireRecords = False
              OptionsView.SingleRecordStretch = srsClient
              OptionsView.ViewMode = lvvmSingleColumn
              object cxGridDBLayoutViewItem1: TcxGridDBLayoutViewItem
                DataBinding.FieldName = 'IFE_ID'
                PropertiesClassName = 'TcxLabelProperties'
                Properties.Alignment.Horz = taCenter
                LayoutItem = cxGridLayoutItem2
                Options.Editing = False
                Options.Focusing = False
              end
              object cxGridDBLayoutViewItem2: TcxGridDBLayoutViewItem
                DataBinding.FieldName = 'IFE_FULLCODE'
                LayoutItem = cxGridLayoutItem6
                Options.Editing = False
              end
              object cxGridDBLayoutViewItem3: TcxGridDBLayoutViewItem
                Caption = 'Descri'#231#227'o Status'
                DataBinding.FieldName = 'IFE_STATUS'
                PropertiesClassName = 'TcxLabelProperties'
                Properties.Alignment.Horz = taCenter
                LayoutItem = cxGridLayoutItem3
                Options.Editing = False
                Options.Focusing = False
              end
              object cxGridDBLayoutViewItem4: TcxGridDBLayoutViewItem
                Caption = 'Pedido'
                DataBinding.FieldName = 'IFE_ORDERID'
                PropertiesClassName = 'TcxLabelProperties'
                Properties.Alignment.Horz = taCenter
                LayoutItem = cxGridLayoutItem4
                Options.Editing = False
                Options.Focusing = False
              end
              object cxGridDBLayoutViewItem5: TcxGridDBLayoutViewItem
                DataBinding.FieldName = 'IFE_CREATEDAT'
                PropertiesClassName = 'TcxLabelProperties'
                Properties.Alignment.Horz = taCenter
                LayoutItem = cxGridLayoutItem5
                Options.Editing = False
                Options.Focusing = False
              end
              object cxGridDBLayoutView1RESPOSTA: TcxGridDBLayoutViewItem
                DataBinding.FieldName = 'IFE_RESPOSTA'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'Confirmado'
                    ImageIndex = 0
                    Value = 'S'
                  end
                  item
                    Description = 'Negado'
                    Value = 'N'
                  end
                  item
                    Description = 'Autom'#225'tica'
                    Value = 'A'
                  end
                  item
                    Description = 'Pendente'
                    Value = 'P'
                  end>
                LayoutItem = cxGridDBLayoutView1LayoutItem2
                Options.Editing = False
              end
              object cxGridDBLayoutView1DT_HR_RESPOSTA: TcxGridDBLayoutViewItem
                DataBinding.FieldName = 'IFE_DT_HR_RESPOSTA'
                LayoutItem = cxGridDBLayoutView1LayoutItem6
                Options.Editing = False
              end
              object cxGridDBLayoutView1PEDIDO: TcxGridDBLayoutViewItem
                DataBinding.FieldName = 'IFE_PEDIDO'
                LayoutItem = cxGridDBLayoutView1LayoutItem4
                Options.Editing = False
              end
              object cxGridDBLayoutView1IFE_COD_CANCEL: TcxGridDBLayoutViewItem
                DataBinding.FieldName = 'IFE_COD_CANCEL'
                LayoutItem = cxGridDBLayoutView1LayoutItem8
                Options.Editing = False
              end
              object cxGridDBLayoutView1IFE_MOTIVO_CANCEL: TcxGridDBLayoutViewItem
                DataBinding.FieldName = 'IFE_MOTIVO_CANCEL'
                LayoutItem = cxGridDBLayoutView1LayoutItem9
                Options.Editing = False
              end
              object dxLayoutGroup3: TdxLayoutGroup
                AlignHorz = ahLeft
                AlignVert = avTop
                CaptionOptions.Text = 'Template Card'
                CaptionOptions.Visible = False
                Hidden = True
                ItemIndex = 3
                ShowBorder = False
                Index = -1
              end
              object cxGridLayoutItem2: TcxGridLayoutItem
                Parent = dxLayoutGroup3
                AlignHorz = ahLeft
                SizeOptions.Width = 360
                Index = 3
              end
              object cxGridLayoutItem3: TcxGridLayoutItem
                Parent = dxLayoutGroup3
                AlignHorz = ahLeft
                AlignVert = avTop
                SizeOptions.Width = 360
                Index = 1
              end
              object cxGridLayoutItem4: TcxGridLayoutItem
                Parent = dxLayoutGroup3
                SizeOptions.Width = 357
                Index = 0
              end
              object cxGridLayoutItem5: TcxGridLayoutItem
                Parent = dxLayoutGroup3
                Index = 2
              end
              object cxGridLayoutItem6: TcxGridLayoutItem
                Parent = dxLayoutGroup3
                Index = 4
              end
              object cxGridDBLayoutView1LayoutItem2: TcxGridLayoutItem
                Parent = dxLayoutGroup3
                Index = 5
              end
              object cxGridDBLayoutView1LayoutItem4: TcxGridLayoutItem
                Parent = dxLayoutGroup3
                Index = 6
              end
              object cxGridDBLayoutView1LayoutItem6: TcxGridLayoutItem
                Parent = dxLayoutGroup3
                Index = 7
              end
              object cxGridDBLayoutView1LayoutItem8: TcxGridLayoutItem
                Parent = dxLayoutGroup3
                Index = 8
              end
              object cxGridDBLayoutView1LayoutItem9: TcxGridLayoutItem
                Parent = dxLayoutGroup3
                Index = 9
              end
            end
            object cxGridLevel5: TcxGridLevel
              Caption = 'Novos Eventos'
              GridView = cxGridDBLayoutView1
            end
          end
          object Panel6: TPanel
            Left = 0
            Top = 0
            Width = 382
            Height = 46
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            BevelOuter = bvNone
            Caption = 'pnlPesquisa'
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ShowCaption = False
            TabOrder = 1
            object Label10: TLabel
              Left = 6
              Top = 4
              Width = 78
              Height = 13
              Caption = 'Pesquisa R'#225'pida'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label15: TLabel
              Left = 160
              Top = 4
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
            object Label16: TLabel
              Left = 248
              Top = 4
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
            object cxTextEdit2: TcxTextEdit
              Left = 6
              Top = 20
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.LookupItemsSorted = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              TextHint = 'Pesquisar (Ctrl + P)'
              Width = 151
            end
            object btnFiltrarEventos: TcxButton
              Left = 339
              Top = 3
              Width = 40
              Height = 40
              Hint = 'F1 - Para Filtrar'
              Align = alRight
              Caption = 'Filtrar [F1]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                424D361000000000000036000000280000002000000020000000010020000000
                000000000000C40E0000C40E0000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000001000000040000000B0000
                0011000000160000001A0000001B0000001C0000001C00000018000000150000
                000E000000050000000100000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000504091032122749931A38
                6AC61C417DE2214B95FF1F4893FF1E4692FF1C4491FF17397AE6122D63CA0D20
                479E03070F390000000700000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000100000001000000010000000F2A558EE8619CC8FFA6C6
                E0FFD2E0EFFFA7E7FAFF6CD1F1FF44BDE6FF3F98D9FF2565B8FF2966B7FF3174
                BBFF1E427DE20000001500000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000100000001000000030000000500000006000000153365A6FF9FE2F7FFDBF6
                FDFFF3FCFFFFABE9FAFF71D4F2FF49C0E8FF449DDAFF296DC1FF2E74C6FF419D
                E1FF275298FF0000001B00000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0001000000050000000D00000015000000190000001A396CAAFFADE7F9FFE3F8
                FDFFF7FCFFFFC1EFFBFF8FDFF6FF67CEEDFF5EAFE2FF3B7ECAFF3A80CCFF49A3
                E4FF29579BFF0000001B00000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000010000
                00030000000D231C1A695A4742E268534DFF241D1B6D4277B1FF91CBE7FFAECD
                E3FFB8C9E0FF6FADD6FF469BCEFF2E8BC5FF2B6FB9FF2155ABFF2662B4FF3B8A
                D2FF2D5B9DFF0000001A00000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000010000
                00060000001564504AF0C6B8AEFFDED4CDFF463E3976345B8EE289C6E4FFCAE4
                F2FFE8F2F9FFB6EDFCFF80DAF4FF59C9ECFF54A9E0FF3374C4FF3274C3FF3C8B
                D2FF21467CCE0000001100000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000010000
                0007070505276E5953FFD5C9BEFFE0D7D0FF4A413D78437CB6FFB3E9F9FFE3F8
                FDFFF7FCFFFFBAEDFCFF86DCF5FF5FCCECFF59ADE2FF3C82CDFF4288D1FF56AD
                E7FF3366A6FF0000001700000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000020000
                0009130F0E427C655FFFD5C8BDFFE0D7D0FF4C443F774984BCFFC0EDFAFFEAFA
                FDFFF9FCFFFFCDF3FDFFA1E5F7FF7DD8F1FF73BDE8FF4F92D5FF4E95D7FF5FB3
                EAFF386BAAFF0000001600000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000001000000020000
                000A1F1A185C846E67FFD4C7BCFFE0D7D0FF4D454077528EC2FFA1D0E9FFB5CE
                E3FFBAC9E0FF7BB2D7FF54A2D1FF3B95CAFF387CC0FF2C65B5FF3470BEFF4C99
                D8FF3A70AEFF0000001400000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000001000000030000
                000C2F2623778E776FFFD3C5BBFFE0D7D0FF4F47427640709EE498CBE7FFD0E6
                F3FFEBF3F9FFC4F0FCFF94E1F6FF6FD4EFFF69B8E7FF4587CEFF4486CCFF4C99
                D8FF2C5689CE0000000E00000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000001000000030000
                000E3C322F90957F76FFD2C4BAFFE0D7D0FF504943755394C8FFC2EEFAFFE8F9
                FEFFF8FDFFFFC6F1FCFF97E3F7FF73D5F0FF6EBBE8FF4F94D6FF559BDAFF6BBB
                ECFF437DB7FF0000001100000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000002000000060000
                00134D403CAB9D877CFFD1C3B9FFE0D7D0FF514A4574569ACBFFC6EFFBFFE9FA
                FEFFF8FDFFFFC9F2FCFF9CE4F7FF78D7F1FF73BEE9FF5498D8FF5A9FDCFF70BE
                EDFF4883BBFF0000001000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000002000000060000000F0B09
                09316C5A55E0A48D82FFD0C2B7FFE0D7D0FF544C47745A9FD0FFE3F8FCFFF3FC
                FEFFF3FDFEFFEFFBFEFFE8F9FEFFE1F7FDFFDAF4FDFFC5E9FAFFB2DFF7FFA4DD
                F6FF4B89BFFF0000000E00000000000000000000000000000000000000000000
                00000000000000000000000000010000000300000008030302173E33318D7964
                5DF8877169FF9D8479FF9A8376FF91776BFF4437327C5896BEEFA4CDE7FFC3DF
                EFFFCFE9F5FFE2F8FDFFD8F5FDFFCEF1FDFFC2EDFBFFA5D8F2FF97CEECFF81BB
                E1FF4277A4DB0000000A00000000000000000000000000000000000000000000
                00000000000000000000000000020000000809080724665751D189736BFFB29E
                94FFAE988EFFA38C80FF9E8678FF9A8173FF725F54CD3F3C3B89496478B7517E
                9DD4548BB0E55BA1D0FD5AA1D1FF5A9FD0FF579BCCFC467CA4D23C6A8DBA2A4B
                648A091015270000000300000000000000000000000000000000000000000000
                00000000000000000002000000060807061F6F5F5AD99F8B80FFC4B3A9FFC5B6
                ACFFB6A398FFAF9A8DFFAA9487FFA48E7EFF987F71FF83685CF8695448CD5B4A
                41A84F423A8D41342F842B242260030302100000000500000001000000010000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000001000000040000000C5B4E49AEA08B82FFC9BAB1FFD4C8C0FFD1C3
                BBFFC1AFA4FFBAA79BFFB39F92FFAE978AFFA28B7CFF8E7465FF856B5CFF8F76
                67FF998274FF957B6EFF7D655BFF4F423EB10000001100000005000000010000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000002000000072C26245B958279FFC9B9AFFFE6E3DAFFEAE8E1FFDCD1
                C9FFC8B8AEFFC3B1A6FFBCA79BFFB69F94FFAB9486FF977D6EFF836C5CFF8D74
                65FFA0887AFF9F8879FF937A6BFF7A635CFF26201E600000000A000000030000
                0001000000000000000000000000000000000000000000000000000000000000
                0001000000030000000C756761CEBDABA2FFDED7CFFFEFF0E8FFF0F1E9FFE6E2
                DAFFCFC1B7FFC9B8AEFFC2B0A3FFBAA79BFFAF998EFF9C8474FF876E5EFF8C72
                63FF9F887BFFA38D7FFF9B8172FF887063FF64534ED000000011000000050000
                0001000000000000000000000000000000000000000000000000000000000000
                000100000005221E1D459E8C84FFCFC2B8FFECEBE4FFF5FAF3FFF4F8F2FFECEC
                E4FFD7CBC1FFCFBFB4FFC6B4A9FFBEABA0FFB49F94FFA0877AFF866E5FFF8870
                61FF9A8475FFA68F83FF9F8677FF927968FF7F6962FF1D18174B000000080000
                0002000000000000000000000000000000000000000000000000000000000000
                0002000000074C434084B2A098FFDBD3CAFFF2F6EFFFF6FBF4FFF6FBF4FFF0F2
                EAFFDFD7CEFFD4C4BCFFCBB9AEFFC1AEA4FFB7A498FFA28B7FFF886F61FF866C
                5EFF968072FFA99286FFA38A7DFF967B6EFF866D63FF463B37940000000B0000
                0003000000000000000000000000000000000000000000000000000000000000
                0002000000087A6D68C5C1B2A9FFE5E2DAFFF6FAF3FFF7FBF4FFF8FAF3FFF7F7
                F0FFF6F4ECFFF2EEE7FFF9F7F0FFFAF8F1FFF9F7F0FFE8E2DAFFE3DCD4FFD2C8
                BFFFBCADA3FFB5A396FFA48B80FF997F72FF8A7163FF655651CA0000000E0000
                0003000000000000000000000000000000000000000000000000000000000000
                0002000000098F807BDECABCB2FFF0F0E7FFF9F9F2FFE0DED6FFC2BEB4FF9F97
                8CFF877C70FF84776CFF635444FF6C5E4EFF756658FF928678FFACA297FFC2BB
                B1FFDAD7CEFFEDEBE3FFEDE8E0FFBAA89CFF8C7063FF7B6A63EA0000000F0000
                0004000000000000000000000000000000000000000000000000000000000000
                000200000009A3938CF7E9E3DBFFD3CEC5FF786A5DFF685747FF6F5F51FF725F
                50FF776353FF7E6B5AFF8C7869FF98887AFFA29184FFAA9C90FFB3A699FFBCB1
                A7FFCDCAC0FFD1D2C6FFDADAD0FFEDEBE2FFD0C3B9FF86746DFA0000000E0000
                0004000000000000000000000000000000000000000000000000000000000000
                000200000007A59690F5F4F2EBFF776355FF7F6B5AFF8C7968FF8F7D6DFF8D79
                68FF8C7767FF907A6DFF9D897AFFA79588FFB19F92FFBAAA9EFFC4B6ACFFCDBF
                B7FFDDD7CEFFE5E4DDFFE9EAE2FFE6E3DBFFF2EFE8FF897770FA0000000D0000
                0003000000000000000000000000000000000000000000000000000000000000
                000100000005796E69B2D7CFC8FFDFD9CFFFA18D7EFF947E6FFF968173FF927F
                6FFF907B6AFF937F6EFF9E897AFFA89688FFB09E91FFB9A99BFFC3B4A8FFCCBF
                B4FFD9CFC6FFE7E3DCFFF2F1EAFFF6F4ECFFCFC5BEFF6B5F59B5000000090000
                0002000000000000000000000000000000000000000000000000000000000000
                0001000000020D0C0B19796E6AAFCBC1BAFFEEEAE3FFF2EEE6FFE3DCD3FFCDC3
                B7FFB7A89BFFB7A99CFF9F8B7BFFA59283FFAD9B8DFFC5B5AAFFD5CAC0FFE0D7
                CEFFEFE9E2FFF6F3ECFFECE7E0FFC1B5AEFF6D605CB20D0C0B20000000050000
                0001000000000000000000000000000000000000000000000000000000000000
                0000000000010000000300000006383331558F827ECCBEB1AAFFCFC5BDFFE1DB
                D4FFECE7E0FFEBE7E0FFF7F4EDFFFAF8F1FFF6F4EDFFEAE6DFFFEAE5DEFFDFD8
                D1FFC9BEB7FFB4A59EFF847771CD332E2B580000000A00000005000000020000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000100000002000000030000000611100F1F433D3B636D64
                609E8E827ECC90847FCFA4968FEBB2A29BFFA2938DEB8D807AD08B7D78CD685F
                5A9F3F3A3666100F0E2200000009000000050000000300000001000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000010000000100000002000000030000
                0005000000060000000600000007000000070000000800000007000000070000
                0006000000050000000300000002000000010000000100000000000000000000
                00000000000000000000000000000000000000000000}
              PaintStyle = bpsGlyph
              ParentShowHint = False
              ShowHint = True
              TabOrder = 1
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnFiltrarEventosClick
            end
            object edtDtinicialEvento: TJvDateEdit
              Left = 160
              Top = 20
              Width = 85
              Height = 21
              CheckOnExit = True
              DefaultToday = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 2
            end
            object edtDtFinalEvento: TJvDateEdit
              Left = 248
              Top = 20
              Width = 85
              Height = 21
              CheckOnExit = True
              DefaultToday = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 3
            end
          end
        end
      end
      object GroupBox3: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 0
        Width = 1356
        Height = 50
        Margins.Top = 0
        Align = alTop
        Caption = 'Status Restaurante'
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 2
        ExplicitWidth = 1352
        object lblMotivo: TLabel
          AlignWithMargins = True
          Left = 282
          Top = 14
          Width = 1030
          Height = 32
          Margins.Left = 10
          Margins.Top = 0
          Align = alClient
          Caption = 'Loja n'#227'o configurada'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          Layout = tlCenter
          ExplicitWidth = 136
          ExplicitHeight = 18
        end
        object edtStatusLoja: TcxTextEdit
          AlignWithMargins = True
          Left = 4
          Top = 14
          Margins.Top = 0
          Margins.Right = 0
          Align = alLeft
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Properties.AutoSelect = False
          Properties.HideSelection = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -15
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleDisabled.Color = clGray
          StyleDisabled.TextColor = clBlack
          StyleDisabled.TextStyle = [fsBold]
          TabOrder = 0
          Text = 'N'#227'o Configurado'
          Width = 237
        end
        object btnStatus: TcxButton
          AlignWithMargins = True
          Left = 241
          Top = 14
          Width = 28
          Height = 32
          Margins.Left = 0
          Margins.Top = 0
          Align = alLeft
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 40
          OptionsImage.Images = DMBase.ilControles
          OptionsImage.Layout = blGlyphTop
          TabOrder = 1
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          OnClick = btnStatusClick
        end
        object btnExcluirInterrupcao: TcxButton
          AlignWithMargins = True
          Left = 1318
          Top = 14
          Width = 34
          Height = 32
          Margins.Top = 0
          Align = alRight
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 4
          OptionsImage.Images = DMBase.ilControles
          TabOrder = 2
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          OnClick = btnExcluirInterrupcaoClick
          ExplicitLeft = 1314
        end
      end
    end
    object tsCardapio: TTabSheet
      Caption = 'Card'#225'pio'
      ImageIndex = 4
      object grpCategorias: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 0
        Width = 1356
        Height = 200
        Margins.Top = 0
        Align = alTop
        Caption = 'Categorias IFOOD'
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 0
        object Panel3: TPanel
          AlignWithMargins = True
          Left = 4
          Top = 163
          Width = 1348
          Height = 33
          Align = alBottom
          BevelOuter = bvNone
          Caption = 'pnlTopo'
          ShowCaption = False
          TabOrder = 0
          object btnListaCategorias: TcxButton
            Left = 0
            Top = 0
            Width = 123
            Height = 33
            Align = alLeft
            Caption = 'Listar'
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 16
            OptionsImage.Images = DMBase.ilControles
            TabOrder = 0
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnListaCategoriasClick
          end
          object btnAddCategorias: TcxButton
            Left = 123
            Top = 0
            Width = 125
            Height = 33
            Align = alLeft
            Caption = 'Adicionar Todos'
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 26
            OptionsImage.Images = DMBase.ilControles
            TabOrder = 1
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnAddCategoriasClick
          end
          object btnExcluirCategorias: TcxButton
            Left = 248
            Top = 0
            Width = 125
            Height = 33
            Align = alLeft
            Caption = 'Excluir Todos'
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 21
            OptionsImage.Images = DMBase.ilControles
            TabOrder = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnExcluirCategoriasClick
          end
          object btnExcluirCategoria: TcxButton
            Left = 373
            Top = 0
            Width = 125
            Height = 33
            Align = alLeft
            Caption = 'Excluir '
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 20
            OptionsImage.Images = DMBase.ilControles
            TabOrder = 3
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnExcluirCategoriaClick
          end
        end
        object cxgrdCategorias: TcxGrid
          Left = 1
          Top = 14
          Width = 1354
          Height = 146
          Align = alClient
          Anchors = [akLeft, akBottom]
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          LookAndFeel.Kind = lfUltraFlat
          LookAndFeel.NativeStyle = False
          LookAndFeel.ScrollbarMode = sbmClassic
          LookAndFeel.SkinName = 'TheAsphaltWorld'
          object cxgrdblytvwCategorias: TcxGridDBLayoutView
            Navigator.Buttons.CustomButtons = <>
            Navigator.Buttons.Insert.Visible = False
            Navigator.Buttons.Append.Visible = False
            Navigator.Buttons.Delete.Visible = False
            Navigator.Buttons.Edit.Visible = False
            Navigator.Buttons.Post.Visible = False
            Navigator.Buttons.Cancel.Visible = False
            Navigator.Buttons.Refresh.Visible = False
            Navigator.Buttons.SaveBookmark.Visible = False
            Navigator.Buttons.GotoBookmark.Visible = False
            Navigator.Buttons.Filter.Visible = False
            Navigator.InfoPanel.DisplayMask = '[RecordIndex] de [RecordCount]'
            Navigator.InfoPanel.Visible = True
            Navigator.Visible = True
            ScrollbarAnnotations.CustomAnnotations = <>
            OnFocusedRecordChanged = cxgrdblytvwCategoriasFocusedRecordChanged
            DataController.DataSource = DMIFOOD.dsCategorias
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsCustomize.ItemFiltering = False
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsSelection.HideFocusRectOnExit = False
            OptionsSelection.InvertSelect = False
            OptionsSelection.UnselectFocusedRecordOnExit = False
            OptionsView.NavigatorOffset = 0
            OptionsView.ScrollBars = ssVertical
            OptionsView.CenterRecords = False
            OptionsView.ItemPadding.AssignedValues = [lpavBottom, lpavLeft, lpavRight, lpavTop]
            OptionsView.ItemPadding.Bottom = 0
            OptionsView.ItemPadding.Left = 0
            OptionsView.ItemPadding.Right = 0
            OptionsView.ItemPadding.Top = 0
            OptionsView.MinValueWidth = 30
            OptionsView.RecordBorderWidth = 1
            OptionsView.RecordCaption.Visible = False
            OptionsView.RecordIndent = 0
            OptionsView.SeparatorWidth = 1
            OptionsView.ShowOnlyEntireRecords = False
            OptionsView.SingleRecordStretch = srsClient
            OptionsView.ViewMode = lvvmMultiRow
            object cxgrdblytvwCategoriasid: TcxGridDBLayoutViewItem
              Caption = 'ID'
              DataBinding.FieldName = 'id'
              PropertiesClassName = 'TcxLabelProperties'
              Properties.Alignment.Horz = taCenter
              LayoutItem = cxgrdblytvwCategoriasLayoutItem1
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdblytvwCategoriasexternalCode: TcxGridDBLayoutViewItem
              Caption = 'C'#243'digo'
              DataBinding.FieldName = 'externalCode'
              PropertiesClassName = 'TcxLabelProperties'
              LayoutItem = cxgrdblytvwCategoriasLayoutItem2
              Options.Editing = False
              Options.Focusing = False
              Styles.Content = cxstylTouchNegrito
            end
            object cxgrdblytvwCategoriasname: TcxGridDBLayoutViewItem
              Caption = 'Nome'
              DataBinding.FieldName = 'name'
              PropertiesClassName = 'TcxLabelProperties'
              LayoutItem = cxgrdblytvwCategoriasLayoutItem3
              Options.Editing = False
              Options.Focusing = False
              Styles.Content = cxstylTouchNegrito
            end
            object cxgrdblytvwCategoriastemplate: TcxGridDBLayoutViewItem
              Caption = 'Template'
              DataBinding.FieldName = 'template'
              PropertiesClassName = 'TcxLabelProperties'
              LayoutItem = cxgrdblytvwCategoriasLayoutItem4
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdblytvwCategoriasstatus: TcxGridDBLayoutViewItem
              Caption = 'Status'
              DataBinding.FieldName = 'status'
              PropertiesClassName = 'TcxLabelProperties'
              LayoutItem = cxgrdblytvwCategoriasLayoutItem5
              Options.Editing = False
              Options.Focusing = False
            end
            object cxgrdblytvwCategoriasindex: TcxGridDBLayoutViewItem
              Caption = 'Ordem'
              DataBinding.FieldName = 'index'
              PropertiesClassName = 'TcxLabelProperties'
              Properties.Alignment.Horz = taCenter
              LayoutItem = cxgrdblytvwCategoriasLayoutItem6
              Options.Editing = False
              Options.Focusing = False
            end
            object dxLayoutGroup1: TdxLayoutGroup
              AlignHorz = ahLeft
              AlignVert = avTop
              CaptionOptions.Text = 'Template Card'
              CaptionOptions.Visible = False
              Hidden = True
              ItemIndex = 3
              ShowBorder = False
              Index = -1
            end
            object cxgrdblytvwCategoriasLayoutItem1: TcxGridLayoutItem
              Parent = dxLayoutGroup1
              SizeOptions.Width = 276
              Index = 5
            end
            object cxgrdblytvwCategoriasLayoutItem2: TcxGridLayoutItem
              Parent = dxLayoutGroup1
              Index = 0
            end
            object cxgrdblytvwCategoriasLayoutItem3: TcxGridLayoutItem
              Parent = dxLayoutGroup1
              SizeOptions.Width = 230
              Index = 1
            end
            object cxgrdblytvwCategoriasLayoutItem4: TcxGridLayoutItem
              Parent = dxLayoutGroup1
              Index = 2
            end
            object cxgrdblytvwCategoriasLayoutItem5: TcxGridLayoutItem
              Parent = dxLayoutGroup1
              Index = 3
            end
            object cxgrdblytvwCategoriasLayoutItem6: TcxGridLayoutItem
              Parent = dxLayoutGroup1
              Index = 4
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = cxgrdblytvwCategorias
          end
        end
      end
      object grpProdutos: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 203
        Width = 916
        Height = 457
        Margins.Top = 0
        Align = alClient
        Caption = 'Produtos da categoria '
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 1
        object Panel4: TPanel
          AlignWithMargins = True
          Left = 4
          Top = 420
          Width = 908
          Height = 33
          Align = alBottom
          BevelOuter = bvNone
          Caption = 'pnlTopo'
          ShowCaption = False
          TabOrder = 0
          object btnListarProdutos: TcxButton
            Left = 0
            Top = 0
            Width = 125
            Height = 33
            Align = alLeft
            Caption = 'Listar'
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 16
            OptionsImage.Images = DMBase.ilControles
            TabOrder = 0
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnListarProdutosClick
          end
          object btnAddProdutos: TcxButton
            Left = 125
            Top = 0
            Width = 123
            Height = 33
            Align = alLeft
            Caption = 'Adicionar Todos'
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 26
            OptionsImage.Images = DMBase.ilControles
            TabOrder = 1
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnAddProdutosClick
          end
          object btnAttProduto: TcxButton
            Left = 248
            Top = 0
            Width = 123
            Height = 33
            Align = alLeft
            Caption = 'Att Produto'
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 18
            OptionsImage.Images = DMBase.ilControles
            TabOrder = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnAttProdutoClick
          end
          object btnExcluirProdutos: TcxButton
            Left = 371
            Top = 0
            Width = 125
            Height = 33
            Align = alLeft
            Caption = 'Excluir Todos'
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 21
            OptionsImage.Images = DMBase.ilControles
            TabOrder = 3
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnExcluirProdutosClick
          end
        end
        object cxgrdProdutos: TcxGrid
          Left = 1
          Top = 14
          Width = 914
          Height = 403
          Align = alClient
          Anchors = [akLeft, akBottom]
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          LookAndFeel.Kind = lfUltraFlat
          LookAndFeel.NativeStyle = False
          LookAndFeel.ScrollbarMode = sbmClassic
          LookAndFeel.SkinName = 'TheAsphaltWorld'
          object cxgrdblytvwProdutos: TcxGridDBLayoutView
            Navigator.Buttons.CustomButtons = <>
            Navigator.Buttons.Insert.Visible = False
            Navigator.Buttons.Append.Visible = False
            Navigator.Buttons.Delete.Visible = False
            Navigator.Buttons.Edit.Visible = False
            Navigator.Buttons.Post.Visible = False
            Navigator.Buttons.Cancel.Visible = False
            Navigator.Buttons.Refresh.Visible = False
            Navigator.Buttons.SaveBookmark.Visible = False
            Navigator.Buttons.GotoBookmark.Visible = False
            Navigator.Buttons.Filter.Visible = False
            Navigator.InfoPanel.DisplayMask = '[RecordIndex] de [RecordCount]'
            Navigator.InfoPanel.Visible = True
            Navigator.Visible = True
            ScrollbarAnnotations.CustomAnnotations = <>
            OnFocusedRecordChanged = cxgrdblytvwProdutosFocusedRecordChanged
            DataController.DataSource = DMIFOOD.dsProdutos
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsCustomize.ItemFiltering = False
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsSelection.HideFocusRectOnExit = False
            OptionsSelection.InvertSelect = False
            OptionsSelection.UnselectFocusedRecordOnExit = False
            OptionsView.NavigatorOffset = 0
            OptionsView.ScrollBars = ssVertical
            OptionsView.CenterRecords = False
            OptionsView.ItemPadding.AssignedValues = [lpavBottom, lpavLeft, lpavRight, lpavTop]
            OptionsView.ItemPadding.Bottom = 0
            OptionsView.ItemPadding.Left = 0
            OptionsView.ItemPadding.Right = 0
            OptionsView.ItemPadding.Top = 0
            OptionsView.MinValueWidth = 30
            OptionsView.RecordBorderWidth = 1
            OptionsView.RecordCaption.Visible = False
            OptionsView.RecordIndent = 0
            OptionsView.SeparatorWidth = 1
            OptionsView.ShowOnlyEntireRecords = False
            OptionsView.SingleRecordStretch = srsClient
            OptionsView.ViewMode = lvvmMultiRow
            object cxgrdblytvwProdutosid: TcxGridDBLayoutViewItem
              DataBinding.FieldName = 'id'
              LayoutItem = cxgrdblytvwProdutosLayoutItem1
            end
            object cxgrdblytvwProdutosexternalCode: TcxGridDBLayoutViewItem
              Caption = 'C'#243'digo'
              DataBinding.FieldName = 'externalCode'
              LayoutItem = cxgrdblytvwProdutosLayoutItem2
              Styles.Content = cxstylTouchNegrito
            end
            object cxgrdblytvwProdutosname: TcxGridDBLayoutViewItem
              Caption = 'Nome'
              DataBinding.FieldName = 'name'
              LayoutItem = cxgrdblytvwProdutosLayoutItem3
              Styles.Content = cxstylTouchNegrito
            end
            object cxgrdblytvwProdutosdescription: TcxGridDBLayoutViewItem
              Caption = 'Descri'#231#227'o'
              DataBinding.FieldName = 'description'
              LayoutItem = cxgrdblytvwProdutosLayoutItem4
            end
            object cxgrdblytvwProdutosavailability: TcxGridDBLayoutViewItem
              Caption = 'Disponibilidade'
              DataBinding.FieldName = 'availability'
              LayoutItem = cxgrdblytvwProdutosLayoutItem5
            end
            object cxgrdblytvwProdutosprice: TcxGridDBLayoutViewItem
              Caption = 'Pre'#231'o'
              DataBinding.FieldName = 'price'
              LayoutItem = cxgrdblytvwProdutosLayoutItem7
            end
            object cxgrdblytvwProdutosproductId: TcxGridDBLayoutViewItem
              DataBinding.FieldName = 'productId'
              LayoutItem = cxgrdblytvwProdutosLayoutItem11
            end
            object dxLayoutGroup2: TdxLayoutGroup
              AlignHorz = ahLeft
              AlignVert = avTop
              CaptionOptions.Text = 'Template Card'
              CaptionOptions.Visible = False
              Hidden = True
              ItemIndex = 5
              ShowBorder = False
              Index = -1
            end
            object cxgrdblytvwProdutosLayoutItem1: TcxGridLayoutItem
              Parent = dxLayoutGroup2
              Index = 4
            end
            object cxgrdblytvwProdutosLayoutItem2: TcxGridLayoutItem
              Parent = dxLayoutGroup2
              SizeOptions.Width = 292
              Index = 0
            end
            object cxgrdblytvwProdutosLayoutItem3: TcxGridLayoutItem
              Parent = dxLayoutGroup2
              Index = 1
            end
            object cxgrdblytvwProdutosLayoutItem4: TcxGridLayoutItem
              Parent = dxLayoutGroup2
              Index = 2
            end
            object cxgrdblytvwProdutosLayoutItem5: TcxGridLayoutItem
              Parent = dxLayoutGroup2
              Index = 3
            end
            object cxgrdblytvwProdutosLayoutItem7: TcxGridLayoutItem
              Parent = dxLayoutGroup2
              AlignHorz = ahClient
              AlignVert = avTop
              Index = 6
            end
            object cxgrdblytvwProdutosLayoutItem11: TcxGridLayoutItem
              Parent = dxLayoutGroup2
              Index = 5
            end
          end
          object cxGridLevel3: TcxGridLevel
            GridView = cxgrdblytvwProdutos
          end
        end
      end
      object grpComplementos: TGroupBox
        AlignWithMargins = True
        Left = 925
        Top = 203
        Width = 434
        Height = 457
        Margins.Top = 0
        Align = alRight
        Caption = 'Complementos'
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 2
        object Panel5: TPanel
          AlignWithMargins = True
          Left = 4
          Top = 420
          Width = 426
          Height = 33
          Align = alBottom
          BevelOuter = bvNone
          Caption = 'pnlTopo'
          ShowCaption = False
          TabOrder = 0
          object btnListarComplementos: TcxButton
            Left = 0
            Top = 0
            Width = 125
            Height = 33
            Align = alLeft
            Caption = 'Listar'
            Enabled = False
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 16
            OptionsImage.Images = DMBase.ilControles
            TabOrder = 0
            Visible = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnListarComplementosClick
          end
          object btnAdicionarComplementos: TcxButton
            Left = 125
            Top = 0
            Width = 125
            Height = 33
            Align = alLeft
            Caption = 'Adicionar Todos'
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 26
            OptionsImage.Images = DMBase.ilControles
            TabOrder = 1
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnAdicionarComplementosClick
          end
          object btnAtualizarComplementos: TcxButton
            Left = 250
            Top = 0
            Width = 125
            Height = 33
            Align = alLeft
            Caption = 'Atualizar Todos'
            Enabled = False
            LookAndFeel.NativeStyle = True
            OptionsImage.ImageIndex = 18
            OptionsImage.Images = DMBase.ilControles
            TabOrder = 2
            Visible = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnAtualizarComplementosClick
          end
        end
        object cxgrdCategoriaComplementos: TcxGrid
          AlignWithMargins = True
          Left = 4
          Top = 14
          Width = 426
          Height = 100
          Margins.Top = 0
          Margins.Bottom = 0
          Align = alTop
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          LookAndFeel.NativeStyle = True
          object cxgrdbtblvwCategoriaComplementos: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            FindPanel.InfoText = 'Pesquisa R'#225'pida'
            FindPanel.Position = fppBottom
            FindPanel.ShowClearButton = False
            FindPanel.ShowCloseButton = False
            FindPanel.ShowFindButton = False
            ScrollbarAnnotations.CustomAnnotations = <>
            OnFocusedRecordChanged = cxgrdbtblvwCategoriaComplementosFocusedRecordChanged
            DataController.DataSource = DMIFOOD.dsCategoriaComplementos
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Filter.AutoDataSetFilter = True
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                FieldName = 'COM_ID'
              end>
            DataController.Summary.SummaryGroups = <>
            FilterRow.ApplyChanges = fracImmediately
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsView.NoDataToDisplayInfoText = 'N'#227'o existem dados a serem exibidos.'
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            Preview.Visible = True
            Styles.Content = cxstylCor1
            Styles.ContentEven = cxstylCor2
            object cxgrdbtblvwCategoriaComplementossequence: TcxGridDBColumn
              Caption = 'Seq.'
              DataBinding.FieldName = 'sequence'
              Visible = False
            end
            object cxgrdbtblvwCategoriaComplementosexternalCode: TcxGridDBColumn
              Caption = 'C'#243'digo'
              DataBinding.FieldName = 'externalCode'
              Width = 58
            end
            object cxgrdbtblvwCategoriaComplementosname: TcxGridDBColumn
              Caption = 'Nome'
              DataBinding.FieldName = 'name'
              Width = 274
            end
            object cxgrdbtblvwCategoriaComplementosid: TcxGridDBColumn
              Caption = 'ID'
              DataBinding.FieldName = 'id'
              Visible = False
            end
            object cxgrdbtblvwCategoriaComplementosavailability: TcxGridDBColumn
              Caption = 'Disponibilidade'
              DataBinding.FieldName = 'availability'
              Visible = False
            end
            object cxgrdbtblvwCategoriaComplementosminQuantity: TcxGridDBColumn
              Caption = 'M'#237'nimo'
              DataBinding.FieldName = 'minQuantity'
              Visible = False
              Width = 79
            end
            object cxgrdbtblvwCategoriaComplementosmaxQuantity: TcxGridDBColumn
              Caption = 'M'#225'ximo'
              DataBinding.FieldName = 'maxQuantity'
              Visible = False
              Width = 104
            end
            object cxgrdbtblvwCategoriaComplementosoptions: TcxGridDBColumn
              Caption = 'Complmentos'
              DataBinding.FieldName = 'options'
              Visible = False
            end
          end
          object cxGridLevel7: TcxGridLevel
            GridView = cxgrdbtblvwCategoriaComplementos
          end
        end
        object cxgrdComplementos: TcxGrid
          AlignWithMargins = True
          Left = 4
          Top = 114
          Width = 426
          Height = 303
          Margins.Top = 0
          Margins.Bottom = 0
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          LookAndFeel.NativeStyle = True
          object cxgrdbtblvwComplementos: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            FindPanel.InfoText = 'Pesquisa R'#225'pida'
            FindPanel.Position = fppBottom
            FindPanel.ShowClearButton = False
            FindPanel.ShowCloseButton = False
            FindPanel.ShowFindButton = False
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = DMIFOOD.dsComplementos
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Filter.AutoDataSetFilter = True
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                FieldName = 'id'
                Column = cxGridDBColumn1
              end>
            DataController.Summary.SummaryGroups = <>
            FilterRow.ApplyChanges = fracImmediately
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsView.NoDataToDisplayInfoText = 'N'#227'o existem dados a serem exibidos.'
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            Preview.Visible = True
            Styles.Content = cxstylCor1
            Styles.ContentEven = cxstylCor2
            object cxGridDBColumn1: TcxGridDBColumn
              Caption = 'Seq.'
              DataBinding.FieldName = 'sequence'
              Width = 48
            end
            object cxGridDBColumn2: TcxGridDBColumn
              Caption = 'C'#243'digo'
              DataBinding.FieldName = 'externalCode'
              Width = 58
            end
            object cxGridDBColumn3: TcxGridDBColumn
              Caption = 'Nome'
              DataBinding.FieldName = 'name'
              Width = 221
            end
            object cxGridDBColumn4: TcxGridDBColumn
              Caption = 'ID'
              DataBinding.FieldName = 'id'
              Visible = False
            end
            object cxGridDBColumn5: TcxGridDBColumn
              Caption = 'Disponibilidade'
              DataBinding.FieldName = 'availability'
              Visible = False
            end
            object cxGridDBColumn6: TcxGridDBColumn
              Caption = 'M'#237'nimo'
              DataBinding.FieldName = 'minQuantity'
              Visible = False
              Width = 79
            end
            object cxGridDBColumn7: TcxGridDBColumn
              Caption = 'M'#225'ximo'
              DataBinding.FieldName = 'maxQuantity'
              Visible = False
              Width = 104
            end
            object cxGridDBColumn8: TcxGridDBColumn
              Caption = 'Complmentos'
              DataBinding.FieldName = 'options'
              Visible = False
            end
            object cxgrdbtblvwComplementosprice: TcxGridDBColumn
              Caption = 'Pre'#231'o'
              DataBinding.FieldName = 'price'
              Width = 118
            end
            object cxgrdbtblvwComplementosdescription: TcxGridDBColumn
              DataBinding.FieldName = 'description'
            end
          end
          object cxGridLevel4: TcxGridLevel
            GridView = cxgrdbtblvwComplementos
          end
        end
      end
    end
    object tsInterrupcoes: TTabSheet
      Caption = 'Interrup'#231#245'es'
      ImageIndex = 6
      object Panel7: TPanel
        AlignWithMargins = True
        Left = 3
        Top = 627
        Width = 1356
        Height = 33
        Align = alBottom
        BevelOuter = bvNone
        Caption = 'pnlTopo'
        ShowCaption = False
        TabOrder = 0
        object btnExcluirInterrupcoes: TcxButton
          Left = 253
          Top = 0
          Width = 128
          Height = 33
          Align = alLeft
          Caption = 'Excluir'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 21
          OptionsImage.Images = DMBase.ilControles
          TabOrder = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          OnClick = btnExcluirInterrupcoesClick
        end
        object btnIncluirInterrupcao: TcxButton
          Left = 125
          Top = 0
          Width = 128
          Height = 33
          Align = alLeft
          Caption = 'Incluir'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 67
          OptionsImage.Images = DMBase.ilControles
          TabOrder = 1
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          OnClick = btnIncluirInterrupcaoClick
        end
        object btnListarInterrupcoes: TcxButton
          Left = 0
          Top = 0
          Width = 125
          Height = 33
          Align = alLeft
          Caption = 'Listar'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 16
          OptionsImage.Images = DMBase.ilControles
          TabOrder = 2
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          OnClick = btnListarInterrupcoesClick
        end
      end
      object cxGrid2: TcxGrid
        AlignWithMargins = True
        Left = 3
        Top = 0
        Width = 1356
        Height = 624
        Margins.Top = 0
        Margins.Bottom = 0
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        LookAndFeel.NativeStyle = True
        LookAndFeel.ScrollbarMode = sbmHybrid
        LookAndFeel.SkinName = 'UserSkin'
        object cxgrdbtblvwInterrupcoes: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          FindPanel.InfoText = 'Pesquisa R'#225'pida'
          FindPanel.Position = fppBottom
          FindPanel.ShowClearButton = False
          FindPanel.ShowCloseButton = False
          FindPanel.ShowFindButton = False
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = DMIFOOD.dsInterrupcoes
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.Filter.AutoDataSetFilter = True
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          FilterRow.Visible = True
          FilterRow.ApplyChanges = fracImmediately
          OptionsBehavior.IncSearch = True
          OptionsCustomize.ColumnHiding = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.DataRowFixing = True
          OptionsCustomize.DataRowSizing = True
          OptionsCustomize.GroupRowSizing = True
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsSelection.MultiSelect = True
          OptionsSelection.CheckBoxPosition = cbpIndicator
          OptionsSelection.CheckBoxVisibility = [cbvDataRow, cbvGroupRow, cbvColumnHeader]
          OptionsSelection.ShowCheckBoxesDynamically = True
          OptionsView.NoDataToDisplayInfoText = 'N'#227'o existem dados a serem exibidos.'
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.GroupFooters = gfAlwaysVisible
          OptionsView.GroupRowStyle = grsOffice11
          OptionsView.Indicator = True
          Preview.Visible = True
          object cxgrdbtblvwInterrupcoesid: TcxGridDBColumn
            DataBinding.FieldName = 'id'
            Width = 265
          end
          object cxgrdbtblvwInterrupcoesstart: TcxGridDBColumn
            DataBinding.FieldName = 'start'
            Width = 120
          end
          object cxgrdbtblvwInterrupcoesend: TcxGridDBColumn
            DataBinding.FieldName = 'end'
            Width = 118
          end
          object cxgrdbtblvwInterrupcoesdescription: TcxGridDBColumn
            DataBinding.FieldName = 'description'
            Width = 705
          end
        end
        object cxGridLevel6: TcxGridLevel
          GridView = cxgrdbtblvwInterrupcoes
        end
      end
    end
    object tbPedido: TTabSheet
      Caption = 'Pedido'
      ImageIndex = 2
      object gbxPedido: TGroupBox
        Left = 0
        Top = 0
        Width = 241
        Height = 625
        Align = alLeft
        Caption = 'Detalhes do pedido'
        TabOrder = 0
        object lblPedido: TLabel
          AlignWithMargins = True
          Left = 12
          Top = 18
          Width = 217
          Height = 80
          Margins.Left = 10
          Margins.Right = 10
          Margins.Bottom = 10
          Align = alTop
          Alignment = taCenter
          AutoSize = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -32
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          Layout = tlCenter
          ExplicitLeft = 4
          ExplicitTop = -7
        end
        object imgPgto: TImage
          AlignWithMargins = True
          Left = 5
          Top = 469
          Width = 231
          Height = 105
          Align = alTop
          Center = True
          Transparent = True
          ExplicitLeft = -2
          ExplicitTop = 275
          ExplicitWidth = 237
        end
        object Label2: TLabel
          AlignWithMargins = True
          Left = 5
          Top = 450
          Width = 231
          Height = 13
          Align = alTop
          Caption = 'Imagem forma de pagamento'
          ExplicitWidth = 141
        end
        object btnPedidoVoltar: TButton
          AlignWithMargins = True
          Left = 12
          Top = 580
          Width = 148
          Height = 32
          Hint = 'Voltar para fila de pedidos...'
          Margins.Left = 10
          Margins.Right = 79
          Align = alTop
          Caption = 'Voltar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object gbxPedidoAlterarStatus: TGroupBox
          Left = 2
          Top = 108
          Width = 237
          Height = 339
          Align = alTop
          Caption = 'Alterar status do pedido'
          TabOrder = 1
          object rgPedidoAlterarStatus: TRadioGroup
            AlignWithMargins = True
            Left = 5
            Top = 18
            Width = 227
            Height = 239
            Align = alTop
            Items.Strings = (
              'Integrated - Integrado ao PDV'
              'Confirmated - Em preparo'
              'ReadyToDeliver - Pronto para entregar'
              'Dispatched - Saiu para entrega'
              'Delivered - Entregue'
              'Rejected - Erro na integra'#231#227'o'
              'Solicitar cancelamento pedido'
              'Aceitar cancelamento feito pelo cliente'
              'Negar cancelamento feito pelo cliente')
            TabOrder = 0
          end
          object btnPedidoAlterarStatus: TButton
            AlignWithMargins = True
            Left = 12
            Top = 263
            Width = 144
            Height = 32
            Hint = 'Altera o status do pedido selecionado'
            Margins.Left = 10
            Margins.Right = 79
            Align = alTop
            Caption = 'Alterar status pedido'
            CommandLinkHint = 'Altera o status do pedido selecionado'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 1
          end
          object btnAceitar: TButton
            AlignWithMargins = True
            Left = 12
            Top = 301
            Width = 144
            Height = 32
            Hint = 'Altera o status do pedido selecionado'
            Margins.Left = 10
            Margins.Right = 79
            Align = alTop
            Caption = 'Aceitar Pedido UP'
            CommandLinkHint = 'Aceitar o Pedido no UP'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 2
          end
        end
      end
      object mPedido: TMemo
        AlignWithMargins = True
        Left = 244
        Top = 3
        Width = 1115
        Height = 619
        Align = alClient
        BorderStyle = bsNone
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentCtl3D = False
        ParentFont = False
        ScrollBars = ssVertical
        TabOrder = 1
        WordWrap = False
      end
      object Panel1: TPanel
        Left = 0
        Top = 625
        Width = 1362
        Height = 38
        Align = alBottom
        TabOrder = 2
        object BtnIntegrar: TBitBtn
          Left = 140
          Top = 0
          Width = 136
          Height = 36
          Caption = 'Aceitar'
          Glyph.Data = {
            36100000424D3610000000000000360000002800000020000000200000000100
            2000000000000010000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0001000000010000000200000004000000050000000600000007000000070000
            0006000000050000000400000002000000010000000100000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000001000000010000
            0003000000060000000B0000001000000015000000180000001A0000001A0000
            001800000016000000110000000C000000070000000400000001000000010000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000010000000100000003000000070000
            000E0000001707140E4D133324951D4E38D11D513BD9246448FF246448FF1E51
            3BD91C4E38D11233249607140F4F000000190000001000000008000000040000
            0001000000010000000000000000000000000000000000000000000000000000
            000000000000000000000000000100000001000000040000000B000000150C21
            176B1F563FE1257151FF278963FF299D72FF2AA176FF2BB07FFF2BAF80FF2AA2
            76FF2A9E72FF278964FF267151FF20573FE20C21186D000000180000000D0000
            0005000000010000000100000000000000000000000000000000000000000000
            0000000000000000000100000001000000050000000D040C09361C503ACF2678
            56FF2AA074FF2CB180FF2BB180FF2CB081FF2CB081FF2CB180FF2CB181FF2CB1
            80FF2CB080FF2CB081FF2CB180FF2AA074FF277957FF1D5039D1040C093A0000
            0010000000060000000100000001000000000000000000000000000000000000
            00000000000000000001000000050000000E09191255236248F029946BFF2CB1
            81FF2CB181FF2CB181FF2CB282FF2CB282FF2CB282FF2CB282FF2DB282FF2DB2
            82FF2CB182FF2CB281FF2CB181FF2CB181FF2CB181FF29956CFF246248F10919
            135A000000120000000600000001000000000000000000000000000000000000
            000000000000000000040000000C09191253256C4EFA2A9F74FF2CB181FF2DB1
            82FF2CB283FF2DB283FF2DB283FF2EB283FF2EB284FF2EB384FF2EB383FF2EB3
            84FF2EB384FF2EB283FF2EB383FF2EB383FF2DB282FF2DB182FF2A9F74FF256D
            4FFA091A12590000001000000005000000010000000000000000000000000000
            00000000000200000009050F0B38246549EE2EA47AFF2EB383FF2DB283FF2EB3
            83FF2EB384FF2EB385FF2EB484FF51C7A2FF60CFAEFF37B98DFF2EB485FF2FB5
            85FF2FB485FF2EB485FF2EB485FF2EB384FF2EB383FF2EB384FF2FB384FF2FA5
            7AFF23644AEF050F0B3E0000000C000000030000000100000000000000000000
            000100000005000000101D513BCB2E9770FF30B385FF2EB384FF2EB484FF2EB4
            85FF2FB586FF2FB586FF50C6A1FF32916EFF1E7652FF4AB995FF30B587FF31B6
            87FF30B686FF30B587FF30B587FF2FB586FF2EB486FF2EB485FF2EB485FF30B4
            86FF2E9871FF1D533CD000000016000000070000000100000000000000000000
            00020000000A0C231A652D7D5CFF34B689FF2EB384FF2EB485FF2FB586FF30B5
            86FF31B688FF4EC59FFF389774FF7CAE9AFFA2C4B6FF2F8C6AFF41BF95FF32B7
            89FF32B789FF31B688FF31B689FF31B688FF30B588FF30B686FF2FB486FF2EB4
            85FF34B68AFF2D7E5EFF0D241A6B0000000E0000000300000001000000010000
            00040000000F205B43DD32A67DFF30B587FF2FB586FF30B587FF31B688FF31B7
            88FF4BC49DFF3E9F7CFF6BA28BFFF9F5F1FFF5EFEAFF45896CFF4CB491FF35BB
            8DFF34B98BFF34B98AFF33B98AFF32B989FF32B789FF32B688FF31B688FF30B5
            87FF31B688FF33A77DFF215E44DF000000160000000700000001000000020000
            0007091B144E308061FF37B98BFF30B587FF30B688FF31B688FF33B78AFF48C4
            9BFF46A786FF5A967DFFF6F4F0FFF3E8DFFFF3E8DFFFC8D9D0FF247A58FF4FC5
            9EFF35BB8DFF35BB8DFF34BA8CFF34BA8BFF34BA8BFF33B98AFF32B989FF31B7
            88FF31B688FF37B98CFF308162FF0A1D15570000000B00000002000000020000
            0009153B2B923A9B78FF35B98BFF32B788FF32B989FF33B98BFF46C39AFF4CAF
            8EFF4A8A6FFFF4F4F1FFF4EAE2FFF4E9E0FFF3E8E0FFF7EDE7FF699D87FF409D
            7CFF3FC094FF37BC8FFF37BC8EFF36BB8EFF36BB8DFF35BA8DFF34BA8BFF34B9
            8BFF32B78AFF36BA8CFF3B9C79FF153C2C980000000E00000003000000020000
            000B1E553FC63DAC86FF35B88CFF33B78AFF33B98BFF45C398FF54B797FF4084
            67FFEAEFEAFFF5EBE3FFF2E6DEFFEDDFD6FFF4E9E1FFF4E9E0FFE3E8E1FF2570
            50FF56C19EFF39BE91FF39BE90FF38BD90FF37BC8FFF37BC8EFF35BB8DFF35BB
            8CFF33B98BFF35B98DFF3EAD87FF1E5640CA0000001100000004000000030000
            000C256A4EEC3EB88EFF34BA8CFF35B98CFF3FBF94FF57BD9DFF347B5CFFE5EC
            E8FFF6EDE6FFF1E6DDFFCAC3B6FF9DAA97FFEFE3DCFFF4EAE2FFF6EBE5FF9DBD
            AFFF318464FF4FC8A2FF3ABF94FF3ABF92FF39BE91FF38BD90FF37BD8FFF36BB
            8EFF35BB8CFF35BB8CFF3FB98FFF256D50ED0000001300000005000000030000
            000C287455FA43C096FF35BA8BFF36BB8DFF37B488FF1F704EFFC9D0C8FFF7ED
            E7FFF1E5DEFFBEBCB0FF2E7354FF246F4EFFB5B7A8FFF1E6DFFFF4EAE3FFF6F1
            ECFF548B72FF4EAD8DFF42C49AFF3CC195FF3BC094FF3BBF92FF39BE90FF39BD
            90FF37BC8EFF35BB8DFF44C197FF287657FA0000001300000005000000030000
            000B287656FA4CC49BFF35BC8DFF37BC8EFF37BC8EFF24805CFF608A72FFE4D5
            CCFFB2B5A7FF2C7757FF3CBD96FF3BBB93FF2B7151FFC8C3B6FFF4E9E2FFF5EB
            E4FFE1E8E2FF2D7355FF5FCAABFF40C59AFF3EC197FF3CC195FF3BC094FF3ABF
            92FF38BD90FF38BC8EFF4EC59DFF297859FA0000001200000005000000020000
            000A267052EC55C39FFF39BD91FF38BE90FF3ABE92FF3CC096FF257E5BFF4A7C
            61FF2B7F5EFF41CBA3FF45D3ACFF46D3ADFF39B28DFF3C7457FFDACFC5FFF5EB
            E4FFF7EDE8FFADC7BAFF2E8061FF5ED8B7FF43CDA4FF40C99FFF3DC399FF3CBF
            94FF3ABF92FF3BBF92FF56C5A0FF277256ED0000001100000004000000020000
            0008205D46C559BD9DFF3DC094FF3CC296FF43CDA6FF45D2ACFF44CEA8FF319D
            7AFF46D2ACFF48D5B0FF49D5B0FF49D5B0FF49D5B1FF34A481FF4C7B60FFE0D2
            CAFFF5ECE5FFF9F3EFFF699882FF459D7FFF57D6B3FF44CFA6FF43CDA4FF41C8
            A0FF3DC196FF3FC196FF5BBF9FFF205F47C80000000E00000003000000010000
            00061643328F58B194FF49CDA6FF47D2ACFF48D3AEFF49D5AFFF49D5B0FF4AD7
            B2FF4BD7B2FF4CD8B4FF4DD7B4FF4DD8B4FF4CD8B4FF4DD7B4FF329B78FF4B7B
            61FFDFD2C9FFF6EBE5FFEFF0ECFF468066FF58B699FF55D6B1FF45CFA7FF45CE
            A5FF43CAA3FF48C9A2FF58B295FF174433940000000B00000003000000010000
            00040B201848409E80FF63DEC0FF4BD4B1FF4CD7B2FF4DD7B3FF4ED7B4FF4FD8
            B4FF4FD9B7FF50DAB7FF50DAB7FF51DAB8FF51DAB7FF50DAB7FF51D9B7FF38A6
            84FF47795EFFDDD0C7FFF6ECE7FFF0F2EFFF478368FF61C1A5FF56D5B3FF47CF
            A8FF46CDA6FF62D8B8FF409C7DFF0B20184E0000000700000002000000000000
            0002000000072D7D62DA6CD4BBFF55D9B7FF51D8B5FF51D9B6FF53DAB8FF53DB
            BAFF54DCB9FF55DBBAFF55DCBBFF56DCBBFF55DCBAFF56DDBBFF56DDBAFF55DC
            BAFF40B090FF487A60FFD9CCC4FFF3E9E3FFEDF1EDFF4B876DFF67C7ACFF57D6
            B3FF4ED2ADFF6ECFB6FF29785DDC0000000E0000000400000001000000000000
            0001000000041231275B48A98CFF72E5CAFF56DBB9FF56DBBAFF58DCBCFF58DC
            BCFF59DDBDFF59DEBDFF5ADFBEFF5ADFBFFF5BDFBFFF5ADFBEFF5ADFBEFF59DE
            BDFF59DDBCFF47BB9AFF367559FFBAB9ADFFECDFD8FFDDDFDAFF237150FF45BA
            96FF70DFC3FF46A487FF10302561000000080000000200000000000000000000
            000000000002000000062B765EC66CCEB6FF6AE3C6FF5CDDBDFF5DDEBFFF5EDE
            C0FF5EDFC0FF5FE1C2FF60E1C2FF5FE1C2FF60E1C2FF5FE0C2FF5EE1C1FF5EE0
            C1FF5DDFBFFF5CDFBEFF55CFAFFF2E8464FF72937DFF8FA392FF2D8463FF63D8
            B9FF6DCBB1FF287259C80000000C000000040000000100000000000000000000
            00000000000100000003081410283B9679EC7EDFCBFF6FE4C9FF63E0C3FF63E0
            C3FF64E1C4FF65E2C4FF64E3C5FF64E3C5FF64E3C5FF65E3C5FF64E2C5FF63E2
            C4FF63E2C3FF61E0C1FF5FDFBFFF5EDEBDFF48B797FF2A8362FF61D2B5FF80DB
            C6FF379274ED07140F2D00000006000000020000000000000000000000000000
            00000000000000000001000000041028204644A689F982DFCBFF7EEAD3FF69E2
            C6FF69E3C7FF6AE4C7FF6AE4C8FF6AE5C9FF6AE4C8FF6AE4C8FF6AE4C8FF69E4
            C7FF68E3C6FF66E2C4FF64E0C2FF62DFC1FF61DDBEFF7AE5CDFF82DCC7FF40A2
            83FA0E271F4A0000000700000002000000000000000000000000000000000000
            000000000000000000000000000100000004102921453F9E81EE77D5BEFF93F1
            DFFF7BE9D1FF6FE5CAFF6FE6CBFF70E6CBFF70E6CBFF6FE7CCFF6EE6CBFF6DE6
            CAFF6CE4C8FF6BE3C6FF69E2C5FF75E5CBFF92EEDAFF75D2BAFF3B9B7CEE0F28
            204A000000070000000200000001000000000000000000000000000000000000
            000000000000000000000000000000000001000000030814102335856DC85ABF
            A3FF8BE4D2FF9DF4E5FF8DEFDCFF82EBD5FF7EEBD4FF75E8CFFF74E8CEFF7DEA
            D2FF7FEAD3FF8CEDDAFF9DF2E2FF8BE4D0FF58BEA1FF318469CA071410280000
            0006000000020000000100000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000100000002000000051738
            2E563D987CDA54BD9EFF75D4BCFF8EE6D3FF94EAD9FFA7F5E8FFA7F5E8FF95EA
            D9FF8DE6D3FF73D3BAFF52BB9CFF399679DA16392E5B00000007000000040000
            0002000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000001000000010000
            0003000000040D201A32255A4A82388D73C53B957ACE49B896FC49BA98FC3A95
            7ACF378D74C6235A4A840C201A34000000060000000400000002000000010000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0001000000010000000200000003000000040000000500000005000000050000
            0005000000040000000400000003000000020000000100000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000001000000010000000100000001000000010000
            0001000000010000000100000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000}
          TabOrder = 0
        end
        object btnEmPreparo: TBitBtn
          Left = 279
          Top = 0
          Width = 136
          Height = 36
          Caption = 'Preparando'
          Glyph.Data = {
            36100000424D3610000000000000360000002800000020000000200000000100
            2000000000000010000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0001000000010000000200000003000000050000000600000007000000080000
            0007000000060000000500000003000000020000000100000001000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000001000000010000
            0002000000050000000A00000010000000160000001A0000001C0000001E0000
            001C0000001A00000016000000100000000B0000000600000002000000010000
            0001000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000100000002000000050000
            000C000000150704022A311D0E6E633C1DB77A4924D8895125ED965929FF8850
            25ED784520D862391ABA2F1B0D6F0704022B000000160000000D000000060000
            0002000000010000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000010000000300000008000000120F09
            05355E3B1EAC995D30F8AD7745FFC18F5CFFCF9E6BFFD5A773FFDBAE7AFFD5A6
            72FFCD9D69FFBF8C59FFAA7141FF945729FB5A3418AD0E080438000000140000
            0009000000030000000100000000000000000000000000000000000000000000
            00000000000000000000000000010000000300000009000000163521116F9760
            32F3B78352FFD7AA75FFDBAC76FFD8A770FFD7A369FFD6A167FFD4A065FFD5A1
            67FFD6A268FFD7A56DFFDAAA74FFD5A772FFB37C4AFF8F5428F6311D0D710000
            00180000000A0000000300000001000000000000000000000000000000000000
            0000000000000000000100000002000000090000001856371E9BA97140FFD3A5
            73FFDBAD77FFD7A56BFFD19B60FFC88E50FFC08445FFBC7F40FFBB7B3CFFBC7D
            3FFFBF8242FFC68B4EFFCF985CFFD6A267FFD9AA72FFD6A76FFF9D6233FF4F2E
            159E0000001A0000000A00000002000000010000000000000000000000000000
            00000000000100000001000000070000001554371F96B17B4AFFD9AD7AFFD9A8
            71FFD4A167FFC48A4CFFC38A52FFDBB999FFEDDDCDFFF8F1EBFFFEFEFEFFF7EF
            E8FFECDBCBFFDAB896FFC1874EFFC28648FFD29C61FFD7A56BFFD6A773FFA56B
            3BFF4B2D14980000001800000008000000020000000100000000000000000000
            00000000000100000005000000103725156CAE7847FFD9AE7DFFDBA973FFD19E
            64FFC08448FFDEBFA1FFF9F4F2FFFBF8F6FFFBF9F7FFFCF9F8FFFCFAFAFFFBF8
            F6FFF9F6F4FFFAF6F4FFF7F2EFFFDCBD9EFFBC7F43FFCF985DFFD8A46BFFD7A8
            73FF9F6434FF311D0E7000000012000000050000000100000000000000000000
            0001000000020000000A0C08052B9E6D3FF1D7AC7CFFDCAC76FFD39F67FFC288
            50FFEBDBCDFFF6F0EEFFF6F0EDFFF7F3F0FFF8F5F4FFFAF6F6FFFAF7F6FFF9F5
            F2FFF8F3F0FFF7F1EDFFF5EEEAFFF5EEECFFEAD9CAFFBE834AFFCF995EFFD9A6
            6DFFD1A370FF8F5629F10B0603300000000B0000000200000001000000000000
            000100000004000000115D40269CC59666FFDDB07BFFD8A972FFC08649FFE9D8
            C9FFF1EAE5FFBDADA4FFD9CEC9FFF5F0EEFFF7F2F0FFF8F3F1FFF8F3F2FFF6F1
            EEFFF6F0ECFFF4EEEAFFF3ECE7FFF1E9E3FFF0E7E2FFE8D6C5FFBC7E41FFD09E
            66FFDAAA72FFB98553FF5231179F000000140000000500000001000000000000
            00010000000808060323AB7849F8DDB282FFDEB17CFFC68E53FFDBBB9DFFEEE3
            DFFFEEE4DFFF473C37FF82746CFFD8CDC8FFF5EEEBFFF6EFEDFFF5EFEDFFF4EE
            EAFFF4EDE8FFF3EBE6FFF2E9E4FFEFE6E0FFEDE2DCFFEDE1DCFFD8B799FFC186
            4AFFDAAA71FFD8A975FF975B2EF8070402280000000900000001000000010000
            00020000000C3F2C1B6FC19262FFE0B480FFD9AB75FFC38D56FFEDE0DAFFEADE
            D8FFEDE1DBFFB9AEA9FF4E423DFF85776FFFD8CCC5FFF3ECE8FFF3ECE8FFF2E9
            E5FFF2E9E3FFF0E7E2FFEFE5E0FFEDE2DCFFECDFD8FFEADCD5FFEBDFD8FFBF85
            4DFFD5A269FFDCAC73FFB27D4CFF362110730000000F00000003000000010000
            00040000000F745232B2D1A777FFE0B582FFCF9C65FFD4B08FFFE6D7D1FFE9DB
            D4FFEADED8FFECE1DBFFBBAFAAFF544943FF877972FFD7CAC3FFF1E8E3FFEFE5
            E0FFEFE5DFFFEEE3DDFFEDE1DAFFEBDFD8FFE9DCD6FFE8D9D3FFE6D6D0FFD1AC
            88FFCA935AFFDCAD75FFC79665FF643D1EB60000001300000005000000010000
            000400000012966C42DCDBB282FFE1B784FFC68F57FFDFC6B3FFE5D5CDFFE7D8
            D0FFE8DAD4FFEADDD7FFEBDFD9FFBBB0ABFF5A4E48FF80726CFFBDB0AAFFDAD0
            CCFFE7DCD6FFEADED7FFE9DCD6FFE8D9D3FFE7D8D1FFE6D6CEFFE3D3CAFFDCC2
            ADFFC0844AFFDDAF77FFD5A672FF825127DD0000001700000005000000010000
            000500000013A47141F8C89866FFCA9A68FFB27741FFC4AD9EFFC5B1A5FFC7B4
            AAFFCAB8AEFFCDBCB2FFD0BFB7FFD6C8C0FFAFA49EFF4A403BFF463B35FF685B
            54FFA7958AFFB19D92FFB39F94FFB6A197FFB8A499FFBAA69BFFBCA89DFFBDA7
            99FFBA7B3FFFDEB17AFFDAAC76FF955D2EF60000001800000006000000010000
            0005B07640FFAE743EFFAD723BFFAD6F39FFAC6D35FFAB6B32FFAA692FFFAA67
            2CFFA9652AFFA96427FFA86225FFA86123FFB58B68FF5D514AFFB29674FF584E
            4CFF2D3FBAFF293BBCFF2435B7FF202FB2FF1C29ADFF1724A9FF141FA5FFDCC9
            BDFFB57639FFDFB37DFFDFB37CFF9F6433FF0000001900000006000000000000
            0004B27D49FFEBCCA3FFEBC99CFFE9C496FFE8C090FFE6BB88FFE6B782FFE4B3
            7DFFE3B077FFE3B27AFFC89460FFAC8868FFD9CDC5FFAA9E97FF70635AFFAC9F
            98FFEDE2DCFFEDE1DCFFEDE1DCFFEBDFD9FFE2D1C8FFDFCDC2FFDDCAC0FFD5BC
            ADFFB97A40FFE1B67FFFE1B681FF9F6534FF0000001700000006000000000000
            0004B47F4AFFEDCFA7FFDDA96EFFDDA568FFDBA163FFDA9D5EFFD99A5AFFD897
            56FFDFA86EFFC99865FFAA8465FFD6CBC3FFEBE1DCFFEEE4DFFFEDE3DEFFEFE4
            DFFFEFE4DFFFEFE4DEFFEEE3DDFFEEE3DEFFE9DBD4FFDDC9BFFFDBC5BBFFCEAE
            99FFBF834AFFE2B982FFE0B480FF986133F30000001400000005000000000000
            0003B6804DFFEFD1A9FFDFAC72FFDEA96DFFDDA468FFDBA163FFDA9E5FFFDEA6
            6CFFD4A069FFA67040FFC6B7AEFFEAE0DCFFF0E8E2FFF0E8E2FFF0E8E2FFF0E8
            E2FFF1E7E3FFF1E7E2FFF0E7E2FFF0E6E1FFEFE5E0FFDBC6BCFFD7C1B5FFC297
            75FFCC9760FFE3BB85FFD9AE7DFF89572EDB0000001000000004000000000000
            0002B7834DFFF2D8B4FFE3B47EFFE0AC72FFDEA96EFFDDA569FFDCA366FFDDA4
            69FFDFB17CFFB5773FFFB1927AFFE1D7D2FFF0E9E4FFF2ECE7FFF2EBE7FFF2EC
            E7FFF2EBE6FFF3EBE7FFF3EBE7FFF3EBE7FFF1E8E3FFD9C2B7FFCFB6A8FFB67C
            47FFDBAE7AFFE5BB88FFCEA171FF6A4425B00000000B00000002000000000000
            0001B8844FFFF6E0BCFFEDC899FFE9C18EFFE4B67FFFE0AC71FFDEA96DFFDEA7
            6AFFE0AD75FFD7A875FFB1743BFFB49680FFDED5D1FFF0EAE6FFF4EFEBFFF5F0
            ECFFF5F0ECFFF5F0ECFFF6F0ECFFF6EFECFFECE0DBFFD2BAADFFBA8F6DFFC189
            51FFE7C08CFFE6C08CFFBD8C5AFF3A2615680000000700000001000000000000
            0000B98651FFF7E2BFFFEFCD9EFFEDCA99FFEBC694FFE9C18EFFE5B77FFFE0AD
            73FFE0AC71FFE2B27BFFD9AC7BFFB4763EFFAB835EFFCDBEB5FFE4DCD8FFEFE9
            E6FFF3EEEBFFF6F2EFFFF5F0EDFFF0EAE6FFD1BCB0FFBB9981FFB6793FFFE2B8
            85FFE7C08DFFE5BF90FFA36E3EF7060402170000000400000001000000000000
            0000BA8752FFF8E4C2FFF1D2A5FFF4DAB3FFF1D0A3FFECC897FFECC493FFE9C0
            8DFFE4B780FFE2B178FFE4B883FFE3BA8BFFC48D59FFAE723DFFAD815CFFBBA1
            8CFFCAB8A9FFD8D1CCFFCEBBADFFB89880FFAF7F57FFB2753FFFDFB583FFE9C2
            8FFFEAC493FFC89B6BFF593C2291000000080000000200000001000000000000
            0000BC8853FFF9E6C5FFF7DFBAFFDAB78DFFEBD1ACFFF1D2A4FFEECA9AFFECC8
            97FFECC694FFE9C18EFFE7BA83FFE6BC87FFEBC698FFE1BB8DFFCD9B69FFBE85
            50FFB77D46FFB1733AFFB87D46FFBE854FFFCD9C69FFE8C394FFE9C492FFE9C5
            92FFE1BC90FFA26F3EEF0C08051C000000030000000100000000000000000000
            0000BD8A54FFFAE8C8FFDBB88EFF7B5937AAC29360FFF3DCB8FFF2D3A7FFF0CF
            A0FFEECC9DFFEECB9BFFEDC999FFEAC290FFEAC08DFFEBC594FFEDCA9EFFEECE
            A2FFEFD0A4FFEED0A4FFEECEA0FFEDCC9DFFECC999FFEBC595FFEBC795FFE9C8
            9CFFB78250FF3A27175D00000005000000010000000000000000000000000000
            0000BE8B56FFDCB98FFF5E44297F000000035E452B82CA9E6EFFF3DCB9FFF3D8
            ADFFF2D3A5FFF1D1A4FFF1D0A2FFF0D0A1FFEECC9CFFEDC896FFEDC897FFEDC8
            97FFEDC897FFEDC897FFEDC897FFEDC897FFEDC897FFEECB9CFFEACBA0FFC090
            5EFF593F25850000000600000001000000000000000000000000000000000000
            0000BF8C56FF5E452A7E0000000000000001000000035F472D82C79A67FFEED6
            B1FFF7DFBAFFF4D8ACFFF3D6A9FFF2D5A7FFF2D3A6FFF0CFA1FFEECB9BFFEECC
            9BFFEECC9BFFEECB9BFFEFCC9BFFEECD9DFFF1D3A8FFE7C79CFFC08E5CFF5D42
            2987000000050000000200000000000000000000000000000000000000000000
            00005E462B7E000000000000000000000000000000010000000240312057B689
            5AEED9B486FFF4DCB9FFF7E1BBFFF6DCB3FFF5D9AFFFF4D7ABFFF2D2A5FFF0D0
            A1FFF2D1A4FFF2D3A8FFF3D6ADFFEFD1A8FFD3AA7BFFB28253F13E2D1C590000
            0004000000010000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000010C09
            06126D54368FC09460F6D4AD7EFFE4C49AFFEFD2ABFFF3D9B2FFF7DFBBFFF1D5
            AFFFEBCCA3FFE1BD91FFD0A677FFBB8D5CF66A5033910B080514000000020000
            0001000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0001000000010907050E40312154826442A7A07A52CDAF875AE2C79866FFAF86
            5AE29E7A50CE806240A73F3020540907050F0000000200000001000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000001000000010000000100000002000000020000
            0002000000020000000100000001000000010000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000}
          TabOrder = 1
        end
        object btnSaiu: TBitBtn
          Left = 418
          Top = 0
          Width = 136
          Height = 36
          Caption = 'Sair para Entregar'
          Glyph.Data = {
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
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000004A341F66B8824DFFB8824DFFB8824DFFB8824DFF4A34
            1F66000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000004A341F66B8824DFFB8824DFFB882
            4DFFB8824DFF4A341F6600000000000000000000000000000000000000000000
            00000000000000000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFF000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000B8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFF00000000000000000000000000000000000000000000
            00000000000000000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFF00000000000000000000000000000000000000000000
            00000000000000000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFF00000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFF00000000000000000000000000000000000000000000
            00000000000000000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFF00000000000000000000000000000000000000000000
            00000000000000000000B8824DFFB8824DFF0000000000000000000000000000
            000000000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFF000000000000000000000000000000000000
            0000B8824DFFB8824DFF00000000000000000000000000000000000000000000
            00000000000000000000B8824DFFB8824DFF0000000000000000000000000000
            000000000000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFF000000000000000000000000000000000000
            0000B8824DFFB8824DFF00000000000000000000000000000000000000000000
            00000000000000000000B8824DFFB47F4BF9B8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB47F4BF9B8824DFF00000000000000000000000000000000000000000000
            000000000000000000004F38216DB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB7814DFE4E37216C00000000000000000000000000000000000000000000
            000093683ECCB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFF93683ECC0000000000000000000000000000
            0000B8824DFFB8824DFFB8824DFFB8824DFFB8824DFF67492B8F000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000000066482B8EB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000000000000000
            00004F38216EB8824DFFB8824DFFB8824DFFB8824DFFAF7C49F30E0A06140000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000E0A0614AF7B49F2B882
            4DFFB8824DFFB8824DFFB8824DFF4F38216E0000000000000000000000000000
            00000000000000000000000000000000000046311D61B8824DFF67492B8F0000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000067492B8FB8824DFF4530
            1D5F000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000002020103986C40D3B37E4BF81811
            0A21000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000018110A21B37E4BF8976B3FD10101
            0102000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000003626174BB8824DFF7754
            32A5000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000775432A5B8824DFF352516490000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000000000008B623AC1B781
            4DFE261B10350000000000000000000000000000000000000000000000000000
            0000000000000000000000000000261B1035B7814DFE886039BD000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000000023190F31B27D
            4AF6B8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFB8824DFFB8824DFFB07C4AF422180E2F000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000001A12
            0B247351309FAA7847ECB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
            4DFFB8824DFFB8824DFFAA7847EB7351309F1A120B2400000000000000000000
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
            0000000000000000000000000000000000000000000000000000}
          TabOrder = 2
        end
        object btnFim: TBitBtn
          Left = 557
          Top = 0
          Width = 136
          Height = 36
          Caption = 'Finalizar'
          Glyph.Data = {
            36100000424D3610000000000000360000002800000020000000200000000100
            2000000000000010000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000010000000100000001000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000010000
            0003000000080000000A00000008000000030000000100000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000001000000050000
            0011000000220000002B00000022000000110000000600000001000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000100000005000000140000
            00312E170BAB592B14FF2C1309AB000000320000001400000005000000010000
            0000000000000000000000000000000000000000000000000000000000050000
            00140000001F0000001700000008000000010000000000000000000000000000
            000000000000000000000000000000000001000000050000001400000031331B
            0EAF814F30FF975D33FF774323FF2B1409B00000003300000015000000050000
            00010000000000000000000000000000000000000000000000030101021A1930
            4EB4284B7DFF1B3356C7050910460000000D0000000100000000000000000000
            000000000000000000000000000100000005000000130000002F371F10AD8C57
            35FFAA6C3CFFA06438FF975D33FF774323FF2B1409AF00000032000000140000
            000500000001000000000000000000000000000000000000000D132237861B2F
            4DAF0000002C0C172773213F6CE7060D16520000000B00000000000000000000
            0000000000000000000100000005000000120000002D3C2213AB935E39FFB06E
            3DFFAD6C3CFFAA6C3CFFA06438FF965D33FF774423FF2C1409AE000000310000
            00140000000500000001000000000000000000000001000000182B4A74E6060A
            1141000000080000000D05090F4522406DE90102032400000003000000000000
            00000000000100000004000000110000002B412715A999633DFFB67440FFB372
            3FFFB06E3DFFAD6C3CFFAA6D3CFFA06437FF975D33FF774423FF2B1409AD0000
            003000000013000000050000000100000000000000060D152157284369D00000
            0016000000010000000100000015192F4FB90E1A2D7B0000000B000000000000
            0001000000040000001000000028452B18A7A16940FFBD7942FFB97642FFB674
            40FFB3703FFFAF6F3DFFAD6C3CFFAA6C3CFFA06438FF975C33FF774323FF2B14
            09AC0000002E0000001300000005000000010000000B1D3049981A2C43920000
            000C00000000000000000000000C101E3383172C4BB000000011000000010000
            00040000000E00000025492E1AA3A86F44FFC57E46FFC27C44FFBC7743FFB976
            42FFB67340FFB3723FFFB06E3DFFAD6C3BFFAA6C3CFFA06438FF975D33FF7743
            23FF2B1409AB0000002D0000001200000005000000102B4568C90E17245A0000
            00060000000000000000000000080D18276A1C3459C200000013000000030000
            000D000000224C311CA1AF7447FFCC8249FFC98048FFC57E46FFDCB799FFE7D1
            BEFFBA7642FFC59066FFDCBDA5FFD5B298FFB88056FFAA6D3CFFA06438FF975D
            33FF774423FF2B1409AA0000002C000000120000001531517EEE04070B2A0000
            00020000000000000000000000080F1A2A6B1D3558BF000000110000000A0000
            001E4F331D9EB5784AFFD3874CFFCF854AFFCC8249FFB6723EFFB07347FFEBD8
            CAFFEFE1D7FFFFFFFFFFFFFFFFFFFFFFFFFFFAF5F2FFC39470FFAA6C3CFFA064
            38FF975D33FF774423FF2B1409A80000002A0000001F315485FF000000140000
            000000000000000000000000000A16273D8B182C479E0000000C000000125034
            1E98BB8255FFD98B4DFFD6884DFFD3874CFFCF854AFFC98049FFAC693AFFD2B3
            9DFFFAFAFAFFF0E8E2FF965B31FFA5714CFFF4EBE5FFFAF5F2FFAD6C3BFFAA6C
            3CFFA06438FF975D34FF774424FF2B140AA6000000342D4F81FF000000140000
            000100000000000000000000000E243D61C10E19276100000006000000159F67
            3BFFE5A97AFFDF9B64FFD98B4DFFD6884DFFD3874BFFCF854AFFBE8257FFF5F5
            F5FFD6BDAAFFEBD9C9FFE6CFBEFF9C5E34FFCEB29FFFFFFFFFFFC08B64FFAD6D
            3CFFAA6C3CFFA06437FF975C33FF774323FF2A1309A82A4D7EFF0000001A0000
            000400000001000000020203051B355785F80203051C000000020000000F4E33
            1E91C3885AFFE5A97AFFDF9A64FFD88B4EFFD6894DFFCD8349FFC6A58CFFF1F1
            F1FFBA855FFFAF7347FFEBD8CAFFE1CCBCFFE3D3C8FFFFFFFFFFBD8559FFAF6E
            3EFFAD6C3CFFAA6C3CFFA06437FF975C33FF764223FF291408A5000000270000
            000F000000040000000719273A76233855A60000000A00000000000000070000
            00134E341D91C3885AFFE5A97AFFDF9A64FFD98B4DFFC17943FFCBAB96FFEDED
            EDFFC98049FFAC6A3AFFB07347FFE3D3C7FFFDFDFDFFF0E3D9FFB67441FFB372
            3FFFB06E3EFFAD6D3CFFAA6C3CFFA06437FF975C34FF774423FF2C1409A10000
            00230000000E0000000E38557CDA0B1018390000000300000000000000020000
            0007000000124F341D8FC3885AFFE5A97AFFDF9A64FFC07942FFA96638FFD387
            4BFFCF854AFFC98048FFAC693AFFC7A68FFFFAFBFBFFECDACBFFBA7542FFB674
            41FFC79872FFCFA98BFFB27649FFAA6C3CFFA06438FF975D33FF774323FF2B14
            099F000000221A243366324866B3000000090000000000000000000000000000
            000200000006000000104F331D8DC3885AFFE5A97AFFDF9A64FFD98B4DFFD688
            4DFFD3874CFFCF854AFFB97340FFEAE0DBFFF3EDEAFFEBD9CAFFE8D1BFFFB06F
            3DFFD7B9A3FFFFFFFFFFBF8B64FFAD6D3CFFAA6C3CFFA06437FF975D33FF6E3C
            1FFF1E100A81496489E00B101632000000040000000000000000000000000000
            000000000001000000050000000E4F341E8CC3885AFFE5A97AFFDF9A64FFD98B
            4DFFD6884DFFD3874BFFAA6939FFF1F1F2FFDCC6B6FFB07347FFECD8CAFFE1CC
            BCFFF1E9E4FFEFE2D8FFB3723FFFB06E3EFFAD6D3CFFAA6C3CFF9E6237FF834E
            2AFF4D4D5AE32D3D52940000000B000000000000000000000000000000000000
            00000000000000000001000000050000000C4F331D89C3885AFFE5A97AFFDF9A
            64FFD88B4EFFD6894DFFA76537FFEAE6E1FFECE2DAFFB17246FFAF7347FFF5F0
            EEFFFDFDFDFFCC9A74FFB67440FFB4723FFFB06E3EFFAD6D3CFFA5673AFF8B66
            4EFF647189FF0101022500000009000000010000000000000000000000000000
            0000000000000000000000000001000000040000000A4E331D88C3885BFFE5A9
            79FFDF9A64FFD88B4EFFAC693AFFC59D80FFEDEEEEFFEEE9E6FFEFEAE7FFF8F7
            F8FFEDDFD5FFE3C8B2FFBA7642FFB67341FFB3723FFFAF6E3EFFA86D42FF7787
            A2FF603C2BFF0000001E00000008000000010000000000000000000000000000
            00000000000000000000000000000000000100000003000000094E331D87C388
            5AFFE5A97AFFDF9A64FFC67D46FFA96738FFBB8B67FFD1B7A5FFD2B8A6FFB783
            5EFFB37548FFCC9469FFBD7843FFBA7542FFBE8355FFC28F68FF918B92FF8E72
            62FF63351BFF0000001B00000007000000010000000000000000000000000000
            0000000000000000000000000000000000000000000100000003000000084F33
            1D86C3885AFFE5A97AFFDF9A64FFCC8247FFBB7441FFB9733FFFC77F46FFC980
            49FFC07944FFC47E46FFC07B44FFA66E43FF84522FFF839BBCFFA5948CFFA56E
            46FF69391DFF0000001800000006000000010000000000000000000000000000
            0000000000000000000000000000000000000000000000000001000000030000
            00084F331D86C3885AFFE5A979FFDF9A64FFD98B4DFFD6884DFFD3874BFFCF85
            4AFFCC8249FFC88047FFA56839FF583822A31009052E6E696DD2A3714EFFAF7D
            58FF6E3D1FFF0000001400000005000000010000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000010000
            0003000000074F331D85C3885AFFE5A97AFFDF9A64FFD98B4DFFD6884DFFD387
            4BFFCF854AFFC37B45FF925B33FF110A062B0000000F1009053784512FFF9B64
            3DFF502C18BC0000000F00000004000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000100000002000000074F331D85C3885AFFE5A97AFFDF9A64FFD98A4DFFD689
            4DFFD3874BFFBC7641FFA5683AFF5B3920A5110A0632583821A8A26A41FF8D59
            34FF29180D660000000800000002000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000100000002000000064F331D84C3885BFFE5A97AFFE19E6AFFDC92
            5AFFD6894DFFC97F47FFBC7641FFA6683AFF915B33FFA76C40FFA06A42FF3F26
            15890000000B0000000400000001000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000100000002000000064F331D84B87E51FFD09567FFE4A8
            78FFE2A778FFE0A478FFD39A6EFFC58E65FFBB855CFFA16C45FF432917870000
            000A000000040000000100000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000002000000053724145E6F4929B69F68
            3BFF9F683BFF9C663AFF9A6338FF976137FF674225B7311F1161000000080000
            0003000000010000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000100000003000000050000
            0006000000070000000700000007000000070000000600000004000000020000
            0001000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000001000000010000
            0001000000010000000200000002000000020000000100000001000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000}
          TabOrder = 3
        end
        object btnNegar: TBitBtn
          Left = 2
          Top = 0
          Width = 136
          Height = 36
          Caption = 'Negar'
          Glyph.Data = {
            36100000424D3610000000000000360000002800000020000000200000000100
            2000000000000010000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0001000000010000000200000004000000050000000600000007000000070000
            0006000000050000000400000002000000010000000100000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000001000000010000
            0003000000060000000B0000001000000015000000180000001A0000001A0000
            001800000016000000110000000C000000070000000400000001000000010000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000010000000100000003000000070000
            000E0000001706031B4D0F084595180B69D11A0B6FD91E0E87FF1E0D87FF180A
            6ED9170968D10F06449606021B4F000000190000001000000008000000040000
            0001000000010000000000000000000000000000000000000000000000000000
            000000000000000000000000000100000001000000040000000B000000150B06
            2E6B1C0F76E11F148FFF1C199AFF1A1EA4FF1A1FA5FF1823ACFF1822ACFF191E
            A5FF1A1DA3FF1B1899FF1D118DFF1A0C75E20A052C6D000000180000000D0000
            0005000000010000000100000000000000000000000000000000000000000000
            0000000000000000000100000001000000050000000D040311361C0F6ECF2119
            96FF1D21A8FF1C27B2FF1E2AB4FF202DBAFF212DBAFF232FBDFF232FBCFF202D
            B9FF202CB9FF1E2AB6FF1B26B0FF1B1FA5FF1E1492FF180B6AD10402103A0000
            0010000000060000000100000001000000000000000000000000000000000000
            00000000000000000001000000050000000E0A062455241788F02022A5FF202B
            B5FF2231BBFF2432BDFF2533BDFF2533BDFF2533BEFF2533BEFF2433BEFF2532
            BEFF2432BEFF2433BDFF2532BDFF222EBAFF1E2AB3FF1E1EA1FF1D1181F10804
            225A000000120000000600000001000000000000000000000000000000000000
            000000000000000000040000000C0A072553281C93FA2329ADFF2532BCFF2735
            BFFF2735C1FF2836BFFF2836C1FF2836C0FF2836C2FF2836C0FF2836C0FF2836
            C0FF2736C0FF2736C0FF2736BFFF2635BFFF2635BEFF2230BAFF1F25A9FF2114
            8BFA080523590000001000000005000000010000000000000000000000000000
            0000000000020000000906041638281E8CEE262FB2FF2935C0FF2A38C1FF2B38
            C2FF2A39C3FF2B39C2FF2A3AC2FF2B3AC3FF2C3AC3FF2C3AC3FF2C3AC3FF2B3A
            C3FF2B39C3FF2B3AC3FF2939C2FF2A38C2FF2938C2FF2837C0FF2634BFFF2228
            AEFF211585EF0503143E0000000C000000030000000100000000000000000000
            00010000000500000010241B77CB2B2EAFFF2C3BC2FF2D3BC4FF2E3DC4FF2D3D
            C4FF3140C5FF4556CFFF4F5ED2FF4454CEFF303FC7FF2F3EC5FF2F3EC5FF303F
            C6FF4453CEFF4D5DD3FF4555CFFF303FC5FF2C3CC3FF2D3BC4FF2B3AC3FF2A38
            C1FF2526A8FF1D1270D000000016000000070000000100000000000000000000
            00020000000A110D3465312BA5FF3040C4FF2F3FC5FF2F40C6FF3041C6FF3344
            C7FF4B5ACFFF434ABBFF3D41B2FF444CBDFF4A5AD0FF3344C8FF3344C9FF495A
            D1FF4249BAFF393BACFF3E44B6FF4958CDFF3343C7FF2F3FC5FF2E3EC5FF2E3D
            C5FF2E3CC2FF29219AFF0D08306B0000000E0000000300000001000000010000
            00040000000F2C2489DD323BBBFF3344C8FF3243C8FF3244C8FF3444C9FF4B5A
            CFFF4046B6FF9597D4FFE8E8F6FF8081CBFF4147B8FF4D5ED3FF4D5FD3FF3E45
            B7FF7E80C9FFE7E8F5FF9293D0FF3A3EB0FF4959CEFF3244C7FF3142C7FF3041
            C7FF3243C7FF2C35B6FF24187EDF000000160000000700000001000000020000
            00070E0C294E3A36ACFF3A4AC9FF3546C9FF3646CAFF3648C9FF3748CBFF4349
            B9FF9597D4FFF9F4F1FFF5ECE6FFF9F5F4FF8182CBFF4046B7FF3F45B6FF7F81
            C9FFF9F5F3FFF4EBE5FFF9F4F1FF9192D0FF3C41B3FF3648C9FF3546CAFF3445
            C9FF3344C8FF3747C7FF2F29A1FF0B0827570000000B00000002000000020000
            00091F1A59924044BBFF3E4ECCFF384ACCFF394CCBFF3A4CCCFF3B4DCCFF3B3E
            AFFFE3DADCFFE7D9D1FFF4EAE4FFF4EBE4FFF9F5F4FF7F81C9FF7F80C8FFF9F5
            F4FFF4E9E2FFF4E9E2FFF3E8E1FFE9E2E5FF3233A6FF3A4CCCFF384BCBFF384A
            CAFF3748CAFF3A4CCBFF373AB2FF181252980000000E00000003000000020000
            000B2F2882C6444FC7FF3D50CEFF3C4ECDFF3C50CFFF3D50CFFF3D51CFFF3B43
            B8FF6E68AFFFD6C2BBFFE9DAD2FFF4EBE5FFF4EBE5FFF9F6F5FFF9F6F4FFF4EA
            E4FFF4EAE3FFF4EAE3FFE5D6D0FF6A64ADFF343BB1FF3E50CEFF3C4FCDFF3B4D
            CDFF3A4DCCFF3C4ECDFF3F48C0FF251D77CA0000001100000004000000030000
            000C3A36A2EC4958CEFF4052D0FF3F52D0FF4053D0FF4054D1FF4155D1FF4255
            D1FF3940B4FF6D66AEFFD7C2BCFFE9DBD3FFF6ECE6FFF6ECE5FFF4ECE5FFF4EB
            E5FFF6EBE5FFE7D8D1FF6A63ABFF3339AEFF4054CFFF4054D0FF3F52D0FF3E52
            CFFF3D50CFFF3E50CFFF4554CBFF2F2694ED0000001300000005000000030000
            000C423CAFFA5061D5FF4154D1FF4256D1FF4356D2FF4357D2FF4458D3FF4559
            D3FF465AD2FF3E43B5FF6D67AFFFE9DAD4FFF7EDE9FFF6EDE9FFF6EDE8FFF6ED
            E6FFF4EBE5FF706AB4FF393EB1FF4559D1FF4459D3FF4358D2FF4357D2FF4256
            D1FF4054D0FF3F53D0FF4C60D3FF362CA0FA0000001300000005000000030000
            000B4541B1FA5B6DDAFF4557D3FF4559D3FF465AD4FF465BD4FF475CD4FF4A5F
            D5FF687ADDFF464BB6FF7A79C1FFF5EFE9FFF7F0E9FFF6EFE9FFF6EFE9FFF6EF
            E9FFF4ECE7FF7977BFFF3F43B1FF6578DCFF4A5ED5FF475BD4FF465AD4FF4559
            D3FF4357D2FF4356D1FF576BD8FF3830A4FA0000001200000005000000020000
            000A433FABEC6576DAFF485ED5FF475CD5FF485DD5FF5468D9FF687BDDFF8496
            E5FF5255BAFF8080C7FFFAF8F7FFF7F0EBFFF7F1EBFFF7F0EBFFF7F0EAFFF7F0
            EAFFF7F0EAFFFAF7F7FF7A7AC3FF4549B2FF7789E0FF5D70DBFF5063D8FF485D
            D5FF465BD4FF475BD4FF6372D8FF38309DED0000001100000004000000020000
            000839378FC56F7DDAFF4E63D9FF5167D8FF7084E1FF7C8FE4FF7D90E4FF5A5F
            BFFF7D7CC5FFFAF8F7FFF8F2EFFFF8F1EDFFF8F2ECFFE9DDD8FFDECEC8FFEADE
            D8FFF7F0EBFFF7F0EBFFFAF8F7FF7775C0FF4D51B6FF6B7FDFFF687CDEFF5F73
            DBFF4E62D6FF4D62D7FF6A77D5FF302B84C80000000E00000003000000010000
            00062A28668F747DD6FF6F83E1FF8092E4FF8295E5FF8295E5FF8295E6FF3A3B
            A9FFE8E2E7FFEDE3DEFFF9F2EFFFF8F3EFFFE8DDD9FF6F68ADFF6D65A9FFD8C6
            BFFFEADFD8FFF8F2ECFFF7F1ECFFEDE9EEFF2F2D9EFF6F84E2FF6E81E0FF6B7F
            DFFF677BDEFF6376DDFF6C73CFFF23205F940000000B00000003000000010000
            0004151430486F72D1FF9FB0EDFF8699E6FF879AE7FF879AE7FF889BE8FF4E53
            B7FF8179B0FFDCCBC4FFEADFDCFFE7DBD7FF6F68ADFF494DB3FF484CB3FF6C64
            A9FFD8C7C0FFE7DCD7FFEBDFD9FF7E75B0FF4245B0FF7589E2FF7287E2FF7083
            E2FF6C80E0FF889BE8FF5F5FC4FF11102D4E0000000700000002000000000000
            0002000000075757AEDAA8B5EBFF90A3E9FF8D9FE9FF8EA0E9FF8EA0E9FF8696
            E4FF4649B0FF7E75ADFFC3B1B7FF6D66ABFF4A4FB4FF8799E6FF8698E6FF474C
            B1FF6B64A9FFC2B0B6FF796FAAFF3A3CA8FF7587DEFF7A8EE5FF778BE3FF7489
            E3FF768AE3FF99A5E5FF4643A0DC0000000E0000000400000001000000000000
            0001000000042324455B7E82D9FFB0C1F2FF92A5EAFF93A5EBFF93A5EBFF93A5
            EBFF8A9AE4FF4F54B6FF3534A2FF565CBBFF8D9FE8FF8FA2EBFF8EA1EAFF899C
            E7FF5157B9FF2E2C9CFF454AB0FF7C8EE1FF8295E7FF7F92E6FF7C90E5FF798D
            E5FF9EB0EDFF6C6ECBFF1C1B4061000000080000000200000000000000000000
            000000000002000000065455A2C6A8B2E9FFA8B9F0FF97AAECFF98AAECFF98AA
            ECFF98AAECFF97AAECFF97A9ECFF96A9ECFF95A8ECFF94A7ECFF93A6EBFF91A4
            EBFF8FA3EAFF8DA0EAFF8B9FEAFF899CE9FF859AE8FF8397E8FF8194E6FF93A5
            EBFF9CA5E3FF464497C80000000C000000040000000100000000000000000000
            000000000001000000030F0F1C286B6EC5ECBDCAF2FFACBEF1FF9DAFEDFF9DAF
            EEFF9DAFEDFF9DAFEDFF9BAEEDFF9AADEDFF9AACEDFF99ABEDFF97AAEDFF96A9
            ECFF94A7ECFF91A5EBFF8FA3EAFF8CA0EAFF8A9EEAFF879BE9FF99ACEDFFB2C0
            EEFF5C5CBBED0C0C1A2D00000006000000020000000000000000000000000000
            00000000000000000001000000041D1D3646787BD5F9BFCBF2FFBCCCF5FFA1B4
            EFFFA1B3EFFFA1B3EFFFA0B3EEFF9FB1EFFF9EB1EFFF9DAFEEFF9BAEEEFF9AAD
            EEFF98ABEDFF95A9ECFF93A6ECFF90A4EBFF8EA1EAFFACBEF2FFB6C3EFFF696B
            CBFA1818324A0000000700000002000000000000000000000000000000000000
            0000000000000000000000000001000000041D1E36457074CBEEB0BAEEFFD0E0
            F9FFB5C6F3FFA5B7F0FFA5B7F0FFA3B6F0FFA3B5EFFFA1B4EFFF9FB2EFFF9EB0
            EEFF9CAEEEFF99ACEDFF97ABEDFFA6B9F0FFC7D8F7FFA8B1E9FF6466C4EE1A1A
            334A000000070000000200000001000000000000000000000000000000000000
            000000000000000000000000000000000001000000030E0F1A235E60AAC89196
            E4FFC4D0F4FFD7E7FBFFC7D7F7FFB8C8F4FFB3C4F3FFA6B8F0FFA4B7F0FFAFC0
            F2FFB1C2F2FFC0D1F6FFD2E3FAFFBFCCF2FF888EDEFF5556A6CA0D0D19280000
            0006000000020000000100000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000100000002000000052728
            4656686CBCDA878CE1FFAAB2ECFFC4D1F4FFCAD6F6FFDDECFCFFDCECFCFFC8D5
            F5FFC1CEF3FFA5AEEAFF8085DEFF6163B7DA2526475B00000007000000040000
            0002000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000001000000010000
            000300000004161728323E3F6E825F61A9C56366B2CE797EDBFC787CDAFC6064
            B1CF5C5EA9C63A3D6D8415162734000000060000000400000002000000010000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0001000000010000000200000003000000040000000500000005000000050000
            0005000000040000000400000003000000020000000100000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000001000000010000000100000001000000010000
            0001000000010000000100000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000}
          TabOrder = 4
        end
      end
    end
    object tbLoja: TTabSheet
      Caption = 'Restaurante'
      ImageIndex = 3
      object mLoja: TMemo
        Left = 0
        Top = 409
        Width = 1362
        Height = 254
        Align = alClient
        ReadOnly = True
        TabOrder = 0
      end
      object gbxRestauranteFecharPorTempo: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 159
        Width = 1356
        Height = 138
        Align = alTop
        Caption = 'Altera'#231#227'o de status de um restaurante por tempo determinado'
        TabOrder = 1
        Visible = False
        object Label3: TLabel
          AlignWithMargins = True
          Left = 5
          Top = 18
          Width = 1346
          Height = 26
          Align = alTop
          Caption = 
            'Mesma fun'#231#227'o utilizada no gestor de pedidos. Sua ideia '#233' ser uti' +
            'lizada em casos onde o restaurante ser'#225' fechado por qualquer imp' +
            'revisto (n'#227'o conseguir atender a demanda). Por tanto '#233' necess'#225'ri' +
            'o informar um valor em minutos em que o restaurante ir'#225' fichar f' +
            'echado. Ap'#243's esse prazo o restaurante '#233' aberto automaticamente. ' +
            #201' poss'#237'vel abrir o restaurante antes do prazo estabelecido'
          WordWrap = True
          ExplicitWidth = 1376
        end
        object btnRestauranteFechar: TButton
          AlignWithMargins = True
          Left = 9
          Top = 71
          Width = 202
          Height = 25
          Hint = 'Fecha o restaurante por um tempo determinado'
          Margins.Left = 10
          Margins.Right = 79
          Caption = 'Fechar o restaurante'
          CommandLinkHint = 'Fecha o restaurante por um tempo determinado'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          OnClick = btnRestauranteFecharClick
        end
        object btnRestauranteAbrir: TButton
          AlignWithMargins = True
          Left = 262
          Top = 71
          Width = 202
          Height = 25
          Hint = 'Abrir o restaurante que foi fechado por um tempo determinado'
          Margins.Left = 10
          Margins.Right = 79
          Caption = 'Abrir o restaurante'
          CommandLinkHint = 'Abrir o restaurante que foi fechado por um tempo determinado'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          OnClick = btnRestauranteAbrirClick
        end
        object ComboBox1: TComboBox
          Left = 9
          Top = 102
          Width = 202
          Height = 22
          Style = csOwnerDrawFixed
          TabOrder = 2
        end
      end
      object gbxRestauranteAlterarStatus: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 303
        Width = 1356
        Height = 103
        Align = alTop
        Caption = 'Altera'#231#227'o de status de um restaurante por tempo indeterminado'
        TabOrder = 2
        object Label4: TLabel
          AlignWithMargins = True
          Left = 5
          Top = 18
          Width = 1346
          Height = 13
          Align = alTop
          Caption = 
            'Diferente da op'#231#227'o anterior, nessa voc'#234' muda o status do restaur' +
            'ante ou para Dispon'#237'vel ou Indispon'#237'vel. Sem passar um parametro' +
            ' de tempo. Ou seja, o restaurante ir'#225' ficar fechado at'#233' que voc'#234 +
            ' reabra usando a mesma op'#231#227'o.'
          WordWrap = True
          ExplicitWidth = 1104
        end
        object btnAbrirRestaurante: TcxButton
          Left = 2
          Top = 34
          Width = 128
          Height = 67
          Align = alLeft
          Caption = 'Abrir Restaurante'
          LookAndFeel.NativeStyle = True
          OptionsImage.Glyph.SourceDPI = 96
          OptionsImage.Glyph.Data = {
            3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
            462D38223F3E0D0A3C7376672076657273696F6E3D22312E312220786D6C6E73
            3D22687474703A2F2F7777772E77332E6F72672F323030302F7376672220786D
            6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F313939
            392F786C696E6B2220783D223070782220793D22307078222076696577426F78
            3D2230203020333220333222207374796C653D22656E61626C652D6261636B67
            726F756E643A6E6577203020302033322033323B2220786D6C3A73706163653D
            227072657365727665223E262331333B262331303B3C7374796C652074797065
            3D22746578742F6373732220786D6C3A73706163653D22707265736572766522
            3E2E57686974657B66696C6C3A234646464646463B7D262331333B262331303B
            2623393B2E477265656E7B66696C6C3A233033394332333B7D3C2F7374796C65
            3E0D0A3C672069643D22D0A1D0BBD0BED0B95F31223E0D0A09093C672069643D
            22416464223E0D0A0909093C636972636C6520636C6173733D22477265656E22
            2063783D223136222063793D2231362220723D223134222F3E0D0A09093C2F67
            3E0D0A093C2F673E0D0A3C672069643D22D0A1D0BBD0BED0B95F32223E0D0A09
            093C706F6C79676F6E20636C6173733D2257686974652220706F696E74733D22
            382C31382031342C32342032352C31322032322C392031342C31382031312C31
            35202623393B222F3E0D0A093C2F673E0D0A3C2F7376673E0D0A}
          OptionsImage.ImageIndex = 17
          OptionsImage.Images = DMBase.ilControles
          OptionsImage.Layout = blGlyphTop
          TabOrder = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object btnFecharRestaurante: TcxButton
          Left = 130
          Top = 34
          Width = 128
          Height = 67
          Align = alLeft
          Caption = 'Fechar Restaurante'
          LookAndFeel.NativeStyle = True
          OptionsImage.Glyph.SourceDPI = 96
          OptionsImage.Glyph.Data = {
            3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
            462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2243
            6C656172486561646572416E64466F6F7465722220786D6C6E733D2268747470
            3A2F2F7777772E77332E6F72672F323030302F7376672220786D6C6E733A786C
            696E6B3D22687474703A2F2F7777772E77332E6F72672F313939392F786C696E
            6B2220783D223070782220793D22307078222076696577426F783D2230203020
            333220333222207374796C653D22656E61626C652D6261636B67726F756E643A
            6E6577203020302033322033323B2220786D6C3A73706163653D227072657365
            727665223E262331333B262331303B3C7374796C6520747970653D2274657874
            2F637373223E2E5265647B66696C6C3A234431314331433B7D3C2F7374796C65
            3E0D0A3C7061746820636C6173733D225265642220643D224D32372C34483543
            342E352C342C342C342E352C342C3576323263302C302E352C302E352C312C31
            2C3168323263302E352C302C312D302E352C312D3156354332382C342E352C32
            372E352C342C32372C347A204D32322C32306C2D322C326C2D342D346C2D342C
            3420202623393B6C2D322D326C342D346C2D342D346C322D326C342C346C342D
            346C322C326C2D342C344C32322C32307A222F3E0D0A3C2F7376673E0D0A}
          OptionsImage.ImageIndex = 17
          OptionsImage.Images = DMBase.ilControles
          OptionsImage.Layout = blGlyphTop
          TabOrder = 1
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          OnClick = btnFecharRestauranteClick
        end
      end
      object GroupBox1: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 1356
        Height = 150
        Align = alTop
        Caption = 'Visualizar todas as informa'#231#245'es do restaurante'
        TabOrder = 3
        object Label5: TLabel
          AlignWithMargins = True
          Left = 5
          Top = 18
          Width = 1346
          Height = 26
          Align = alTop
          Caption = 
            'Essa fun'#231#227'o possibilita visualizar todas as informa'#231#245'es do resta' +
            'urante. A ideia '#233' que essa fun'#231#227'o seja executada junto com o pol' +
            'ling (ou seja, a cada 30 segundos) pois nela '#233' poss'#237'vel verifica' +
            'r se a loja est'#225' dispon'#237'vel, o '#250'ltimo status da loja, tempo m'#233'di' +
            'o das entregas... Al'#233'm disso '#233' poss'#237'vel capturar a logo e foto d' +
            'e capa do restaurante.'
          WordWrap = True
          ExplicitWidth = 1323
        end
        object Label6: TLabel
          AlignWithMargins = True
          Left = 5
          Top = 55
          Width = 1346
          Height = 13
          Margins.Top = 8
          Align = alTop
          Caption = 
            'OBSERVA'#199#195'O: Para executar essa fun'#231#227'o '#233' necess'#225'rio que o ClientI' +
            'd possua uma permiss'#227'o especial. Verifique as permiss'#245'es no roda' +
            'p'#233' e veja se tem a permiss'#227'o "pos". Se n'#227'o tiver essa permiss'#227'o,' +
            ' n'#227'o '#233' poss'#237'vel utilizar a fun'#231#227'o. '
          WordWrap = True
          ExplicitWidth = 1118
        end
        object btnRestauranteVisualizarDetalhes: TcxButton
          Left = 2
          Top = 71
          Width = 147
          Height = 77
          Align = alLeft
          Caption = 'Visualizar informa'#231#245'es'
          LookAndFeel.NativeStyle = True
          OptionsImage.Glyph.SourceDPI = 96
          OptionsImage.Glyph.Data = {
            3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
            462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
            617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
            2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
            77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
            22307078222076696577426F783D2230203020333220333222207374796C653D
            22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
            3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
            303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
            63653D227072657365727665223E2E59656C6C6F777B66696C6C3A2346464231
            31353B7D262331333B262331303B2623393B2E5265647B66696C6C3A23443131
            4331433B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A23
            3732373237323B7D262331333B262331303B2623393B2E477265656E7B66696C
            6C3A233033394332333B7D262331333B262331303B2623393B2E426C75657B66
            696C6C3A233131373744373B7D3C2F7374796C653E0D0A3C672069643D225374
            6F7265223E0D0A09093C7265637420783D2232342220793D2231362220636C61
            73733D22526564222077696474683D223222206865696768743D223132222F3E
            0D0A09093C706F6C79676F6E20636C6173733D225265642220706F696E74733D
            2231362C323220382C323220382C313620362C313620362C323220362C323820
            382C32382031362C32382031382C32382031382C32322031382C31362031362C
            3136202623393B222F3E0D0A09093C7061746820636C6173733D225265642220
            643D224D32362C3448364C322C38763276302E3543322C31322E342C332E362C
            31342C352E352C313453392C31322E342C392C31302E3563302C312E392C312E
            362C332E352C332E352C332E3563312E392C302C332E352D312E362C332E352D
            332E3520202623393B2623393B63302C312E392C312E362C332E352C332E352C
            332E3573332E352D312E362C332E352D332E3563302C312E392C312E362C332E
            352C332E352C332E3573332E352D312E362C332E352D332E3556313056384C32
            362C347A222F3E0D0A093C2F673E0D0A3C2F7376673E0D0A}
          OptionsImage.ImageIndex = 16
          OptionsImage.Images = DMBase.ilControles
          OptionsImage.Layout = blGlyphTop
          TabOrder = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          OnClick = btnRestauranteVisualizarDetalhesClick
        end
      end
    end
    object tbRetorno: TTabSheet
      Caption = 'Retorno API iFood'
      object mRetorno: TMemo
        Left = 0
        Top = 0
        Width = 1362
        Height = 663
        Align = alClient
        ReadOnly = True
        ScrollBars = ssVertical
        TabOrder = 0
        WordWrap = False
      end
    end
    object tsLog: TTabSheet
      Caption = 'Log Card'#225'pio'
      ImageIndex = 6
      object mCardapio: TMemo
        Left = 0
        Top = 0
        Width = 1362
        Height = 663
        Align = alClient
        ReadOnly = True
        ScrollBars = ssVertical
        TabOrder = 0
      end
    end
  end
  object pnlTopo: TPanel
    AlignWithMargins = True
    Left = 3
    Top = 3
    Width = 1364
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    Caption = 'pnlTopo'
    ShowCaption = False
    TabOrder = 2
    ExplicitWidth = 1360
    object btnConfIFOOD: TcxButton
      Left = 0
      Top = 0
      Width = 153
      Height = 33
      Align = alLeft
      Caption = 'Configura'#231#227'o IFOOD'
      LookAndFeel.NativeStyle = True
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360900000000000036000000280000001800000018000000010020000000
        000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00767672FF7676
        72FF767672FF767672FF767672FF767672FFFFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00767672FFE6E2
        E2FFE6DEDEFFE6DEDEFFE6E2E2FF767672FFFFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00928E8EFF8E8A8AFFFFFFFF00FFFFFF00FFFFFF00767672FFD6D2
        CEFFDAD6D6FFDAD6D6FFD6D2CEFF767672FFFFFFFF00FFFFFF00FFFFFF008E8E
        8AFF928E8EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF008E8A8AFFA29E9EFFDEDADAFF96928EFF8A8A86FF7E7A7AFF726E6EFF6A66
        66FF6E6E6EFF6E6E6EFF6A6666FF726E6EFF7E7A7AFF8E8A8AFF96928EFFDEDA
        DAFFA29E9EFF8E8A8AFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008A86
        86FF9A9692FFD6D6D2FFB2AEAEFF7E7E7AFF5E5E5AFF424242FF565252FF7A76
        76FF8A8686FF8A8686FF7A7676FF565252FF424242FF5E5E5AFF7E7E7AFFB2AE
        AEFFD6D6D6FF9A9696FF8A8686FFFFFFFF00FFFFFF00FFFFFF00FFFFFF008682
        82FFD6D6D2FFB6B2AEFF7A7A76FF3E3E3AFF52524EFF9E9A9AFFEAEAEAFFFAFA
        FAFFFEFEFEFFFEFEFEFFFAFAFAFFEAEAEAFFA29E9AFF52524EFF3E3E3AFF7E7A
        7AFFB6B2AEFFD6D6D6FF868282FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF008E8E8AFFA29E9EFF5A5A56FF767272FFCAC6C6FFE6E6E2FFEAE6E6FFEAEA
        EAFFF2EEEEFFF2EEEEFFEAEAEAFFEAE6E6FFE6E6E6FFCAC6C6FF767272FF5A5A
        56FFA6A29EFF928E8AFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00868282FF6E6A6AFF767272FFC6C6C2FFDEDEDAFFE2E2DEFFC6C2C2FF7676
        72FF767672FF767672FF767672FFC6C2C2FFE2E2DEFFDEDEDAFFC6C6C2FF7672
        72FF6E6A6AFF868282FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF007A7676FF5A5A56FFAEAAA6FFD6D2D2FFDEDADAFFBEBEBAFF868282FFFFFF
        FF00FFFFFF00FFFFFF00FFFFFF00868282FFBEBEBAFFDEDADAFFD6D6D2FFAEAA
        A6FF5A5A56FF7A7676FFFFFFFF00FFFFFF00FFFFFF00767672FF767672FF7676
        72FF6E6A66FF7A7676FFC6C2BEFFD2CECEFFBABAB6FF868282FFFFFFFF009A96
        92FF8A8686FF8A8686FF9A9696FFFFFFFF00868282FFBEBAB6FFD6D2CEFFC6C2
        BEFF7A7A76FF6E6A6AFF767672FF767672FF767672FF767672FFAAA6A6FFAEAA
        A6FF726E6AFFA29E9EFFBEBAB6FFC6C2BEFF767672FFFFFFFF009A9696FF8A8A
        86FFAAA6A6FFAAA6A6FF8A8A86FF9A9696FFFFFFFF00767672FFC6C2BEFFBEBA
        BAFFA29E9EFF726E6EFFB2AEAAFFAEAAA6FF767672FF767672FFBAB6B6FFC2BE
        BEFF868282FFB6B2B2FFB2AEAEFFB2AEAAFF767672FFFFFFFF008A8A86FFB2AE
        AAFFCAC6C6FFCAC6C6FFB2AEAAFF8A8A86FFFFFFFF00767672FFB6B2AEFFB6B2
        AEFFBAB6B2FF8A8686FFC6C2BEFFBEBAB6FF767672FF767672FFBEBAB6FFC6C2
        BEFF9E9A96FFCAC6C6FFB2AEAAFFAEAAA6FF767672FFFFFFFF008E8A8AFFBAB6
        B2FFDEDAD6FFDEDAD6FFBAB6B2FF8E8A8AFFFFFFFF00767672FFB2AEAAFFB2AE
        AAFFCECAC6FF9E9A9AFFC6C2C2FFC2BEBAFF767672FF767672FFD2CECEFFDAD6
        D6FFBEBEBAFFD2CECEFFAEAAAAFF9E9A9AFF767672FFFFFFFF00A29E9EFF928E
        8EFFC2BEBEFFC2BEBEFF928E8EFFA29E9EFFFFFFFF00767672FFA29E9AFFB2AE
        AAFFD6D2CEFFC2BEBEFFDAD6D6FFD6D2D2FF767672FF767672FF767672FF7676
        72FFC6C6C2FFDEDADAFFBEBAB6FF8A8686FF96928EFF8A8686FFFFFFFF00A29E
        9EFF928E8AFF928E8AFFA29E9EFFFFFFFF008A8A86FF969292FF8A8686FFBEBA
        BAFFDEDEDAFFCAC6C6FF767672FF767672FF767672FFFFFFFF00FFFFFF00FFFF
        FF00827E7EFFD6D2D2FFDEDAD6FF868282FF7E7A7AFF96928EFF8A8A86FFFFFF
        FF00FFFFFF00FFFFFF00FFFFFF008E8A8AFF96928EFF7E7A7AFF868282FFDEDA
        DAFFD6D2D2FF827E7EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00928E8EFFBAB6B2FFEAE6E6FFBEBEBAFF767272FF6E6A6AFF7E7A7AFF7676
        72FF767672FF767672FF767672FF827E7AFF726E6AFF767272FFC2BEBEFFEAE6
        E6FFBAB6B6FF928E8EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF009A9692FFDAD6D6FFEEEAEAFFEEEEEAFFBEBAB6FF6A6666FF5A5A5AFF5252
        52FF424242FF424242FF525252FF5A5A5AFF6A6666FFBEBABAFFF2EEEEFFEEEE
        EAFFDEDADAFF9A9696FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008E8A
        8AFFFEFEFEFFDED6D6FFEAE6E6FFF6F6F2FFF6F6F2FFEAE6E6FF9E9A9AFF6662
        62FF4E4A4AFF4E4A4AFF666262FF9E9A9AFFEEEAE6FFF6F6F6FFF6F6F6FFEAE6
        E6FFDEDADAFFFEFEFEFF8E8E8AFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00928E
        8EFFBAB6B2FFFEFEFEFFEAE2E2FFF2EEEEFFCAC6C6FFEAEAEAFFFAFAFAFFFAF6
        F6FFF6F6F6FFF6F6F6FFFAF6F6FFFAFAFAFFEAEAEAFFCAC6C6FFF2EEEEFFEAE6
        E6FFFEFEFEFFBAB6B6FF928E8EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00928E8EFFBEBAB6FFFEFEFEFFA29E9EFF969692FF868282FFEAEAEAFFFEFE
        FEFFFEFEFEFFFEFEFEFFFEFEFEFFEAEAEAFF868282FF9A9692FFA29E9EFFFEFE
        FEFFBEBABAFF96928EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF0096928EFF96928EFFFFFFFF00FFFFFF00FFFFFF00767672FFF2EE
        EEFFF2EEEEFFF2EEEEFFF6F2EEFF767672FFFFFFFF00FFFFFF00FFFFFF009692
        8EFF969292FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00767672FFFEFE
        FEFFFEFEFEFFFEFEFEFFFEFEFEFF767672FFFFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00767672FF7676
        72FF767672FF767672FF767672FF767672FFFFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
      TabOrder = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnConfIFOODClick
    end
  end
  object tPolling: TTimer
    Enabled = False
    OnTimer = tPollingTimer
    Left = 1394
    Top = 356
  end
  object cxstylrpstryCores: TcxStyleRepository
    Left = 1392
    Top = 304
    PixelsPerInch = 96
    object cxstylCor1: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clWindow
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxstylCor2: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clGradientInactiveCaption
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxstylCor3: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clCream
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clDefault
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object cxstylInat: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 16358263
      TextColor = clWhite
    end
    object cxstylvalortuch: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clCream
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clCream
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clBlack
    end
    object cxstylTouchNegrito: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object actlstIFOOD: TActionList
    Left = 1392
    Top = 192
    object actAceitar: TAction
      Category = 'Ifood'
      Caption = 'actAceitar'
      OnExecute = actAceitarExecute
    end
    object actNegar: TAction
      Category = 'Ifood'
      Caption = 'actNegar'
      OnExecute = actNegarExecute
    end
  end
  object ActionManager1: TActionManager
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
                Action = actFaturado
                Caption = '&Faturado'
                ImageIndex = 1
              end
              item
                Action = actCancelados
                Caption = '&Cancelada'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actFaturado
            Caption = '&Faturado'
            ImageIndex = 1
          end
          item
            Action = actCancelados
            Caption = '&Cancelada'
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
                Action = actFaturado
                Caption = '&Faturado'
                ImageIndex = 1
              end
              item
                Action = actCancelados
                Caption = '&Cancelada'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actFaturado
            Caption = '&Faturado'
            ImageIndex = 1
          end
          item
            Action = actCancelados
            Caption = '&Cancelada'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actOrcamento
            Caption = '&Or'#231'amento'
            ImageIndex = 3
          end
          item
            Action = actFaturado
            Caption = '&Faturado'
            ImageIndex = 1
          end
          item
            Action = actCarga
            Caption = '&Em Carga'
            ImageIndex = 4
          end
          item
            Action = actCancelados
            Caption = '&Cancelada'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actOrcamento
            Caption = '&Or'#231'amento'
            ImageIndex = 3
          end
          item
            Action = actFaturado
            Caption = '&Faturado'
            ImageIndex = 1
          end
          item
            Action = actCarga
            Caption = '&Em Carga'
            ImageIndex = 4
          end
          item
            Action = actCancelados
            Caption = '&Cancelada'
            ImageIndex = 2
          end
          item
            Action = actInutilizada
            Caption = '&Inutilizada'
            ImageIndex = 8
          end>
      end
      item
        Items = <
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actOrcamento
            Caption = '&Or'#231'amento'
            ImageIndex = 3
          end
          item
            Action = actCarga
            Caption = '&Em Carga'
            ImageIndex = 4
          end
          item
            Action = actFaturado
            Caption = '&Faturado'
            ImageIndex = 1
          end
          item
            Action = actCancelados
            Caption = '&Cancelada'
            ImageIndex = 2
          end
          item
            Action = actUnidos
            Caption = '&Unificado'
            ImageIndex = 25
          end
          item
            Action = actBloqueado
            Caption = '&Bloqueado'
            ImageIndex = 7
          end>
      end
      item
        Items = <
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actOrcamento
            Caption = '&Or'#231'amento'
            ImageIndex = 3
          end
          item
            Action = actCarga
            Caption = '&Em Carga'
            ImageIndex = 4
          end
          item
            Action = actFaturado
            Caption = '&Faturado'
            ImageIndex = 1
          end
          item
            Action = actCancelados
            Caption = '&Cancelada'
            ImageIndex = 2
          end
          item
            Action = actUnidos
            Caption = '&Unificado'
            ImageIndex = 25
          end
          item
            Action = actBloqueado
            Caption = '&Bloqueado'
            ImageIndex = 7
          end>
      end
      item
        Items = <
          item
            Action = actDigitando
            Caption = '&Digitando'
            ImageIndex = 24
          end
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actFaturado
            Caption = '&Faturado'
            ImageIndex = 1
          end
          item
            Action = actCancelados
            Caption = '&Cancelada'
            ImageIndex = 2
          end
          item
            Action = actBloqueado
            Caption = '&Bloqueado'
            ImageIndex = 7
          end>
        ActionBar = ActionToolBar1
      end>
    Images = DMBase.ilCirculosStatus
    Left = 1392
    Top = 248
    StyleName = 'Platform Default'
    object actFaturado: TAction
      Category = 'Legenda'
      Caption = 'Faturado'
      ImageIndex = 1
      OnExecute = actFaturadoExecute
    end
    object actCancelados: TAction
      Category = 'Legenda'
      Caption = 'Cancelada'
      ImageIndex = 2
      OnExecute = actCanceladosExecute
    end
    object actAberto: TAction
      Category = 'Legenda'
      Caption = 'Aberto'
      ImageIndex = 0
      OnExecute = actAbertoExecute
    end
    object actOrcamento: TAction
      Category = 'Legenda'
      Caption = 'Or'#231'amento'
      ImageIndex = 3
      OnExecute = actOrcamentoExecute
    end
    object actCarga: TAction
      Category = 'Legenda'
      Caption = 'Em Carga'
      ImageIndex = 4
      OnExecute = actCargaExecute
    end
    object actInutilizada: TAction
      Category = 'Legenda'
      Caption = 'Inutilizada'
      ImageIndex = 8
    end
    object actBloqueado: TAction
      Category = 'Legenda'
      Caption = 'Bloqueado'
      ImageIndex = 7
      OnExecute = actBloqueadoExecute
    end
    object actDigitando: TAction
      Category = 'Legenda'
      Caption = 'Digitando'
      ImageIndex = 24
      OnExecute = actDigitandoExecute
    end
    object actUnidos: TAction
      Category = 'Legenda'
      Caption = 'Unificado'
      ImageIndex = 25
      OnExecute = actUnidosExecute
    end
  end
  object pmDelivery: TPopupMenu
    Images = DMBase.ilControles
    Left = 496
    Top = 320
    object IniciarPreparo1: TMenuItem
      Caption = 'Iniciar Preparo'
      ImageIndex = 42
      OnClick = IniciarPreparo1Click
    end
    object Pronto1: TMenuItem
      Caption = 'Pronto'
      ImageIndex = 31
      OnClick = Pronto1Click
    end
    object mniSolicitarEntregador1: TMenuItem
      Caption = 'Solicitar Entregador'
      ImageIndex = 30
      OnClick = mniSolicitarEntregador1Click
    end
    object Entregar1: TMenuItem
      Caption = 'Saiu Entrega'
      ImageIndex = 33
      OnClick = Entregar1Click
    end
    object Entregue1: TMenuItem
      Caption = 'Entregue'
      ImageIndex = 32
      OnClick = Entregue1Click
    end
    object Finalizado1: TMenuItem
      Caption = 'Finalizado'
      ImageIndex = 34
      OnClick = Finalizado1Click
    end
  end
  object pmImprmir: TPopupMenu
    Images = DMBase.ilControles
    Left = 816
    Top = 368
    object mniPedido1: TMenuItem
      Caption = 'Pedido'
      ImageIndex = 54
      OnClick = mniPedido1Click
    end
    object mniItensPreparo1: TMenuItem
      Caption = 'Itens para preparo'
      ImageIndex = 79
      OnClick = mniItensPreparo1Click
    end
  end
  object trycnm: TTrayIcon
    Hint = 'Clique para Abrir o IFOOD'
    BalloonHint = 'Clique duas vezes para Abrir a Integra'#231#227'o com IFOOD'
    BalloonTitle = 'Aten'#231#227'o IFOOD'
    BalloonTimeout = 5000
    BalloonFlags = bfInfo
    Icon.Data = {
      0000010001002020000001002000A81000001600000028000000200000004000
      0000010020000000000000100000000000000000000000000000000000000000
      0001000000010000000100000001000000010000000100000001000000010000
      0001000000038256FF02000000040000000800000010000000190101001A0101
      001A000000190000001000000008000000047E53FF0200000003000000010000
      0001000000010000000100000001000000010000000100000001000000010000
      0001000000010000000100000001000000010000000100000001000000010000
      00030000000801010311140D643C1D13976A2317B6992418BEA72519C4B22519
      C5B22418BFA72317B7991D14986A140D643C0101031100000007000000030000
      0001000000010000000100000001000000010000000100000001000000010000
      0001000000010000000100000001000000010000000100000001000000060503
      181B1B128C5B2418C0AC2A1CDCEC2B1DE4FB2C1DE7FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE7FF2B1DE4FB2A1CDCEC2418C0AC1B128B5B0504171B0000
      0006000000010000000100000001000000010000000100000001000000010000
      0001000000010000000100000001000000035637FF020000000B160F74402518
      C1AC2B1DE4FB2C1DE7FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE7FF2B1DE4FB2418C0AC160F
      72410000000B4F34FF0200000002000000010000000100000001000000010000
      00010000000100000001000000035537FF02000000081E149F64291BD8E22C1D
      E7FF2C1DE7FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE7FF2C1DE7FF291B
      D7E21E149B65000000084F33FF02000000040000000100000001000000010000
      000100000001000000011D139603000000072015A7692B1CE3F62C1DE7FE2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E6FE2B1CE2F71F14A16A000000091B1287030000000100000001000000010000
      00010000000100000001000000071F15A7612B1CE3F62C1DE6FC2C1DE7FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E7FF2C1DE6FC2B1CE2F71E149F62000000070000000100000001000000010000
      000100000002A871FF031B1290382A1BDCE12C1DE7FE2C1DE7FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2B1CE8FF2B1CE8FF2B1C
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE7FF2C1DE6FE291BD8E1191085399966FF0300000002000000010000
      00011A118A030B073B10271AD0A72C1DE7FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2D1EE8FF2B1CE8FF2B1CE8FF2A1BE8FF2B1B
      E8FF2C1CE8FF2C1DE8FF2D1EE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE7FF2619C7A809052C11170F7803000000010000
      0001583BFF022216B64E2C1DE6FB2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2D1FE8FF3223E9FF6E64EFFF8F87F2FF8D85F2FF6E63
      EFFF392BE9FF3021E8FF2F20E8FF2D1EE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE7FF2B1DE5FB2015A6505338FF0200000001130B
      640109042C0B281BD7A52C1DE7FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2D1E
      E8FF2D1EE8FF2D1FE8FF483BEBFFB5B0F6FFD0CCF8FFCDCAF8FFE3E2FAFFEFEE
      FCFFD6D3F9FF8E86F2FF786FF0FF2D1EE8FF2C1EE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE7FF2619CBA70402140A100952012B1C
      E5002115B02A2B1DE5EF2C1DE8FF2C1DE8FF2C1DE8FF2D1EE8FF2D1EE8FF2E1F
      E8FF2F20E8FF3325E9FF918AF2FF6D63EFFF3325E9FF3325E9FF3F31EAFF776D
      F0FFD5D2F9FFF9F9FDFFBEB9F7FF2F20E8FF2D1EE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2A1CDFEB1D13982C2619C5003826
      FF00271AD0582C1DE7FB2C1DE8FF2C1DE8FF2C1DE8FF2D1EE8FF2F20E8FF3224
      E9FF3223E9FF4739EBFF4E42EBFF2D1EE8FF2E1FE8FF2D1EE8FF2C1DE8FF2C1D
      E8FF8D84F2FFF4F3FCFFC5C1F7FF3224E9FF2E1FE8FF2D1EE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2B1DE5FB2317BC5A3524FF006144
      FF002A1BDD8B2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2E1FE8FF3223E9FFB8B3
      F6FFA09AF4FF3224E9FF2F20E8FF2D1EE8FF2D1EE8FF2C1DE8FF2D1EE8FF2D1E
      E8FF5144ECFF5144ECFF4B3EEBFF3122E8FF2E1FE8FF2D1EE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE7FF271ACF8D7450FF010000
      00042A1CE09A2C1DE8FF2C1DE8FF2C1DE8FF4235EAFFA7A0F4FF6F65EFFFBAB5
      F6FFD7D4F9FF3628E9FF594DEDFFB4AFF6FFB4AFF6FF746AEFFF2D1EE8FF5A4E
      EDFFB0ABF5FFB2ADF5FF7066EFFF3223E9FF8F87F2FFB0ABF5FF857CF1FFA7A1
      F4FF5E52EDFF2B1CE8FF2C1DE8FF2C1DE8FF2C1DE8FF281AD49C00000005190E
      7E062B1CE3A62C1DE8FF2C1DE8FF2C1DE8FF3F31EAFFE5E3FBFFA8A1F4FF9E97
      F3FFEFEEFCFF574BECFFBBB7F6FFFFFFFDFFFEFEFDFFF9F9FDFF8F87F2FFCAC6
      F8FFFFFFFDFFFEFEFDFFF8F8FCFF968FF3FFE2E0FAFFFEFFFDFFFDFDFDFFFEFE
      FDFF9B94F3FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF291BD8A810084D071A0E
      83062B1CE3A62C1DE8FF2C1DE8FF2C1DE8FF3122E8FFC6C3F8FFC8C4F8FF7A71
      F0FFF1F0FCFF756BEFFFBAB5F6FFFEFEFDFFFEFEFDFFFCFCFDFFE6E4FBFFD6D3
      F9FFFDFDFDFFFDFDFDFFFCFCFDFFE6E4FBFFE0DEFAFFFCFCFDFFFDFDFDFFFEFE
      FDFFBAB5F6FF2F20E8FF2D1EE8FF2C1DE8FF2C1DE8FF291BD9A8100951070000
      00032B1CE4992C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FFA39CF4FFE9E8FBFF7C73
      F0FFF0EFFCFF9B93F3FF7E75F0FFFAFAFDFFFDFDFDFFFCFCFDFFF3F2FCFF9C95
      F3FFF8F7FCFFFCFCFDFFFCFCFDFFF2F1FCFF9890F3FFF4F3FCFFFCFCFDFFFDFE
      FDFFDBD8FAFF3324E9FF2D1EE8FF2C1DE8FF2C1DE8FF291BD89B000000033423
      FF002B1CE4882C1DE8FF2C1DE8FF2C1DE8FF2B1CE8FF7167EFFFC7C3F8FF9A93
      F3FFEEEDFBFFEBE9FBFF9B94F3FF7C73F0FFD2CFF9FFDBD9FAFFA19AF4FF3324
      E9FF7A70F0FFD3D0F9FFDDDAFAFF9E97F4FF3223E9FF786EF0FFCECBF8FFEAE9
      FBFFF3F2FCFF5448ECFF2B1CE8FF2C1DE8FF2C1DE7FF281BD78A3927FF002C1D
      E9002B1CE4532C1DE8FB2C1DE8FF2C1DE8FF2B1CE8FF4033EAFF8F87F2FF6459
      EEFFA19BF4FFE7E5FBFF7066EFFF4234EAFF3729E9FF3A2CE9FF3021E8FF2E1F
      E8FF2E1FE8FF3123E9FF392BE9FF3021E8FF2E1FE8FF2E1FE8FF2F20E8FF786F
      F0FFF4F4FCFF796FF0FF2B1CE8FF2C1DE8FF2B1DE6FB271AD155291CDB002B1D
      E5002A1CE2242C1DE8E92C1DE8FF2C1DE8FF2C1DE8FF4032EAFFC4C0F7FF8D84
      F2FF3B2DEAFFA29CF4FFC6C2F7FF8A82F1FF2E1FE8FF2D1EE8FF2D1EE8FF2D1E
      E8FF2D1EE8FF2D1EE8FF2D1EE8FF2D1EE8FF2C1DE8FF2C1DE8FF2D1EE8FF473A
      EBFFCAC7F8FF7C73F0FF2C1DE8FF2C1DE8FF2B1CE4EA2618C725271ACC00291A
      DB002716CD032C1DE89E2C1DE8FF2C1DE8FF2C1DE8FF2E1FE8FF3223E9FF3123
      E9FF2E1FE8FF3021E8FF3123E9FF3021E8FF2D1EE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2E1F
      E8FF3223E9FF2F20E8FF2D1EE8FF2C1DE8FF2A1CDEA0180C7C062315B7002F27
      F3002C1FE9002C1CE7412C1DE8FA2C1DE8FF2C1DE8FF2D1EE8FF2D1FE8FF2D1E
      E8FF2D1EE8FF2D1EE8FF2D1FE8FF2D1EE8FF2C1EE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2D1E
      E8FF2D1FE8FF2D1EE8FF2D1EE8FF2C1DE7FA281AD642291ED6002A22D5002408
      B5022B1BE3012B1BE3022C1DE89E2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2A1CE09F2516BF04271ACB0120089F020000
      FF022C1DE7012C1AE6012C1DE82C2C1DE9DD2C1DE8FE2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FE2B1DE5DE291BD82D291CD8002818CE010000AA020000
      00012F10E3012D16E4002C1DE7002C1DE9512C1DE8F52C1DE8FC2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FC2C1DE7F52B1CE2522B1DE3001F0A9A032A10CA02000000010000
      0001000000012D18E5012C1EE8002B25EB002C1DE9582C1DE8F52C1DE8FE2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FE2C1DE8F52B1CE5594549FF032A1AD9002917D10100000001000000010000
      0001000000015400FF032C1DE8012B21E8002A23E6002C1DEA512C1DE9DD2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8DD2C1DE7513131FF032B1BDE012A1ADA015400FF0300000001000000010000
      000100000001000000010000FF032C1EE9012C1EE8002D1DE9002C1DEA2C2C1D
      E99F2C1DE8FA2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FF2C1DE8FA2C1DE99F2C1D
      EA2C2D1BE8002C1BE5002B1BE1010000FF030000000100000001000000010000
      00010000000100000001000000013F02FD022E1AEB013017EE002D1CEB012C1B
      EB022C1DEA412C1DE99F2C1DE9E92C1DE8FB2C1DE8FF2C1DE8FF2C1DE8FF2C1D
      E8FF2C1DE8FF2C1DE8FF2C1DE8FB2C1DE8E92C1DE99F2C1DEA422D1BEB022D1B
      EA012F17EC002E19E9014001FF03000000010000000100000001000000010000
      00010000000100000001000000010000000100000001340EF5022C1CEB012C1B
      EC012C1DEB002C1CEB012C1DEA242C1DEA532C1DE9882C1DE9992C1DE9A62C1D
      E9A62C1DE9992C1DE9882C1DE9532C1DEA242C1CEB012C1DEB002C1BEC012C1C
      EA01340EF4020000000100000001000000010000000100000001000000010000
      00010000000100000001000000010000000100000001000000015500FF022C14
      F1012C21E8002C1DEA002C1EE9002C1DE9002C1DE8003B0BFF022E1AEE042E1A
      EE043B0BFF022C1DE8002C1DE9002C1EE9002C1DEA002C21E8002C14F1015500
      FF02000000010000000100000001000000010000000100000001000000010000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000}
    PopupMenu = pmTray
    Visible = True
    OnBalloonClick = trycnmBalloonClick
    OnClick = trycnmClick
    Left = 517
    Top = 417
  end
  object pmTray: TPopupMenu
    Left = 597
    Top = 436
    object FecharIntegraoIFOOD1: TMenuItem
      Caption = 'Fechar Integra'#231#227'o IFOOD'
      OnClick = FecharIntegraoIFOOD1Click
    end
  end
  object pmEntrega: TPopupMenu
    Images = DMBase.ilControles
    Left = 984
    Top = 376
    object mniConsultarEntrega1: TMenuItem
      Caption = 'Consultar Entrega'
      ImageIndex = 35
      OnClick = mniConsultarEntrega1Click
    end
    object MenuItem3: TMenuItem
      Caption = 'Solicitar Entregador'
      ImageIndex = 30
      OnClick = mniSolicitarEntregador1Click
    end
    object mniCancelarEntregador1: TMenuItem
      Caption = 'Cancelar Entregador'
      ImageIndex = 4
    end
  end
end
