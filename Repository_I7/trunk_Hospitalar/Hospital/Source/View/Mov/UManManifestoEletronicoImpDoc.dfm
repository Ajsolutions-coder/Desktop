inherited FrmManManifestoEletronicoImpDoc: TFrmManManifestoEletronicoImpDoc
  Caption = 'Importar Documentos para MDF-e'
  ClientHeight = 475
  ClientWidth = 1175
  OnClose = FormClose
  ExplicitWidth = 1181
  ExplicitHeight = 504
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 429
    Width = 1175
    ExplicitTop = 429
    ExplicitWidth = 1175
    inherited btnFechar: TBitBtn
      Left = 1043
      Top = 6
      ExplicitLeft = 1043
      ExplicitTop = 6
    end
    inherited btnCancelar: TBitBtn
      Left = 914
      Top = 6
      ExplicitLeft = 914
      ExplicitTop = 6
    end
    inherited btnConfirmar: TBitBtn
      Left = 1043
      Top = 6
      Width = 120
      ExplicitLeft = 1043
      ExplicitTop = 6
      ExplicitWidth = 120
    end
  end
  inherited pnlDados: TPanel
    Width = 1175
    Height = 429
    ExplicitWidth = 1175
    ExplicitHeight = 429
    inherited pgcManutencao: TPageControl
      Width = 1171
      Height = 425
      ExplicitWidth = 1171
      ExplicitHeight = 425
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'NF-e'
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1163
        ExplicitHeight = 397
        inherited pnlDadosPrincipais: TPanel
          Width = 1163
          Height = 397
          ExplicitWidth = 1163
          ExplicitHeight = 397
          object pnlTitulo: TPanel
            Left = 2
            Top = 2
            Width = 1159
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
            object Label1: TLabel
              Left = 284
              Top = 4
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
              Left = 387
              Top = 4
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
            object Label4: TLabel
              Left = 88
              Top = 4
              Width = 29
              Height = 13
              Caption = 'Carga'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 186
              Top = 4
              Width = 66
              Height = 13
              Caption = 'Nr Nota Fiscal'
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
                Left = 41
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
            object edtDataInicialNFe: TJvDateEdit
              Left = 284
              Top = 19
              Width = 97
              Height = 21
              Date = 42849.000000000000000000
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
            object edtDataFinalNFe: TJvDateEdit
              Left = 387
              Top = 19
              Width = 97
              Height = 21
              Date = 42849.000000000000000000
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
            object btnFiltrarNFe: TBitBtn
              AlignWithMargins = True
              Left = 1048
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
              OnClick = btnFiltrarNFeClick
            end
            object edtCargaNFe: TcxTextEdit
              Left = 88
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
            object edtNrNotaFiscal: TcxTextEdit
              Left = 186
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
              TabOrder = 2
              Width = 92
            end
          end
          object cxgrdCadastro: TcxGrid
            Left = 2
            Top = 48
            Width = 1159
            Height = 347
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = DMManifestoEletronico.dsSEL_NOTA_FISCAL
              DataController.Filter.Options = [fcoCaseInsensitive]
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
                Width = 65
              end
              object cxgrdCadastroDBTableView1NF_PEDIDO_VENDA: TcxGridDBColumn
                DataBinding.FieldName = 'NF_PEDIDO_VENDA'
                Visible = False
                Options.Editing = False
                Width = 73
              end
              object cxgrdCadastroDBTableView1NF_DT_EMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'NF_DT_EMISSAO'
                Options.Editing = False
                Width = 69
              end
              object cxgrdCadastroDBTableView1NF_VALOR_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'NF_VALOR_TOTAL'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 92
              end
              object cxgrdCadastroDBTableView1DEST_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_NOME'
                Width = 209
              end
              object cxgrdCadastroDBTableView1DEST_CID_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_CID_NOME'
                Width = 143
              end
              object cxgrdCadastroDBTableView1DEST_EST_SIGLA: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_EST_SIGLA'
                Width = 27
              end
              object cxgrdCadastroDBTableView1NOP_DESCRICAO_NF: TcxGridDBColumn
                DataBinding.FieldName = 'NOP_DESCRICAO_NF'
                Options.Editing = False
                Width = 160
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
            end
            object cxgrdCadastroLevel1: TcxGridLevel
              GridView = cxgrdCadastroDBTableView1
            end
          end
        end
      end
      object tsCTe: TTabSheet
        Caption = 'CT-e'
        ImageIndex = 1
        object Panel1: TPanel
          Left = 0
          Top = 0
          Width = 1163
          Height = 397
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object cxgrdCte: TcxGrid
            Left = 2
            Top = 48
            Width = 1159
            Height = 347
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdbtblvwCte: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = DMManifestoEletronico.dsSEL_CONHECIMENTO_TRANSP
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'CTE_STATUS'
                  Column = cxgrdCadastroDBTableView1CTE_STATUS
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'CTE_VALOR_CARGA'
                  Column = cxgrdCadastroDBTableView1CTE_VALOR_CARGA
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'CTE_VALOR_TOTAL'
                  Column = cxgrdCadastroDBTableView1CTE_VALOR_TOTAL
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
              object cxgrdCadastroDBTableView1CTE_SELECIONADO: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_SELECIONADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 35
              end
              object cxgrdCadastroDBTableView1CTE_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMBase.ilCirculosStatus
                Properties.Items = <
                  item
                    Description = 'DIGITADO'
                    ImageIndex = 0
                    Value = 'D'
                  end
                  item
                    Description = 'TRANSMITIDO'
                    ImageIndex = 1
                    Value = 'T'
                  end
                  item
                    Description = 'CANCELADO'
                    ImageIndex = 2
                    Value = 'C'
                  end
                  item
                    Description = 'DENEGADO'
                    ImageIndex = 3
                    Value = 'N'
                  end
                  item
                    Description = 'ENVIADO POR EMAIL'
                    ImageIndex = 4
                    Value = 'E'
                  end
                  item
                    Description = 'PENDENTE DE RETORNO'
                    ImageIndex = 6
                    Value = 'S'
                  end
                  item
                    Description = 'GERADO'
                    ImageIndex = 5
                    Value = 'G'
                  end>
                Properties.ShowDescriptions = False
                Options.Editing = False
                Width = 43
              end
              object cxgrdCadastroDBTableView1CTE_ID: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_ID'
                Options.Editing = False
                Width = 68
              end
              object cxgrdCadastroDBTableView1CTE_MODELO: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_MODELO'
                Options.Editing = False
                Width = 46
              end
              object cxgrdCadastroDBTableView1CTE_SERIE: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_SERIE'
                Options.Editing = False
                Width = 37
              end
              object cxgrdCadastroDBTableView1CTE_NUMERO: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_NUMERO'
                Options.Editing = False
                Width = 69
              end
              object cxgrdCadastroDBTableView1CTE_CARGA: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_CARGA'
              end
              object cxgrdCadastroDBTableView1CTE_DT_EMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_DT_EMISSAO'
                Options.Editing = False
                Width = 72
              end
              object cxgrdCadastroDBTableView1CTE_VALOR_CARGA: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_VALOR_CARGA'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 82
              end
              object cxgrdCadastroDBTableView1CTE_VALOR_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_VALOR_TOTAL'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 80
              end
              object cxgrdCadastroDBTableView1CTE_TOMARDOR: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_TOMARDOR'
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                Options.Editing = False
                Width = 226
              end
              object cxgrdCadastroDBTableView1CTE_IND_TOMADOR: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_IND_TOMADOR'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Alignment.Horz = taLeftJustify
                Properties.Items = <
                  item
                    Description = 'REMETENTE'
                    ImageIndex = 0
                    Value = '0'
                  end
                  item
                    Description = 'EXPEDIDOR'
                    Value = '1'
                  end
                  item
                    Description = 'RECEBEDOR'
                    Value = '2'
                  end
                  item
                    Description = 'DESTINAT'#193'RIO'
                    Value = '3'
                  end
                  item
                    Description = 'OUTROS'
                    Value = '4'
                  end>
                FooterAlignmentHorz = taLeftJustify
                GroupSummaryAlignment = taLeftJustify
                Options.Editing = False
                Width = 76
              end
              object cxgrdCadastroDBTableView1CTE_TIPO: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_TIPO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'NORMAL'
                    ImageIndex = 0
                    Value = '0'
                  end
                  item
                    Description = 'COMPLEMENTO'
                    Value = '1'
                  end
                  item
                    Description = 'ANULA'#199#195'O'
                    Value = '2'
                  end
                  item
                    Description = 'SUBSTITUTO'
                    Value = '3'
                  end>
                Options.Editing = False
                Width = 84
              end
              object cxgrdCadastroDBTableView1CTE_MODALIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_MODALIDADE'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'RODOVI'#193'RIO'
                    ImageIndex = 0
                    Value = '1'
                  end
                  item
                    Description = 'A'#201'REO'
                    Value = '2'
                  end
                  item
                    Description = 'AQUAVI'#193'RIO'
                    Value = '3'
                  end
                  item
                    Description = 'FERROVI'#193'RIO'
                    Value = '4'
                  end
                  item
                    Description = 'DUTOVI'#193'RIO'
                    Value = '5'
                  end
                  item
                    Description = 'MULTIMODAL'
                    Value = '6'
                  end>
                Options.Editing = False
                Width = 79
              end
              object cxgrdCadastroDBTableView1CTE_REMETENTE: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_REMETENTE'
                Options.Editing = False
                Width = 68
              end
              object cxgrdCadastroDBTableView1REM_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'REM_NOME'
                Options.Editing = False
                Width = 211
              end
              object cxgrdCadastroDBTableView1CTE_DESTINATARIO: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_DESTINATARIO'
                Options.Editing = False
                Width = 78
              end
              object cxGridDBColumn1: TcxGridDBColumn
                DataBinding.FieldName = 'DEST_NOME'
                Options.Editing = False
                Width = 196
              end
              object cxgrdCadastroDBTableView1CTE_IND_LOTACAO: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_IND_LOTACAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'SIM'
                    ImageIndex = 0
                    Value = '0'
                  end
                  item
                    Description = 'N'#195'O'
                    Value = '1'
                  end>
                Options.Editing = False
                Width = 72
              end
              object cxgrdCadastroDBTableView1CTE_TIPO_SERV: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_TIPO_SERV'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'NORMAL'
                    ImageIndex = 0
                    Value = '0'
                  end
                  item
                    Description = 'SUBCONTRATA'#199#195'O'
                    Value = '1'
                  end
                  item
                    Description = 'REDESPACHO'
                    Value = '2'
                  end
                  item
                    Description = 'REDESPACHO INTERMEDI'#193'RIO'
                    Value = '3'
                  end
                  item
                    Description = 'SERVI'#199'O VINCULADO MULTIMODAL'
                    Value = '4'
                  end
                  item
                    Description = 'TRANSPORTE DE PESSOAS'
                    Value = '6'
                  end
                  item
                    Description = 'TRANSPORTE DE VALORES'
                    Value = '7'
                  end
                  item
                    Description = 'EXCESSO DE BAGAGEM'
                    Value = '8'
                  end>
                Options.Editing = False
                Width = 145
              end
              object cxgrdCadastroDBTableView1CTE_CIDADE_EMIT: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_CIDADE_EMIT'
                Options.Editing = False
                Width = 102
              end
              object cxgrdCadastroDBTableView1CTE_COD_MUN_EMIT: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_COD_MUN_EMIT'
                Options.Editing = False
                Width = 135
              end
              object cxgrdCadastroDBTableView1CTE_DESC_CIDADE_EMIT: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_DESC_CIDADE_EMIT'
                Options.Editing = False
                Width = 282
              end
              object cxgrdCadastroDBTableView1CTE_UF_EMIT: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_UF_EMIT'
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_CIDADE_ORIG: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_CIDADE_ORIG'
                Options.Editing = False
                Width = 85
              end
              object cxgrdCadastroDBTableView1CTE_COD_MUN_ORIG: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_COD_MUN_ORIG'
                Options.Editing = False
                Width = 126
              end
              object cxgrdCadastroDBTableView1CTE_DESC_CIDADE_ORIG: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_DESC_CIDADE_ORIG'
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_CARGA_ORDEM: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_CARGA_ORDEM'
              end
              object cxgrdCadastroDBTableView1CTE_UF_ORIG: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_UF_ORIG'
                Options.Editing = False
                Width = 63
              end
              object cxgrdCadastroDBTableView1CTE_CIDADE_DEST: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_CIDADE_DEST'
                Options.Editing = False
                Width = 91
              end
              object cxgrdCadastroDBTableView1CTE_COD_MUN_DEST: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_COD_MUN_DEST'
                Options.Editing = False
                Width = 128
              end
              object cxgrdCadastroDBTableView1CTE_DESC_CIDADE_DEST: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_DESC_CIDADE_DEST'
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_UF_DEST: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_UF_DEST'
                Options.Editing = False
                Width = 78
              end
              object cxgrdCadastroDBTableView1CTE_RETIRA: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_RETIRA'
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_NATUREZA_OPERACAO: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_NATUREZA_OPERACAO'
                Options.Editing = False
                Width = 127
              end
              object cxgrdCadastroDBTableView1CTE_DESC_NAT_OP: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_DESC_NAT_OP'
                Options.Editing = False
                Width = 263
              end
              object cxgrdCadastroDBTableView1CTE_CFOP: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_CFOP'
                Options.Editing = False
                Width = 55
              end
              object cxgrdCadastroDBTableView1CTE_EXPEDIDOR: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_EXPEDIDOR'
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_RECEBEDOR: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_RECEBEDOR'
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_VALOR_RECEBER: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_VALOR_RECEBER'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_EMITIR_RECEBER: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_EMITIR_RECEBER'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_VEICULO: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_VEICULO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_RNTRC: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_RNTRC'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_OBSERVACAO: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_OBSERVACAO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_ICMS_CST: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_ICMS_CST'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_ICMS_BC: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_ICMS_BC'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_ICMS_ALIQ: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_ICMS_ALIQ'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_ICMS_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_ICMS_VALOR'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_ICMS_VALOR_ORIGEM: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_ICMS_VALOR_ORIGEM'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_ICMS_RED_ALIQ: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_ICMS_RED_ALIQ'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_ICMS_CRED_ALIQ: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_ICMS_CRED_ALIQ'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_ICMS_CRED_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_ICMS_CRED_VALOR'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_ICMS_BC_DEST: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_ICMS_BC_DEST'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_ICMS_ALIQ_DEST: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_ICMS_ALIQ_DEST'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_ICMS_ALIQ_INTER: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_ICMS_ALIQ_INTER'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_ICMS_PARTILHA: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_ICMS_PARTILHA'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_ICMS_VALOR_DEST: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_ICMS_VALOR_DEST'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_ICMS_VALOR_DIFAL: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_ICMS_VALOR_DIFAL'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_FCP_ALIQ: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_FCP_ALIQ'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_FCP_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_FCP_VALOR'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_PROD_PRED: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_PROD_PRED'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_OUT_CAT: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_OUT_CAT'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_CHAVE_ACESSO: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_CHAVE_ACESSO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_COD_RETORNO: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_COD_RETORNO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_MSG_RETORNO: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_MSG_RETORNO'
                Visible = False
                Options.Editing = False
              end
              object cxgrdCadastroDBTableView1CTE_FORMA_EMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'CTE_FORMA_EMISSAO'
                Visible = False
                Options.Editing = False
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxgrdbtblvwCte
            end
          end
          object Panel2: TPanel
            Left = 2
            Top = 2
            Width = 1159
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
            TabOrder = 1
            object Label3: TLabel
              Left = 284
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
            object Label5: TLabel
              Left = 387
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
            object Label7: TLabel
              Left = 88
              Top = 5
              Width = 29
              Height = 13
              Caption = 'Carga'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 186
              Top = 5
              Width = 37
              Height = 13
              Caption = 'Nr CT-e'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object GroupBox1: TGroupBox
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
              object btnDesmarcarCTe: TBitBtn
                Left = 41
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
                OnClick = btnDesmarcarCTeClick
              end
              object btnMarcarCTe: TBitBtn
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
                OnClick = btnMarcarCTeClick
              end
            end
            object edtDtInicialCTe: TJvDateEdit
              Left = 284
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
            object edtDtFinalCte: TJvDateEdit
              Left = 387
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
              TabOrder = 4
            end
            object btnFiltrarCte: TBitBtn
              AlignWithMargins = True
              Left = 1048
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
              OnClick = btnFiltrarCteClick
            end
            object edtCargaCTe: TcxTextEdit
              Left = 88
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
            object edtNumeroCTe: TcxTextEdit
              Left = 186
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
              TabOrder = 2
              Width = 92
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 56
    Top = 208
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 32
    Top = 504
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 32
    Top = 560
    PixelsPerInch = 96
  end
end
