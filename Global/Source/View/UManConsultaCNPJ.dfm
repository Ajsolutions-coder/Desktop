inherited FrmManConsultaCNPJ: TFrmManConsultaCNPJ
  Caption = 'Consultar CNPJ'
  ClientHeight = 418
  ClientWidth = 654
  ExplicitWidth = 666
  ExplicitHeight = 456
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 358
    Width = 654
    ExplicitTop = 357
    ExplicitWidth = 650
    inherited btnCancelar: TcxButton
      Left = 2
      Width = 130
      LookAndFeel.SkinName = ''
      ExplicitLeft = -2
      ExplicitWidth = 130
    end
    inherited btnConfirmar: TcxButton
      Left = 132
      Width = 130
      LookAndFeel.SkinName = ''
      ExplicitLeft = 128
      ExplicitWidth = 130
    end
    inherited btnFechar: TcxButton
      Left = 522
      Width = 130
      LookAndFeel.SkinName = ''
      TabOrder = 4
      ExplicitLeft = 518
      ExplicitWidth = 130
    end
    inherited btn1: TBitBtn
      TabOrder = 2
    end
    object btnOpcoes: TcxButton
      Left = 262
      Top = 2
      Width = 130
      Height = 56
      Align = alRight
      Caption = 'Provedor [F6]'
      DropDownMenu = pmOpcoes
      Kind = cxbkOfficeDropDown
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D360900000000000036000000280000001800000018000000010020000000
        000000000000C40E0000C40E0000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000A47874FFA47874FFA478
        74FFA47874FFA47874FFA47874FFA47874FFA47874FFA47874FFA47874FFA478
        74FFA47874FFA47874FFA47874FF8C5D5CFF0000000000000000000000000000
        00000000000000000000000000000000000000000000A47874FFECDED1FFF9F0
        E0FFF6EBDAFFF5EAD9FFF5E9D6FFF4E8D4FFF4E8D3FFF4E8D3FFF4E8D4FFF4E8
        D4FFF4E8D4FFF6ECD7FFEDDFCCFF8C5D5CFF0000000000000000000000000000
        00000000000000000000000000000000000000000000A47874FFEADBD0FFF7ED
        DFFFF3E7D9FFF2E7D8FFF2E6D6FFF1E4D4FFF0E3D1FFF0E3D1FFF0E2D0FFF0E3
        D0FFF0E2D0FFF2E6D2FFEADAC8FF8C5D5CFF0000000000000000000000000000
        00000000000000000000000000000000000000000000A47874FFEBDCD3FFF7EF
        E3FFF3EADEFFF3E9DCFFF2E8DAFFF2E6D8FFF1E5D6FFF0E4D3FFEFE3D1FFEFE3
        D1FFF0E2D0FFF2E5D2FFEADAC8FF8C5D5CFF0000000000000000000000000000
        00000000000000000000000000000000000000000000B48176FFECDED7FFF9F2
        E8FFF9DEC2FFF5C897FFF5C999FFF5C898FFF5C998FFF5C898FFF4C897FFF5C7
        94FFF5DABDFFF1E7D4FFEADAC8FF8C5D5CFF0000000000000000000000000000
        00000000000000000000000000000000000000000000B48176FFECE1DAFFF9F3
        EBFFF8E4CFFFFADCC0FFF9DDC1FFF9DCC0FFF8DCBEFFF8DCBDFFF7DBBCFFF7D9
        B8FFF3DDC4FFF1E5D3FFE9D9C7FF8C5D5CFF0000000000000000000000000000
        00000000000000000000000000000000000000000000B48176FFEEE3DCFFFAF5
        EEFFF6EEE2FFF5E9DCFFF5E9DBFFF4E7D9FFF5E7D8FFF5E6D6FFF3E4D3FFEFE0
        CEFFEBDECCFFEDE2D1FFE6D8C7FF976A65FF0000000000000000000000000000
        00000000000000000000000000000000000000000000BA8E85FFF0E6E0FFFBF7
        F2FFF9DCBEFFF3C28CFFF1C28EFFF3C48FFFF5C48FFFF5C48FFFF1C18DFFE7B8
        85FFDCC3A9FFD8D0C4FFDACCBEFF936863FF0000000000000000000000000000
        00000000000000000000000000000000000000000000BA8E85FFF2E8E2FFFBF7
        F2FFF1E8DDFFE8DBCEFFE1D5C8FFE6D9CCFFEFE1D1FFEEE0CFFFE3D3C4FFCBBD
        AEFFB5AA9FFFB3ABA1FFBFB4A8FF8A615CFF0000000000000000000000000000
        00000000000000000001000000020000000200000000CB9A82FFF2EAE4FFF9F8
        F4FFE9DDD1FFD0C1B1FFC2B4A5FFCABCADFFDBCBB8FFDCCBB9FFC7B7A6FFAA9B
        8CFF948A80FF938D86FFA0988FFF83605CFF0000000000000000000000060000
        000B0000001000000041010101550101015500000016CB9A82FFF5EDE9FFF8F9
        F8FF748DB7FFC0996FFFA88763FFAA8965FFB8946DFFB9956DFFA58561FF5572
        99FF4B618DFF58576FFF89837CFF6C4F4CFF000000000000000A0000005B0101
        01870202029C040404EC0B0A0AF20B0A0AF201010141DCA887FFF7F0ECFFFBFB
        FBFF7EA2CBFF748DB7FF9E9A9FFF9D9895FF9A9591FF928E8CFF557299FF79B7
        D9FF73BCE3FF353C6BFF5C5968FF5B4341FF0606096E04040772161616F06868
        68FF545454FF5B5757FF464242FF464242FF464242FFDCA887FFF8F2EFFFFDFD
        FDFF5F6D99FFCBEFF6FF9AADC5FF9A98A0FF959392FF557299FF89D2EBFF5572
        99FF74B5DDFF62A1D0FF333766FF514252FF55699EFE4D5989FD8F8F90FF5454
        54FF545454FF5B5757FF3B3A3CFF353537FF5B5555FFE3B18EFFF9F3EFFFFEFE
        FEFFB3B3C5FF70799AFFCBEFF6FF9FC1D5FF557299FF90DEF2FF557299FF86D9
        F7FF557299FF6BACDBFF558CC1FF2F3160FF2F3160FF2F3160FF8F8F90FFBEBE
        BFFFBEBEBFFF5B5757FF524D4EFF5B5555FF5B5555FFE3B18EFFFAF3EFFFFFFF
        FFFFFEFEFEFFB6B6C8FF7383A2FFB8ECF5FF7291B6FF557299FF89D7F0FF5572
        99FF7BCDF3FF557299FF66B5ECFF5BA9E8FF509DE5FF4690E1FF8F8F90FFBABA
        BAFFBABABAFF5B5757FF5B5757FF5F5A5AFF5F5A5AFFEDBD92FFFBF5F1FFFFFF
        FFFFFFFFFFFFFEFEFEFFB9B9CAFF6B81A1FFA5E9F4FF6789B3FF557299FF81CE
        EEFF557299FF70C1F0FF66B5ECFF5BA9E8FF509DE5FF4690E1FF8F8F90FFC7C8
        C8FFC7C8C8FF5B5757FF6B6767FF6B6767FF6B6767FFEDBD92FFFBF6F2FFFFFF
        FFFFFFFFFFFFFFFFFFFFFEFEFEFFBBBBCBFF6480A1FF94E2F1FF6586B0FF81CE
        EEFF7BCDF3FF70C1F0FF66B5ECFF5BA9E8FF509DE5FF4690E1FF8F8F90FFF1F1
        F1FFEFEFEFFF5B5757FF767474FF767474FF767474FFEDBD92FFDCA887FFDCA8
        87FFDCA887FFDCA887FFDCA887FFDBA786FFA5847EFF5E7EA0FFC4EBF6FF86D9
        F7FF7BCDF3FF70C1F0FF66B5ECFF5BA9E8FF509DE5FF4690E1FF8F8F90FFF1F1
        F1FFF1F1F1FF5B5757FF818080FF818080FF818080FF00000000000000000000
        00000000000000000000000000000000000000000000231A1737557299FFC3EC
        FBFFBDE6F9FF70C1F0FF66B5ECFF5BA9E8FF509DE5FF3B5D9BFF8F8F90FFF1F1
        F1FFF1F1F1FF5B5757FF8B8B8BFF8B8B8BFF8B8B8BFF00000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000B6A96C0FF679AC9FF6195C9FF5A8DC7FF556DA4FF000000128F8F90FF8F8F
        90FF8F8F90FF5B5757FF8C8C8CFF7C7C7CFF7C7C7CFF00000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000010101145B5757FF5B5757FF5B5757FF5B5757FF00000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000}
      OptionsImage.Layout = blGlyphTop
      TabOrder = 3
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitLeft = 258
    end
    object btnImportarDados: TcxButton
      Left = 392
      Top = 2
      Width = 130
      Height = 56
      Align = alRight
      Caption = 'Importar Dados [F9]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 73
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnConfirmarClick
      ExplicitLeft = 388
    end
  end
  inherited pnlDados: TPanel
    Width = 654
    Height = 358
    ExplicitWidth = 650
    ExplicitHeight = 357
    inherited pgcManutencao: TPageControl
      Width = 650
      Height = 354
      ActivePage = nil
      ParentFont = False
      ExplicitWidth = 646
      ExplicitHeight = 353
      inherited tsDadosPrincipais: TTabSheet
        ParentFont = False
        TabVisible = False
        ExplicitTop = 6
        ExplicitWidth = 642
        ExplicitHeight = 344
        inherited pnlDadosPrincipais: TPanel
          Width = 642
          Height = 344
          ExplicitWidth = 642
          ExplicitHeight = 344
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 638
            Height = 85
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object lbl1: TLabel
              Left = 13
              Top = 7
              Width = 85
              Height = 16
              Caption = 'Digite o CNPJ:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object btnButBuscar: TBitBtn
              Left = 274
              Top = 26
              Width = 41
              Height = 41
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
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
              Spacing = 5
              TabOrder = 1
              OnClick = btnButBuscarClick
            end
            object medtCNPJ: TMaskEdit
              Left = 13
              Top = 26
              Width = 262
              Height = 41
              Color = clInfoBk
              EditMask = '00\.000\.000/0000-00;0;_'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -27
              Font.Name = 'Tahoma'
              Font.Style = []
              MaxLength = 18
              ParentFont = False
              TabOrder = 0
              Text = ''
            end
            object cbbProvedor: TComboBox
              Left = 9
              Top = 90
              Width = 218
              Height = 41
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -27
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
            end
          end
          object pnl3: TPanel
            Left = 2
            Top = 87
            Width = 638
            Height = 255
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            TabOrder = 1
            object lbl3: TLabel
              Left = 8
              Top = 11
              Width = 98
              Height = 16
              Caption = 'Tipo de Empresa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 112
              Top = 11
              Width = 77
              Height = 16
              Caption = 'Raz'#227'o Social'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 536
              Top = 11
              Width = 49
              Height = 16
              Caption = 'Abertura'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 230
              Top = 59
              Width = 55
              Height = 16
              Caption = 'Endere'#231'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 524
              Top = 59
              Width = 45
              Height = 16
              Caption = 'N'#250'mero'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object lbl8: TLabel
              Left = 8
              Top = 105
              Width = 80
              Height = 16
              Caption = 'Complemento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object lbl9: TLabel
              Left = 344
              Top = 105
              Width = 34
              Height = 16
              Caption = 'Bairro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object lbl10: TLabel
              Left = 464
              Top = 201
              Width = 47
              Height = 16
              Caption = 'Telefone'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object lbl11: TLabel
              Left = 305
              Top = 153
              Width = 17
              Height = 16
              Caption = 'UF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object lbl12: TLabel
              Left = 344
              Top = 153
              Width = 27
              Height = 16
              Caption = 'CEP'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object lbl13: TLabel
              Left = 464
              Top = 153
              Width = 51
              Height = 16
              Caption = 'Situa'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object lbl14: TLabel
              Left = 8
              Top = 59
              Width = 50
              Height = 16
              Caption = 'Fantasia'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 8
              Top = 153
              Width = 40
              Height = 16
              Caption = 'Cidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 8
              Top = 201
              Width = 37
              Height = 16
              Caption = 'E-Mail'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 305
              Top = 201
              Width = 20
              Height = 16
              Caption = 'I.E.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
            end
            object edtTipo: TEdit
              Left = 8
              Top = 29
              Width = 98
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
            end
            object edtRazaoSocial: TEdit
              Left = 112
              Top = 29
              Width = 418
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
            end
            object edtAbertura: TEdit
              Left = 536
              Top = 29
              Width = 88
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
            end
            object edtEndereco: TEdit
              Left = 230
              Top = 77
              Width = 288
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 4
            end
            object edtNumero: TEdit
              Left = 524
              Top = 77
              Width = 99
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 5
            end
            object edtComplemento: TEdit
              Left = 8
              Top = 123
              Width = 330
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 6
            end
            object edtBairro: TEdit
              Left = 344
              Top = 123
              Width = 280
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 7
            end
            object edtCidade: TEdit
              Left = 8
              Top = 171
              Width = 289
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 8
            end
            object edtUF: TEdit
              Left = 305
              Top = 171
              Width = 33
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 9
            end
            object edtCEP: TEdit
              Left = 344
              Top = 171
              Width = 114
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 10
            end
            object edtSituacao: TEdit
              Left = 464
              Top = 171
              Width = 160
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 11
            end
            object edtFantasia: TEdit
              Left = 8
              Top = 77
              Width = 215
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 3
            end
            object edtTelefone: TEdit
              Left = 464
              Top = 220
              Width = 160
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 12
            end
            object edtEmail: TEdit
              Left = 8
              Top = 220
              Width = 289
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 13
            end
            object edtie: TEdit
              Left = 305
              Top = 220
              Width = 153
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 14
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 285
    Top = 477
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 96
    Top = 238
    PixelsPerInch = 96
  end
  object ACBrConsultaCNPJ: TACBrConsultaCNPJ
    ProxyHost = ''
    ProxyPort = '8080'
    ProxyUser = ''
    ProxyPass = ''
    ContentsEncodingCompress = []
    NivelLog = 0
    PesquisarIBGE = False
    IniServicos = 
      'C:\Program Files (x86)\Embarcadero\Studio\17.0\bin\ACBrConsultaC' +
      'NPJServicos.ini'
    Mei = False
    Simples = False
    Left = 69
    Top = 472
  end
  object RequestCNPJ: TRESTRequest
    Params = <>
    Response = ResponseCNPJ
    SynchronizedEvents = False
    Left = 185
    Top = 242
  end
  object ResponseCNPJ: TRESTResponse
    ContentType = 'application/json'
    Left = 263
    Top = 228
  end
  object memEst: TFDMemTable
    FieldOptions.AutoCreateMode = acCombineAlways
    FieldOptions.UpdatePersistent = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 340
    Top = 201
    object memEstestabelecimento: TWideMemoField
      FieldName = 'estabelecimento'
      BlobType = ftWideMemo
      Size = 99999
    end
  end
  object memIES: TFDMemTable
    FieldOptions.AutoCreateMode = acCombineAlways
    FieldOptions.UpdatePersistent = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 388
    Top = 201
    object memIESinscricoes_estaduais: TWideMemoField
      FieldName = 'inscricoes_estaduais'
      BlobType = ftWideMemo
      Size = 99999
    end
  end
  object memFinal: TFDMemTable
    FieldOptions.AutoCreateMode = acCombineAlways
    FieldOptions.UpdatePersistent = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 444
    Top = 201
  end
  object pmOpcoes: TPopupMenu
    Left = 304
    Top = 144
    object mniAtualizarNFCeverso801: TMenuItem
      Caption = 'Brasil API'
      ImageIndex = 8
      OnClick = mniAtualizarNFCeverso801Click
    end
    object mniSEFAZ1: TMenuItem
      Caption = 'SEFAZ'
      OnClick = mniSEFAZ1Click
    end
  end
end
