inherited frmManBalcaoTouch: TfrmManBalcaoTouch
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = 'Balc'#227'o Touch'
  ClientHeight = 770
  ClientWidth = 1225
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  ExplicitWidth = 1237
  ExplicitHeight = 808
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 715
    Width = 1225
    Height = 55
    TabOrder = 0
    ExplicitTop = 714
    ExplicitWidth = 1221
    ExplicitHeight = 55
    inherited btnCancelar: TcxButton
      Left = 534
      Height = 51
      Caption = 'Sair [Insert]'
      Enabled = False
      LookAndFeel.SkinName = ''
      Visible = False
      ExplicitLeft = 530
      ExplicitHeight = 51
    end
    inherited btnConfirmar: TcxButton
      Left = 210
      Height = 51
      Caption = 'Finalizar [F12]'
      LookAndFeel.SkinName = ''
      OptionsImage.Spacing = 2
      Visible = False
      ExplicitLeft = 206
      ExplicitHeight = 51
    end
    inherited btnFechar: TcxButton
      Left = 311
      Height = 51
      Enabled = False
      LookAndFeel.SkinName = ''
      Visible = False
      ExplicitLeft = 307
      ExplicitHeight = 51
    end
    inherited btn1: TBitBtn
      TabOrder = 8
    end
    object btnVender: TBitBtn
      Left = 979
      Top = 2
      Width = 122
      Height = 51
      Align = alRight
      Caption = 'Diversos [F9]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000063
        90FF006390FF006390FF006390FF006390FF006390FF006390FF006390FF0063
        90FF006390FF0000000000000000000000000000000000000000000000001CA2
        DCFF6AC6EFFF5EC1ECFF58BEECFF4BB9E9FF44B6E8FF36B0E5FF30AEE4FF30AE
        E4FF008DBBFF00628FFF000000000000000000000000000000000000000081CF
        F3FF77CCF1FF6AC6EFFF64C4EDFF58BEECFF55BDEBFF47B7E8FF41B5E7FF33AF
        E4FF30AEE4FF005D89FF00709FFF0000000000000000000000000000000087D1
        F4FF81CFF3FF71C9F0FF6EC8EFFF61C2EDFF5BC0ECFF4EBAEAFF47B7E8FF3AB2
        E6FF33AFE4FF005B87FF006D9BFF006390FF0000000000000000000000008AD2
        F4FF8AD2F4FF84D0F3FF7ACDF2FF6EC8EFFF67C5EEFF5BC0ECFF55BDEBFF47B7
        E8FF41B5E7FF0073A1FF005D89FF0086B5FF006390FF00000000000000008AD2
        F4FF8AD2F4FF8AD2F4FF84D0F3FF74CAF1FF6EC8EFFF61C2EDFF5BC0ECFF4EBA
        EAFF47B7E8FF007CACFF006591FF006390FF008FBFFF00000000000000008AD2
        F4FF8AD2F4FF8AD2F4FF8AD2F4FF84D0F3FF7ACDF2FF6EC8EFFF67C5EEFF5BC0
        ECFF55BDEBFF0086B5FF008AB9FF0093C3FF0096C7FF00000000000000008AD2
        F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF84D0F3FF74CAF1FF6EC8EFFF61C2
        EDFF5BC0ECFF008AB9FF008FBFFF0096C7FF0098C8FF00000000000000001CA2
        DCFF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF8AD2F4FF87D1F4FF81CFF3FF71C9
        F0FF1CA2DCFF0093C3FF0096C7FF0098C8FF0098C8FF00000000000000000094
        C3FF0094C3FF0094C3FF0094C3FF0094C3FF0094C3FF0094C3FF0094C3FF0094
        C3FF0094C3FF0096C7FF0098C8FF0098C8FF0098C8FF00000000000000000094
        C3FF8AD2F4FFFFFFFFFFE4AE88FFE4AE88FFE4AE88FFFFFFFFFFFFFFFFFF55BD
        EBFF4EBAEAFF41B5E7FF006390FF0098C8FF0098C8FF00000000000000000000
        00000094C3FFFFFFFFFFFFFFFFFFE4AE88FFE4AE88FFE4AE88FFFFFFFFFF0080
        AEFF55BDEBFF47B7E8FF41B5E7FF0098C8FF0098C8FF00000000000000000000
        0000000000000094C3FF8AD2F4FF30AEE4FF30AEE4FF30AEE4FF30AEE4FF30AE
        E4FF30AEE4FF5DF890FF2DC85DFF41B5E7FF006390FF00000000000000000000
        000000000000000000000094C3FF8AD2F4FF8AD2F4FF84D0F3FF7ACDF2FF6EC8
        EFFF67C5EEFF5BC0ECFF55BDEBFF47B7E8FF30AEE4FF00000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
      Layout = blGlyphTop
      ParentFont = False
      Spacing = 2
      TabOrder = 3
      OnClick = btnVenderClick
      ExplicitLeft = 975
    end
    object btnFinalizar: TBitBtn
      Left = 1101
      Top = 2
      Width = 122
      Height = 51
      Align = alRight
      Caption = 'Finalizar [F12]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      Layout = blGlyphTop
      NumGlyphs = 2
      ParentFont = False
      Spacing = 2
      TabOrder = 4
      OnClick = btnFinalizarClick
      ExplicitLeft = 1097
    end
    object dbnvgListaProduto: TcxDBNavigator
      Left = 635
      Top = 2
      Width = 222
      Height = 51
      Buttons.CustomButtons = <>
      Buttons.Images = Imagens
      Buttons.First.Enabled = False
      Buttons.First.Visible = False
      Buttons.PriorPage.ImageIndex = 0
      Buttons.Prior.Enabled = False
      Buttons.Prior.Visible = False
      Buttons.Next.Enabled = False
      Buttons.Next.Visible = False
      Buttons.NextPage.ImageIndex = 1
      Buttons.Last.Enabled = False
      Buttons.Last.Visible = False
      Buttons.Insert.Enabled = False
      Buttons.Insert.Visible = False
      Buttons.Append.Enabled = False
      Buttons.Append.Visible = False
      Buttons.Delete.Enabled = False
      Buttons.Delete.Visible = False
      Buttons.Edit.Enabled = False
      Buttons.Edit.Visible = False
      Buttons.Post.Enabled = False
      Buttons.Post.Visible = False
      Buttons.Cancel.Visible = False
      Buttons.Refresh.Enabled = False
      Buttons.Refresh.Visible = False
      Buttons.SaveBookmark.Enabled = False
      Buttons.SaveBookmark.Visible = False
      Buttons.GotoBookmark.Enabled = False
      Buttons.GotoBookmark.Visible = False
      Buttons.Filter.Enabled = False
      Buttons.Filter.Visible = False
      DataSource = DMOrcamento.dslLISTA_PRODUTO_TOUCH
      Align = alRight
      TabOrder = 5
      ExplicitLeft = 631
    end
    object btnProcurar: TBitBtn
      Left = 857
      Top = 2
      Width = 122
      Height = 51
      Align = alRight
      Caption = 'Proc. Produto [F4]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        36050000424D3605000000000000360400002800000010000000100000000100
        0800000000000001000000000000000000000001000000000000FF00FF008C6B
        6C0087707000AE877C000D7FA9006F7C88006D7C94001F7ECE000E80AA001180
        A7001081AB00048CB900078DBC000B8DBA000C8DBA00088EBC001285B0007882
        95006092BD005EA8BE000A91C1000F9DCE002087DE0011A7D10030BCDC001F89
        E00059A9DC0044BADD004ABFE00057AEF4004DB1F90049B2FF004EB7FF0057B1
        F60050B6FE0022D7FC0024D7FF0024D8FD0039D7FB0035D8FD004BC6DC0046C6
        E40048D5EE0075D3E90058E9FD006FE6FF0070E6FF0071F9FE007BFFFF008683
        88008B8697008F989B00969594009C919000AD858000AD868500AB939500A49E
        9900B1979400B5A09F008AA5AD00CAA08C00CDAC9300C2A69A00F3BE8000C6AE
        A000CFB7A100D3BBA200F4C88E00F5CB9A00F5D09C00F8D09800DAC5B700E4CC
        A900EFD2A900ECD1AC00F6DAAB00F5DEB500F5E1B600F9E1B100FEEAB900FFF2
        BA00A1C6C8008DE6FA0081F8FE008CFAFD008DFCFE0097FCFD009BFBFD00B8ED
        F600A7FFFF00AAFFFE00ADFFFE00B6F6FF00B1FCFD00B4FFFF00ECDDCC00E8DD
        D600FFF7C600FCF5CD00FCF7D100FAF6D600FFFBD500FEFED600F7F2D900FEFF
        D900FFFEDD00C6F5FF00C6FEFF00D2FFFF00FEF7E000FBFCE100FDFFE100FFFF
        E400E3FEFF00F9F6F200FFFFF400F1FBFC00F5FFFE00FBFFFF00000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000605000004080408080A000000000011191A000B2A23272D
        531B080000001116201D0B552C23272E531C1509003207201D000F552C23272B
        3A3F41030112202000000F552C252938606771684236200000000B5F5D6B3B61
        74676A67513D000000000B59181735716A676A63474B360000000F282C23396A
        6A6A6A4C404D360000000B552C2534656A654F455049360000000B552C251343
        6247446E7336000000000B552C25263C3E4B4E483636000000000F55542F3057
        523331020000000000000B77766D5F5C5C5C2F08000000000000001476726C5C
        5A58100000000000000000000F0F0B0F0F0F0000000000000000}
      Layout = blGlyphTop
      ParentFont = False
      Spacing = 2
      TabOrder = 6
      OnClick = btnProcurarClick
      ExplicitLeft = 853
    end
    object btnTabelaPreco: TBitBtn
      Left = 412
      Top = 2
      Width = 122
      Height = 51
      Align = alRight
      Caption = 'Tab. Pre'#231'o [Ctrl+F9]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000B0000002E00000033000000330000
        00330000002E0000000900000000000000000000000000000000000000000000
        00000000000000000000000000000D1F325D3D88D4EB4195E9FF4395E9FF4696
        E9FF418AD2EA0D1C2A5900000033000000330000002E0000000B000000300000
        00330000003300000033000000333A99FAFF9ADFF9FFBDFEFFFF96F4FFFF6BEC
        FFFF4DC4F8FF4798EAFF4697EAFF4697EAFF428AD3EB0F21335FAD7B17F2B67D
        0DFFB47A07FFB67903FFC17A00FF3E94E7FF88C5F5FFA0C6F4FF7BAFEFFF5B9E
        EBFF48A3EEFF4596E9FF8FEAFDFF64E4FFFF48CFFCFF499AEAFFB67D0DFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF3190EFFF93D3F7FFB5F1FDFF8CE6FCFF62DE
        FEFF43BAF5FF4997EAFF84B6F1FF5DA0ECFF45A3EEFF4999EAFFB47A08FFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF318DECFF6ADFF8FF5DD8F8FF52D5FAFF4AD5
        FDFF3FD7FFFF4392E8FF8CE8FDFF62E2FFFF44BEF7FF4999EAFFB47A07FFFFFF
        FFFFD5BB9CFFD8BC9CFFE3C29CFF3A91EAFF67DCF8FF71E7F8FF72E9F9FF6DE7
        F9FF45D5FDFF4190E8FF7CB1EEFF5C9FECFF45A2EEFF4999EAFFB47A07FFFFFF
        FFFFFFFEF7FFFFFFF7FFFFFFF9FFB9B4AEFF61AEF1FF328DEDFF3990EDFF4191
        EBFF56AAEFFF9DD9F7FF8FE8FCFF61DDFEFF43BAF6FF4898EAFFB47A07FFFFFF
        FFFFFFFCEEFFFFFDEFFFFFFFF3FFDEBD97FFFFFFF3FFFFFFF1FFF3C593FF3992
        EFFF62E4FDFF5AE0FEFF5ADFFDFF5DE0FEFF59E3FFFF4797E9FFB47A07FFFFFF
        FFFFD4B48EFFD5B691FFD7B994FFD9BB97FFD9BA95FFDBBB94FFE7C093FF3B91
        EBFF6AE5FAFF75ECF9FF76ECF9FF79EDF9FF69E6FAFF4797EAFFB47A07FFFFFF
        FFFFFFF8E1FFFFF9E3FFFFFCE7FFD7B890FFFFFCE8FFFFFDE8FFDEBB8EFFDAE3
        E5FF5EABECFF328EEFFF3A93F4FF4195F0FF3E90D8E50E213136B47A07FFFFFF
        FFFFFFF5D9FFFFF6DCFFFFF9E0FFD7B58CFFFFF9E1FFFFF9E1FFD9B68BFFFFFB
        DEFFFFFAD8FFFFFFFFFFC77900FF000000000000000000000000B57A08FFFFFF
        FFFFDDB17CFFE0B47EFFE0B683FFDEB787FFDFB684FFDFB684FFDEB787FFE0B6
        82FFDEB37CFFFFFFFFFFBB7900FF000000000000000000000000B57B08FFFFFF
        FFFF43C3FFFF48C5FFFF46C6FFFFE3B57DFF45C7FFFF45C7FFFFE3B57DFF45C6
        FFFF43C4FFFFFFFFFFFFB67A06FF000000000000000000000000B67D0DFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFB67D0DFF000000000000000000000000AD7C17EFB67D
        0DFFB67B08FFB67A06FFB67A07FFB57A07FFB67A07FFB67A07FFB57A07FFB67A
        07FFB67B08FFB67D0DFFAD7C17EF000000000000000000000000}
      Layout = blGlyphTop
      ParentFont = False
      Spacing = 2
      TabOrder = 7
      OnClick = btnTabelaPrecoClick
      ExplicitLeft = 408
    end
  end
  inherited pnlDados: TPanel
    Width = 1225
    Height = 715
    TabOrder = 1
    ExplicitWidth = 1221
    ExplicitHeight = 714
    inherited pgcManutencao: TPageControl
      Width = 1221
      Height = 711
      ExplicitWidth = 1217
      ExplicitHeight = 710
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1213
        ExplicitHeight = 683
        inherited pnlDadosPrincipais: TPanel
          Width = 1213
          Height = 683
          ExplicitWidth = 1209
          ExplicitHeight = 682
          object pnlEscolha: TPanel
            Left = 473
            Top = 2
            Width = 738
            Height = 679
            Align = alClient
            TabOrder = 0
            ExplicitWidth = 734
            ExplicitHeight = 678
            object pnlPlataforma: TPanel
              Left = 1
              Top = 1
              Width = 736
              Height = 224
              Align = alTop
              TabOrder = 2
              ExplicitWidth = 732
              object Label2: TLabel
                Left = 1
                Top = 1
                Width = 734
                Height = 24
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Plataforma'
                Color = clYellow
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlue
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
                ExplicitLeft = 4
                ExplicitWidth = 738
              end
              object dbctrlgrdPlataforma: TDBCtrlGrid
                AlignWithMargins = True
                Left = 4
                Top = 28
                Width = 728
                Height = 192
                Align = alClient
                ColCount = 8
                Color = clBtnFace
                DataSource = DMOrcamento.dsLISTA_PLATAFORMA
                PanelBorder = gbNone
                PanelHeight = 96
                PanelWidth = 88
                ParentColor = False
                TabOrder = 0
                RowCount = 2
                SelectedColor = 13296895
                OnClick = dbctrlgrdPlataformaClick
                OnEnter = dbctrlgrdPlataformaEnter
                OnPaintPanel = dbctrlgrdPlataformaPaintPanel
                ExplicitWidth = 724
                object imgPlataforma: TImage
                  AlignWithMargins = True
                  Left = 3
                  Top = 3
                  Width = 82
                  Height = 90
                  Align = alClient
                  Center = True
                  Stretch = True
                  OnClick = imgPlataformaClick
                  ExplicitWidth = 65
                  ExplicitHeight = 73
                end
              end
            end
            object pnlCategoriaProdutos: TPanel
              Left = 1
              Top = 449
              Width = 736
              Height = 229
              Align = alClient
              ParentBackground = False
              TabOrder = 0
              ExplicitWidth = 732
              ExplicitHeight = 228
              object lbl2: TLabel
                Left = 1
                Top = 1
                Width = 734
                Height = 24
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Produtos'
                Color = clYellow
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlue
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
                ExplicitWidth = 738
              end
              object dbctrlgrdCategoriaProdutos: TDBCtrlGrid
                AlignWithMargins = True
                Left = 4
                Top = 28
                Width = 728
                Height = 197
                Align = alClient
                ColCount = 8
                DataSource = DMOrcamento.dslLISTA_PRODUTO_TOUCH
                PanelBorder = gbNone
                PanelHeight = 49
                PanelWidth = 88
                TabOrder = 0
                RowCount = 4
                SelectedColor = 13296895
                OnClick = dbctrlgrdCategoriaProdutosClick
                OnPaintPanel = dbctrlgrdCategoriaProdutosPaintPanel
                ExplicitWidth = 724
                ExplicitHeight = 196
                object imgCategoriaProduto: TImage
                  AlignWithMargins = True
                  Left = 3
                  Top = 3
                  Width = 82
                  Height = 5
                  Align = alClient
                  Stretch = True
                  OnClick = imgCategoriaProdutoClick
                  ExplicitLeft = 1
                  ExplicitWidth = 83
                  ExplicitHeight = 61
                end
                object cxdblblPRD_DESCRICAO: TcxDBLabel
                  AlignWithMargins = True
                  Left = 3
                  Top = 14
                  Align = alBottom
                  DataBinding.DataField = 'PRD_DESCRICAO'
                  DataBinding.DataSource = DMOrcamento.dslLISTA_PRODUTO_TOUCH
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
                  Properties.Alignment.Vert = taVCenter
                  Properties.WordWrap = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -9
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  Transparent = True
                  Height = 32
                  Width = 82
                  AnchorX = 44
                  AnchorY = 30
                end
              end
            end
            object pnlCategoria: TPanel
              Left = 1
              Top = 225
              Width = 736
              Height = 224
              Align = alTop
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentBackground = False
              ParentFont = False
              TabOrder = 1
              ExplicitWidth = 732
              object lbl3: TLabel
                Left = 1
                Top = 1
                Width = 734
                Height = 24
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Categorias'
                Color = clYellow
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlue
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
                ExplicitWidth = 738
              end
              object dbctrlgrdCategoria: TDBCtrlGrid
                AlignWithMargins = True
                Left = 4
                Top = 28
                Width = 728
                Height = 192
                Align = alClient
                ColCount = 10
                Color = clBtnFace
                DataSource = DMOrcamento.dsLISTA_GRUPO_TOUCH
                PanelBorder = gbNone
                PanelHeight = 96
                PanelWidth = 71
                ParentColor = False
                TabOrder = 0
                RowCount = 2
                SelectedColor = 13296895
                OnClick = dbctrlgrdCategoriaClick
                OnPaintPanel = dbctrlgrdCategoriaPaintPanel
                ExplicitWidth = 724
                object imgCategoria: TImage
                  AlignWithMargins = True
                  Left = 3
                  Top = 3
                  Width = 65
                  Height = 67
                  Align = alClient
                  Center = True
                  Stretch = True
                  OnClick = imgCategoriaClick
                  ExplicitHeight = 73
                end
                object cxdblblPGRU_DESCRICAO: TcxDBLabel
                  AlignWithMargins = True
                  Left = 3
                  Top = 76
                  Align = alBottom
                  DataBinding.DataField = 'PGRU_DESCRICAO'
                  DataBinding.DataSource = DMOrcamento.dsLISTA_GRUPO_TOUCH
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
                  Properties.Alignment.Vert = taVCenter
                  Properties.WordWrap = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  ExplicitWidth = 64
                  Height = 17
                  Width = 65
                  AnchorX = 36
                  AnchorY = 85
                end
              end
            end
          end
          object pnlProdutos: TPanel
            Left = 2
            Top = 2
            Width = 471
            Height = 679
            Align = alLeft
            ParentBackground = False
            TabOrder = 1
            ExplicitHeight = 678
            object pnlProdutosComplemento: TPanel
              Left = 1
              Top = 530
              Width = 469
              Height = 148
              Align = alBottom
              ParentBackground = False
              TabOrder = 0
              ExplicitTop = 529
              object lbl4: TLabel
                Left = 1
                Top = 1
                Width = 467
                Height = 24
                Align = alTop
                Alignment = taCenter
                AutoSize = False
                Caption = 'Complementos'
                Color = clYellow
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlue
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
                ExplicitLeft = 2
                ExplicitTop = 9
              end
              object dbctrlgrdProdComplementoVend: TDBCtrlGrid
                AlignWithMargins = True
                Left = 4
                Top = 28
                Width = 461
                Height = 116
                Align = alClient
                ColCount = 7
                Color = clBtnFace
                DataSource = DMOrcamento.dsLISTA_ORCAMENTO_ITEM_COMPL
                PanelBorder = gbNone
                PanelHeight = 58
                PanelWidth = 63
                ParentColor = False
                TabOrder = 0
                RowCount = 2
                OnClick = dbctrlgrdProdComplementoVendClick
                OnPaintPanel = dbctrlgrdProdComplementoVendPaintPanel
                object imgProdComplVendido: TImage
                  AlignWithMargins = True
                  Left = 3
                  Top = 3
                  Width = 57
                  Height = 36
                  Align = alClient
                  Center = True
                  Stretch = True
                  OnClick = imgProdComplVendidoClick
                  ExplicitLeft = 6
                  ExplicitTop = 6
                  ExplicitHeight = 39
                end
                object cxdblblOCOM_STATUS: TcxDBLabel
                  Left = 0
                  Top = 42
                  Align = alBottom
                  DataBinding.DataField = 'OCOM_STATUS'
                  DataBinding.DataSource = DMOrcamento.dsLISTA_ORCAMENTO_ITEM_COMPL
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
                  Properties.Alignment.Vert = taVCenter
                  Properties.WordWrap = True
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  Transparent = True
                  OnClick = cxdblblOCOM_STATUSClick
                  Height = 16
                  Width = 63
                  AnchorX = 32
                  AnchorY = 50
                end
              end
            end
            object pnlDadosPedido: TPanel
              Left = 1
              Top = 1
              Width = 469
              Height = 57
              Align = alTop
              TabOrder = 1
              object lblComanda: TLabel
                Left = 10
                Top = 5
                Width = 69
                Height = 13
                Caption = 'N'#186' Comanda'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lblVendedor: TLabel
                Left = 111
                Top = 5
                Width = 54
                Height = 13
                Caption = 'Vendedor'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lblQtdeItens: TLabel
                Left = 212
                Top = 5
                Width = 60
                Height = 13
                Caption = 'Qtde Itens'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lblValorTotal: TLabel
                Left = 313
                Top = 5
                Width = 70
                Height = 13
                Caption = 'Valor Pedido'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object dbedtPGRU_ID: TcxDBTextEdit
                Left = 10
                Top = 21
                AutoSize = False
                DataBinding.DataField = 'ORC_COMANDA'
                DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = True
                Style.Color = clInactiveBorder
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -19
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clBackground
                TabOrder = 0
                Height = 31
                Width = 95
              end
              object dbedtPGRU_ID1: TcxDBTextEdit
                Left = 111
                Top = 21
                DataBinding.DataField = 'ORC_VENDEDOR'
                DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = True
                Style.Color = clInactiveBorder
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -19
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clBackground
                TabOrder = 1
                Width = 95
              end
              object dbedtPGRU_ID2: TcxDBTextEdit
                Left = 212
                Top = 21
                AutoSize = False
                DataBinding.DataField = 'ORC_NR_ITENS'
                DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = True
                Style.Color = clInactiveBorder
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -19
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clBackground
                TabOrder = 2
                Height = 31
                Width = 95
              end
              object dbedtPRD_PRECO_VENDA: TJvDBCalcEdit
                Left = 313
                Top = 21
                Width = 146
                Height = 31
                AutoSize = False
                Color = clCream
                DisplayFormat = ',0.00'
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -19
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ShowButton = False
                TabOrder = 3
                DisabledTextColor = clDefault
                DisabledColor = clCream
                DecimalPlacesAlwaysShown = True
                DataField = 'ORC_VALOR_TOTAL'
                DataSource = DMOrcamento.dsTB_ORCAMENTO
              end
            end
            object pgcTouch: TPageControl
              Left = 1
              Top = 58
              Width = 469
              Height = 472
              ActivePage = tsDelivery
              Align = alClient
              TabOrder = 2
              OnChange = pgcTouchChange
              ExplicitHeight = 471
              object tsProdutos: TTabSheet
                Caption = 'Produtos Vendidos'
                object lbl1: TLabel
                  Left = 0
                  Top = 0
                  Width = 461
                  Height = 24
                  Align = alTop
                  Alignment = taCenter
                  AutoSize = False
                  Caption = 'Itens do Pedido'
                  Color = clYellow
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlue
                  Font.Height = -13
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentColor = False
                  ParentFont = False
                  Transparent = False
                  Layout = tlCenter
                  ExplicitTop = 8
                end
                object dbctrlgrdProdVendidos: TDBCtrlGrid
                  AlignWithMargins = True
                  Left = 3
                  Top = 27
                  Width = 455
                  Height = 414
                  Align = alClient
                  AllowDelete = False
                  AllowInsert = False
                  ColCount = 2
                  DataSource = DMOrcamento.dsLISTA_ORCAMENTO_ITEM
                  PanelBorder = gbNone
                  PanelHeight = 69
                  PanelWidth = 219
                  TabOrder = 0
                  RowCount = 6
                  SelectedColor = 13296895
                  ShowFocus = False
                  OnClick = dbctrlgrdProdVendidosClick
                  OnPaintPanel = dbctrlgrdProdVendidosPaintPanel
                  ExplicitHeight = 415
                  object imgProdVendido: TImage
                    AlignWithMargins = True
                    Left = 3
                    Top = 3
                    Width = 79
                    Height = 63
                    Align = alLeft
                    Center = True
                    Stretch = True
                    OnClick = imgProdVendidoClick
                    ExplicitTop = 0
                    ExplicitHeight = 56
                  end
                  object lblProdVendido: TLabel
                    AlignWithMargins = True
                    Left = 88
                    Top = 3
                    Width = 128
                    Height = 63
                    Align = alClient
                    AutoSize = False
                    Color = 13296895
                    Font.Charset = ANSI_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Arial Narrow'
                    Font.Style = [fsBold]
                    ParentColor = False
                    ParentFont = False
                    Transparent = True
                    Layout = tlCenter
                    OnClick = lblProdVendidoClick
                    ExplicitLeft = 136
                    ExplicitTop = 48
                    ExplicitWidth = 16
                    ExplicitHeight = 13
                  end
                end
              end
              object tsDelivery: TTabSheet
                Caption = 'Delivery'
                ImageIndex = 1
                object Panel3: TPanel
                  Left = 0
                  Top = 0
                  Width = 461
                  Height = 444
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
                  ExplicitHeight = 443
                  object pnlProcTelefone: TPanel
                    Left = 2
                    Top = 2
                    Width = 457
                    Height = 95
                    Align = alTop
                    Padding.Left = 3
                    Padding.Top = 3
                    Padding.Right = 3
                    Padding.Bottom = 3
                    ParentBackground = False
                    TabOrder = 0
                    object lbl49: TLabel
                      Left = 5
                      Top = 5
                      Width = 65
                      Height = 13
                      Caption = 'Telefone [F8]'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl10: TLabel
                      Left = 118
                      Top = 5
                      Width = 54
                      Height = 13
                      Caption = 'Entregador'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object btnIncluirColaborador: TSpeedButton
                      Left = 184
                      Top = 22
                      Width = 25
                      Height = 21
                      Hint = 'Incluir Cliente'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      Glyph.Data = {
                        36060000424D3606000000000000360000002800000020000000100000000100
                        18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                        6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
                        0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                        DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
                        76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
                        1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
                        99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
                        76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
                        A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
                        DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
                        08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
                        0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                        DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                        6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                      NumGlyphs = 2
                      ParentFont = False
                      OnClick = btnIncluirColaboradorClick
                    end
                    object btnAlterarColaborador: TSpeedButton
                      Left = 210
                      Top = 22
                      Width = 25
                      Height = 21
                      Hint = 'Editar Cliente'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      Glyph.Data = {
                        36060000424D3606000000000000360000002800000020000000100000000100
                        18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                        A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                        69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                        9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                        F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                        69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                        BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                        F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                        69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                        A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                        F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                        69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                        7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                        F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                        67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                        81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                        FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                        5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                        ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                        FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                        54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                        C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                        FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                        4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                        CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                        FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                        3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                        8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                        FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                        423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                        D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                        FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                        9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                        F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                        FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                        F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                        FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                        DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                        FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                        FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                        BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                        F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                        D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                        FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                        B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
                      NumGlyphs = 2
                      ParentFont = False
                      OnClick = btnAlterarColaboradorClick
                    end
                    object lbl51: TLabel
                      Left = 5
                      Top = 49
                      Width = 61
                      Height = 13
                      Caption = 'Tipo Entrega'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl12: TLabel
                      Left = 118
                      Top = 49
                      Width = 65
                      Height = 13
                      Caption = 'Taxa Entrega'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object btnIncluirTaxa: TSpeedButton
                      Left = 184
                      Top = 65
                      Width = 25
                      Height = 21
                      Hint = 'Incluir Cliente'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      Glyph.Data = {
                        36060000424D3606000000000000360000002800000020000000100000000100
                        18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                        6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
                        0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                        DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
                        76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
                        1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
                        99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
                        76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
                        A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
                        DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
                        08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
                        0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                        DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                        DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                        6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                      NumGlyphs = 2
                      ParentFont = False
                      OnClick = btnIncluirTaxaClick
                    end
                    object btnAlterarTaxa: TSpeedButton
                      Left = 210
                      Top = 65
                      Width = 25
                      Height = 21
                      Hint = 'Editar Cliente'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      Glyph.Data = {
                        36060000424D3606000000000000360000002800000020000000100000000100
                        18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                        A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                        69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                        9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                        F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                        69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                        BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                        F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                        69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                        A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                        F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                        69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                        7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                        F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                        67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                        81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                        FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                        5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                        ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                        FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                        54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                        C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                        FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                        4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                        CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                        FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                        3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                        8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                        FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                        423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                        D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                        FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                        9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                        F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                        FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                        F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                        FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                        DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                        FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                        FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                        BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                        F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                        D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                        FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                        B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
                      NumGlyphs = 2
                      ParentFont = False
                      OnClick = btnAlterarTaxaClick
                    end
                    object Label1: TLabel
                      Left = 366
                      Top = 49
                      Width = 75
                      Height = 13
                      Caption = 'Valor Taxa (R$)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object edtProcTelefone: TcxTextEdit
                      Left = 5
                      Top = 22
                      Properties.OnChange = edtProcTelefonePropertiesChange
                      TabOrder = 0
                      OnKeyDown = edtProcTelefoneKeyDown
                      Width = 107
                    end
                    object dbedtORC_ENTREGADOR: TJvDBComboEdit
                      Left = 118
                      Top = 22
                      Width = 65
                      Height = 21
                      DataField = 'ORC_ENTREGADOR'
                      DataSource = DMOrcamento.dsTB_ORCAMENTO
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      Glyph.Data = {
                        36030000424D3603000000000000360000002800000010000000100000000100
                        18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                        BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                        2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                        00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                        B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                        EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                        FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                        C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                        FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                        E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                        C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                        C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                        DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                        86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
                      ParentFont = False
                      TabOrder = 1
                      OnButtonClick = dbedtORC_ENTREGADORButtonClick
                      OnExit = dbedtORC_ENTREGADORExit
                      OnKeyDown = dbedtORC_ENTREGADORKeyDown
                    end
                    object edtNomeColaborador: TcxTextEdit
                      Left = 236
                      Top = 22
                      Enabled = False
                      ParentFont = False
                      Properties.AutoSelect = False
                      Properties.HideSelection = False
                      StyleDisabled.Color = clWindow
                      StyleDisabled.TextColor = clBackground
                      TabOrder = 2
                      Width = 214
                    end
                    object dbcbbORC_TIPO_ENTREGA: TJvDBComboBox
                      Left = 5
                      Top = 65
                      Width = 107
                      Height = 22
                      Style = csOwnerDrawFixed
                      DataField = 'ORC_TIPO_ENTREGA'
                      DataSource = DMOrcamento.dsTB_ORCAMENTO
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      Items.Strings = (
                        'ENTREGAR'
                        'RETIRAR')
                      ParentFont = False
                      TabOrder = 3
                      UpdateFieldImmediatelly = True
                      Values.Strings = (
                        'E'
                        'R')
                      ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                      ListSettings.OutfilteredValueFont.Color = clRed
                      ListSettings.OutfilteredValueFont.Height = -11
                      ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                      ListSettings.OutfilteredValueFont.Style = []
                      OnKeyDown = dbcbbORC_TIPO_ENTREGAKeyDown
                    end
                    object dbedtORC_TAXA_ENTREGA: TJvDBComboEdit
                      Left = 118
                      Top = 65
                      Width = 65
                      Height = 21
                      DataField = 'ORC_TAXA_ENTREGA'
                      DataSource = DMOrcamento.dsTB_ORCAMENTO
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      Glyph.Data = {
                        36030000424D3603000000000000360000002800000010000000100000000100
                        18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                        BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                        2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                        00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                        B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                        EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                        FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                        C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                        FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                        E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                        C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                        C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                        DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                        86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
                      ParentFont = False
                      TabOrder = 4
                      OnButtonClick = dbedtORC_TAXA_ENTREGAButtonClick
                      OnExit = dbedtORC_TAXA_ENTREGAExit
                      OnKeyDown = dbedtORC_TAXA_ENTREGAKeyDown
                    end
                    object edtDescricaoTaxa: TcxTextEdit
                      Left = 236
                      Top = 65
                      Enabled = False
                      ParentFont = False
                      Properties.AutoSelect = False
                      Properties.HideSelection = False
                      StyleDisabled.Color = clWindow
                      StyleDisabled.TextColor = clBackground
                      TabOrder = 5
                      Width = 124
                    end
                    object dbedtORC_VLR_TAXA_ENTRGA: TJvDBCalcEdit
                      Left = 366
                      Top = 65
                      Width = 84
                      Height = 21
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 6
                      DecimalPlacesAlwaysShown = True
                      OnKeyDown = dbedtORC_VLR_TAXA_ENTRGAKeyDown
                      DataField = 'ORC_VLR_TAXA_ENTRGA'
                      DataSource = DMOrcamento.dsTB_ORCAMENTO
                    end
                  end
                  object pnlDadosCliente: TPanel
                    Left = 2
                    Top = 97
                    Width = 457
                    Height = 345
                    Align = alClient
                    TabOrder = 1
                    ExplicitHeight = 344
                    object grp1: TGroupBox
                      Left = 1
                      Top = 1
                      Width = 455
                      Height = 232
                      Align = alTop
                      Caption = '| Dados Cliente |'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      TabOrder = 0
                      object lbl17: TLabel
                        Left = 7
                        Top = 16
                        Width = 33
                        Height = 13
                        Caption = 'Cliente'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object lbl11: TLabel
                        Left = 128
                        Top = 16
                        Width = 3
                        Height = 13
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object lbl26: TLabel
                        Left = 7
                        Top = 58
                        Width = 45
                        Height = 13
                        Caption = 'Endere'#231'o'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object btnIncluirCliente: TSpeedButton
                        Left = 77
                        Top = 31
                        Width = 25
                        Height = 21
                        Hint = 'Incluir Cliente'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = [fsBold]
                        Glyph.Data = {
                          36060000424D3606000000000000360000002800000020000000100000000100
                          18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                          6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                          DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                          DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                          DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                          DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                          08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
                          0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                          DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
                          76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
                          1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
                          99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
                          76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
                          A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
                          DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
                          08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
                          0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                          DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                          DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                          DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                          DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                          DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                          6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                        NumGlyphs = 2
                        ParentFont = False
                        OnClick = btnIncluirClienteClick
                      end
                      object btnAlterarCliente: TSpeedButton
                        Left = 103
                        Top = 31
                        Width = 25
                        Height = 21
                        Hint = 'Editar Cliente'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = [fsBold]
                        Glyph.Data = {
                          36060000424D3606000000000000360000002800000020000000100000000100
                          18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                          A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                          69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                          9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                          F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                          69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                          BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                          F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                          69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                          A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                          F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                          69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                          7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                          F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                          67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                          81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                          FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                          5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                          ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                          FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                          54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                          C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                          FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                          4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                          CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                          FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                          3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                          8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                          FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                          423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                          D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                          FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                          9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                          F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                          FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                          F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                          FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                          DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                          FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                          FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                          BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                          F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                          D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                          FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                          B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
                        NumGlyphs = 2
                        ParentFont = False
                        OnClick = btnAlterarClienteClick
                      end
                      object lbl27: TLabel
                        Left = 381
                        Top = 58
                        Width = 37
                        Height = 13
                        Caption = 'N'#250'mero'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object lbl28: TLabel
                        Left = 7
                        Top = 101
                        Width = 65
                        Height = 13
                        Caption = 'Complemento'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object lbl29: TLabel
                        Left = 6
                        Top = 187
                        Width = 33
                        Height = 13
                        Caption = 'Cidade'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object Label6: TLabel
                        Left = 6
                        Top = 144
                        Width = 28
                        Height = 13
                        Caption = 'Bairro'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object Label9: TLabel
                        Left = 330
                        Top = 187
                        Width = 33
                        Height = 13
                        Caption = 'Celular'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object lbl30: TLabel
                        Left = 191
                        Top = 187
                        Width = 13
                        Height = 13
                        Caption = 'UF'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object lbl31: TLabel
                        Left = 224
                        Top = 187
                        Width = 19
                        Height = 13
                        Caption = 'CEP'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                      end
                      object dbedtORC_CLIENTE: TJvDBComboEdit
                        Left = 7
                        Top = 31
                        Width = 69
                        Height = 21
                        DataField = 'ORC_CLIENTE'
                        DataSource = DMOrcamento.dsTB_ORCAMENTO
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        Glyph.Data = {
                          36030000424D3603000000000000360000002800000010000000100000000100
                          18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                          BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                          2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                          51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                          00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                          FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                          B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                          EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                          FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                          C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                          FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                          E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                          C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                          C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                          DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                          FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                          86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                          00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
                        ParentFont = False
                        TabOrder = 0
                        OnButtonClick = dbedtORC_CLIENTEButtonClick
                        OnExit = dbedtORC_CLIENTEExit
                        OnKeyDown = dbedtORC_CLIENTEKeyDown
                      end
                      object edtRazaoSocial: TcxTextEdit
                        Left = 129
                        Top = 31
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 1
                        Width = 320
                      end
                      object edtEndereco: TcxTextEdit
                        Left = 7
                        Top = 74
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 2
                        Width = 368
                      end
                      object edtNumero: TcxTextEdit
                        Left = 381
                        Top = 74
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 3
                        Width = 68
                      end
                      object edtComplemento: TcxTextEdit
                        Left = 6
                        Top = 117
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 4
                        Width = 443
                      end
                      object edtCidade: TcxTextEdit
                        Left = 6
                        Top = 203
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 5
                        Width = 179
                      end
                      object edtBairro: TcxTextEdit
                        Left = 6
                        Top = 160
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 6
                        Width = 443
                      end
                      object edtCelular: TcxTextEdit
                        Left = 330
                        Top = 203
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 7
                        Width = 119
                      end
                      object edtUF: TcxTextEdit
                        Left = 191
                        Top = 203
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 8
                        Width = 27
                      end
                      object edtCEP: TcxTextEdit
                        Left = 224
                        Top = 203
                        Enabled = False
                        ParentFont = False
                        Properties.AutoSelect = False
                        Properties.HideSelection = False
                        StyleDisabled.Color = clWindow
                        StyleDisabled.TextColor = clBackground
                        TabOrder = 9
                        Width = 100
                      end
                    end
                    object dbrgrpORC_STATUS_DELIVERY: TDBRadioGroup
                      Left = 1
                      Top = 233
                      Width = 455
                      Height = 111
                      Align = alClient
                      Caption = '| Status Delivery |'
                      DataField = 'ORC_STATUS_DELIVERY'
                      DataSource = DMOrcamento.dsTB_ORCAMENTO
                      Enabled = False
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      Items.Strings = (
                        'Iniciado'
                        'Aguardando / Em Espera'
                        'Saiu para Entrega'
                        'Finalizado / Entregue')
                      ParentFont = False
                      TabOrder = 1
                      Values.Strings = (
                        'I'
                        'A'
                        'S'
                        'F')
                      ExplicitHeight = 110
                    end
                  end
                  object pnlGridTelefone: TPanel
                    Left = 140
                    Top = 130
                    Width = 280
                    Height = 149
                    TabOrder = 2
                    object cxgrdGridTelefone: TcxGrid
                      AlignWithMargins = True
                      Left = 4
                      Top = 4
                      Width = 272
                      Height = 141
                      Align = alClient
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 0
                      object cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView
                        OnDblClick = cxgrdbtblvwCadastroDBTableView1DblClick
                        OnKeyDown = cxgrdbtblvwCadastroDBTableView1KeyDown
                        Navigator.Buttons.CustomButtons = <>
                        FilterBox.Visible = fvNever
                        ScrollbarAnnotations.CustomAnnotations = <>
                        DataController.DataSource = DMOrcamento.dsPESQUISA_DELIVERY
                        DataController.Filter.Options = [fcoCaseInsensitive]
                        DataController.Summary.DefaultGroupSummaryItems = <>
                        DataController.Summary.FooterSummaryItems = <>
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
                        OptionsView.CellAutoHeight = True
                        OptionsView.GroupByBox = False
                        OptionsView.Indicator = True
                        Styles.Content = cxstylCor1
                        Styles.ContentEven = cxstylCor2
                        Styles.Selection = cxstylCorSel
                        object gridItensDBTableViewCadastroDBTableView1CLI_TELEFONE: TcxGridDBColumn
                          Caption = 'Fone Principal'
                          DataBinding.FieldName = 'CLI_TELEFONE'
                          Width = 95
                        end
                        object gridItensDBTableViewCadastroDBTableView1CLI_DELIVERY: TcxGridDBColumn
                          Caption = 'Nome'
                          DataBinding.FieldName = 'CLI_DELIVERY'
                          Width = 315
                        end
                      end
                      object cxgrdlvlCadastroLevel1: TcxGridLevel
                        GridView = cxgrdbtblvwCadastroDBTableView1
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    EnterAsTab = False
    Left = 768
    Top = 104
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 846
    Top = 104
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 924
    Top = 104
    PixelsPerInch = 96
  end
  object Imagens: TImageList
    ColorDepth = cd32Bit
    DrawingStyle = dsSelected
    Height = 24
    Width = 24
    Left = 232
    Top = 720
    Bitmap = {
      494C010102007811040018001800FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000600000001800000001002000000000000024
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000034A05FF034A05FF034D06FF0459
      08FF045908FF034D06FF034B05FF034A05FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000034A05FF034A05FF034D06FF0459
      08FF045908FF034D06FF034B05FF034A05FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000034704FF034B05FF045E09FF06840FFF079713FF079E
      14FF079E14FF079914FF068A11FF04650AFF034D06FF034A05FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000034704FF034B05FF045E09FF06840FFF079713FF079E
      14FF079E14FF079914FF068A11FF04650AFF034D06FF034A05FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000005600AFF035D08FF068E11FF08AF17FF08BA19FF08B719FF08B5
      19FF08B519FF08B719FF08BA19FF08B218FF069612FF05680BFF034D06FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000005600AFF035D08FF068E11FF08AF17FF08BA19FF08B719FF08B5
      19FF08B519FF08B719FF08BA19FF08B218FF069612FF05680BFF034D06FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000076910FF06700EFF09B11AFF08B919FF08B519FF08B218FF08B218FF08B2
      18FF08B218FF08B218FF08B218FF08B318FF08B919FF08B519FF06800FFF034F
      06FF000000000000000000000000000000000000000000000000000000000000
      0000076910FF06700EFF09B11AFF08B919FF08B519FF08B218FF08B218FF08B2
      18FF08B218FF08B218FF08B218FF08B318FF08B919FF08B519FF06800FFF034F
      06FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000A6E
      17FF0C7919FF11BB2AFF0DB822FF0AB21BFF08B218FF07B217FF03B012FF04B0
      11FF07B217FF08B218FF08B218FF08B218FF08B218FF08B519FF08BA19FF0686
      10FF034F06FF0000000000000000000000000000000000000000000000000A6E
      17FF0C7919FF11BB2AFF0DB822FF0AB21BFF08B218FF07B217FF03B012FF04B0
      11FF07B217FF08B218FF08B218FF08B218FF08B218FF08B519FF08BA19FF0686
      10FF034F06FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000005560BFF0C79
      1CFF19BF3DFF14B931FF10B529FF0EB422FF09B21AFF05B115FF09B219FF08B2
      18FF08B218FF08B218FF08B218FF08B218FF08B218FF08B218FF08B318FF08BA
      19FF06840FFF034D06FF0000000000000000000000000000000005560BFF0C79
      1CFF19BF3DFF14B931FF10B529FF0EB422FF09B21AFF05B115FF09B219FF08B2
      18FF08B218FF08B218FF08B218FF08B218FF08B218FF08B218FF08B318FF08BA
      19FF06840FFF034D06FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000075B0EFF1DB9
      43FF1DC144FF17B838FF14B931FF10B629FF05B119FF12B521FFACE5B1FFF1FA
      F1FFF1FAF1FF7DD786FF08B218FF08B218FF08B218FF08B218FF08B218FF08B4
      18FF08B718FF04630AFF00000000000000000000000000000000075B0EFF1DB9
      43FF1DC144FF17B838FF14B931FF10B629FF05B119FF09B219FF08B218FF7DD7
      86FFF1FAF1FFF1FAF1FFACE5B1FF11B520FF08B218FF08B218FF08B218FF08B4
      18FF08B718FF04630AFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000007670DFF168F30FF25C8
      55FF1FBC48FF1BBB3FFF15B733FF0AB320FF15B625FFAFE6B4FFFFFFFFFFFFFF
      FFFFFFFFFFFF88DA90FF08B218FF08B218FF08B218FF08B218FF08B218FF08B2
      18FF08BA19FF089413FF034D06FF000000000000000007670DFF168F30FF25C8
      55FF1FBC48FF1BBB3FFF15B733FF0AB320FF0CB31DFF09B219FF08B218FF88DA
      90FFFFFFFFFFFFFFFFFFFFFFFFFFAFE6B4FF11B520FF08B218FF08B218FF08B2
      18FF08BA19FF089413FF034D06FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000008680FFF26B955FF2AC2
      5AFF23BE50FF1CBA41FF0DB425FF11B521FFAAE4AFFFFFFFFFFFFFFFFFFFFFFF
      FFFFA8E4AEFF15B624FF08B218FF08B218FF08B218FF08B218FF08B218FF08B2
      18FF08B318FF08B418FF045E09FF000000000000000008680FFF26B955FF2AC2
      5AFF23BE50FF1CBA41FF0DB425FF0BB31CFF0AB31AFF0AB21BFF08B219FF15B6
      24FFA8E4AEFFFFFFFFFFFFFFFFFFFFFFFFFFA9E4AFFF0EB41DFF08B218FF08B2
      18FF08B318FF08B418FF045E09FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000056F0AFF108124FF30C86AFF29C1
      60FF27BF57FF19BA40FF14B627FFA4E2AAFFFFFFFFFFFFFFFFFFFEFFFEFF96DE
      9DFF09B219FF08B218FF08B218FF08B218FF08B218FF08B218FF08B218FF08B2
      18FF08B218FF08BA19FF05780DFF035106FF056F0AFF108124FF30C86AFF29C1
      60FF27BF57FF19BA40FF10B524FF09B219FF09B219FF09B219FF09B219FF09B2
      19FF09B219FF96DE9DFFFEFFFEFFFFFFFFFFFFFFFFFFA3E2A9FF0CB31CFF08B2
      18FF08B218FF08BA19FF05780DFF035106FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000005700BFF1A9839FF36C970FF2EC3
      66FF25C05BFF30C25CFFA4E3B0FFFFFFFFFFFFFFFFFFFFFFFFFFBAEABFFF3AC2
      4CFF38C14AFF33BF41FF32BF40FF32BF40FF32BF40FF32BF40FF33C041FF22BA
      30FF07B217FF08BA19FF068E11FF035106FF05700BFF1A9839FF36C970FF2EC3
      66FF25C05BFF45C86CFF45C65DFF36C045FF3CC350FF3FC454FF39C249FF3AC2
      4CFF38C14AFF33BF41FFB8E9BCFFFFFFFFFFFFFFFFFFFFFFFFFF9CE0A2FF09B2
      19FF07B217FF08BA19FF068E11FF035106FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000008770EFF24A647FF41CD7AFF32C5
      6AFF37C66DFFA4E5BDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4FCF7FFF8FD
      F9FFFAFDFBFFF8FDF9FFF8FDF9FFF8FDF9FFF8FDF9FFF8FDF9FFF8FDF9FFDFF5
      E1FF07B217FF08BA19FF079713FF034F06FF08770EFF24A647FF41CD7AFF32C5
      6AFF37C66DFFE5F7ECFFFAFDFBFFF9FDFAFFF9FDFBFFF9FDFBFFF9FDFBFFF9FD
      FBFFFAFDFBFFF6FCF7FFF2FBF3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF90DC
      97FF07B217FF08BA19FF079713FF034F06FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000098010FF31AF52FF5DD28CFF3CC6
      71FF36C56DFFF5FCF8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFF
      FEFF09B218FF08B718FF079914FF04600AFF098010FF31AF52FF5DD28CFF3CC6
      71FF36C56DFFFEFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2FB
      F3FF09B218FF08B718FF079914FF04600AFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000A8712FF31AF52FF76DBA0FF52CD
      82FF36C56DFF7DDAA2FFF8FDFAFFFFFFFFFFFFFFFFFFFFFFFFFFEAF9F0FFDFF6
      E8FFE4F7EAFFE0F6E5FFDFF5E2FFDFF5E2FFDFF5E2FFDFF5E1FFE0F5E2FFBEEB
      C4FF0AB31EFF08BA1AFF079713FF035106FF0A8712FF31AF52FF76DBA0FF52CD
      82FF36C56DFFC9EFD8FFE5F7ECFFE4F7ECFFE4F7ECFFE4F7ECFFE4F7ECFFE4F7
      ECFFE4F7EAFFDAF4DFFFE6F7E8FFFFFFFFFFFFFFFFFFFFFFFFFFF6FCF7FF64CF
      71FF0AB31EFF08BA1AFF079713FF035106FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000098E13FF2DAB48FF87DFACFF74D9
      9DFF35C46BFF36C56DFF74D79BFFF4FCF7FFFFFFFFFFFFFFFFFFD5F3E0FF52CD
      7BFF24BE51FF27BF4EFF26BF4DFF26BE4DFF25BE4BFF23BD47FF23BD47FF1EBB
      42FF0EB525FF08BA1AFF068A11FF035106FF098E13FF2DAB48FF87DFACFF74D9
      9DFF35C46BFF38C66FFF3EC773FF3EC773FF3EC773FF3FC773FF3FC772FF36C4
      66FF24BE51FF45C867FFCFF1D8FFFFFFFFFFFFFFFFFFF2FBF5FF61CF7BFF1BBA
      40FF0EB525FF08BA1AFF068A11FF035106FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001CA22FFF86DEAAFF9FE4
      B9FF54D187FF28C064FF37C56EFF6BD495FFEFFAF3FFFFFFFFFFFFFFFFFFE0F6
      E8FF5CD084FF22BD4EFF1EBC48FF1EBC48FF1DBC47FF1DBC47FF1BBB43FF16B8
      36FF0CB422FF08BA19FF04730DFF00000000000000001CA22FFF86DEAAFF9FE4
      B9FF54D187FF28C064FF37C56EFF36C56DFF36C56DFF36C56DFF37C56EFF34C4
      6AFF5CD084FFDDF5E4FFFFFFFFFFFFFFFFFFECF9F0FF59CE78FF1BBB43FF16B8
      36FF0CB422FF08BA19FF04730DFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001EA82FFF63CF86FFBAEC
      CEFF8FDFADFF40C873FF26C162FF34C56BFF63D28FFFEAF9F0FFFFFFFFFFFFFF
      FFFFF3FCF6FF6CD491FF1FBC4AFF1EBC48FF1CBB42FF19BA3CFF17B836FF12B6
      2CFF0FB726FF0BB21EFF045908FF00000000000000001EA82FFF63CF86FFBAEC
      CEFF8FDFADFF40C873FF26C162FF34C56BFF36C56DFF36C56DFF36C56DFF72D6
      99FFF3FCF6FFFFFFFFFFFFFFFFFFE7F8ECFF4FCA6DFF19BA3CFF17B836FF12B6
      2CFF0FB726FF0BB21EFF045908FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000002EB449FFAFEA
      C9FFC2EED3FF77D79DFF38C56EFF25C060FF34C46BFF5CD089FFE3F7EBFFFFFF
      FFFFFFFFFFFFB5E9C8FF24BE51FF23BD4FFF1FBB47FF1DBB42FF19BA3AFF15B7
      34FF13C130FF0B8E1BFF000000000000000000000000000000002EB449FFAFEA
      C9FFC2EED3FF77D79DFF38C56EFF25C060FF34C46BFF36C56DFF36C56DFFB5EA
      CAFFFFFFFFFFFFFFFFFFE0F6E7FF4CC970FF1FBB47FF1DBB42FF19BA3AFF15B7
      34FF13C130FF0B8E1BFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003EB54AFF63CF
      86FFC5EFD9FFC2EED3FF73D79AFF40C873FF27C063FF34C46BFF55CE85FFCCF0
      DAFFE9F9EFFF67D490FF23BE57FF23BE57FF23BD4FFF20BC49FF1DBB42FF19BF
      3DFF16B834FF065E0CFF000000000000000000000000000000003EB54AFF63CF
      86FFC5EFD9FFC2EED3FF73D79AFF40C873FF27C063FF34C46BFF36C56DFF67D3
      91FFE9F9EFFFCCF0DAFF45C871FF23BE57FF23BD4FFF20BC49FF1DBB42FF19BF
      3DFF16B834FF065E0CFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000025B0
      3AFF85DCA2FFD2F3DFFFCCF1DBFF8CDEADFF57CE86FF34C46BFF2FC368FF3FC8
      74FF36C56DFF2DC266FF2EC366FF2CC15FFF2AC25AFF27BE53FF22BF4CFF1DC1
      44FF0D791DFF00000000000000000000000000000000000000000000000025B0
      3AFF85DCA2FFD2F3DFFFCCF1DBFF8CDEADFF57CE86FF34C46BFF2FC368FF3FC8
      74FF36C56DFF2DC266FF2EC366FF2CC15FFF2AC25AFF27BE53FF22BF4CFF1DC1
      44FF0D791DFF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000026AC3AFF86DEAAFFD2F3DFFFDBF5E5FFB7EACBFF89DDA9FF6AD392FF52CD
      82FF48CB7BFF4DCB7DFF50CD81FF50CD81FF46C974FF35C766FF27C356FF1081
      24FF000000000000000000000000000000000000000000000000000000000000
      000026AC3AFF86DEAAFFD2F3DFFFDBF5E5FFB7EACBFF89DDA9FF6AD392FF52CD
      82FF48CB7BFF4DCB7DFF50CD81FF50CD81FF46C974FF35C766FF27C356FF1081
      24FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002FB23FFF69D18CFFAFEAC9FFCCF1DBFFD2F3DFFFC3EED5FFB1E8
      C7FFA3E4BCFF99E2B7FF8CDEADFF72D89CFF54D187FF33C063FF118325FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000002FB23FFF69D18CFFAFEAC9FFCCF1DBFFD2F3DFFFC3EED5FFB1E8
      C7FFA3E4BCFF99E2B7FF8CDEADFF72D89CFF54D187FF33C063FF118325FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000002FB23FFF2CB649FF6AD392FF99E2B7FFAAE9C5FFAAE9
      C5FFA1E6BEFF8FE1B1FF74D99DFF4DCB7DFF28A74AFF0C7919FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000002FB23FFF2CB649FF6AD392FF99E2B7FFAAE9C5FFAAE9
      C5FFA1E6BEFF8FE1B1FF74D99DFF4DCB7DFF28A74AFF0C7919FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002FB23FFF2CB447FF3CBB5DFF3CBB
      5DFF3EBB60FF38B559FF25A742FF0F8A1EFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002FB23FFF2CB447FF3CBB5DFF3CBB
      5DFF3EBB60FF38B559FF25A742FF0F8A1EFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000060000000180000000100010000000000200100000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
  end
end
