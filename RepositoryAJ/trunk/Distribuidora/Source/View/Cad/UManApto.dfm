inherited frmManApto: TfrmManApto
  Caption = 'Manuten'#231#227'o de Apartamento'
  ClientHeight = 343
  ClientWidth = 562
  ExplicitWidth = 578
  ExplicitHeight = 382
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 283
    Width = 562
    ExplicitTop = 286
    ExplicitWidth = 487
    inherited btnCancelar: TcxButton
      Left = 257
      LookAndFeel.SkinName = ''
      ExplicitLeft = 182
    end
    inherited btnConfirmar: TcxButton
      Left = 358
      LookAndFeel.SkinName = ''
      ExplicitLeft = 283
    end
    inherited btnFechar: TcxButton
      Left = 459
      LookAndFeel.SkinName = ''
      ExplicitLeft = 384
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 562
    Height = 283
    ExplicitWidth = 487
    ExplicitHeight = 286
    inherited pgcManutencao: TPageControl
      Width = 558
      Height = 279
      ExplicitWidth = 483
      ExplicitHeight = 282
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 550
        ExplicitHeight = 251
        inherited pnlDadosPrincipais: TPanel
          Width = 550
          Height = 251
          ExplicitWidth = 475
          ExplicitHeight = 254
          object lbl1: TLabel
            Left = 16
            Top = 15
            Width = 38
            Height = 13
            Caption = 'N'#186' Apto'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl2: TLabel
            Left = 16
            Top = 58
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtAP_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl4: TLabel
            Left = 16
            Top = 101
            Width = 20
            Height = 13
            Caption = 'Tipo'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object btnIncluirTipo: TSpeedButton
            Left = 83
            Top = 117
            Width = 25
            Height = 21
            Hint = 'Incluir Cliente'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Glyph.Data = {
              36040000424D3604000000000000360000002800000010000000100000000100
              2000000000000004000000000000000000000000000000000000000000000000
              0000000000020000000A170D0738542D1894814626D193502AEA924F2AE87F45
              25D0522C17931209053000000009000000010000000000000000000000000000
              00030201011159311B97A96239FAC58957FFD6A36DFFDDAF75FFDDAF74FFD6A4
              6BFFC58956FFA46137F53C2112730000000F0000000300000000000000020201
              0110744226B9BC7C4DFFDDAE77FFDEB076FFE2B782FFE3BB87FFE3BC86FFE1B7
              82FFDEAF74FFDBAB72FFBD7E4EFF6F3E24B50000001000000002000000085C36
              2095BE8053FFE0B37CFFDFB076FFDEB177FFB78254FFAA7144FFAB7245FFBC88
              59FFDFB279FFDFB277FFDEB077FFC08253FF55321D920000000A190F0932B070
              47FADFB27DFFDFB27AFFE0B37BFFE0B57DFFA56B3FFFF5EFEAFFF8F3EEFFAB72
              45FFE2B67EFFE0B47CFFE0B47BFFDEB079FFB3734AFB130B072F613C2795CD9B
              6FFFE2B780FFE5BD89FFE7C291FFE8C393FFA56B3FFFF1E6DEFFF9F5F1FFAA71
              44FFE8C494FFE8C393FFE5BF8CFFE1B77FFFD09C6EFF5434218B935E3DD2DCB3
              83FFE3B781FFBA8659FFA97043FFAB7245FFAC7346FFF5EDE6FFFAF6F3FFAD75
              47FFB0784AFFB17A4BFFC29162FFE4B983FFDEB17EFF8E5B3BD0B0744CF2E3BF
              8FFFE4BB84FFA56B3FFFF3EBE6FFFAF6F3FFF6EFE8FFF7F0EAFFFBF7F5FFFAF7
              F4FFFAF7F3FFFAF6F2FFAB7245FFE5BD87FFE5BE8BFFAB714CEEAE764FECE9C9
              A0FFE5BE89FFA56B3FFFE0D2CAFFE1D3CCFFE3D5CFFFF2EAE4FFF8F3EFFFEADF
              D9FFE6DAD4FFE9DED9FFAA7144FFE7C08CFFEACA9DFFAE764FEE9A6A49D0E9CD
              ACFFEAC796FFB78456FFA56B3FFFA56B3FFFA56B3FFFF1EAE5FFFAF6F3FFA56B
              3FFFA56B3FFFA56B3FFFB78457FFEACA99FFEBD1ADFF996A49D46E4E3697DDBB
              9DFFEED3A9FFEECFA2FFEED2A5FFF0D6A9FFA56B3FFFF0EAE7FFFDFCFBFFA56B
              3FFFF1D6AAFFF0D5A8FFEED2A5FFEFD4A7FFE0C2A2FF6246318F1C140E2BC794
              6CFCF5E8CCFFEFD6ABFFF1D8AEFFF2DAB0FFA56B3FFFDECFC9FFDFD1CBFFA56B
              3FFFF3DCB2FFF1DBB0FFF1D8ADFFF7EACDFFC69470FA1A120D2E000000036F52
              3C92D7B08CFFF8EFD3FFF3E0B9FFF3DFB7FFB98A5FFFA56B3FFFA56B3FFFBA8A
              5FFFF4E1B9FFF4E2BDFFFAF1D5FFD9B390FF664B368C00000006000000010202
              0107906C4EB8D9B38FFFF7EDD3FFF8EED0FFF7EBC9FFF6E8C4FFF6E8C5FFF7EC
              CAFFF8EED0FFF4E8CDFFD7AF8BFF88664AB30202010B00000001000000000000
              00010202010770543F8FCFA078FCE2C4A2FFEBD7B8FFF4E9CDFFF4EACEFFECD8
              B9FFE3C5A3FFC59973F24C392A67000000060000000100000000000000000000
              000000000001000000022019122C6C543E89A47E5FCCC59770F1C19570EEA47E
              60CD6C543F8B16110D2200000003000000010000000000000000}
            ParentFont = False
            OnClick = btnIncluirTipoClick
          end
          object btnExcluirTipo: TSpeedButton
            Left = 109
            Top = 117
            Width = 25
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Glyph.Data = {
              36040000424D3604000000000000360000002800000010000000100000000100
              2000000000000004000000000000000000000000000000000000000000000000
              00000000000000000000000000000000001F421C11FF30140DEC190A06B30304
              075F0000001B0000000500000000000000000000000000000000000000000000
              00000000000000000000000000000000001E663C2BE7B9C7D2FF7889A2FF2441
              82FF051033AF0000002100000005000000000000000000000000000000000000
              0002000000090000000E0000000F0000002041261BAE879AB2FFC8E3F5FF1F66
              B6FF2B6BA8FF051236AD0000001F000000040000000000000000000000000000
              00088C6657C0C38C7AFFC38C79FFCBA395FFA89894FF488BC3FFDEFEFDFF51B4
              E3FF1F68B7FF3173AEFF061538AA0000001C0000000400000000000000000000
              000CC5917EFFFDFBFAFFFCF8F6FFFAF7F5FFECEAE9FF7CA3BFFF479FD2FFDEFE
              FDFF59BFE9FF216BB9FF367BB3FF07173AA70000001A00000004000000000000
              000CC79481FFFEFBFAFFF9F0EAFFF8F0EAFFF7F0EBFFE8E4E1FF7EA4BFFF4BA5
              D5FFDEFEFDFF61CAEFFF246FBCFF3B83B9FF081A3DA300000018000000000000
              000BC99786FFFEFCFBFFF9F2EDFFF9F2EDFFF9F0EBFFF8F2EDFFEBE7E5FF82A7
              C2FF4EAAD7FFDEFEFDFF68D4F4FF2875BEFF3F8BBEFF091B3F9E000000000000
              000ACB9C8BFFFEFDFCFFFAF3EFFFFAF4EEFFFAF3EEFFFAF1ECFFF8F2EEFFEDE9
              E7FF85ABC7FF51AEDAFFDEFEFDFF6EDDF8FF2C7BC2FF18448BFF000000000000
              0009CFA08DFFFEFEFDFFFBF5F1FFFBF5F0FFFBF4F0FFFAF3EFFFFAF3EFFFF8F4
              EFFFEFECE9FF89AECAFF54B1DCFFDEFEFDFF4FA6D4FF102C4E93000000000000
              0009D0A393FFFEFEFDFFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
              EFFFFAF6F1FFF3EFEDFF83A0B8FF357FBCFF173A598F0000000C000000000000
              0008D3A897FFFEFEFEFFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
              F1FFFBF5F0FFFAF6F3FFE2CCC4FF000000160000000600000001000000000000
              0007D3AB9AFFFFFEFEFFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
              F3FFFCF6F2FFFBF6F1FFD1A494FF0000000C0000000000000000000000000000
              0006D8AE9DFFFFFFFEFFFDF9F7FFFDF9F7FFFCF8F7FFFCF8F6FFFCF7F5FFFBF7
              F5FFFBF7F4FFFCF7F3FFD3A897FF0000000B0000000000000000000000000000
              0006D8B0A0FFFFFFFFFFFDFAF9FFFDFAF8FFFDFAF8FFFDF9F7FFFCF8F7FFFBF8
              F6FFFBF7F6FFFCF7F5FFD4AC9BFF0000000A0000000000000000000000000000
              0005D9B3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFEFEFFFEFEFEFFFFFE
              FEFFFEFEFEFFFEFEFEFFD7AE9EFF000000090000000000000000000000000000
              0003A3867AC0DBB5A5FFDAB5A4FFDAB5A4FFDAB4A4FFD9B3A3FFD9B3A3FFD9B3
              A2FFD9B2A2FFD8B2A2FFA08377C2000000060000000000000000}
            ParentFont = False
            OnClick = btnExcluirTipoClick
          end
          object lbl5: TLabel
            Left = 135
            Top = 101
            Width = 95
            Height = 13
            Caption = 'Descri'#231#227'o Tipo Apto'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl3: TLabel
            Left = 452
            Top = 100
            Width = 57
            Height = 13
            Caption = 'Abreviatura'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl6: TLabel
            Left = 388
            Top = 58
            Width = 54
            Height = 13
            Caption = 'Valor Di'#225'ria'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl7: TLabel
            Left = 477
            Top = 58
            Width = 29
            Height = 13
            Caption = 'Ramal'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl8: TLabel
            Left = 16
            Top = 144
            Width = 83
            Height = 13
            Caption = 'Detalhes do Apto'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl12: TLabel
            Left = 228
            Top = 15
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
          object Label1: TLabel
            Left = 371
            Top = 15
            Width = 38
            Height = 13
            Caption = 'Lota'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 68
            Top = 15
            Width = 25
            Height = 13
            Caption = 'Bloco'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object btnIncluirGrupo: TSpeedButton
            Left = 172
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
              36040000424D3604000000000000360000002800000010000000100000000100
              2000000000000004000000000000000000000000000000000000000000000000
              0000000000020000000A170D0738542D1894814626D193502AEA924F2AE87F45
              25D0522C17931209053000000009000000010000000000000000000000000000
              00030201011159311B97A96239FAC58957FFD6A36DFFDDAF75FFDDAF74FFD6A4
              6BFFC58956FFA46137F53C2112730000000F0000000300000000000000020201
              0110744226B9BC7C4DFFDDAE77FFDEB076FFE2B782FFE3BB87FFE3BC86FFE1B7
              82FFDEAF74FFDBAB72FFBD7E4EFF6F3E24B50000001000000002000000085C36
              2095BE8053FFE0B37CFFDFB076FFDEB177FFB78254FFAA7144FFAB7245FFBC88
              59FFDFB279FFDFB277FFDEB077FFC08253FF55321D920000000A190F0932B070
              47FADFB27DFFDFB27AFFE0B37BFFE0B57DFFA56B3FFFF5EFEAFFF8F3EEFFAB72
              45FFE2B67EFFE0B47CFFE0B47BFFDEB079FFB3734AFB130B072F613C2795CD9B
              6FFFE2B780FFE5BD89FFE7C291FFE8C393FFA56B3FFFF1E6DEFFF9F5F1FFAA71
              44FFE8C494FFE8C393FFE5BF8CFFE1B77FFFD09C6EFF5434218B935E3DD2DCB3
              83FFE3B781FFBA8659FFA97043FFAB7245FFAC7346FFF5EDE6FFFAF6F3FFAD75
              47FFB0784AFFB17A4BFFC29162FFE4B983FFDEB17EFF8E5B3BD0B0744CF2E3BF
              8FFFE4BB84FFA56B3FFFF3EBE6FFFAF6F3FFF6EFE8FFF7F0EAFFFBF7F5FFFAF7
              F4FFFAF7F3FFFAF6F2FFAB7245FFE5BD87FFE5BE8BFFAB714CEEAE764FECE9C9
              A0FFE5BE89FFA56B3FFFE0D2CAFFE1D3CCFFE3D5CFFFF2EAE4FFF8F3EFFFEADF
              D9FFE6DAD4FFE9DED9FFAA7144FFE7C08CFFEACA9DFFAE764FEE9A6A49D0E9CD
              ACFFEAC796FFB78456FFA56B3FFFA56B3FFFA56B3FFFF1EAE5FFFAF6F3FFA56B
              3FFFA56B3FFFA56B3FFFB78457FFEACA99FFEBD1ADFF996A49D46E4E3697DDBB
              9DFFEED3A9FFEECFA2FFEED2A5FFF0D6A9FFA56B3FFFF0EAE7FFFDFCFBFFA56B
              3FFFF1D6AAFFF0D5A8FFEED2A5FFEFD4A7FFE0C2A2FF6246318F1C140E2BC794
              6CFCF5E8CCFFEFD6ABFFF1D8AEFFF2DAB0FFA56B3FFFDECFC9FFDFD1CBFFA56B
              3FFFF3DCB2FFF1DBB0FFF1D8ADFFF7EACDFFC69470FA1A120D2E000000036F52
              3C92D7B08CFFF8EFD3FFF3E0B9FFF3DFB7FFB98A5FFFA56B3FFFA56B3FFFBA8A
              5FFFF4E1B9FFF4E2BDFFFAF1D5FFD9B390FF664B368C00000006000000010202
              0107906C4EB8D9B38FFFF7EDD3FFF8EED0FFF7EBC9FFF6E8C4FFF6E8C5FFF7EC
              CAFFF8EED0FFF4E8CDFFD7AF8BFF88664AB30202010B00000001000000000000
              00010202010770543F8FCFA078FCE2C4A2FFEBD7B8FFF4E9CDFFF4EACEFFECD8
              B9FFE3C5A3FFC59973F24C392A67000000060000000100000000000000000000
              000000000001000000022019122C6C543E89A47E5FCCC59770F1C19570EEA47E
              60CD6C543F8B16110D2200000003000000010000000000000000}
            ParentFont = False
            OnClick = btnIncluirGrupoClick
          end
          object btnAlterarGrupo: TSpeedButton
            Left = 197
            Top = 31
            Width = 25
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Glyph.Data = {
              36040000424D3604000000000000360000002800000010000000100000000100
              2000000000000004000000000000000000000000000000000000000000000000
              00000000000000000000000000000000001F421C11FF30140DEC190A06B30304
              075F0000001B0000000500000000000000000000000000000000000000000000
              00000000000000000000000000000000001E663C2BE7B9C7D2FF7889A2FF2441
              82FF051033AF0000002100000005000000000000000000000000000000000000
              0002000000090000000E0000000F0000002041261BAE879AB2FFC8E3F5FF1F66
              B6FF2B6BA8FF051236AD0000001F000000040000000000000000000000000000
              00088C6657C0C38C7AFFC38C79FFCBA395FFA89894FF488BC3FFDEFEFDFF51B4
              E3FF1F68B7FF3173AEFF061538AA0000001C0000000400000000000000000000
              000CC5917EFFFDFBFAFFFCF8F6FFFAF7F5FFECEAE9FF7CA3BFFF479FD2FFDEFE
              FDFF59BFE9FF216BB9FF367BB3FF07173AA70000001A00000004000000000000
              000CC79481FFFEFBFAFFF9F0EAFFF8F0EAFFF7F0EBFFE8E4E1FF7EA4BFFF4BA5
              D5FFDEFEFDFF61CAEFFF246FBCFF3B83B9FF081A3DA300000018000000000000
              000BC99786FFFEFCFBFFF9F2EDFFF9F2EDFFF9F0EBFFF8F2EDFFEBE7E5FF82A7
              C2FF4EAAD7FFDEFEFDFF68D4F4FF2875BEFF3F8BBEFF091B3F9E000000000000
              000ACB9C8BFFFEFDFCFFFAF3EFFFFAF4EEFFFAF3EEFFFAF1ECFFF8F2EEFFEDE9
              E7FF85ABC7FF51AEDAFFDEFEFDFF6EDDF8FF2C7BC2FF18448BFF000000000000
              0009CFA08DFFFEFEFDFFFBF5F1FFFBF5F0FFFBF4F0FFFAF3EFFFFAF3EFFFF8F4
              EFFFEFECE9FF89AECAFF54B1DCFFDEFEFDFF4FA6D4FF102C4E93000000000000
              0009D0A393FFFEFEFDFFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
              EFFFFAF6F1FFF3EFEDFF83A0B8FF357FBCFF173A598F0000000C000000000000
              0008D3A897FFFEFEFEFFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
              F1FFFBF5F0FFFAF6F3FFE2CCC4FF000000160000000600000001000000000000
              0007D3AB9AFFFFFEFEFFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
              F3FFFCF6F2FFFBF6F1FFD1A494FF0000000C0000000000000000000000000000
              0006D8AE9DFFFFFFFEFFFDF9F7FFFDF9F7FFFCF8F7FFFCF8F6FFFCF7F5FFFBF7
              F5FFFBF7F4FFFCF7F3FFD3A897FF0000000B0000000000000000000000000000
              0006D8B0A0FFFFFFFFFFFDFAF9FFFDFAF8FFFDFAF8FFFDF9F7FFFCF8F7FFFBF8
              F6FFFBF7F6FFFCF7F5FFD4AC9BFF0000000A0000000000000000000000000000
              0005D9B3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFEFEFFFEFEFEFFFFFE
              FEFFFEFEFEFFFEFEFEFFD7AE9EFF000000090000000000000000000000000000
              0003A3867AC0DBB5A5FFDAB5A4FFDAB5A4FFDAB4A4FFD9B3A3FFD9B3A3FFD9B3
              A2FFD9B2A2FFD8B2A2FFA08377C2000000060000000000000000}
            ParentFont = False
            OnClick = btnAlterarGrupoClick
          end
          object dbedtAP_DESCRICAO: TcxDBTextEdit
            Left = 16
            Top = 74
            DataBinding.DataField = 'AP_DESCRICAO'
            DataBinding.DataSource = DMApto.dsTB_APTO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 5
            Width = 366
          end
          object dbedtAP_TIPO_AP: TJvDBComboEdit
            Left = 16
            Top = 117
            Width = 66
            Height = 21
            DataField = 'AP_TIPO_AP'
            DataSource = DMApto.dsTB_APTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Glyph.Data = {
              36060000424D3606000000000000360000002800000020000000100000000100
              18000000000000060000120B0000120B00000000000000000000FF00FF314B62
              AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
              325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
              106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
              379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
              00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
              9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
              A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
              FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
              DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
              FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
              D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
              F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
              C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
              FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
              DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
              B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
              FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
              D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
              C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
              BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
              F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
              A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
              E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
              6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
              9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
            NumGlyphs = 2
            ParentFont = False
            TabOrder = 8
            OnButtonClick = dbedtAP_TIPO_APButtonClick
            OnExit = dbedtAP_TIPO_APExit
            OnKeyDown = dbedtAP_TIPO_APKeyDown
          end
          object edtDescricaoTipo: TcxTextEdit
            Left = 135
            Top = 117
            Enabled = False
            ParentFont = False
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            TabOrder = 9
            Width = 311
          end
          object edtAbreviaturaTipo: TcxTextEdit
            Left = 452
            Top = 116
            Enabled = False
            ParentFont = False
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            TabOrder = 10
            Width = 82
          end
          object dbedtAP_VALOR_DIARIA: TJvDBCalcEdit
            Left = 388
            Top = 74
            Width = 83
            Height = 21
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 6
            DecimalPlacesAlwaysShown = True
            DataField = 'AP_VALOR_DIARIA'
            DataSource = DMApto.dsTB_APTO
          end
          object dbedtAP_RAMAL: TJvDBCalcEdit
            Left = 477
            Top = 74
            Width = 57
            Height = 21
            DecimalPlaces = 0
            DisplayFormat = '0'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            ShowButton = False
            TabOrder = 7
            DecimalPlacesAlwaysShown = True
            DataField = 'AP_RAMAL'
            DataSource = DMApto.dsTB_APTO
          end
          object dbedtAP_DETALHES: TcxDBMemo
            Left = 16
            Top = 160
            DataBinding.DataField = 'AP_DETALHES'
            DataBinding.DataSource = DMApto.dsTB_APTO
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ScrollBars = ssVertical
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 11
            Height = 82
            Width = 518
          end
          object dbedtAP_ID: TcxDBTextEdit
            Left = 16
            Top = 31
            DataBinding.DataField = 'AP_ID'
            DataBinding.DataSource = DMApto.dsTB_APTO
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Style.Color = clInactiveBorder
            Style.TextStyle = [fsBold]
            TabOrder = 0
            Width = 46
          end
          object dbcbbAP_STATUS: TJvDBComboBox
            Left = 228
            Top = 31
            Width = 137
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'AP_STATUS'
            DataSource = DMApto.dsTB_APTO
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'LIVRE'
              'OCUPADO'
              'MANUTEN'#199#195'O')
            ParentFont = False
            TabOrder = 2
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'L'
              'O'
              'M')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object chkManutencao: TcxCheckBox
            Left = 451
            Top = 31
            Caption = 'Manuten'#231#227'o'
            Properties.Alignment = taLeftJustify
            Properties.OnChange = chkOpcaoPropertiesChange
            State = cbsChecked
            TabOrder = 4
          end
          object dbedtAP_OCUPACAO: TJvDBCalcEdit
            Left = 371
            Top = 31
            Width = 74
            Height = 21
            DecimalPlaces = 0
            DisplayFormat = '0'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            ShowButton = False
            TabOrder = 3
            DecimalPlacesAlwaysShown = True
            DataField = 'AP_OCUPACAO'
            DataSource = DMApto.dsTB_APTO
          end
          object dbcbbAP_BLOCO: TcxDBLookupComboBox
            Left = 68
            Top = 31
            AutoSize = False
            DataBinding.DataField = 'AP_BLOCO'
            DataBinding.DataSource = DMApto.dsTB_APTO
            ParentFont = False
            ParentShowHint = False
            Properties.CharCase = ecUpperCase
            Properties.KeyFieldNames = 'BAP_BLOCO'
            Properties.ListColumns = <
              item
                FieldName = 'BAP_DESCRICAO'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListOptions.SyncMode = True
            Properties.ListSource = DMBlocoApto.dsLISTA_BLOCO_APTO
            ShowHint = False
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Height = 21
            Width = 104
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 168
    Top = 426
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 168
    Top = 474
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 168
    Top = 530
    PixelsPerInch = 96
  end
end
