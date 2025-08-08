inherited FrmManOrdemServicoFat: TFrmManOrdemServicoFat
  Caption = 'Manuten'#231#227'o de Ordem de Servi'#231'os - Faturamento O.S.'
  ClientHeight = 494
  ClientWidth = 1097
  OnClose = FormClose
  ExplicitWidth = 1103
  ExplicitHeight = 523
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 448
    Width = 1097
    ExplicitTop = 448
    ExplicitWidth = 1097
    inherited btnConfirmar: TBitBtn
      Left = 964
      ExplicitLeft = 964
    end
    inherited btnFechar: TBitBtn
      Left = 965
      ExplicitLeft = 965
    end
    inherited btnCancelar: TBitBtn
      Left = 836
      ExplicitLeft = 836
    end
  end
  inherited pnlDados: TPanel
    Width = 1097
    Height = 448
    ExplicitWidth = 1097
    ExplicitHeight = 448
    inherited pgcManutencao: TPageControl
      Width = 1093
      Height = 444
      ExplicitWidth = 1093
      ExplicitHeight = 444
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1085
        ExplicitHeight = 416
        inherited pnlDadosPrincipais: TPanel
          Width = 1085
          Height = 416
          ExplicitWidth = 1085
          ExplicitHeight = 416
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1081
            Height = 46
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 0
            DesignSize = (
              1081
              46)
            object lbl3: TLabel
              Left = 763
              Top = 3
              Width = 94
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Data Emiss'#227'o Inicial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl4: TLabel
              Left = 869
              Top = 3
              Width = 89
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Data Emiss'#227'o Final'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl1: TLabel
              Left = 91
              Top = 3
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
            object lbl2: TLabel
              Left = 197
              Top = 3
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
            object edtVenctoInicial: TJvDateEdit
              Left = 763
              Top = 18
              Width = 103
              Height = 21
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Anchors = [akTop, akRight]
              ParentFont = False
              ShowNullDate = False
              TabOrder = 0
              OnExit = edtVenctoInicialExit
            end
            object edtVenctoFinal: TJvDateEdit
              Left = 869
              Top = 18
              Width = 95
              Height = 21
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Anchors = [akTop, akRight]
              ParentFont = False
              ShowNullDate = False
              TabOrder = 1
            end
            object btnFiltrar: TBitBtn
              AlignWithMargins = True
              Left = 970
              Top = 5
              Width = 106
              Height = 36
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
              TabOrder = 2
              OnClick = btnFiltrarClick
            end
            object edtRazaoSocial: TcxTextEdit
              Left = 197
              Top = 18
              Anchors = [akLeft, akTop, akRight]
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 3
              Width = 559
            end
            object edtCodCliente: TJvComboEdit
              Left = 91
              Top = 18
              Width = 100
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
              TabOrder = 4
              Text = ''
              OnButtonClick = edtCodClienteButtonClick
              OnExit = edtCodClienteExit
              OnKeyDown = edtCodClienteKeyDown
            end
            object gpbMarcar: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 2
              Width = 78
              Height = 39
              Margins.Top = 0
              Align = alLeft
              Caption = ' Selecionar '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 5
              object btnDesmarcar: TBitBtn
                Left = 39
                Top = 16
                Width = 25
                Height = 21
                Hint = 'Desmarcar Todos'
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
                TabOrder = 0
                OnClick = btnDesmarcarClick
              end
              object btnMarcar: TBitBtn
                Left = 12
                Top = 16
                Width = 25
                Height = 21
                Hint = 'Marcar Todos'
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
                TabOrder = 1
                OnClick = btnMarcarClick
              end
            end
          end
          object cxgrdOSFaturar: TcxGrid
            Left = 2
            Top = 48
            Width = 1081
            Height = 301
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdOSFaturarDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMOrdemServico.dsSEL_OS_FATURAR
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Filter.OnChanged = cxgrdRecebimentosDBTableView1DataControllerFilterChanged
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'OS_ID'
                  Column = cxgrdOSFaturarDBTableView1OS_ID
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'OS_VALOR_TOTAL'
                  Column = cxgrdOSFaturarDBTableView1OS_VALOR_TOTAL
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdOSFaturarDBTableView1OS_SELECIONADO: TcxGridDBColumn
                DataBinding.FieldName = 'OS_SELECIONADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnChange = cxgrdRecebimentosDBTableView1OS_SELECIONADOPropertiesChange
                Width = 39
              end
              object cxgrdOSFaturarDBTableView1OS_ID: TcxGridDBColumn
                DataBinding.FieldName = 'OS_ID'
                Options.Editing = False
                Width = 58
              end
              object cxgrdOSFaturarDBTableView1OS_DT_EMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'OS_DT_EMISSAO'
                Options.Editing = False
                Width = 76
              end
              object cxgrdOSFaturarDBTableView1OS_VALOR_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'OS_VALOR_TOTAL'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 94
              end
              object cxgrdOSFaturarDBTableView1OS_GERA_FINANCEIRO: TcxGridDBColumn
                DataBinding.FieldName = 'OS_GERA_FINANCEIRO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'GERAR'
                    ImageIndex = 0
                    Value = 'S'
                  end
                  item
                    Description = 'MENSALISTA'
                    Value = 'M'
                  end
                  item
                    Description = 'BONIFICA'#199#195'O'
                    Value = 'N'
                  end>
                Options.Editing = False
                Width = 109
              end
              object cxgrdOSFaturarDBTableView1OS_FORMA_PAGTO: TcxGridDBColumn
                DataBinding.FieldName = 'OS_FORMA_PAGTO'
                Options.Editing = False
                Width = 59
              end
              object cxgrdOSFaturarDBTableView1FPG_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'FPG_DESCRICAO'
                Options.Editing = False
                Width = 234
              end
              object cxgrdOSFaturarDBTableView1OS_CLIENTE: TcxGridDBColumn
                DataBinding.FieldName = 'OS_CLIENTE'
                Options.Editing = False
                Width = 75
              end
              object cxgrdOSFaturarDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                Options.Editing = False
                Width = 370
              end
              object cxgrdOSFaturarDBTableView1CLI_FANTASIA_APELIDO: TcxGridDBColumn
                DataBinding.FieldName = 'CLI_FANTASIA_APELIDO'
                Options.Editing = False
                Width = 325
              end
              object cxgrdOSFaturarDBTableView1OS_VENDEDOR: TcxGridDBColumn
                DataBinding.FieldName = 'OS_VENDEDOR'
                Options.Editing = False
                Width = 83
              end
              object cxgrdOSFaturarDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'VDR_RSOCIAL_NOME'
                Options.Editing = False
                Width = 238
              end
            end
            object cxgrdOSFaturarLevel1: TcxGridLevel
              GridView = cxgrdOSFaturarDBTableView1
            end
          end
          object pnlRodape: TPanel
            Left = 2
            Top = 349
            Width = 1081
            Height = 65
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 2
            object gpbSelecionados: TGroupBox
              Left = 2
              Top = 2
              Width = 1077
              Height = 61
              Align = alClient
              Caption = 'TOTAL SELECIONADOS: '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clGreen
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                1077
                61)
              object lbl7: TLabel
                Left = 765
                Top = 15
                Width = 134
                Height = 14
                Anchors = [akTop, akRight]
                Caption = 'Qtde OS Selecionados'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -12
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lbl8: TLabel
                Left = 924
                Top = 15
                Width = 134
                Height = 14
                Anchors = [akTop, akRight]
                Caption = 'Total OS Selecionadas'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -12
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lblQtdOS_Selecionado: TLabel
                Left = 765
                Top = 34
                Width = 134
                Height = 16
                Alignment = taRightJustify
                Anchors = [akTop, akRight]
                AutoSize = False
                Color = clWhite
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clRed
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
              end
              object lblTotalOS_Selecionado: TLabel
                Left = 924
                Top = 34
                Width = 134
                Height = 16
                Alignment = taRightJustify
                Anchors = [akTop, akRight]
                AutoSize = False
                Color = clWhite
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clRed
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
              end
            end
          end
        end
      end
      object tsValoresFinanceiro: TTabSheet
        Caption = 'Valores Gerar Financeiro'
        ImageIndex = 1
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object Panel1: TPanel
          Left = 0
          Top = 0
          Width = 1085
          Height = 416
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object cxGrid1: TcxGrid
            Left = 2
            Top = 48
            Width = 1081
            Height = 366
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxGridDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              DataController.DataSource = DMOrdemServico.dsVALORES_FATURAR
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Filter.OnChanged = cxgrdRecebimentosDBTableView1DataControllerFilterChanged
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'OS_CLIENTE'
                  Column = cxGridDBTableView1OS_CLIENTE
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'TOTAL_CLIENTE'
                  Column = cxGridDBTableView1TOTAL_CLIENTE
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxGridDBTableView1OS_CLIENTE: TcxGridDBColumn
                DataBinding.FieldName = 'OS_CLIENTE'
              end
              object cxGridDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                Width = 230
              end
              object cxGridDBTableView1TOTAL_CLIENTE: TcxGridDBColumn
                DataBinding.FieldName = 'TOTAL_CLIENTE'
                Styles.Content = cxstylCor3
                Width = 123
              end
              object cxGridDBTableView1OS_VENDEDOR: TcxGridDBColumn
                DataBinding.FieldName = 'OS_VENDEDOR'
              end
              object cxGridDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn
                DataBinding.FieldName = 'VDR_FANTASIA_APELIDO'
                Width = 201
              end
              object cxGridDBTableView1TOTAL_COMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'TOTAL_COMISSAO'
                Width = 99
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxGridDBTableView1
            end
          end
          object Panel2: TPanel
            Left = 2
            Top = 2
            Width = 1081
            Height = 46
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 1
            object Label2: TLabel
              Left = 13
              Top = 4
              Width = 81
              Height = 13
              Caption = 'Data Vencimento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtDataVencimento: TJvDateEdit
              Left = 13
              Top = 19
              Width = 124
              Height = 21
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 0
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
