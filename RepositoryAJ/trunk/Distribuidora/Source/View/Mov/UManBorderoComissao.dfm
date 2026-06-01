inherited FrmManBorderoComissao: TFrmManBorderoComissao
  Caption = 'Manuten'#231#227'o Border'#244' de Comiss'#227'o'
  ClientHeight = 597
  ClientWidth = 1239
  OnClose = FormClose
  ExplicitWidth = 1255
  ExplicitHeight = 636
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 537
    Width = 1239
    ExplicitTop = 551
    ExplicitWidth = 1239
    inherited btnCancelar: TcxButton
      Left = 981
      LookAndFeel.SkinName = ''
      ExplicitLeft = 981
    end
    inherited btnConfirmar: TcxButton
      Left = 1106
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1106
    end
    inherited btnFechar: TcxButton
      Left = 1106
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1106
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 1239
    Height = 537
    ExplicitWidth = 1239
    ExplicitHeight = 551
    inherited pgcManutencao: TcxPageControl
      Width = 1235
      Height = 533
      ExplicitWidth = 1235
      ExplicitHeight = 547
      ClientRectBottom = 533
      ClientRectRight = 1235
      inherited tsDadosPrincipais: TcxTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1227
        ExplicitHeight = 519
        inherited pnlDadosPrincipais: TPanel
          Width = 1235
          Height = 509
          ExplicitWidth = 1227
          ExplicitHeight = 519
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1231
            Height = 51
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 0
            ExplicitWidth = 1223
            object Label3: TLabel
              Left = 299
              Top = 7
              Width = 46
              Height = 13
              Caption = 'Vendedor'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 15
              Top = 7
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 95
              Top = 7
              Width = 64
              Height = 13
              Caption = 'Data Emiss'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label21: TLabel
              Left = 195
              Top = 7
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
            object Label18: TLabel
              Left = 374
              Top = 7
              Width = 97
              Height = 13
              Caption = 'Nome / Raz'#227'o Social'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl9: TLabel
              Left = 599
              Top = 7
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Color = clBtnFace
              FocusControl = dbedtBDC_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label23: TLabel
              Left = 915
              Top = 7
              Width = 56
              Height = 13
              Caption = 'Data  Inicial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label25: TLabel
              Left = 1015
              Top = 7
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
            object Label26: TLabel
              Left = 792
              Top = 7
              Width = 87
              Height = 13
              Caption = 'Filtrar por data de'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtBDC_ID: TcxDBTextEdit
              Left = 15
              Top = 22
              DataBinding.DataField = 'BDC_ID'
              DataBinding.DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Color = clInactiveBorder
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 74
            end
            object dbedtBDC_DT_EMISSAO: TJvDBDateEdit
              Left = 95
              Top = 22
              Width = 94
              Height = 21
              DataField = 'BDC_DT_EMISSAO'
              DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
              ReadOnly = True
              CheckOnExit = True
              DefaultToday = True
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 1
              DisabledTextColor = clWindowText
            end
            object dbcbbBDC_STATUS: TJvDBComboBox
              Left = 195
              Top = 22
              Width = 98
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'BDC_STATUS'
              DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'ATIVO'
                'CANCELADO')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'C')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtBDC_VENDEDOR: TJvDBComboEdit
              Left = 299
              Top = 22
              Width = 69
              Height = 21
              DataField = 'BDC_VENDEDOR'
              DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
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
              TabOrder = 3
              OnButtonClick = dbedtBDC_VENDEDORButtonClick
              OnExit = dbedtBDC_VENDEDORExit
              OnKeyDown = dbedtBDC_VENDEDORKeyDown
            end
            object edtRazaoSocial: TcxTextEdit
              Left = 374
              Top = 22
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.TextColor = clBlack
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBlack
              TabOrder = 4
              Width = 219
            end
            object dbedtBDC_DESCRICAO: TcxDBTextEdit
              Left = 599
              Top = 22
              DataBinding.DataField = 'BDC_DESCRICAO'
              DataBinding.DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 5
              Width = 187
            end
            object btnFiltrar: TBitBtn
              AlignWithMargins = True
              Left = 1122
              Top = 5
              Width = 104
              Height = 41
              Align = alRight
              Caption = 'Filtrar [F1]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                B60D0000424DB60D000000000000360000002800000030000000180000000100
                180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFABA7A68C8888C09596FF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBC9E9E9EBEBE
                BEFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFACA8A7
                86868A2A669A4B7BA0C09494FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBDBDBD9C9C9C767676898989BEBEBEFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF9B9D9D5492C22E99FF1B7CCB557A97C19595FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB0B0B09F9F9FAAAAAA8787
                878A8A8ABFBFBFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF3DADFF
                57C1FF4DB1FF3196FA197CC9537997C19495FF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFB2B2B2BFBFBFBABABAA9A9A9858585898989BEBEBEFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF41ABFF5DBFFE4DAFFF3196FA197BC85A
                7A97C29594FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB4B4B4C1C1C1BABA
                BAA9A9A98484848C8C8CBFBFBFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF42ABFE5CC0FE4DAFFF3096FA197AC8587A96C19494FF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFB4B4B4C1C1C1BABABAA9A9A98484848B8B8BBEBEBE
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF42ACFE5CC0FE4DAFFF2E
                94FA187AC75F7C97BB9396FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB4B4
                B4C1C1C1BABABAA8A8A88383838F8F8FBBBBBBFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF44ADFE5CBFFE4DB0FF2D94F81979C6437397FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5B5C1C1C1BABABAA6A6A6838383
                818181FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF46AEFE5C
                BFFE4CB0FF3F97ED577B94FF00FFFF00FFFF00FFAE837EAE837EAE837EAE837E
                AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFB6B6B6C1C1C1B9B9B9AAAAAA898989FF00FFFF00FFFF00FFA1A1A1A1
                A1A1A1A1A1A1A1A1A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF46AFFE66C5FFA3CCF1BEB3AB867170A980
                7AAE837EE5D8BDFFFFE2FFFFE2FFFFE0EEDFC6AE837EAE837EFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB6B6B6C6C6C6CACACA
                B4B4B47B7B7B979797A1A1A1D1D1D1F0F0F0F0F0F0EFEFEFDADADAA1A1A1A1A1
                A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFDCBFB8C69E8ED8BDA3FFFFDDFFFFDDFFFFDBFFFFDAFFFFDB
                FFFFDDFFFFE9DEC9B7AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFCACACAAAAAAABDBDBDEEEEEEEEEEEEED
                EDEDECECECEDEDEDEEEEEEF4F4F4CACACAA1A1A1FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE857FDEC0A5FFF3
                C1FCF1C8FFFFDAFFFFD9FFFFDAFFFFE0FFFFE4FFFFEFFFFFFFDDCAC8AE837EFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                A2A2A2C1C1C1E0E0E0E2E2E2ECECECECECECECECECEFEFEFF1F1F1F7F7F7FFFF
                FFD2D2D2A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFAE837EFFEFB9F5D4A5FBF0C6FFFFDBFFFFDAFFFFDDFFFFEB
                FFFFF5FFFFFBFFFFFDFFFFFEAE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1DCDCDCCDCDCDE0E0E0EDEDEDEC
                ECECEEEEEEF5F5F5FAFAFAFDFDFDFEFEFEFEFEFEA1A1A1FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EECD5B4F8D6A2F2C9
                97FCEDC4FFFFDBFFFFDAFFFFE0FFFFF0FFFFFEFFFFFDFFFFF5FFFFEBE1D3B8AE
                837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1
                D0D0D0CDCDCDC4C4C4E0E0E0EDEDEDECECECEFEFEFF7F7F7FEFEFEFEFEFEFAFA
                FAF5F5F5CCCCCCA1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFAE837EFFF3BFF4CB95F0C18EF9E5BAFEFDD7FFFFDCFFFFDFFFFFEC
                FFFFF8FFFFF8FFFFECFFFFE0FFFFE3AE837EFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFA1A1A1DFDFDFC4C4C4BFBFBFD9D9D9EAEAEAED
                EDEDEFEFEFF5F5F5FBFBFBFBFBFBF5F5F5EFEFEFF1F1F1A1A1A1FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EFFF4C0F3C994EEB8
                84F5D5A5FDF3CBFFFFDCFFFFDDFFFFE2FFFFE8FFFFE9FFFFE2FFFFDDFFFFE3AE
                837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1
                DFDFDFC3C3C3B9B9B9CDCDCDE4E4E4EDEDEDEEEEEEF0F0F0F3F3F3F4F4F4F0F0
                F0EEEEEEF1F1F1A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFAE837EFFF5C3F6D19CEEB27DF1C593F7E0B3FDF7D0FFFFDCFFFFDD
                FFFFDDFFFFDDFFFFDBFFFFDAFFFFE1AE837EFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFA1A1A1E1E1E1C9C9C9B5B5B5C2C2C2D5D5D5E6
                E6E6EDEDEDEEEEEEEEEEEEEEEEEEEDEDEDECECECF0F0F0A1A1A1FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EECD5B4FDE6B2F3C9
                96F2C792F3D09CF8E3B5FCF5CDFFFFDAFFFFDCFFFFDBFFFFDBFFFFDCE2D3B8AE
                837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1
                D0D0D0D7D7D7C4C4C4C2C2C2C7C7C7D6D6D6E4E4E4ECECECEDEDEDEDEDEDEDED
                EDEDEDEDCDCDCDA1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFAE837EFFFED0FCF0D6F8E0BEF4CF9DF3CD9AF6D8AAFBEABF
                FDF4CBFCF7CFFEF8D1FFFFDEAE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1E7E7E7E9E9E9DBDBDBC8C8C8C6
                C6C6D0D0D0DDDDDDE4E4E4E5E5E5E7E7E7EEEEEEA1A1A1FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EE0CAB2FFFF
                FFFEF9F2F8E1BEF1C48DEEBA85F1C491F4D1A1F8DEB0FFF7C6DDC7AEAE837EFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                A1A1A1C9C9C9FFFFFFF8F8F8DBDBDBBFBFBFB9B9B9C1C1C1CACACAD4D4D4E2E2
                E2C5C5C5A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFAE837ED9C6C0FFFFFFFFF7D7F8DAA6F4CB95F5CD99
                F9D9A6FFF1BBDEC2A9AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1CCCCCCFFFFFFEBEBEBCF
                CFCFC4C4C4C7C7C7CFCFCFDDDDDDC3C3C3A1A1A1FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE83
                7EAE837EE8D5B4FFF9C5FFF5C0FFF5C2EED8B7AE837EAE837EFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFA1A1A1A1A1A1CECECEE2E2E2DFDFDFE0E0E0D2D2D2A1A1A1A1A1
                A1FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAE837EAE837EAE837EAE837E
                AE837EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA1A1A1A1
                A1A1A1A1A1A1A1A1A1A1A1FF00FFFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              TabOrder = 9
              OnClick = btnFiltrarClick
              ExplicitLeft = 1114
            end
            object dbedtBDC_DT_INICIAL: TJvDBDateEdit
              Left = 915
              Top = 22
              Width = 94
              Height = 21
              DataField = 'BDC_DT_INICIAL'
              DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 7
              DisabledTextColor = clDefault
            end
            object dbedtBDC_DT_FINAL: TJvDBDateEdit
              Left = 1015
              Top = 22
              Width = 94
              Height = 21
              DataField = 'BDC_DT_FINAL'
              DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 8
              DisabledTextColor = clDefault
            end
            object dbcbbBDC_TIPO: TJvDBComboBox
              Left = 792
              Top = 22
              Width = 117
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'BDC_TIPO'
              DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'FATURAMENTO'
                'LIQUIDA'#199#195'O')
              ParentFont = False
              TabOrder = 6
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'F'
                'L')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object pgcItens: TPageControl
            Left = 2
            Top = 53
            Width = 1231
            Height = 454
            ActivePage = tsVendas
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 1223
            ExplicitHeight = 464
            object tsVendas: TTabSheet
              Caption = 'Vendas'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              object pnlVendas: TPanel
                Left = 0
                Top = 0
                Width = 1215
                Height = 436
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
                object cxgrdPedido: TcxGrid
                  Left = 2
                  Top = 38
                  Width = 1211
                  Height = 396
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  object cxgrdbtblvwPedido: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    FilterBox.Visible = fvNever
                    ScrollbarAnnotations.CustomAnnotations = <>
                    DataController.DataModeController.SmartRefresh = True
                    DataController.DataSource = DMBorderoComissao.dsLISTA_PEDIDO_VENDA
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'PEV_ID'
                        Column = cxgrdbclmnCadastroDBTableView1PEV_ID
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'PEV_VALOR_TOTAL'
                        Column = cxgrdbclmnCadastroDBTableView1PEV_VALOR_TOTAL
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'PEV_SALDO_FLEX'
                        Column = cxgrdCadastroDBTableView1PEV_SALDO_FLEX
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'PEV_VALOR_COMISSAO'
                        Column = cxgrdCadastroDBTableView1PEV_VALOR_COMISSAO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'PEV_TOTAL_GERAL'
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'PEV_VALOR_ACRESCIMO'
                        Column = cxgrdCadastroDBTableView1PEV_VALOR_ACRESCIMO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'PEV_VALOR_DESCONTO'
                        Column = cxgrdCadastroDBTableView1PEV_VALOR_DESCONTO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'PEV_VALOR_IMPOSTO'
                        Column = cxgrdCadastroDBTableView1PEV_VALOR_IMPOSTO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        Column = cxgrdCadastroDBTableView1PEV_SUB_TOTAL
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.InfoText = 'Clique aqui para definir filtro'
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
                    Styles.Content = cxstylCor1
                    Styles.ContentEven = cxstylCor2
                    Styles.Selection = cxstylCorSel
                    object cxgrdbtblvwPedidoPEV_SELECIONADO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_SELECIONADO'
                      PropertiesClassName = 'TcxCheckBoxProperties'
                      Properties.ValueChecked = 'S'
                      Properties.ValueUnchecked = 'N'
                      Width = 32
                    end
                    object cxgrdbclmnCadastroDBTableView1PEV_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Alignment.Horz = taCenter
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
                          Description = 'EM CARGA'
                          ImageIndex = 3
                          Value = 'G'
                        end
                        item
                          Description = 'OR'#199'AMENTO'
                          ImageIndex = 4
                          Value = 'O'
                        end
                        item
                          Description = 'BLOQUEADO'
                          ImageIndex = 7
                          Value = 'B'
                        end
                        item
                          Description = 'UNIFICADO'
                          ImageIndex = 6
                          Value = 'U'
                        end>
                      Properties.ShowDescriptions = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 44
                    end
                    object cxgrdbclmnCadastroDBTableView1PEV_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_ID'
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 70
                    end
                    object cxgrdbclmnCadastroDBTableView1PEV_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_DT_EMISSAO'
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 77
                    end
                    object cxgrdCadastroDBTableView1PEV_DT_ENTREGA: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_DT_ENTREGA'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 77
                    end
                    object cxgrdCadastroDBTableView1PEV_DT_CANCELAMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_DT_CANCELAMENTO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 94
                    end
                    object cxgrdCadastroDBTableView1PEV_PEDIDO_UNIFICADO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_PEDIDO_UNIFICADO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 90
                    end
                    object cxgrdbclmnCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'NOP_DESCRICAO'
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 110
                    end
                    object cxgrdCadastroDBTableView1PEV_CLASSIFICACAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_CLASSIFICACAO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 97
                    end
                    object cxgrdCadastroDBTableView1CLA_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'CLA_DESCRICAO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 142
                    end
                    object cxgrdCadastroDBTableView1PEV_SUB_TOTAL: TcxGridDBColumn
                      Caption = 'Valor Pedido'
                      DataBinding.FieldName = 'PEV_VALOR_GERAL'
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 92
                    end
                    object cxgrdbclmnCadastroDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn
                      Caption = 'Vlr Pedido Total'
                      DataBinding.FieldName = 'PEV_VALOR_TOTAL'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Styles.Content = cxstylCor3
                      Width = 92
                    end
                    object cxgrdbtblvwPedidoPEV_COMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_COMISSAO'
                      PropertiesClassName = 'TcxCalcEditProperties'
                      Properties.DisplayFormat = ',0.00'
                      Properties.OnEditValueChanged = cxgrdbtblvwPedidoPEV_COMISSAOPropertiesEditValueChanged
                      Styles.Content = cxstylCorEdit
                      Width = 84
                    end
                    object cxgrdCadastroDBTableView1PEV_VALOR_COMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_COMISSAO'
                      Options.Editing = False
                      Options.Focusing = False
                      Styles.Content = cxstylCor3
                      Width = 90
                    end
                    object cxgrdbtblvwPedidoPEV_DESPESAS_FRETE: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_DESPESAS_FRETE'
                      PropertiesClassName = 'TcxCalcEditProperties'
                      Properties.ReadOnly = False
                      Properties.OnEditValueChanged = cxgrdbtblvwPedidoPEV_DESPESAS_FRETEPropertiesEditValueChanged
                      Styles.Content = cxstylCorEdit
                      Width = 72
                    end
                    object cxgrdbtblvwPedidoPEV_VALOR_DESP_FRETE: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_DESP_FRETE'
                      Options.Editing = False
                      Options.Focusing = False
                      Styles.Content = cxstylCor3
                      Width = 91
                    end
                    object cxgrdCadastroDBTableView1PEV_SALDO_FLEX: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_SALDO_FLEX'
                      Options.Editing = False
                      Options.Focusing = False
                      Styles.Content = cxstylCor3
                      Width = 83
                    end
                    object cxgrdCadastroDBTableView1PEV_VALOR_IPI: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_IPI'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Styles.Content = cxstylCor3
                      Width = 109
                    end
                    object cxgrdCadastroDBTableView1PEV_VALOR_ST: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_ST'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Styles.Content = cxstylCor3
                      Width = 100
                    end
                    object cxgrdCadastroDBTableView1PEV_TOTAL_NOTA: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_TOTAL_NOTA'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Styles.Content = cxstylCor3
                    end
                    object cxgrdbclmnCadastroDBTableView1PEV_CLIENTE: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_CLIENTE'
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdbclmnCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 275
                    end
                    object cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'CID_NOME'
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 173
                    end
                    object cxgrdbclmnCadastroDBTableView1PEV_VENDEDOR: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VENDEDOR'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 56
                    end
                    object cxgrdbclmnCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'VDR_RSOCIAL_NOME'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 165
                    end
                    object cxgrdbclmnCadastroDBTableView1PEV_NOTA_FISCAL: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_NOTA_FISCAL'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 67
                    end
                    object cxgrdbclmnCadastroDBTableView1NF_NUMERO: TcxGridDBColumn
                      DataBinding.FieldName = 'NF_NUMERO'
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 79
                    end
                    object cxgrdbclmnCadastroDBTableView1PEV_DT_FATURAMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_DT_FATURAMENTO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 91
                    end
                    object cxgrdbclmnCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'FPG_DESCRICAO'
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 108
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
                    object cxgrdCadastroDBTableView1PEV_AJUSTE: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_AJUSTE'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_VALOR_DESCONTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_DESCONTO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Styles.Content = cxstylCor3
                    end
                    object cxgrdCadastroDBTableView1PEV_VALOR_ACRESCIMO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_ACRESCIMO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Styles.Content = cxstylCor3
                    end
                    object cxgrdCadastroDBTableView1PEV_DESP_ACESSORIA: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_DESP_ACESSORIA'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Styles.Content = cxstylCor3
                    end
                    object cxgrdCadastroDBTableView1PEV_FORMA_PAGAMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_FORMA_PAGAMENTO'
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
                    object cxgrdCadastroDBTableView1PEV_PEDIDO_TABLET: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_PEDIDO_TABLET'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdbclmnCadastroDBTableView1PEV_CAIXA: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_CAIXA'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdbclmnCadastroDBTableView1PEV_CARGA: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_CARGA'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1REG_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'REG_ID'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 46
                    end
                    object cxgrdCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'REG_DESCRICAO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 180
                    end
                    object cxgrdCadastroDBTableView1PEV_PESO_BRUTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_PESO_BRUTO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_PESO_LIQUIDO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_PESO_LIQUIDO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_VOLUME: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VOLUME'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_METRAGEM_CUBICA: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_METRAGEM_CUBICA'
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
                    object cxgrdCadastroDBTableView1PEV_TIPO_FRETE: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_TIPO_FRETE'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_TRANSPORTADOR: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_TRANSPORTADOR'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 93
                    end
                    object cxgrdCadastroDBTableView1PEV_DESTACAR_TRANSP: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_DESTACAR_TRANSP'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 98
                    end
                    object cxgrdCadastroDBTableView1PEV_LIMITE_CREDITO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_LIMITE_CREDITO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_LIMITE_DISPONIVEL: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_LIMITE_DISPONIVEL'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_LIMITE_UTILIZADO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_LIMITE_UTILIZADO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_DT_SAIDA: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_DT_SAIDA'
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_RECEPCAO_PEDIDO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_RECEPCAO_PEDIDO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_VALOR_RECEBER_AVISTA: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_RECEBER_AVISTA'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_VALOR_RECEBER_APRAZO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_RECEBER_APRAZO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_VALOR_RECEBIDO_DINHEIRO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_RECEBIDO_DINHEIRO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_VALOR_RECEBIDO_CARTAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_RECEBIDO_CARTAO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_VALOR_RECEBIDO_CHEQUE: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_RECEBIDO_CHEQUE'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_VALOR_RECEBIDO_CREDITO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_RECEBIDO_CREDITO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_VALOR_TOTAL_RECEBIDO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_TOTAL_RECEBIDO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_VALOR_IMPOSTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_IMPOSTO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_TABELA_PRECO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_TABELA_PRECO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 68
                    end
                    object cxgrdCadastroDBTableView1PEV_ACRESC_DESC_NF: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_ACRESC_DESC_NF'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 85
                    end
                    object cxgrdCadastroDBTableView1PEV_TIPO_DESCONTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_TIPO_DESCONTO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 86
                    end
                    object cxgrdCadastroDBTableView1PEV_DESCONTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_DESCONTO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_VALOR_DESC_RAT: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_DESC_RAT'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_PLACA: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_PLACA'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_PLACA_UF: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_PLACA_UF'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 97
                    end
                    object cxgrdCadastroDBTableView1PEV_RNTRC: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_RNTRC'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_CARGA_ORDEM: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_CARGA_ORDEM'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_USUARIO_LIBERACAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_USUARIO_LIBERACAO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 149
                    end
                    object cxgrdCadastroDBTableView1PEV_DT_LIBERACAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_DT_LIBERACAO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 146
                    end
                    object cxgrdCadastroDBTableView1PEV_VALOR_CUSTO_MEDIO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_CUSTO_MEDIO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_CALCULO_DOLLAR_NET: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_CALCULO_DOLLAR_NET'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Items = <
                        item
                          Description = 'SIM'
                          ImageIndex = 0
                          Value = 'S'
                        end
                        item
                          Description = 'N'#195'O'
                          Value = 'N'
                        end>
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1PEV_OBSERVACAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_OBSERVACAO'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 182
                    end
                    object cxgrdCadastroDBTableView1PEV_SUPERVISOR: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_SUPERVISOR'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                    end
                    object cxgrdCadastroDBTableView1SUP_RSOCIAL_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'SUP_RSOCIAL_NOME'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 180
                    end
                    object cxgrdCadastroDBTableView1PEV_PEDIDOS_CLIENTE: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_PEDIDOS_CLIENTE'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 156
                    end
                    object cxgrdCadastroDBTableView1PEV_PEDIDOS_VENDEDOR: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_PEDIDOS_VENDEDOR'
                      Visible = False
                      Options.Editing = False
                      Options.Focusing = False
                      Width = 152
                    end
                  end
                  object cxGridLevel2: TcxGridLevel
                    GridView = cxgrdbtblvwPedido
                  end
                end
                object pnlTituloItens: TPanel
                  Tag = 50
                  Left = 2
                  Top = 2
                  Width = 1211
                  Height = 36
                  Align = alTop
                  Alignment = taLeftJustify
                  BevelInner = bvLowered
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -16
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 1
                  object lbl57: TLabel
                    AlignWithMargins = True
                    Left = 55
                    Top = 5
                    Width = 252
                    Height = 13
                    Align = alLeft
                    Alignment = taCenter
                    Caption = '      Aplicar nova comiss'#227'o aos pedido selecionados:  '
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    Layout = tlCenter
                  end
                  object lbl60: TLabel
                    Left = 310
                    Top = 2
                    Width = 5
                    Height = 19
                    Align = alLeft
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -16
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object btnDesmarcar: TBitBtn
                    AlignWithMargins = True
                    Left = 27
                    Top = 5
                    Width = 25
                    Height = 26
                    Hint = 'Desmarcar Todos'
                    Margins.Left = 0
                    Margins.Right = 0
                    Align = alLeft
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -16
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      DE010000424DDE01000000000000760000002800000024000000120000000100
                      0400000000006801000000000000000000001000000000000000000000000000
                      80000080000000808000800000008000800080800000C0C0C000808080000000
                      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                      333333333333333333333333000033338833333333333333333F333333333333
                      0000333911833333983333333388F333333F3333000033391118333911833333
                      38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
                      911118111118333338F3338F833338F3000033333911111111833333338F3338
                      3333F8330000333333911111183333333338F333333F83330000333333311111
                      8333333333338F3333383333000033333339111183333333333338F333833333
                      00003333339111118333333333333833338F3333000033333911181118333333
                      33338333338F333300003333911183911183333333383338F338F33300003333
                      9118333911183333338F33838F338F33000033333913333391113333338FF833
                      38F338F300003333333333333919333333388333338FFF830000333333333333
                      3333333333333333333888330000333333333333333333333333333333333333
                      0000}
                    NumGlyphs = 2
                    ParentFont = False
                    ParentShowHint = False
                    ShowHint = True
                    TabOrder = 1
                    OnClick = btnDesmarcarClick
                  end
                  object btnMarcar: TBitBtn
                    AlignWithMargins = True
                    Left = 2
                    Top = 5
                    Width = 25
                    Height = 26
                    Hint = 'Marcar Todos'
                    Margins.Left = 0
                    Margins.Right = 0
                    Align = alLeft
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -16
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
                    NumGlyphs = 2
                    ParentFont = False
                    ParentShowHint = False
                    ShowHint = True
                    TabOrder = 0
                    OnClick = btnMarcarClick
                  end
                  object btnAlterarComissao: TBitBtn
                    AlignWithMargins = True
                    Left = 447
                    Top = 5
                    Width = 109
                    Height = 27
                    Margins.Left = 5
                    Margins.Bottom = 2
                    Align = alLeft
                    Caption = 'Alterar [F9]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B60D0000424DB60D000000000000360000002800000030000000180000000100
                      180000000000800D0000120B0000120B00000000000000000000FFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFC2C2C29F9F9F9F9F9F9F9F9F9F9F9F9F9F9F
                      9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9F9B9B9BBABABAFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDA8542BC3E04C24105C34F0ECB
                      5F1DD17332DA894CE1A06BE9BA90F3D5BAFCF2E8FFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE0E0E0A3A3
                      A3A9A9A9A3A3A3A1A1A1A8A8A8A5A5A59F9F9FA5A5A5A8A8A8A2A2A2A2A2A2A8
                      A8A8A4A4A4A0A0A0A8A8A8959595C7C7C7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFC33F04D9853BFF822AFF7F26F7711BEF6413E25B0EDA5009CF4906C73F
                      03BE3801CF3F03CF4A08D35913D86C25E0803CE2975AEDB88BFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFD2D2D2BFBFBFC1C1C19F9F9FA0A0A0B4B4B4ABABAB
                      A0A0A0A9A9A9B5B5B59F9F9FA0A0A0B9B9B9A5A5A5999999B2B2B2A2A2A2A1A1
                      A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC94205DC8E43FF8229FB791DE2
                      8F41EB8F3EE98838FF7920FF7113FF7315FF7318FF7118FF6D16FF6410F5590B
                      E85108DC4B06AC3000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD4D4D4BFBF
                      BFB9B9B9B7B7B7C1C1C1A7A7A7AEAEAECCCCCCB0B0B0A6A6A6BFBFBFBCBCBC9C
                      9C9CBABABAF3F3F39E9E9E9B9B9BA5A5A5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFCA4405E0944DFF862CEB6713EDFFFFE8F1FFA2ADBCFF7C1CD1AD82DCE0
                      E0B2AFA5E9802FE07C29C18C59C5864DE67C2DFF6C13B13200FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFD3D3D3BCBCBCDFDFDF9D9D9D909090DADADABEBEBE
                      858585B8B8B8DDDDDD9494949B9B9BC8C8C8B1B1B1D3D3D39C9C9C9E9E9EA5A5
                      A5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCE4405E49B57FF8930E4671ADC
                      BAA2EBD7BEAAAAA5FF7716DEBA9EFFFFFFB9C8E0E47B2AE29244BAC1D1A2AAB7
                      C38C54FF6B13B13300FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD3D3D3C6C6
                      C6BCBCBCA7A7A7B3B3B3A2A2A2A5A5A5C1C1C1A5A5A5A2A2A2B1B1B1ADADADA2
                      A2A2B3B3B3CFCFCFA2A2A2A2A2A2A5A5A5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFD04605E8A563FF8C33FF862BF17E21F5771BFF7E1AFF8026E45E10ED6C
                      17ED791DFD7318F19E51F1F9FFCED1D9D99454FF6C15B23400FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFD3D3D3C1C1C1E8E8E8B1B1B1A8A8A8E0E0E0CACACA
                      A0A0A0C6C6C6E2E2E2ABABABAEAEAEE6E6E6BFBFBF9C9C9CD8D8D8ACACACA4A4
                      A4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD34606EBB070FF8F38EF7018E2
                      F1FFDAE6F39AA6B4FF8826D7A064DED1B9B7A895E98531E99752FFFFFFEFF5FF
                      E69B52FF6F17B93601FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2C6C6
                      C6D7D7D7A5A5A5A7A7A7C2C2C2B5B5B5AAAAAAB3B3B3C4C4C4A7A7A7A7A7A7C5
                      C5C5AFAFAFAAAAAABCBCBCABABABA3A3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFD54806EFBA7FFF923BDE661AF3FFFFF3FFFFA5B0BEFF7F1DE0BA9DFFFF
                      FFB9C8DEE4832FDE9157FFFFFFF9FFFFEB9B4FFF731AB93700FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFD2D2D2C9C9C9D7D7D7B8B8B8C0C0C0BFBFBFBCBCBC
                      C8C8C8BCBCBCC0C0C0BEBEBEBDBDBDC1C1C1BBBBBBC7C7C7C2C2C2ABABABA3A3
                      A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD54806F5C78FFF953CFF943AE4
                      5D0DF36F12FD7F1DFF882EDC6921EB7E2AE6802AFB7E21DC6B26E48C4BE99851
                      ED7B23FF771FBE3901FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2C5C5
                      C5FAFAFAABABAB9D9D9DF1F1F1D0D0D0919191CACACAF5F5F5A1A1A1A6A6A6F9
                      F9F9C3C3C3929292DFDFDFB2B2B2A2A2A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFDB4B06F9D3A2FF9841F37B1FD3DAE0D5CFCAA2A09AFF8F32D9974EDEC0
                      95BCA282ED8B3AE87F29E4A666D59B5FE0883DFF7C20BE3B01FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFD2D2D2CFCFCFCFCFCFA5A5A5B2B2B2AEAEAEAAAAAA
                      BEBEBEA9A9A9AEAEAEAFAFAFACACACAFAFAFA9A9A9BDBDBDAEAEAEACACACA2A2
                      A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDB4A07FFE2B7FF9B44E06F20FD
                      FFFFF9FFFFA6B0C0FF8926E2BC9BFFFFFFB7C5DAE48838DE9558FFFFFFCCDAEF
                      C58F57FF7E23C53C02FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2C7C7
                      C7FFFFFFB7B7B7AAAAAAF9F9F9DBDBDB9E9E9ED4D4D4FDFDFDADADADB3B3B3FF
                      FFFFCDCDCD9F9F9FE8E8E8B4B4B4A2A2A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFDF4D07FFE9C5FFA047F7913FE48237F38E36EF8C32FF9135D77534ED91
                      44E08E3CF9852AD76F2CE89754DE9246E47F2BFF8228C73D03FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFD2D2D2CFCFCFDFDFDFA6A6A6ACACACC0C0C0B5B5B5
                      B3B3B3B2B2B2C1C1C1ABABABAAAAAAC4C4C4AFAFAFB2B2B2BBBBBBB0B0B0A2A2
                      A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDF5007FFEBC8FFA24CFF9D3D85
                      5440915D4C8E5D51FFA241DA7924D57E31D18038FB8F38F17B21E27B25E47E2D
                      F38330FF862BC93E04FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2CECE
                      CEE8E8E8BCBCBCBFBFBFD4D4D4CACACAC3C3C3C7C7C7D5D5D5BDBDBDBCBCBCD4
                      D4D4C5C5C5C3C3C3D1D1D1B1B1B1A1A1A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFE45008FFF1CFFFA652FF88270419EB071ADA0005A0FFAB3A88684C7B83
                      914D5763D18039A86B377B869758636F91693DFF892FCC4104FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFD2D2D2CBCBCBFBFBFBAEAEAEA4A4A4EFEFEFD1D1D1
                      9B9B9BC9C9C9FCFCFCB8B8B8BDBDBDFBFBFBC2C2C29C9C9CDBDBDBB6B6B6A1A1
                      A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE65308FFF1D9FFAA55EF822E0D
                      189B131F97090B6BFFA5368C593B9A836D6F5F47DE7E2CA65D2F9D8977796951
                      A8692BFF8E32CE4304FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2D3D3
                      D3D6D6D6A0A0A0ACACACB1B1B1AAAAAAB8B8B8A9A9A9B0B0B0A6A6A6A3A3A3B2
                      B2B2A7A7A7B7B7B7B0B0B0B0B0B0A1A1A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFE95309FFF7DEFFAB58FFB25DFFAA4AFFAB45FFAB44FFA24CFF9741FF94
                      38FF9438FF953CFF8F37FF882FFF892CFF892FFF8C35D14304FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFD2D2D2CACACAFFFFFFDFDEDFD6D5D6FFFFFFF7F5F6
                      D0CED0F4F3F4FFFFFFCBC9CBCECDCEFFFFFFF1EFF0D3D1D3FFFEFFB4B4B4A1A1
                      A1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEB550AFFF7E6FFB25FC59E3571
                      B95178BC587EC05C80C06186C5648CC86994CF6F9BD177A3D97CADDE85B7E68F
                      C5EB98FF9E49D34505FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2CBCB
                      CBADAEADA6AAA6A9ADA99EA39FA0A5A0A5A9A59DA29E989D98A1A6A1A2A9A396
                      9D97989F9997A0989EA09EB2B1B2A2A2A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFEF590AFFFBEFFFB5677179120CB03417B43A20BA4328C04C33C7543DCE
                      5D4BD76759DE7167E67B78ED8886F3929AFB9EFFA04AD54505FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFD2D2D2C6C4C6939E94BFDFC3B9D7BDB6D6BAB3D4B7
                      B0D3B4ADD1B1A8CFADAAD3AF87AA8B78997C7FA384749B78758677AEABADA2A2
                      A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1590BFFFBF3FFBA6C646B140F
                      B73819B73D21BE4529C54D33CE573CD16247D96B54E27461E67E6DEF8978F18F
                      83F597FFA34FDB4706FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2C6C4
                      C6A0A9A1CEECD2C8E5CBC5E3C9C2E2C6C0E1C3BDDFC1BADEBEBEE5C387A58B73
                      8D767F9B82729076839385AEABADA2A2A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFF55C0BFFFFFDFFC17356460C18771928731835711846741A597B1C6B82
                      20808923958E24AA9426BC9826CAA234D5B44EFFA650DB4B06FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFD2D2D2C5C4C59EA89FD1F0D6CBE9CEC8E7CCC5E6CA
                      C2E4C7BFE3C4BCE2C1BFE7C492B4967F9F838CAD907FA283829384AEAAADA2A2
                      A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF75D0CFFFFFFFFCA80F5AA67FF
                      A662FFAA62FFAB5DFFA858FFA04DFF9742FF8C38FF8332FB7C2AF77522F16D1C
                      ED6817EB6314DE4C07FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD9D9D9D0D0
                      D0A3A6A39CA59E9DA59E9CA49C9AA29B98A199969F97939D95919B92909B928E
                      9A908C988E869387919591B3B2B3A0A0A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFB9648F76312F76411F66513F36817F56E1BF57524F27B2CF38335F38B
                      3FF3924CF39C57F5A566F5AF73F5B783F7C295F7CDA6F9E0C7FFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFE3E3E3D4D4D4F5F5F5F2F0F2F2F1F2F2F1F2F3F1F2
                      F3F1F2F3F1F3F3F1F3F3F1F3F3F1F3F4F1F3F4F1F3F4F1F3F8F7F8AFAFAFADAD
                      ADFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8F8F8E0E0
                      E0D3D3D3D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2
                      D2D2D2D2D2D2D2D2D5D5D5CACACAE9E9E9FFFFFFFFFFFFFFFFFF}
                    NumGlyphs = 2
                    ParentFont = False
                    TabOrder = 3
                    OnClick = btnAlterarComissaoClick
                  end
                  object edtComissao: TJvCalcEdit
                    AlignWithMargins = True
                    Left = 318
                    Top = 5
                    Width = 121
                    Height = 26
                    Align = alLeft
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clBlack
                    Font.Height = -16
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 2
                    DecimalPlacesAlwaysShown = True
                    ExplicitHeight = 27
                  end
                end
              end
            end
            object tsDevolucoes: TTabSheet
              Caption = 'Devolu'#231#245'es'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageIndex = 1
              ParentFont = False
              object pnlDevolucao: TPanel
                Left = 0
                Top = 0
                Width = 1215
                Height = 436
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
                object cxgrdCadastro: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 1211
                  Height = 432
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  object cxgrdCadastroDBTableView1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    FilterBox.Visible = fvNever
                    ScrollbarAnnotations.CustomAnnotations = <>
                    DataController.DataModeController.SmartRefresh = True
                    DataController.DataSource = DMBorderoComissao.dsLISTA_DEVOLUCAO
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Kind = skCount
                        Column = cxgrdCadastroDBTableView1DEV_STAUS
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'DEV_TOTAL_DEVOLUCAO'
                        Column = cxgrdCadastroDBTableView1DEV_TOTAL_DEVOLUCAO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'DEV_SALDO_FLEX'
                        Column = cxgrdCadastroDBTableView1DEV_SALDO_FLEX
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'DEV_VALOR_COMISSAO'
                        Column = cxgrdCadastroDBTableView1DEV_VALOR_COMISSAO
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.InfoText = 'Clique aqui para definir filtro'
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracImmediately
                    OptionsCustomize.ColumnsQuickCustomization = True
                    OptionsData.CancelOnExit = False
                    OptionsData.Deleting = False
                    OptionsData.DeletingConfirmation = False
                    OptionsData.Editing = False
                    OptionsData.Inserting = False
                    OptionsSelection.CellSelect = False
                    OptionsView.Footer = True
                    OptionsView.GroupByBox = False
                    OptionsView.Indicator = True
                    Styles.Content = cxstylCor1
                    Styles.ContentEven = cxstylCor2
                    Styles.Selection = cxstylCorSel
                    object cxgrdCadastroDBTableView1DEV_STAUS: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'NORMAL'
                          ImageIndex = 0
                          Value = 'N'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 2
                          Value = 'C'
                        end>
                      Properties.ShowDescriptions = False
                      FooterAlignmentHorz = taCenter
                      Width = 46
                    end
                    object cxgrdCadastroDBTableView1DEV_ID: TcxGridDBColumn
                      Caption = 'Devolu'#231#227'o'
                      DataBinding.FieldName = 'DEV_ID'
                      Width = 70
                    end
                    object cxgrdCadastroDBTableView1DEV_PEDIDO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_PEDIDO'
                      Width = 72
                    end
                    object cxgrdCadastroDBTableView1DEV_CARGA: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_CARGA'
                      Visible = False
                    end
                    object cxgrdCadastroDBTableView1DEV_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_DT_EMISSAO'
                      Width = 72
                    end
                    object cxgrdCadastroDBTableView1DEV_CLIENTE: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_CLIENTE'
                      Width = 76
                    end
                    object cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                      Width = 338
                    end
                    object cxgrdCadastroDBTableView1DEV_GERAR_CREDITO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_GERAR_CREDITO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Alignment.Horz = taCenter
                      Properties.Items = <
                        item
                          Description = 'SIM'
                          ImageIndex = 0
                          Value = 'S'
                        end
                        item
                          Description = 'N'#195'O'
                          Value = 'N'
                        end>
                      Width = 82
                    end
                    object cxgrdCadastroDBTableView1DEV_TOTAL_DEVOLUCAO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_TOTAL_DEVOLUCAO'
                      Styles.Content = cxstylCor3
                      Width = 88
                    end
                    object cxgrdCadastroDBTableView1DEV_SALDO_FLEX: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_SALDO_FLEX'
                      Styles.Content = cxstylCor3
                      Width = 83
                    end
                    object cxgrdbclmnCadastroDBTableView1DEV_VENDEDOR: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_VENDEDOR'
                      Visible = False
                    end
                    object cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn
                      Caption = 'Nome Vendedor'
                      DataBinding.FieldName = 'VDR_FANTASIA_APELIDO'
                      Visible = False
                      Width = 172
                    end
                    object cxgrdCadastroDBTableView1DEV_VALOR_COMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_VALOR_COMISSAO'
                      Styles.Content = cxstylCor3
                      Width = 91
                    end
                    object cxgrdbclmnCadastroDBTableView1DEV_USUARIO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_USUARIO'
                      Visible = False
                    end
                    object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'USU_NOME'
                      Visible = False
                      Width = 227
                    end
                    object cxgrdCadastroDBTableView1DEV_MOTIVO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_MOTIVO'
                    end
                    object cxgrdCadastroDBTableView1DEVM_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEVM_DESCRICAO'
                      Width = 280
                    end
                    object cxgrdCadastroDBTableView1DEV_PLANO_CONTAS: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_PLANO_CONTAS'
                      Visible = False
                    end
                    object cxgrdCadastroDBTableView1DEV_CONTA_CREDITO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_CONTA_CREDITO'
                      Visible = False
                    end
                    object cxgrdCadastroDBTableView1DEV_CONTA_CUSTO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEV_CONTA_CUSTO'
                      Visible = False
                    end
                  end
                  object cxgrdCadastroLevel1: TcxGridLevel
                    GridView = cxgrdCadastroDBTableView1
                  end
                end
              end
            end
            object tsGerarComissao: TTabSheet
              Caption = 'Gerar Comiss'#227'o'
              ImageIndex = 2
              object pnlTotais: TPanel
                Left = 0
                Top = 0
                Width = 1223
                Height = 426
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlTotais'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object grpVendas: TGroupBox
                  AlignWithMargins = True
                  Left = 20
                  Top = 77
                  Width = 742
                  Height = 324
                  Caption = 'Comiss'#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  object GroupBox3: TGroupBox
                    AlignWithMargins = True
                    Left = 214
                    Top = 89
                    Width = 200
                    Height = 66
                    Caption = 'Dedu'#231#245'es'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 0
                    object Label14: TLabel
                      Left = 10
                      Top = 18
                      Width = 67
                      Height = 13
                      Caption = 'Desconto (%)'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label15: TLabel
                      Left = 93
                      Top = 18
                      Width = 72
                      Height = 13
                      Caption = 'Valor Desconto'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object dbedtBDC_DESCONTO: TJvDBCalcEdit
                      Left = 10
                      Top = 33
                      Width = 75
                      Height = 21
                      CheckOnExit = True
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 0
                      DecimalPlacesAlwaysShown = True
                      OnExit = dbedtBDC_DESCONTOExit
                      DataField = 'BDC_DESCONTO'
                      DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                    end
                    object dbedtBDC_VALOR_DESCONTO: TJvDBCalcEdit
                      Left = 91
                      Top = 33
                      Width = 100
                      Height = 21
                      CheckOnExit = True
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 1
                      DecimalPlacesAlwaysShown = True
                      OnExit = dbedtBDC_VALOR_DESCONTOExit
                      DataField = 'BDC_VALOR_DESCONTO'
                      DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                    end
                  end
                  object GroupBox4: TGroupBox
                    AlignWithMargins = True
                    Left = 8
                    Top = 89
                    Width = 200
                    Height = 66
                    Caption = 'Adi'#231#245'es'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 1
                    object Label13: TLabel
                      Left = 10
                      Top = 18
                      Width = 70
                      Height = 13
                      Caption = 'Acr'#233'scimo (%)'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label16: TLabel
                      Left = 93
                      Top = 18
                      Width = 75
                      Height = 13
                      Caption = 'Valor Acr'#233'scimo'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object dbedtBDC_ACRESCIMO: TJvDBCalcEdit
                      Left = 10
                      Top = 33
                      Width = 75
                      Height = 21
                      CheckOnExit = True
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 0
                      DecimalPlacesAlwaysShown = True
                      OnExit = dbedtBDC_ACRESCIMOExit
                      DataField = 'BDC_ACRESCIMO'
                      DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                    end
                    object dbedtBDC_VALOR_ACRESCIMO: TJvDBCalcEdit
                      Left = 91
                      Top = 33
                      Width = 100
                      Height = 21
                      CheckOnExit = True
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 1
                      DecimalPlacesAlwaysShown = True
                      OnExit = dbedtBDC_VALOR_ACRESCIMOExit
                      DataField = 'BDC_VALOR_ACRESCIMO'
                      DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                    end
                  end
                  object GroupBox5: TGroupBox
                    AlignWithMargins = True
                    Left = 420
                    Top = 17
                    Width = 309
                    Height = 66
                    Caption = 'Saldo Flex'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 2
                    object Label17: TLabel
                      Left = 117
                      Top = 18
                      Width = 46
                      Height = 13
                      Caption = 'Aplicar %'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label19: TLabel
                      Left = 200
                      Top = 18
                      Width = 59
                      Height = 13
                      Caption = 'Valor Aplicar'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label4: TLabel
                      Left = 10
                      Top = 18
                      Width = 49
                      Height = 13
                      Caption = 'Saldo Flex'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object dbedtBDC_PERC_SALDO_FLEX: TJvDBCalcEdit
                      Left = 117
                      Top = 33
                      Width = 77
                      Height = 21
                      CheckOnExit = True
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 0
                      DecimalPlacesAlwaysShown = True
                      OnExit = dbedtBDC_PERC_SALDO_FLEXExit
                      DataField = 'BDC_PERC_SALDO_FLEX'
                      DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                    end
                    object dbedtBDC_SALDO_FLEX_COMISSAO: TJvDBCalcEdit
                      Left = 200
                      Top = 33
                      Width = 100
                      Height = 21
                      CheckOnExit = True
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Enabled = False
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      ShowButton = False
                      TabOrder = 1
                      DisabledTextColor = clBlack
                      DecimalPlacesAlwaysShown = True
                      DataField = 'BDC_SALDO_FLEX_COMISSAO'
                      DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                    end
                    object dbedtBDC_SALDO_FLEX: TJvDBCalcEdit
                      Left = 10
                      Top = 33
                      Width = 100
                      Height = 21
                      CheckOnExit = True
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Enabled = False
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      ShowButton = False
                      TabOrder = 2
                      DisabledTextColor = clBlack
                      DecimalPlacesAlwaysShown = True
                      DataField = 'BDC_SALDO_FLEX'
                      DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                    end
                  end
                  object GroupBox6: TGroupBox
                    AlignWithMargins = True
                    Left = 8
                    Top = 17
                    Width = 406
                    Height = 66
                    Caption = 'Geral'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 3
                    object Label2: TLabel
                      Left = 149
                      Top = 17
                      Width = 86
                      Height = 13
                      Caption = 'Valor Comiss'#227'o'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                    end
                    object Label7: TLabel
                      Left = 13
                      Top = 17
                      Width = 87
                      Height = 13
                      Caption = 'Base de Calc'#250'lo'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                    end
                    object Label24: TLabel
                      Left = 287
                      Top = 17
                      Width = 83
                      Height = 13
                      Caption = 'Comiss'#227'o (%) '
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                    end
                    object dbedtBDC_VALOR_COMISSAO: TJvDBCalcEdit
                      Left = 149
                      Top = 33
                      Width = 132
                      Height = 21
                      CheckOnExit = True
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Enabled = False
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      ShowButton = False
                      TabOrder = 0
                      DisabledTextColor = clBlack
                      DecimalPlacesAlwaysShown = True
                      DataField = 'BDC_VALOR_COMISSAO'
                      DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                    end
                    object dbedtBDC_BC_COMISSAO: TJvDBCalcEdit
                      Left = 13
                      Top = 33
                      Width = 130
                      Height = 21
                      CheckOnExit = True
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Enabled = False
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      ShowButton = False
                      TabOrder = 1
                      DisabledTextColor = clBlack
                      DecimalPlacesAlwaysShown = True
                      DataField = 'BDC_BC_COMISSAO'
                      DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                    end
                    object dbedtBDC_COMISSAO: TJvDBCalcEdit
                      Left = 287
                      Top = 33
                      Width = 109
                      Height = 21
                      CheckOnExit = True
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Enabled = False
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      ShowButton = False
                      TabOrder = 2
                      DisabledTextColor = clBlack
                      DecimalPlacesAlwaysShown = True
                      DataField = 'BDC_COMISSAO'
                      DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                    end
                  end
                  object GroupBox7: TGroupBox
                    AlignWithMargins = True
                    Left = 420
                    Top = 89
                    Width = 309
                    Height = 66
                    Caption = 'Valor '#224' pagar'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 4
                    object Label22: TLabel
                      Left = 10
                      Top = 18
                      Width = 86
                      Height = 13
                      Caption = 'Total Comiss'#227'o'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                    end
                    object dbedtBDC_TOTAL_COMISSAO: TJvDBCalcEdit
                      Left = 11
                      Top = 33
                      Width = 120
                      Height = 21
                      CheckOnExit = True
                      DecimalPlaceRound = True
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 0
                      DecimalPlacesAlwaysShown = True
                      DataField = 'BDC_TOTAL_COMISSAO'
                      DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                    end
                    object btnGerarPagamento: TBitBtn
                      AlignWithMargins = True
                      Left = 138
                      Top = 18
                      Width = 166
                      Height = 44
                      Margins.Left = 5
                      Margins.Bottom = 2
                      Align = alRight
                      Caption = 'Gerar Pagamento [F9]'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      Glyph.Data = {
                        B60D0000424DB60D000000000000360000002800000030000000180000000100
                        180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FF035C08035C08035807025206024D0502
                        4804014303014103014103014103014103014103014103014103014103014103
                        014103014103013802013802FF00FFFF00FFFF00FFFF00FF9090909090908F8F
                        8F8C8C8C8A8A8A88888886868685858585858585858585858585858585858585
                        8585858585858585858585848484828282828282FF00FFFF00FFFF00FF05750E
                        056B0C06781205750F04700D036C0B0368080264060263060263060263060263
                        06026306026306026306026306026306026406026406014E04013402013802FF
                        00FFFF00FF9A9A9A9797979B9B9B9A9A9A989898969696949494929292919191
                        9191919191919191919191919191919191919191919191919292929292928A8A
                        8A7F7F7F828282FF00FFFF00FF05750E0DA0280EAC2B0CA9230AA61E08A51A07
                        A31505A11103A10D03A00C03A00C03A00C03A00C03A00C03A00C03A00C03A00C
                        03A00C03A40C03970B024E04013802FF00FFFF00FF9A9A9AACACACB0B0B0AEAE
                        AEACACACAAAAAAA9A9A9A7A7A7A6A6A6A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5
                        A5A5A5A5A5A5A5A5A5A5A5A7A7A7A3A3A38A8A8A828282FF00FFFF00FF098817
                        12AD3611AF330EAB2B0CAA260AA92109A71C07A51705A31304A10FFFFFFF03A0
                        0C03A00C03A00C03A00C03A00C03A00C03A00C03A40C03A40C026406014103FF
                        00FFFF00FFA2A2A2B3B3B3B3B3B3B0B0B0AEAEAEADADADACACACAAAAAAA8A8A8
                        A7A7A7FFFFFFA5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A7A7A7A7A7
                        A7929292848484FF00FFFF00FF0A8F1A16AD3D13AF3911AB320FAA2C0DA7270C
                        A62209A41D08A31906A113FFFFFF039E0C039E0C039E0C039E0C039E0C039E0C
                        039E0C03A00C03A00C026406014103FF00FFFF00FFA5A5A5B4B4B4B3B3B3B1B1
                        B1B0B0B0AEAEAEADADADABABABAAAAAAA8A8A8FFFFFFA5A5A5A5A5A5A5A5A5A5
                        A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5929292858585FF00FFFF00FF0B961E
                        1AB04718B04316AC3B13AB3511AA3084D897B6E7C0FFFFFFFFFFFFFFFFFFC5ED
                        C98CD99516AA20039E0C039E0C039E0C039E0C03A00C03A00C026306014103FF
                        00FFFF00FFA7A7A7B7B7B7B6B6B6B4B4B4B3B3B3B1B1B1E9E9E9FCFCFCFFFFFF
                        FFFFFFFFFFFFFFFFFFECECECB3B3B3A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5
                        A5919191858585FF00FFFF00FF0C981F20B45220B4521CB14618AD3E14AC37FF
                        FFFFEDFAEF48C25F0BA621FFFFFF41BF53EBF8EDFFFFFF2EB539039E0B039E0C
                        039E0C03A00C03A00C026306014103FF00FFFF00FFA9A9A9BBBBBBBBBBBBB8B8
                        B8B5B5B5B3B3B3FFFFFFFFFFFFCFCFCFACACACFFFFFFCBCBCBFFFFFFFFFFFFC1
                        C1C1A5A5A5A5A5A5A5A5A5A5A5A5A5A5A5919191858585FF00FFFF00FF0C981F
                        29B85A2ABA5D24B6541EB24A19B142FFFFFF88D99D0FA92E0DA728FFFFFF0AA5
                        1F7FD58CFFFFFFD8F2DA039E0D039E0C039E0C03A00C03A00C026306014103FF
                        00FFFF00FFA9A9A9C0C0C0C1C1C1BDBDBDBABABAB7B7B7FFFFFFEAEAEAB0B0B0
                        AEAEAEFFFFFFACACACE7E7E7FFFFFFFFFFFFA5A5A5A5A5A5A5A5A5A5A5A5A5A5
                        A5919191858585FF00FFFF00FF0C981F35BD6636BF682DBA5E24B7561FB44DFF
                        FFFF43C06713AB3510AA30FFFFFF0CA72581D791FFFFFFFFFFFF06A113039E0F
                        039E0C03A00C03A00C026306014103FF00FFFF00FFA9A9A9C6C6C6C7C7C7C2C2
                        C2BEBEBEBABABAFFFFFFCDCDCDB3B3B3B1B1B1FFFFFFAEAEAEE7E7E7FFFFFFFF
                        FFFFA8A8A8A5A5A5A5A5A5A5A5A5A5A5A5919191858585FF00FFFF00FF0C981F
                        47C57448C57635BD6625B75825B7584BC77623B55016AD3E13AC37FFFFFF3DBD
                        59EDFAEFFFFFFFFFFFFF08A31906A015059F1003A10D03A00C026306014103FF
                        00FFFF00FFA9A9A9CFCFCFCFCFCFC6C6C6BEBEBEBEBEBED2D2D2BCBCBCB4B4B4
                        B3B3B3FFFFFFC9C9C9FFFFFFFFFFFFFFFFFFAAAAAAA8A8A8A7A7A7A6A6A6A5A5
                        A5919191858585FF00FFFF00FF0C981F58CB8259CB8441C16E29B85A29B85A22
                        B5541CB24E54C77999E0B0FFFFFFFFFFFFFFFFFFFFFFFFEDFAEF0AA52009A41B
                        07A31605A31304A10D026406014203FF00FFFF00FFA9A9A9D7D7D7D7D7D7CCCC
                        CCC0C0C0C0C0C0BCBCBCB9B9B9D4D4D4F1F1F1FFFFFFFFFFFFFFFFFFFFFFFFFF
                        FFFFACACACAAAAAAA9A9A9A8A8A8A7A7A7929292858585FF00FFFF00FF0C981F
                        64CE8B66D08E47C5742DBA5E2DBA5D45C573CEF0DAFFFFFFFFFFFFFFFFFFFFFF
                        FFFFFFFFEDFAF04AC2650DA7270BA62109A41D07A51806A113036909024804FF
                        00FFFF00FFA9A9A9DBDBDBDDDDDDCFCFCFC2C2C2C2C2C2CFCFCFFFFFFFFFFFFF
                        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCFAEAEAEACACACABABABAAAAAAA8A8
                        A8949494888888FF00FFFF00FF0C981F6BD0906DD3954DC67830BB602EBA5FC0
                        EDD1FFFFFFFFFFFFFFFFFFFFFFFFBBEACB6CD08B1EB14311AA330FA92E0DA728
                        0BA6230AA71F08A51A046E0C025005FF00FFFF00FFA9A9A9DFDFDFE0E0E0D2D2
                        D2C4C4C4C3C3C3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEDFDFDFB9B9B9B1
                        B1B1B0B0B0AEAEAEACACACACACACAAAAAA9797978B8B8BFF00FFFF00FF0C981F
                        6FD39573D49852C77D34BC6434BC64FFFFFFFFFFFFEFFAF365CF8CFFFFFF1CB2
                        4E18B14716B04114AD3B12AD3510AA300EA92A0CAA260AA92105740F035807FF
                        00FFFF00FFA9A9A9E1E1E1E2E2E2D4D4D4C6C6C6C6C6C6FFFFFFFFFFFFFFFFFF
                        DCDCDCFFFFFFB9B9B9B7B7B7B5B5B5B3B3B3B3B3B3B1B1B1AFAFAFAEAEAEADAD
                        AD9999998F8F8FFF00FFFF00FF0C981F73D39678D59D58CB8238BF683CC06BFF
                        FFFFFFFFFF92DEAF20B452FFFFFF1FB2501DB250FFFFFF38BF6216AD3E13AC38
                        11AB320FAC2D0DA728067A11035F09FF00FFFF00FFA9A9A9E2E2E2E5E5E5D7D7
                        D7C8C8C8CACACAFFFFFFFFFFFFEFEFEFBBBBBBFFFFFFBABABAB9B9B9FFFFFFC8
                        C8C8B4B4B4B3B3B3B1B1B1B1B1B1AEAEAE9C9C9C929292FF00FFFF00FF0C981F
                        76D49980D8A163CE8A3EC06C48C575CAEFD8FFFFFFA6E5BF29B85AFFFFFF23B5
                        555ACB83FFFFFF4AC4751AB04716AF4014AD3B12AD3510AA3008801604680AFF
                        00FFFF00FFA9A9A9E3E3E3E7E7E7DBDBDBCBCBCBCFCFCFFFFFFFFFFFFFF7F7F7
                        C0C0C0FFFFFFBCBCBCD8D8D8FFFFFFD0D0D0B7B7B7B5B5B5B3B3B3B3B3B3B1B1
                        B19F9F9F959595FF00FFFF00FF0C981F79D59C87DAA772D39541C16E48C57556
                        CA81D5F3E1FFFFFF9AE1B5FFFFFF8CDCAAEFFAF3FFFFFF74D3971DB2501AB049
                        17AF4215AF3E13AC370A871A056F0CFF00FFFF00FFA9A9A9E5E5E5EAEAEAE2E2
                        E2CCCCCCCFCFCFD6D6D6FFFFFFFFFFFFF2F2F2FFFFFFECECECFFFFFFFFFFFFE2
                        E2E2B9B9B9B7B7B7B5B5B5B4B4B4B3B3B3A3A3A3989898FF00FFFF00FF0C981F
                        78D5998CDCAA87DAA558CB8252C77D4BC57742C2707FD7A092DEAFFFFFFF92DE
                        AF8CDCAA6BD1922BBA5C1FB2501DB2501AB24B18B14616AF400A8B1D05780DFF
                        00FFFF00FFA9A9A9E5E5E5ECECECEAEAEAD7D7D7D4D4D4D1D1D1CDCDCDE7E7E7
                        EFEFEFFFFFFFEFEFEFECECECDFDFDFC1C1C1BABABAB9B9B9B8B8B8B7B7B7B5B5
                        B5A4A4A49B9B9BFF00FFFF00FF0C981F6FD39589DCA993DEAF8CDCAA86DAA57F
                        D7A075D4986BD0905ECC87FFFFFF46C47337BD662BBA5C23B5551FB2501DB250
                        1CB44E1CB44E19B1490C932206810FFF00FFFF00FFA9A9A9E1E1E1ECECECEFEF
                        EFECECECEAEAEAE7E7E7E3E3E3DFDFDFD9D9D9FFFFFFCFCFCFC7C7C7C1C1C1BC
                        BCBCBABABAB9B9B9B9B9B9B9B9B9B7B7B7A7A7A79E9E9EFF00FFFF00FF0C991F
                        62CE8B7AD79F89DCA990DDAD90DDAD8CDCAA86DAA57AD79F6FD39560CE894FC7
                        7B3FC16E2FBB6325B8591FB6551EB5531CB4511EB5531CB5520E9826078911FF
                        00FFFF00FFAAAAAADBDBDBE5E5E5ECECECEEEEEEEEEEEEECECECEAEAEAE5E5E5
                        E1E1E1DBDBDBD3D3D3CBCBCBC4C4C4BFBFBFBBBBBBBABABAB9B9B9BABABABABA
                        BAAAAAAAA1A1A1FF00FFFF00FF0C991F17AB4060CE896ED19278D59979D59C79
                        D59C74D3976DD19263CE8A56C98048C5753ABF682DBA5D24B7561FB5521DB250
                        1CB44E1CB45118AD44099518078911FF00FFFF00FFAAAAAAB4B4B4DBDBDBE0E0
                        E0E5E5E5E5E5E5E5E5E5E2E2E2E0E0E0DBDBDBD6D6D6CFCFCFC8C8C8C2C2C2BE
                        BEBEBABABAB9B9B9B9B9B9B9B9B9B5B5B5A6A6A6A1A1A1FF00FFFF00FFFF00FF
                        0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C981F0C98
                        1F0C981F0C981F0C981F0C981F0D98200C981F0C981F089215089215FF00FFFF
                        00FFFF00FFFF00FFA9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9
                        A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9AAAAAAA9A9A9A9A9A9A5A5
                        A5A5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                      NumGlyphs = 2
                      ParentFont = False
                      TabOrder = 1
                      OnClick = btnGerarPagamentoClick
                    end
                  end
                end
                object GroupBox1: TGroupBox
                  AlignWithMargins = True
                  Left = 11
                  Top = 5
                  Width = 439
                  Height = 66
                  Caption = 'Vendas'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 1
                  object Label5: TLabel
                    Left = 9
                    Top = 18
                    Width = 61
                    Height = 13
                    Caption = 'Valor Total'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label8: TLabel
                    Left = 115
                    Top = 18
                    Width = 86
                    Height = 13
                    Caption = 'Valor Comiss'#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label9: TLabel
                    Left = 221
                    Top = 18
                    Width = 57
                    Height = 13
                    Caption = 'Saldo Flex'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label20: TLabel
                    Left = 327
                    Top = 18
                    Width = 87
                    Height = 13
                    Caption = 'Despesas Frete'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object dbedtBDC_TOTAL_VENDAS: TJvDBCalcEdit
                    Left = 9
                    Top = 34
                    Width = 100
                    Height = 21
                    CheckOnExit = True
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 0
                    DisabledTextColor = clBlack
                    DecimalPlacesAlwaysShown = True
                    DataField = 'BDC_TOTAL_VENDAS'
                    DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                  end
                  object dbedtBDC_COMISSAO_VENDAS: TJvDBCalcEdit
                    Left = 115
                    Top = 34
                    Width = 100
                    Height = 21
                    CheckOnExit = True
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 1
                    DisabledTextColor = clBlack
                    DecimalPlacesAlwaysShown = True
                    DataField = 'BDC_COMISSAO_VENDAS'
                    DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                  end
                  object dbedtBDC_SALDO_FLEX_VENDAS: TJvDBCalcEdit
                    Left = 221
                    Top = 34
                    Width = 100
                    Height = 21
                    CheckOnExit = True
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 2
                    DisabledTextColor = clBlack
                    DecimalPlacesAlwaysShown = True
                    DataField = 'BDC_SALDO_FLEX_VENDAS'
                    DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                  end
                  object dbedtBDC_DESP_FRETE: TJvDBCalcEdit
                    Left = 327
                    Top = 34
                    Width = 100
                    Height = 21
                    CheckOnExit = True
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 3
                    DisabledTextColor = clBlack
                    DecimalPlacesAlwaysShown = True
                    DataField = 'BDC_DESP_FRETE'
                    DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                  end
                end
                object GroupBox2: TGroupBox
                  AlignWithMargins = True
                  Left = 456
                  Top = 5
                  Width = 327
                  Height = 66
                  Caption = 'Devolu'#231#245'es'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 2
                  object Label10: TLabel
                    Left = 8
                    Top = 18
                    Width = 61
                    Height = 13
                    Caption = 'Valor Total'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label11: TLabel
                    Left = 114
                    Top = 18
                    Width = 86
                    Height = 13
                    Caption = 'Valor Comiss'#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label12: TLabel
                    Left = 220
                    Top = 18
                    Width = 57
                    Height = 13
                    Caption = 'Saldo Flex'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object dbedtBDC_TOTAL_DEVOLUCAO: TJvDBCalcEdit
                    Left = 8
                    Top = 34
                    Width = 100
                    Height = 21
                    CheckOnExit = True
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 0
                    DisabledTextColor = clBlack
                    DecimalPlacesAlwaysShown = True
                    DataField = 'BDC_TOTAL_DEVOLUCAO'
                    DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                  end
                  object dbedtBDC_COMISSAO_DEV: TJvDBCalcEdit
                    Left = 114
                    Top = 34
                    Width = 100
                    Height = 21
                    CheckOnExit = True
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 1
                    DisabledTextColor = clBlack
                    DecimalPlacesAlwaysShown = True
                    DataField = 'BDC_COMISSAO_DEV'
                    DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
                  end
                  object dbedtBDC_SALDO_FLEX_DEV: TJvDBCalcEdit
                    Left = 220
                    Top = 34
                    Width = 100
                    Height = 21
                    CheckOnExit = True
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 2
                    DisabledTextColor = clBlack
                    DecimalPlacesAlwaysShown = True
                    DataField = 'BDC_SALDO_FLEX_DEV'
                    DataSource = DMBorderoComissao.dsTB_BORDERO_COMISSAO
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
    Top = 552
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 112
    Top = 560
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 8
    Top = 552
    PixelsPerInch = 96
    object cxstylCorEdit: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      TextColor = clBlack
    end
  end
end
