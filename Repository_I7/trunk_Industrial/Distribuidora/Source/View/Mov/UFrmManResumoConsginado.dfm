inherited frmManResumoConsginado: TfrmManResumoConsginado
  Caption = 'Retorno Consignado'
  ClientHeight = 664
  ClientWidth = 1313
  WindowState = wsMinimized
  OnClose = FormClose
  ExplicitWidth = 1319
  ExplicitHeight = 693
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 618
    Width = 1313
    ExplicitTop = 618
    ExplicitWidth = 1313
    inherited btnFechar: TBitBtn
      Left = 1180
      ExplicitLeft = 1180
    end
    inherited btnCancelar: TBitBtn
      Left = 1055
      ExplicitLeft = 1055
    end
    inherited btnConfirmar: TBitBtn
      Left = 1180
      ExplicitLeft = 1180
    end
  end
  inherited pnlDados: TPanel
    Width = 1313
    Height = 618
    ExplicitWidth = 1313
    ExplicitHeight = 618
    inherited pgcManutencao: TPageControl
      Width = 1309
      Height = 614
      ExplicitWidth = 1309
      ExplicitHeight = 614
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1301
        ExplicitHeight = 586
        inherited pnlDadosPrincipais: TPanel
          Width = 1301
          Height = 586
          ExplicitWidth = 1301
          ExplicitHeight = 586
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1297
            Height = 71
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 0
            ExplicitWidth = 1113
            object btnFiltrar: TBitBtn
              AlignWithMargins = True
              Left = 1186
              Top = 5
              Width = 106
              Height = 61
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
              TabOrder = 1
              OnClick = btnFiltrarClick
              ExplicitLeft = 1095
              ExplicitHeight = 36
            end
            object grpFiltro: TGroupBox
              Left = 2
              Top = 2
              Width = 1181
              Height = 67
              Align = alClient
              Caption = '| Op'#231#245'es de Filtro |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitLeft = -1
              ExplicitTop = 34
              ExplicitWidth = 1090
              ExplicitHeight = 107
              object lbl3: TLabel
                Left = 827
                Top = 20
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
              object lbl4: TLabel
                Left = 933
                Top = 20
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
              object lbl1: TLabel
                Left = 10
                Top = 20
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
              object lbl2: TLabel
                Left = 86
                Top = 20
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
              object lbl5: TLabel
                Left = 471
                Top = 20
                Width = 94
                Height = 13
                Caption = 'Natureza Opera'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtDataInicial: TJvDateEdit
                Left = 827
                Top = 35
                Width = 100
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 4
              end
              object edtDataFinal: TJvDateEdit
                Left = 933
                Top = 35
                Width = 100
                Height = 21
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
              object edtNomeVendedor: TcxTextEdit
                Left = 86
                Top = 35
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 0
                Width = 379
              end
              object edtCodVendedor: TJvComboEdit
                Left = 10
                Top = 35
                Width = 70
                Height = 21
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
                TabOrder = 1
                Text = ''
                OnButtonClick = edtCodVendedorButtonClick
              end
              object edtCodNatureza: TJvComboEdit
                Left = 470
                Top = 35
                Width = 70
                Height = 21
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
                TabOrder = 2
                Text = ''
                OnButtonClick = edtCodNaturezaButtonClick
              end
              object edtNomeNatureza: TcxTextEdit
                Left = 547
                Top = 35
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 3
                Width = 274
              end
            end
          end
          object grpRestante: TGroupBox
            Left = 2
            Top = 73
            Width = 1297
            Height = 511
            Align = alClient
            Caption = '| Resumo |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object pnl1: TPanel
              Tag = 50
              Left = 2
              Top = 15
              Width = 1293
              Height = 31
              Align = alTop
              Alignment = taLeftJustify
              BevelInner = bvLowered
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 584
              object lbl6: TLabel
                AlignWithMargins = True
                Left = 5
                Top = 5
                Width = 101
                Height = 13
                Align = alLeft
                Caption = 'Pesquisa R'#225'pida:  '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                Layout = tlCenter
              end
              object edtPesquisarRestante: TcxTextEdit
                AlignWithMargins = True
                Left = 112
                Top = 5
                Align = alLeft
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.LookupItemsSorted = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.HotTrack = False
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 409
              end
            end
            object cxgrdItens: TcxGrid
              Left = 2
              Top = 46
              Width = 1293
              Height = 427
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              ExplicitTop = 60
              ExplicitWidth = 1268
              ExplicitHeight = 466
              object cxgrdbtblvwItens: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = DMPedidoVenda.dsLISTA_ITENS_RESTANTES
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'CARGI_SEQUENCIA'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'PEV_VOLUME'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'PEV_PESO_BRUTO'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'PEV_PESO_LIQUIDO'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'PEV_VALOR_TOTAL'
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.Visible = True
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsCustomize.DataRowSizing = True
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Inserting = False
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxgrdbclmnItensREFERENCIA: TcxGridDBColumn
                  Caption = 'Refer'#234'rencia'
                  DataBinding.FieldName = 'REFERENCIA'
                  Width = 129
                end
                object cxgrdbclmnItensCODIGO: TcxGridDBColumn
                  DataBinding.FieldName = 'CODIGO'
                  Width = 72
                end
                object cxgrdbclmnItensDESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'DESCRICAO'
                  Width = 321
                end
                object cxgrdbclmnItensUNIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'UNIDADE'
                end
                object cxgrdbclmnItensUNITARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'UNITARIO'
                  Width = 82
                end
                object cxgrdbclmnItensQTDE_CONSIG: TcxGridDBColumn
                  DataBinding.FieldName = 'QTDE_CONSIG'
                  Width = 100
                end
                object cxgrdbclmnItensVALOR_CONSIG: TcxGridDBColumn
                  DataBinding.FieldName = 'VALOR_CONSIG'
                  Width = 100
                end
                object cxgrdbclmnItensQTDE_DEV: TcxGridDBColumn
                  DataBinding.FieldName = 'QTDE_DEV'
                  Width = 100
                end
                object cxgrdbclmnItensVALOR_DEV: TcxGridDBColumn
                  DataBinding.FieldName = 'VALOR_DEV'
                  Width = 100
                end
                object cxgrdbclmnItensQTDE_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'QTDE_TOTAL'
                  Width = 100
                end
                object cxgrdbclmnItensVALOR_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'VALOR_TOTAL'
                  Width = 100
                end
              end
              object cxgrdItensDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                Navigator.Buttons.First.Visible = True
                Navigator.Buttons.PriorPage.Visible = True
                Navigator.Buttons.Prior.Visible = True
                Navigator.Buttons.Next.Visible = True
                Navigator.Buttons.NextPage.Visible = True
                Navigator.Buttons.Last.Visible = True
                Navigator.Buttons.Insert.Visible = True
                Navigator.Buttons.Append.Visible = False
                Navigator.Buttons.Delete.Visible = True
                Navigator.Buttons.Edit.Visible = True
                Navigator.Buttons.Post.Visible = True
                Navigator.Buttons.Cancel.Visible = True
                Navigator.Buttons.Refresh.Visible = True
                Navigator.Buttons.SaveBookmark.Visible = True
                Navigator.Buttons.GotoBookmark.Visible = True
                Navigator.Buttons.Filter.Visible = True
                DataController.DataSource = DMPedidoVenda.dsSEL_PEDIDO_VENDA_ITEM
                DataController.DetailKeyFieldNames = 'PEVI_PEDIDO_VENDA'
                DataController.KeyFieldNames = 'PEVI_PEDIDO_VENDA; PEVI_SEQUENCIA'
                DataController.MasterKeyFieldNames = 'PEV_ID'
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                OptionsBehavior.FocusCellOnTab = True
                OptionsBehavior.IncSearch = True
                OptionsBehavior.FocusCellOnCycle = True
                OptionsCustomize.ColumnFiltering = False
                OptionsCustomize.ColumnGrouping = False
                OptionsCustomize.ColumnHidingOnGrouping = False
                OptionsCustomize.ColumnHorzSizing = False
                OptionsCustomize.ColumnMoving = False
                OptionsCustomize.ColumnSorting = False
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsSelection.HideFocusRectOnExit = False
                OptionsSelection.HideSelection = True
                OptionsView.CellAutoHeight = True
                OptionsView.ColumnAutoWidth = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxgrdItensDBTableView1PEVI_SEQUENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_SEQUENCIA'
                end
                object cxgrdItensDBTableView1PEVI_PRODUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_PRODUTO'
                end
                object cxgrdItensDBTableView1PEVI_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_DESCRICAO'
                end
                object cxgrdItensDBTableView1PEVI_UN_VENDA: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_UN_VENDA'
                end
                object cxgrdItensDBTableView1PEVI_QUANTIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_QUANTIDADE'
                end
                object cxgrdItensDBTableView1PEVI_VALOR_UNITARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_UNITARIO'
                end
                object cxgrdItensDBTableView1PEVI_VALOR_DESCONTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_DESCONTO'
                end
                object cxgrdItensDBTableView1PEVI_VALOR_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_TOTAL'
                end
                object cxgrdItensDBTableView1PEVI_QTDE_ESTOQUE: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_QTDE_ESTOQUE'
                end
                object cxgrdItensDBTableView1ESTOQUE_NF: TcxGridDBColumn
                  DataBinding.FieldName = 'ESTOQUE_NF'
                end
                object cxgrdItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_DESCRICAO'
                  Visible = False
                end
                object cxgrdItensDBTableView1GRA_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'GRA_DESCRICAO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_EMPRESA: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_EMPRESA'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_VALOR_FRETE: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_FRETE'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_GRADE: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_GRADE'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_SUB_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_SUB_TOTAL'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_VALOR_COMISSAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_COMISSAO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_DESCONTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_DESCONTO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_ACRESCIMO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_ACRESCIMO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_FRETE: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_FRETE'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_VALOR_ACRESCIMO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_ACRESCIMO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_COMISSAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_COMISSAO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_FATOR_CONVERSAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_FATOR_CONVERSAO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_QTDE_CONVERSAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_QTDE_CONVERSAO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_TIPO_PRODUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_TIPO_PRODUTO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_VALOR_UNITARIO_NF: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_UNITARIO_NF'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_VALOR_TOTAL_NF: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_VALOR_TOTAL_NF'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_SELECIONADO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_SELECIONADO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_DESC_RATEADO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_DESC_RATEADO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_ACRESC_RATEADO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_ACRESC_RATEADO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_PESO_BRUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_PESO_BRUTO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_PESO_LIQUIDO: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_PESO_LIQUIDO'
                  Visible = False
                end
                object cxgrdItensDBTableView1PEVI_METRAGEM: TcxGridDBColumn
                  DataBinding.FieldName = 'PEVI_METRAGEM'
                  Visible = False
                end
              end
              object cxgrdlvl1: TcxGridLevel
                GridView = cxgrdbtblvwItens
                object cxgrdItensLevel1: TcxGridLevel
                  GridView = cxgrdItensDBTableView1
                end
              end
            end
            object pnl2: TPanel
              Left = 2
              Top = 473
              Width = 1293
              Height = 36
              Align = alBottom
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlControlesItens'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Padding.Left = 1
              Padding.Top = 1
              Padding.Right = 1
              Padding.Bottom = 1
              ParentFont = False
              ShowCaption = False
              TabOrder = 2
              object lbl7: TLabel
                AlignWithMargins = True
                Left = 716
                Top = 6
                Width = 68
                Height = 24
                Align = alRight
                Caption = 'Consignado:'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                Layout = tlCenter
                ExplicitHeight = 13
              end
              object lbl8: TLabel
                AlignWithMargins = True
                Left = 1099
                Top = 6
                Width = 66
                Height = 24
                Align = alRight
                Caption = '   Diferen'#231'a:'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                Layout = tlCenter
                ExplicitHeight = 13
              end
              object lbl9: TLabel
                AlignWithMargins = True
                Left = 912
                Top = 6
                Width = 59
                Height = 24
                Align = alRight
                Caption = 'Devolvido:'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                Layout = tlCenter
                ExplicitHeight = 13
              end
              object dbedtCNS_VALOR_TOTAL1: TJvDBCalcEdit
                AlignWithMargins = True
                Left = 790
                Top = 6
                Width = 116
                Height = 24
                Flat = False
                ParentFlat = False
                Align = alRight
                DecimalPlaceRound = True
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ShowButton = False
                TabOrder = 0
                DisabledTextColor = clDefault
                DecimalPlacesAlwaysShown = True
                DataField = 'CNS_VALOR_TOTAL'
                ExplicitHeight = 27
              end
              object edtdbCNS_VALOR_VENDIDO: TcxDBCurrencyEdit
                AlignWithMargins = True
                Left = 1171
                Top = 6
                Align = alRight
                DataBinding.DataField = 'CNS_VALOR_VENDIDO'
                Enabled = False
                ParentFont = False
                Properties.DisplayFormat = ',0.00'
                Properties.ReadOnly = True
                Style.BorderColor = clWindowFrame
                Style.BorderStyle = ebsFlat
                Style.Color = clCream
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clBlue
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.HotTrack = True
                Style.Shadow = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowFrame
                StyleDisabled.Color = clCream
                StyleDisabled.TextColor = clBlue
                TabOrder = 1
                ExplicitLeft = 987
                ExplicitHeight = 21
                Width = 116
              end
              object dbedtCNS_VALOR_DEVOLVIDO1: TJvDBCalcEdit
                AlignWithMargins = True
                Left = 977
                Top = 6
                Width = 116
                Height = 24
                Flat = False
                ParentFlat = False
                Align = alRight
                DecimalPlaceRound = True
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ShowButton = False
                TabOrder = 2
                DisabledTextColor = clDefault
                DecimalPlacesAlwaysShown = True
                DataField = 'CNS_VALOR_DEVOLVIDO'
                ExplicitHeight = 27
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 344
    Top = 65528
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 392
    Top = 0
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 304
    Top = 65528
    PixelsPerInch = 96
  end
end
