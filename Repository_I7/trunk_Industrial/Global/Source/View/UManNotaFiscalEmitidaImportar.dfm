inherited frmManNotaFiscalEmitidaImportar: TfrmManNotaFiscalEmitidaImportar
  Caption = 'Deletar NF-e Importada Incorretamente'
  ClientHeight = 629
  ClientWidth = 1168
  OnClose = FormClose
  ExplicitWidth = 1174
  ExplicitHeight = 658
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 583
    Width = 1168
    ExplicitTop = 583
    ExplicitWidth = 1168
    inherited btnFechar: TBitBtn
      Left = 1035
      ExplicitLeft = 1035
    end
    inherited btnCancelar: TBitBtn
      Left = 910
      ExplicitLeft = 910
    end
    inherited btnConfirmar: TBitBtn
      Left = 1035
      ExplicitLeft = 1035
    end
    object pbProgresso: TcxProgressBar
      AlignWithMargins = True
      Left = 5
      Top = 5
      Align = alLeft
      ParentFont = False
      Position = 100.000000000000000000
      Properties.BarStyle = cxbsAnimationLEDs
      Properties.BeginColor = 54056
      Properties.EndColor = 54056
      Properties.OverloadBeginColor = clBlue
      Properties.OverloadEndColor = clBlue
      Properties.PeakColor = clBlue
      Properties.PeakValue = 100.000000000000000000
      Properties.SolidTextColor = True
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clBlack
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.LookAndFeel.NativeStyle = True
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.NativeStyle = True
      StyleFocused.LookAndFeel.NativeStyle = True
      StyleHot.LookAndFeel.NativeStyle = True
      TabOrder = 3
      Visible = False
      Width = 611
    end
  end
  inherited pnlDados: TPanel
    Width = 1168
    Height = 583
    ExplicitWidth = 1168
    ExplicitHeight = 583
    inherited pgcManutencao: TPageControl
      Width = 1164
      Height = 579
      ExplicitWidth = 1164
      ExplicitHeight = 579
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1156
        ExplicitHeight = 551
        inherited pnlDadosPrincipais: TPanel
          Width = 1156
          Height = 551
          ExplicitWidth = 1156
          ExplicitHeight = 551
          object pnlTitulo: TPanel
            Left = 2
            Top = 2
            Width = 1152
            Height = 46
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Movimenta'#231#227'o de Notas Fiscais Emitidas'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            ExplicitTop = -4
            object Label1: TLabel
              Left = 187
              Top = 5
              Width = 68
              Height = 13
              Caption = 'Emiss'#227'o Inicial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 290
              Top = 5
              Width = 63
              Height = 13
              Caption = 'Emiss'#227'o Final'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 89
              Top = 5
              Width = 38
              Height = 13
              Caption = 'N'#186' NF-e'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object grpMarcar: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 2
              Width = 77
              Height = 42
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alLeft
              Caption = ' Selecionar '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object btnDesmarcar: TBitBtn
                Left = 40
                Top = 17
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
                Top = 17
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
            object edtDataInicial: TJvDateEdit
              Left = 187
              Top = 19
              Width = 97
              Height = 21
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 2
            end
            object edtDataFinal: TJvDateEdit
              Left = 290
              Top = 19
              Width = 97
              Height = 21
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 3
            end
            object btnFiltrar: TBitBtn
              AlignWithMargins = True
              Left = 1041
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
              TabOrder = 5
              OnClick = btnFiltrarClick
            end
            object edtNrCTe: TcxTextEdit
              Left = 89
              Top = 19
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 92
            end
            object grpDestino: TGroupBox
              Left = 576
              Top = 2
              Width = 462
              Height = 42
              Align = alRight
              Caption = '| Empresa de destino |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 4
              Visible = False
              object cbbEmpresa: TcxLookupComboBox
                Left = 17
                Top = 17
                ParentFont = False
                Properties.ImmediatePost = True
                Properties.KeyFieldNames = 'EMP_ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'EMP_FANTASIA'
                  end>
                Properties.ListOptions.ShowHeader = False
                Properties.ListOptions.SyncMode = True
                Properties.ListSource = DMEmpresa.dsLISTA_EMPRESA
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 442
              end
            end
          end
          object cxgrdCadastro: TcxGrid
            Left = 2
            Top = 48
            Width = 1152
            Height = 501
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ExplicitLeft = 5
            ExplicitTop = 59
            ExplicitWidth = 1074
            ExplicitHeight = 381
            object cxgrdCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = DMNotaFiscalEmitida.dsLISTA_NF_IMPORTAR
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Filter.AutoDataSetFilter = True
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'NF_ID'
                  Column = cxgrdCadastroDBTableView1NF_STATUS
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'NF_VALOR_TOTAL'
                  Column = cxgrdCadastroDBTableView1NF_VALOR_TOTAL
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
              object cxgrdCadastroDBTableView1NF_SELECIONADO: TcxGridDBColumn
                DataBinding.FieldName = 'NF_SELECIONADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.FullFocusRect = True
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'F'
                Width = 35
              end
              object cxgrdCadastroDBTableView1NF_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'NF_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = ilNotaFiscal
                Properties.Items = <
                  item
                    Description = 'DIGITADA'
                    ImageIndex = 0
                    Value = 'D'
                  end
                  item
                    Description = 'CANCELADA'
                    ImageIndex = 2
                    Value = 'C'
                  end
                  item
                    Description = 'GERADA'
                    ImageIndex = 1
                    Value = 'G'
                  end
                  item
                    Description = 'ASSINADA'
                    ImageIndex = 3
                    Value = 'A'
                  end
                  item
                    Description = 'TRANSMITIDA'
                    ImageIndex = 4
                    Value = 'T'
                  end
                  item
                    Description = 'PENDENTE DE RETORNO'
                    ImageIndex = 3
                    Value = 'P'
                  end
                  item
                    Description = 'VALIDADA'
                    ImageIndex = 3
                    Value = 'V'
                  end
                  item
                    Description = 'ENVIADA EMAIL'
                    ImageIndex = 5
                    Value = 'E'
                  end
                  item
                    Description = 'DENEGADA'
                    ImageIndex = 6
                    Value = 'N'
                  end>
                Properties.ShowDescriptions = False
                Options.Editing = False
                Width = 42
              end
              object cxgrdCadastroDBTableView1NF_ID: TcxGridDBColumn
                Caption = 'C'#243'digo'
                DataBinding.FieldName = 'NF_ID'
                Options.Editing = False
                Width = 68
              end
              object cxgrdCadastroDBTableView1NF_MODELO: TcxGridDBColumn
                DataBinding.FieldName = 'NF_MODELO'
                Options.Editing = False
                Width = 43
              end
              object cxgrdCadastroDBTableView1NF_SERIE: TcxGridDBColumn
                DataBinding.FieldName = 'NF_SERIE'
                Options.Editing = False
                Width = 39
              end
              object cxgrdCadastroDBTableView1NF_NUMERO: TcxGridDBColumn
                DataBinding.FieldName = 'NF_NUMERO'
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_CARGA: TcxGridDBColumn
                DataBinding.FieldName = 'NF_CARGA'
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_PEDIDO_VENDA: TcxGridDBColumn
                DataBinding.FieldName = 'NF_PEDIDO_VENDA'
                Options.Editing = False
                Width = 73
              end
              object gridItensDBTableView1NF_PRE_VENDA: TcxGridDBColumn
                DataBinding.FieldName = 'NF_PRE_VENDA'
                Width = 73
              end
              object cxgrdCadastroDBTableView1NF_DT_EMISSAO: TcxGridDBColumn
                Caption = 'Dt Emissao'
                DataBinding.FieldName = 'NF_DT_EMISSAO'
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_VALOR_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'NF_VALOR_TOTAL'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 92
              end
              object cxgrdCadastroDBTableView1NF_DESTINATARIO: TcxGridDBColumn
                DataBinding.FieldName = 'NF_DESTINATARIO'
                Options.Editing = False
                Width = 233
              end
              object cxgrdCadastroDBTableView1NOP_CFOP: TcxGridDBColumn
                DataBinding.FieldName = 'NOP_CFOP'
                Options.Editing = False
                Width = 46
              end
              object cxgrdCadastroDBTableView1NOP_DESCRICAO_NF: TcxGridDBColumn
                DataBinding.FieldName = 'NOP_DESCRICAO_NF'
                Options.Editing = False
                Width = 103
              end
              object cxgrdCadastroDBTableView1NF_VALOR_PRODUTOS: TcxGridDBColumn
                DataBinding.FieldName = 'NF_VALOR_PRODUTOS'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_UF_ESTADO_DESTINATARIO: TcxGridDBColumn
                DataBinding.FieldName = 'NF_UF_ESTADO_DESTINATARIO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_ENTRADA_SAIDA: TcxGridDBColumn
                DataBinding.FieldName = 'Tipo NF'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_SUBSERIE: TcxGridDBColumn
                DataBinding.FieldName = 'NF_SUBSERIE'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_DT_LANCAMENTO: TcxGridDBColumn
                Caption = 'Dt. Lan'#231'amento'
                DataBinding.FieldName = 'NF_DT_LANCAMENTO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_NATUREZA_OPERACAO: TcxGridDBColumn
                DataBinding.FieldName = 'NF_NATUREZA_OPERACAO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_DATA_SAIDA: TcxGridDBColumn
                Caption = 'Dt. Sa'#237'da'
                DataBinding.FieldName = 'NF_DATA_SAIDA'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_HORA_SAIDA: TcxGridDBColumn
                Caption = 'Hora Sa'#237'da'
                DataBinding.FieldName = 'NF_HORA_SAIDA'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_VOLUME: TcxGridDBColumn
                Caption = 'Volume'
                DataBinding.FieldName = 'NF_VOLUME'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_ESPECIE: TcxGridDBColumn
                Caption = 'Esp'#233'cie'
                DataBinding.FieldName = 'NF_ESPECIE'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_MARCA: TcxGridDBColumn
                Caption = 'Marca'
                DataBinding.FieldName = 'NF_MARCA'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_PESO_LIQUIDO: TcxGridDBColumn
                Caption = 'Peso L'#237'quido'
                DataBinding.FieldName = 'NF_PESO_LIQUIDO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_PESO_BRUTO: TcxGridDBColumn
                Caption = 'Peso Bruto'
                DataBinding.FieldName = 'NF_PESO_BRUTO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_VALOR_BC_ICMS: TcxGridDBColumn
                Caption = 'Base ICMS'
                DataBinding.FieldName = 'NF_VALOR_BC_ICMS'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_VALOR_ICMS: TcxGridDBColumn
                Caption = 'Valor ICMS'
                DataBinding.FieldName = 'NF_VALOR_ICMS'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_VALOR_BC_ST: TcxGridDBColumn
                Caption = 'Base ST'
                DataBinding.FieldName = 'NF_VALOR_BC_ST'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_VALOR_ST: TcxGridDBColumn
                Caption = 'Valor ST'
                DataBinding.FieldName = 'NF_VALOR_ST'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_VALOR_BC_IPI: TcxGridDBColumn
                Caption = 'Base IPI'
                DataBinding.FieldName = 'NF_VALOR_BC_IPI'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_VALOR_IPI: TcxGridDBColumn
                Caption = 'Valor IPI'
                DataBinding.FieldName = 'NF_VALOR_IPI'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_VALOR_DESPESAS: TcxGridDBColumn
                Caption = 'Vlr Despesas'
                DataBinding.FieldName = 'NF_VALOR_DESPESAS'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_VALOR_DESCONTO: TcxGridDBColumn
                Caption = 'Vlr Desconto'
                DataBinding.FieldName = 'NF_VALOR_DESCONTO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_VALOR_FRETE: TcxGridDBColumn
                Caption = 'Vlr Frete'
                DataBinding.FieldName = 'NF_VALOR_FRETE'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_VALOR_SEGURO: TcxGridDBColumn
                Caption = 'Vlr Seguro'
                DataBinding.FieldName = 'NF_VALOR_SEGURO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NFE_CAMINHO_PDF: TcxGridDBColumn
                Caption = 'Caminho PDF'
                DataBinding.FieldName = 'NFE_CAMINHO_PDF'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1NF_EMAIL_DEST: TcxGridDBColumn
                DataBinding.FieldName = 'NF_EMAIL_DEST'
                Visible = False
                Width = 263
              end
              object cxgrdCadastroDBTableView1NFE_CHAVE_ACESSO: TcxGridDBColumn
                Caption = 'Chave de Acesso'
                DataBinding.FieldName = 'NFE_CHAVE_ACESSO'
                Width = 297
              end
              object gridItensDBTableView1NFE_MSG_RETORNO: TcxGridDBColumn
                DataBinding.FieldName = 'NFE_MSG_RETORNO'
                Width = 532
              end
            end
            object cxgrdCadastroLevel1: TcxGridLevel
              GridView = cxgrdCadastroDBTableView1
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  object ilNotaFiscal: TImageList
    ColorDepth = cd32Bit
    Left = 384
    Top = 232
    Bitmap = {
      494C010107000800680110001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000002000000001002000000000000020
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000A040404231111114411111144040404230000000A0000
      0000000000000000000000000000000000000000000000000000000000000000
      000100000000000000020000000A00000019000000190000000A000000020000
      0000000000010000000000000000000000000000000000000000000000000000
      000000000001000000070000000C0000000F0000000F0000000C000000070000
      0002000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00071C1C1C56696665A994756CDD976256ED9E6B60ED9C847DDD6A6867A91C1C
      1C56000000070000000000000000000000000000000000000000000000000000
      00000000002D0000007C000000BA080808D3121212D3131313BA0909097C0000
      002D000000000000000000000000000000000000000000000000000000060000
      0014000000203D3D3DD84B4B4BFF555555FF666666FF5F5F5FFF3D3D3DD80000
      0020000000140000000700000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000E5B59
      599B731000FF751000FF852008FF933824FFA1503CFFAD6656FFAE6352FF943B
      27FF5B59599B0000000E00000000000000000000000000000000000000000000
      0057000000E9000000FF0B0B0BFF242424FF3E3E3EFF535353FF4B4B4BFF1E1E
      1EE9020202570000000000000000000000000000000000000000000000002525
      25814B4B4BFF4B4B4BFF5A5A5AFF6A6A6AFF797979FF8A8A8AFF8F8F8FFF7C7C
      7CFF252525810000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000076A6665A97412
      00FF741200FF731000FF811B04FF8D2F1AFF98422DFF9D4E3AFFA25342FFA151
      3FFF8D2F15FF6A6666A9000000070000000000000000000000000000005D0000
      00FF000000FF000000FF0B0B0BFF242424FF393939FF4A4A4AFF515151FF3F3F
      3FFF141414FF0101015D00000000000000000000000000000000333333AC4B4B
      4BFF4B4B4BFF4B4B4BFF555555FF646464FF747474FF7E7E7EFF7E7E7EFF7979
      79FF6A6A6AFF333333AC00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000023232360741100FF7310
      00FF731100FF730F00FF751200FF83220BFF8D301CFF903623FF8F3622FF9035
      22FF8A2B16FF761400FF2323236000000000000000000000002A000000F30000
      00FF000000FF000000FF020202FF161616FF272727FF2F2F2FFF2D2D2DFF2C2C
      2CFF191919FF010101F30000002A0000000000000000010101064B4B4BFF4B4B
      4BFF4C4C4CFF4D4D4DFF545454FF646464FF6F6F6FFF747474FF767676FF7272
      72FF696969FF5B5B5BFF01010106000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000010101118E7B76CF801900FF7617
      00FF731000FF751400FF741200FF761400FF831E03FF872408FF87270CFF8725
      09FF831B00FF801800FF8F7D76CF010101110000000300000093020202FF0404
      04FF000000FF000000FF000000FF040404FF111111FF171717FF181818FF1515
      15FF090909FF020202FF010101930000000300000000545454FF565656FF5757
      57FF585858FF5A5A5AFF5C5C5CFF616161FF6C6C6CFF717171FF737373FF7474
      74FF6B6B6BFF646464FF666666FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001E1E1E59842502FE943714FF8F30
      0CFF851E00FF882300FF882200FF8B2300FF8A2500FF8B2800FF8C2700FF8C29
      00FF8E2900FF8F2C00FF8E3300FE1E1E1E5900000017060606DE1C1C1CFF1D1D
      1DFF050505FF090909FF090909FF080808FF0B0B0BFF0E0E0EFF0F0F0FFF1111
      11FF0F0F0FFF121212FF0F0F0FDE0101011700000000616161FF717171FF6969
      69FF656565FF666666FF686868FF696969FF6F6F6FFF707070FF727272FF7373
      73FF707070FF717171FF737373FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000057565497973701FFA75524FFA14A
      13FF932F00FF953200FF9F4409FFA7531AFFA7551CFFA8551AFFA14809FF993B
      00FF9C3D00FF9D4000FF9D4100FF5756549704040445171717F2424242FF4040
      40FF161616FF151515FF242424FF333333FF353535FF343434FF252525FF1D1D
      1DFF212121FF232323FF212121F209090945000000006E6E6EFF878787FF8C8C
      8CFF727272FF737373FF868686FF8F8F8FFF909090FF919191FF8B8B8BFF7B7B
      7BFF7D7D7DFF7E7E7EFF818181FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000063615FA2A34A00FFA64E06FFA344
      00FFA74D02FFAA550AFFB76C29FFC28A47FFC48E4DFFC58C49FFBC7431FFAF5A
      08FFA84D00FFAB5200FFAC5300FF64625FA20B0B0B572A2A2AF53D3D3DFF2C2C
      2CFF292929FF323232FF505050FF696969FF6D6D6DFF6B6B6BFF555555FF3636
      36FF2C2C2CFF323232FF303030F5121212570C0C0C1C7A7A7AFF8B8B8BFF7E7E
      7EFF808080FF909090FFA0A0A0FFB0B0B0FFB1B1B1FFB2B2B2FFA5A5A5FF9898
      98FF8C8C8CFF8D8D8DFF8F8F8FFF1010101C0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000030303070AE5600FFAC5300FFBC70
      1FFFD3A663FFD2A25EFFCE9C51FFD7AE6EFFDDB886FFD9B173FFCF9A4CFFC181
      1EFFB96700FFB96700FFBA6700FF303030700A0A0A33333333F02E2E2EFF4747
      47FF919191FF888888FF777777FF939393FF9E9E9EFF979797FF797979FF5757
      57FF434343FF454545FF424242F00D0D0D3300000000898989FF8B8B8BFF8D8D
      8DFFC2C2C2FFB0B0B0FFB9B9B9FFC6C6C6FFCDCDCDFFC7C7C7FFBCBCBCFFAAAA
      AAFF9A9A9AFF9C9C9CFF9D9D9DFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000004040423B08E5CE6C88B22FFE3C1
      8CFFE7CB9AFFEED7B0FFEED9B5FFEDD8B4FFF1DDBDFFE8CD9EFFDEB466FFD49F
      3CFFCD8D19FFC78300FFB4965CE6040404230303030A363636CB5C5C5CFFAEAE
      AEFFC8C8C8FFD2D2D2FFCBCBCBFFC6C6C6FFCECECEFFB9B9B9FF9A9A9AFF7C7C
      7CFF666666FF595959FF454545CB0303030A00000000979797FF9A9A9AFFCDCD
      CDFFD5D5D5FFE2E2E2FFE9E9E9FFDCDCDCFFE5E5E5FFDADADAFFCBCBCBFFC2C2
      C2FFB6B6B6FFAEAEAEFFACACACFF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000046464587D39719FFEED6
      A9FFF6ECD8FFF7ECD5FFFAF0DAFFF9EDD5FFF5E6C6FFF0D8A6FFE9C674FFE0B3
      4DFFD89C18FFD49200FF4646458700000000000000002121216B6D6D6DFFCACA
      CAFFE2E2E2FFE6E6E6FFEFEFEFFFEBEBEBFFE3E3E3FFD1D1D1FFB3B3B3FF9696
      96FF757575FF666666FF2A2A2A6B0000000000000000949494E4A9A9A9FFD9D9
      D9FFE6E6E6FFEEEEEEFFF2F2F2FFF1F1F1FFEFEFEFFFE7E7E7FFDCDCDCFFCECE
      CEFFC0C0C0FFB8B8B8FFA6A6A6E4000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000202021AAC9871D9E3B0
      31FFFCF7EAFFFFFFFFFFFCF5ECFFF7E8C4FFF3DDA9FFEFD38FFFECC767FFE6B5
      34FFE1A600FFAE9E71D90202021A00000000000000000404040D4B4B4BCC8E8E
      8EFFF0F0F0FFFFFFFFFFF2F2F2FFE3E3E3FFD8D8D8FFCACACAFFB3B3B3FF9595
      95FF787878FF5C5C5CCC0707070D000000000000000000000000B6B6B6FFD5D5
      D5FFEEEEEEFFF9F9F9FFF7F7F7FFF3F3F3FFEDEDEDFFE7E7E7FFDDDDDDFFD4D4
      D4FFCACACAFFC6C6C6FF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000808082EAA9A
      73D6EDBD2DFFF7E199FFF9EDC9FFF8E5B4FFF5DA8DFFF2CE5AFFF0C12BFFEDB7
      01FFAD9F73D60808082E000000000000000000000000000000000F0F0F275C5C
      5CD6999999FFD8D8D8FFEEEEEEFFE3E3E3FFD3D3D3FFBFBFBFFFA3A3A3FF8989
      89FF6C6C6CD6141414270000000000000000000000000000000005050506C6C6
      C6FFD5D5D5FFF7F7F7FFF8F8F8FFF3F3F3FFEDEDEDFFE8E8E8FFE2E2E2FFD5D5
      D5FFD4D4D4FF0505050600000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000303
      031D3C3C3C7DB5A672DAF8C81CFFFACE24FFF9CB18FFF9C807FFB5A770DA3C3C
      3C7D0303031D0000000000000000000000000000000000000000000000000C0C
      0C1C4343438B818181EAA3A3A3FFACACACFFA6A6A6FF9C9C9CFF868686EA4D4D
      4D8B0F0F0F1B0000000000000000000000000000000000000000000000000000
      0000D6D6D6FFD7D7D7FFDBDBDBFFE8E8E8FFE8E8E8FFE5E5E5FFE5E5E5FFE5E5
      E5FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000020303031F272727655C5B579A5D5C599B28282866040303200000
      0002000000000000000000000000000000000000000000000000000000000000
      0000020202041717172C4C4C4C88707070C4717171C4505050881A1A1A2C0303
      0304000000000000000000000000000000000000000000000000000000000000
      00000000000000000000909090A2DDDDDDF7DDDDDDF7909090A2000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000070202021A0606062D0606062D0202021A000000070000
      0000000000000000000000000000000000000000000000000000000000000000
      0002000000000000000100000009010101140101011400000009000000010000
      0000000000030000000000000000000000000000000000000000000000000000
      000100000000000000000000000C0303031D0404042302020219000000080000
      0000000000000000000000000000000000000000000000000000000000000000
      000400000000000000000000000B0303031F030303200000000D000000000000
      0000000000060000000100000000000000000000000000000000000000000000
      00010E0F0E462A372A96315634CE386639E4426C43E4446245CE2F3A30960E0F
      0E45000000010000000000000000000000000000000000000000000000000000
      0000090907332F2F1E7B616125B47C7C26CC7D7D2ECC64642FB42F2F217B0808
      0733000000000000000000000000000000000000000000000000000000000000
      0000020202182323266842425CAB42427FD044448BDB505080CD4444549F1818
      1954000000080000000000000000000000000000000000000000000000020000
      00000E0E0E3D50515494717995C9687AB2DF7080B3DF787F96C9525356960F0F
      0F4000000003000000060000000000000000000000000000000000000006242D
      2581236526FC206823FF2F7131FF458448FF5D935EFF71A373FF6DA06FFF4782
      4AFD242D25820000000600000000000000000000000000000000000000002323
      1866A7A70CF1BCBC00FFC0C00CFFC7C725FFCECE3FFFD4D454FFD2D24DFFB0B0
      2BF1232318660000000000000000000000000000000000000000000000000606
      062845456BB902029BFF01019FFF1919A8FF3636B3FF4F4FBDFF5454BFFF3535
      B0FF4040549E0101011200000000000000000000000000000000000000004546
      47880736DBFE002BDEFF0B3BE0FF254FE2FF3B62E7FF5071EAFF4C6FEAFF3159
      E1FE4647488900000000000000000000000000000000000000022A372A922167
      24FF206723FF1F6523FF2E6F2FFF418042FF528C55FF619763FF6A9D6CFF6297
      63FF3A793DFF29362A920000000200000000000000000000000039392084BABA
      00FFBBBB00FFBABA00FFC0C00BFFC7C722FFCCCC35FFD2D246FFD5D54FFFD3D3
      42FFCACA18FF3B3B2184000000000000000000000000000000000303031F3B3B
      84D6000099FF000098FF04049DFF1A1AA6FF2E2EAEFF3E3EB4FF4747B6FF3F3F
      B5FF1E1EA8FF45456AB70000000B0000000000000000000000005E6168A5002B
      DCFF002ADCFF002BDCFF0A38DDFF1E49E0FF3057E3FF3B60E4FF3C61E5FF355B
      E4FF1743E0FF5E6168A50000000000000000000000001011104B216522FF2065
      22FF226624FF1F6421FF256826FF397338FF468247FF4E864DFF4C854CFF4C85
      4CFF417A41FF286A29FF1011104B000000000000000015150F4DBFBF00FFC2C2
      00FFC3C300FFC5C500FFC8C801FFCECE14FFD3D325FFD5D52DFFD7D72CFFD8D8
      2BFFD7D71EFFD2D203FF15150F4D00000000000000000000000542425DA80000
      98FF000098FF000099FF00009AFF0A0A9FFF1E1EA6FF2626A9FF2828A9FF2828
      AAFF1919A5FF05059DFF2A2A2F7300000000000000002B2B2C6B002DDCFF002C
      DCFF002DDDFF002DDDFF0032DDFF1040E1FF1E4CE3FF2351E4FF2452E4FF1F4F
      E4FF1245E3FF0037E1FF2B2B2C6B0000000000000006314A31B8256927FF2469
      27FF206622FF226725FF1E6622FF226A27FF2E7232FF337639FF38793CFF3679
      3BFF2A7231FF206C29FF314C33B80000000600000009858520CACCCC02FFCFCF
      02FFCFCF00FFD1D100FFD2D200FFD5D502FFD9D90FFFDBDB15FFDCDC14FFDEDE
      13FFDDDD07FFDDDD00FF8E8E20CA00000009000000000F0F0F4008089DFD0000
      99FF00009AFF00009AFF00009AFF00009AFF06069FFF0C0CA2FF0E0EA3FF0D0D
      A4FF0404A1FF00009CFF2E2E91E40303031F020202185B77BBE2003DE6FF003B
      E6FF003AE6FF003CE6FF003CE7FF0040E9FF084AEBFF0C4DEBFF0C4EECFF0A4E
      EDFF0046ECFF0042ECFF5C7DBEE2020202180B0C0B3D256D32F3328241FF3081
      3EFF1A722AFF1C742CFF1B762FFF207A33FF247C38FF24803AFF1F7B34FF1D7B
      34FF1B7B34FF1A7B34FF247738F30B0C0B3D1C1C1459D3D301FEDCDC19FFDCDC
      0DFFDADA00FFDCDC00FFDDDD00FFDFDF00FFE0E000FFE1E100FFE3E300FFE5E5
      00FFE6E600FFE8E800FFE7E700FE1D1D1459000000093F3F549D0808A6FF2323
      B0FF0606A4FF0000A1FF0000A4FF0000A3FF0000A5FF0000A5FF0000A6FF0000
      A7FF0000A8FF0000A8FF0000AAFF34343F8544444586004AF0FF2467F4FF0A55
      F2FF0049F2FF004CF2FF004CF3FF004EF4FF004FF5FF0050F5FF0050F6FF0052
      F7FF0052F7FF0053F7FF0055F8FF444445861E2720731F883DFF449D5EFF3998
      55FF108332FF158839FF339853FF45A262FF45A264FF44A363FF329953FF188D
      3FFF138D3EFF178F40FF179041FF1E292273606025A4E2E206FFE8E834FFE8E8
      1FFFE4E400FFE7E700FFE9E908FFECEC18FFEEEE17FFEFEF16FFEFEF06FFEFEF
      00FFF1F100FFF4F400FFF4F400FF676725A4020202193B3B91DB2121B8FF5858
      CBFF1111B4FF0000A9FF0707B2FF1C1CBAFF1F1FBBFF1F1FBBFF1010B8FF0000
      B1FF0000B2FF0000B4FF0000B3FF45458DD17288A9D20861FBFF5198FDFF2D81
      FDFF0056FCFF005EFCFF106CFEFF1D75FEFF1C75FEFF1C76FFFF086BFEFF0062
      FFFF0064FFFF0065FFFF0067FFFF748DADD2202E257A1C9648FF219B4FFF1095
      43FF209B4FFF30A45CFF4BB172FF6ABF8DFF70C293FF6BC190FF52B679FF2AA7
      5AFF109B48FF129E4AFF14A04EFF202F277A7D7D24B9ECEC07FFEFEF17FFEFEF
      00FFF0F005FFF4F408FFF7F72AFFF9F947FFFAFA4AFFFBFB47FFFBFB30FFFBFB
      0AFFFBFB00FFFEFE00FFFEFE01FF858527B90303031D2B2BA7EC1B1BC0FF1E1E
      C1FF0101B7FF0D0DBCFF2222C4FF4545CFFF5050D1FF5050D2FF3B3BCDFF1010
      C3FF0000BBFF0000BDFF0000BEFF3636A7E65B90CDE50D76FFFF268EFFFF006D
      FFFF0071FFFF1084FFFF399BFFFF4CA6FFFF4EA7FFFF49A6FFFF3099FFFF0A86
      FFFF0077FFFF0080FFFF0082FFFF5D98CDE51115134F149E51FA08A049FF36B4
      6CFF8DD4AEFF86D2A8FF6BCA97FF8AD5ACFF9EDCBBFF8ED7B0FF63CA93FF37BB
      72FF19B05EFF12B05BFF14AC5AFA1115134F4D4D228EF7F700FFF8F800FFFAFA
      25FFFEFE72FFFEFE5EFFFFFF4FFFFFFF71FFFFFF82FFFFFF76FFFFFF56FFFFFF
      2FFFFFFF15FFFFFF17FFFFFF1BFF4F4F288E0101011445458BCB0000BDFF0303
      BDFF6161DCFF9494E7FF5959DBFF6565DEFF8383E3FF7979E3FF5353DCFF2424
      D0FF0101C7FF0000C7FF0000C9FF4A4A7DBD717E8ABC0086FFFF0078FFFF289D
      FFFF97D0FFFF5EB9FFFF4EB4FFFF73C5FFFF83C9FFFF70C5FFFF48B3FFFF1CA1
      FFFF0093FFFF0093FFFF0095FFFF717F8ABC01010114208250D137C37AFFA3E4
      C2FFAEE9CCFFC2F0D9FFC6F1DBFFC1EED9FFC6F2DBFFA9E9C9FF79DCADFF53D4
      96FF2FCC80FF12C46CFF238B59D1010101140A0A0835EDED0AF6FFFF33FFFFFF
      9DFFFFFFB4FFFFFFC4FFFFFFBAFFFFFFB6FFFFFFC2FFFFFFABFFFFFF84FFFFFF
      62FFFFFF48FFFFFF39FFEDED3BF60A0A0935000000032E2E387B0202CCFF7777
      E5FFD0D0F8FFD2D2F7FFCBCBF7FFB8B8F1FFBFBFF4FFA9A9F0FF7474E7FF4C4C
      E0FF2323D9FF0000D2FF0000D4FF1D1D205C1F1F205B099AF9FC3DB3FFFFB3E3
      FFFFBFE8FFFFCEEEFFFFBAE6FFFFB3E3FFFFB9E6FFFF95D9FFFF63CAFFFF42BF
      FFFF18B2FFFF00A9FFFF0CACF9FC1F1F1F5A000000001A2A226E1FD180FFAAED
      CFFFDFF6EBFFDAF8EAFFE4FCF1FFE0FAEFFFCDF5E3FFB5F3D5FF8EEBBFFF60E1
      A7FF27D788FF05D475FF1B2B246E000000000000000065652AA1FFFF50FFFFFF
      C9FFFFFFD7FFFFFFE0FFFFFFEBFFFFFFE6FFFFFFDEFFFFFFCAFFFFFFA8FFFFFF
      8AFFFFFF64FFFFFF52FF65653AA10000000000000000050505252323BEED9191
      EFFFFFFFFEFFE0E0FAFFE9E9FEFFEDEDFEFFE3E3FCFFCDCDF9FFA7A7F3FF7777
      EEFF3737E4FF0000DEFF40408CC500000009000000036E8692C144C7FFFFD6F2
      FFFFD6F3FFFFDFF5FFFFE6F9FFFFE2F8FFFFD7F4FFFFC1EEFFFF9AE4FFFF61D7
      FFFF23C7FFFF00BDFFFF6F8892C100000003000000000000000E218553C72BE0
      90FFD7F9EAFFFFFFFFFFFEFCFDFFDBF8EBFFBFF5DDFFAAF3D1FF80EDBDFF3CE5
      9DFF05E284FF218D5DC70000000E000000000000000005050425D3D33CE8FFFF
      84FFFFFFF4FFFFFFFFFFFFFFEEFFFFFFDDFFFFFFD0FFFFFFC3FFFFFFACFFFFFF
      8EFFFFFF6EFFD1D163E705050425000000000000000000000000292932740F0F
      E3FFC5C5F9FFFFFFFFFFFCFCFFFFE1E1FCFFCFCFFAFFBFBFFAFFACACF6FF7171
      F1FF1515E9FF0000E8FF1111124600000000000000000A0A0A3500C3FFFF80E2
      FFFFFFFFFFFFFFFFFFFFE8FBFFFFD6F8FFFFC5F3FFFFB1EFFFFF90E9FFFF57E0
      FFFF0ED3FFFF00D2FFFF0A0A0A350000000000000000000000000303031E2380
      51BD24EE97FF8BF9CBFFCBFBE8FFC5FAE3FFA0F7D3FF70F6BFFF30F3A2FF04F1
      8DFF23855BBD0303031E000000000000000000000000000000000F0F0C3FCFCF
      51E6FFFF90FFFFFFD3FFFFFFE8FFFFFFDEFFFFFFCFFFFFFFBDFFFFFFA4FFFFFF
      8BFFCFCF76E60F0F0D3E00000000000000000000000000000000000000083939
      58991414EEFF8D8DF8FFEFEFFEFFF0F0FCFFD1D1FBFFB2B2FAFF7575F6FF1F1F
      F4FF0000F2FF29293172000000000000000000000000000000001D1D1D570AD1
      F9FC60EBFFFFE1FCFFFFEFFCFFFFD8FAFFFFBFF5FFFFA3F3FFFF64EDFFFF16E5
      FFFF0EDDF9FC1D1D1D5700000000000000000000000000000000000000000101
      011218292068239966C824E795F526FDA7FF1EFCA4FF16E993F5209A68C81829
      2268010101120000000000000000000000000000000000000000000000000505
      042452523691D3D37AE8FFFFA1FFFFFFADFFFFFFA9FFFFFFA1FFD3D385E85252
      3E91050504240000000000000000000000000000000000000000000000000000
      00071F1F24613939A8D32C2CF9FF4848FCFF4848FCFF2D2DFCFF0D0DFAFF3F3F
      8FC11414154B0000000000000000000000000000000000000000000000000909
      0931687B7FB435D7E9F433F2FFFF44F5FFFF39F5FFFF1DF4FFFF31DDE9F4697D
      7FB4090909310000000000000000000000000000000000000000000000000000
      0000000000000000000F0D110F441C342A741C342A740D120F440000000F0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000004050505263B3B2F7B797955B0797955B03B3B2F7B050505260000
      0004000000000000000000000000000000000000000000000000000000000000
      0000000000000202021B2A2A357542429BC73131CAE3464689BB1E1E235F0000
      000E000000000000000000000000000000000000000000000000000000000000
      0000000000001616164C5F6A6CA661BDBFDD63BEBFDD5F6C6CA61616164C0000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000200000000100010000000000000100000000000000000000
      000000000000000000000000FFFFFF000000E817F00F00000000F00FC0030000
      0000E007E00700000000C003C003000000008001800100000000000080010000
      0000000080010000000000008001000000000000000000000000000080010000
      0000000080010000000080018001000000008001C00300000000C003C0030000
      0000E007F00F00000000F00FFC3F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000}
  end
end
