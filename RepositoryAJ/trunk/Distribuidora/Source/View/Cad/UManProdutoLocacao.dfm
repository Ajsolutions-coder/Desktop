inherited FrmManProdutoLocacao: TFrmManProdutoLocacao
  Caption = 'Manuten'#231#227'o  de Produtos'
  ClientHeight = 411
  ClientWidth = 1006
  StyleElements = [seFont, seClient, seBorder]
  OnClose = FormClose
  ExplicitWidth = 1022
  ExplicitHeight = 450
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 351
    Width = 1006
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 351
    ExplicitWidth = 1006
    inherited btnCancelar: TcxButton
      Left = 701
      LookAndFeel.SkinName = ''
      ExplicitLeft = 701
    end
    inherited btnConfirmar: TcxButton
      Left = 802
      LookAndFeel.SkinName = ''
      ExplicitLeft = 802
    end
    inherited btnFechar: TcxButton
      Left = 903
      LookAndFeel.SkinName = ''
      ExplicitLeft = 903
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 1006
    Height = 351
    ParentFont = False
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1006
    ExplicitHeight = 351
    inherited pgcManutencao: TPageControl
      Width = 1002
      Height = 347
      ParentFont = False
      OnChange = pgcManutencaoChange
      ExplicitWidth = 1002
      ExplicitHeight = 347
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 994
        ExplicitHeight = 319
        inherited pnlDadosPrincipais: TPanel
          Width = 994
          Height = 319
          Padding.Left = 3
          Padding.Right = 5
          Padding.Bottom = 3
          ParentFont = False
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 994
          ExplicitHeight = 319
          object pnlTopo: TPanel
            Left = 5
            Top = 2
            Width = 982
            Height = 312
            Align = alTop
            BevelOuter = bvNone
            Caption = 'pnlTopo'
            ShowCaption = False
            TabOrder = 0
            object pnlTopoEsquerda: TPanel
              Left = 0
              Top = 0
              Width = 684
              Height = 312
              Align = alClient
              BevelOuter = bvNone
              Caption = 'pnlTopoEsquerda'
              ShowCaption = False
              TabOrder = 0
              object grpDadosProduto: TGroupBox
                Tag = 1
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 678
                Height = 110
                Align = alTop
                Caption = '| Dados Produto |'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Padding.Left = 3
                Padding.Right = 3
                Padding.Bottom = 3
                ParentColor = False
                ParentFont = False
                TabOrder = 0
                object lbl36: TLabel
                  Left = 234
                  Top = 18
                  Width = 46
                  Height = 13
                  Caption = 'Descri'#231#227'o'
                  Color = clBtnFace
                  FocusControl = dbedtPRD_DESCRICAO
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object lbl37: TLabel
                  Left = 103
                  Top = 20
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
                object lbl38: TLabel
                  Left = 11
                  Top = 66
                  Width = 32
                  Height = 13
                  Caption = 'Grupo '
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl40: TLabel
                  Left = 294
                  Top = 66
                  Width = 29
                  Height = 13
                  Caption = 'Marca'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl41: TLabel
                  Left = 10
                  Top = 20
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
                object lbl44: TLabel
                  Left = 578
                  Top = 66
                  Width = 60
                  Height = 13
                  Caption = 'Pre'#231'o Venda'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object btnIncluirGrupo: TSpeedButton
                  Left = 74
                  Top = 82
                  Width = 25
                  Height = 21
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
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnIncluirGrupoClick
                end
                object btnAlterarGrupo: TSpeedButton
                  Left = 100
                  Top = 82
                  Width = 25
                  Height = 21
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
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
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnAlterarGrupoClick
                end
                object Label19: TLabel
                  Left = 126
                  Top = 66
                  Width = 78
                  Height = 13
                  Caption = 'Descri'#231#227'o Grupo'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object btnAlterarMarca: TSpeedButton
                  Left = 384
                  Top = 82
                  Width = 25
                  Height = 21
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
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
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnAlterarMarcaClick
                end
                object btnIncluirMarca: TSpeedButton
                  Left = 358
                  Top = 82
                  Width = 25
                  Height = 21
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
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnIncluirMarcaClick
                end
                object Label2: TLabel
                  Left = 410
                  Top = 66
                  Width = 78
                  Height = 13
                  Caption = 'Descri'#231#227'o Marca'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtPRD_DESCRICAO: TcxDBTextEdit
                  Left = 234
                  Top = 33
                  DataBinding.DataField = 'PRD_DESCRICAO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  TabOrder = 2
                  OnExit = dbedtPRD_DESCRICAOExit
                  OnKeyPress = dbedtPRD_DESCRICAOKeyPress
                  Width = 434
                end
                object dbcbbPRD_STATUS: TJvDBComboBox
                  Left = 103
                  Top = 36
                  Width = 125
                  Height = 21
                  Style = csOwnerDrawFixed
                  DataField = 'PRD_STATUS'
                  DataSource = DMProduto.dsTB_PRODUTO
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ItemHeight = 15
                  Items.Strings = (
                    'ATIVO'
                    'INATIVO')
                  ParentFont = False
                  TabOrder = 1
                  UpdateFieldImmediatelly = True
                  Values.Strings = (
                    'A'
                    'I')
                  ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                  ListSettings.OutfilteredValueFont.Color = clRed
                  ListSettings.OutfilteredValueFont.Height = -11
                  ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                  ListSettings.OutfilteredValueFont.Style = []
                  OnExit = dbcbbPRD_STATUSExit
                end
                object dbedtPRD_ID: TcxDBTextEdit
                  Left = 10
                  Top = 36
                  DataBinding.DataField = 'PRD_ID'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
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
                  Width = 87
                end
                object dbedtPRD_PRECO_VENDA: TJvDBCalcEdit
                  Left = 578
                  Top = 82
                  Width = 90
                  Height = 21
                  Color = clCream
                  DecimalPlaces = 4
                  DisplayFormat = ',0.0000'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 7
                  DisabledTextColor = clDefault
                  DisabledColor = clCream
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PRD_PRECO_VENDA'
                  DataSource = DMProduto.dsTB_PRODUTO
                end
                object dbedtPRD_GRUPO: TJvDBComboEdit
                  Left = 10
                  Top = 82
                  Width = 63
                  Height = 21
                  DataField = 'PRD_GRUPO'
                  DataSource = DMProduto.dsTB_PRODUTO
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
                  TabOrder = 3
                  OnButtonClick = dbedtPRD_GRUPOButtonClick
                end
                object edtDescricaoProduto: TcxTextEdit
                  Left = 126
                  Top = 81
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 4
                  Width = 162
                end
                object dbedtPRD_MARCA: TJvDBComboEdit
                  Left = 294
                  Top = 82
                  Width = 63
                  Height = 21
                  DataField = 'PRD_MARCA'
                  DataSource = DMProduto.dsTB_PRODUTO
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
                  TabOrder = 5
                  OnButtonClick = dbedtPRD_MARCAButtonClick
                end
                object cxTextEdit1: TcxTextEdit
                  Left = 410
                  Top = 81
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 6
                  Width = 162
                end
              end
              object grpObservacao: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 119
                Width = 538
                Height = 190
                Align = alClient
                Caption = '| Observa'#231#227'o |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Padding.Left = 3
                Padding.Top = 3
                Padding.Right = 3
                Padding.Bottom = 3
                ParentFont = False
                TabOrder = 1
                ExplicitLeft = 143
                object dbmmoPRD_OBSERVACAO: TcxDBMemo
                  Left = 5
                  Top = 18
                  Align = alClient
                  DataBinding.DataField = 'PRD_OBSERVACAO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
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
                  Height = 167
                  Width = 528
                end
              end
              object grpEstoque: TGroupBox
                AlignWithMargins = True
                Left = 547
                Top = 119
                Width = 134
                Height = 190
                Align = alRight
                Caption = '| Estoque |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 2
                ExplicitLeft = 3
                object lbl27: TLabel
                  Left = 10
                  Top = 20
                  Width = 25
                  Height = 13
                  Caption = 'Atual'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object lbl56: TLabel
                  Left = 11
                  Top = 63
                  Width = 34
                  Height = 13
                  Caption = 'Locado'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object btnAlterarEstoque: TSpeedButton
                  Left = 100
                  Top = 36
                  Width = 25
                  Height = 21
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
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
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnAlterarEstoqueClick
                end
                object dbedtESTOQUE_RESERVADO: TcxDBTextEdit
                  Left = 11
                  Top = 79
                  DataBinding.DataField = 'ESTOQUE_RESERVADO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  Enabled = False
                  Properties.Alignment.Horz = taCenter
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Color = 12572159
                  StyleDisabled.Color = 12572159
                  StyleDisabled.TextColor = clWindowText
                  TabOrder = 0
                  Width = 114
                end
                object edtEstoqueLoja: TJvCalcEdit
                  Left = 188
                  Top = -4
                  Width = 83
                  Height = 21
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  ShowButton = False
                  TabOrder = 1
                  Visible = False
                  ZeroEmpty = False
                  DecimalPlacesAlwaysShown = True
                end
                object edtEstoqueDeposito: TJvCalcEdit
                  Left = 277
                  Top = -11
                  Width = 83
                  Height = 21
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  ShowButton = False
                  TabOrder = 2
                  Visible = False
                  ZeroEmpty = False
                  DecimalPlacesAlwaysShown = True
                end
                object dbedtESTOQUE_PRODUTO1: TcxDBTextEdit
                  Left = 11
                  Top = 36
                  DataBinding.DataField = 'ESTOQUE_PRODUTO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  Enabled = False
                  Properties.Alignment.Horz = taCenter
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  StyleDisabled.TextColor = clWindowText
                  TabOrder = 3
                  Width = 93
                end
              end
            end
            object pgcImagemCobBarrasPromocao: TPageControl
              AlignWithMargins = True
              Left = 687
              Top = 3
              Width = 292
              Height = 306
              ActivePage = tsImagem
              Align = alRight
              BiDiMode = bdLeftToRight
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              MultiLine = True
              ParentBiDiMode = False
              ParentFont = False
              TabOrder = 1
              object tsImagem: TTabSheet
                Caption = 'Imagem do Produto'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ImageIndex = 1
                ParentFont = False
                object pnlImagem: TPanel
                  Left = 0
                  Top = 0
                  Width = 284
                  Height = 278
                  Align = alClient
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlImagem'
                  Padding.Left = 3
                  Padding.Top = 3
                  Padding.Right = 3
                  Padding.Bottom = 3
                  ParentBackground = False
                  ShowCaption = False
                  TabOrder = 0
                  object pnlFoto: TPanel
                    Left = 5
                    Top = 5
                    Width = 274
                    Height = 236
                    Align = alTop
                    BevelInner = bvLowered
                    Caption = 'Sem foto '
                    Color = clWindow
                    ParentBackground = False
                    ShowCaption = False
                    TabOrder = 0
                    object imgProduto: TImage
                      Left = 2
                      Top = 2
                      Width = 270
                      Height = 232
                      Align = alClient
                      Center = True
                      Proportional = True
                      ExplicitLeft = 4
                      ExplicitTop = 4
                      ExplicitWidth = 268
                      ExplicitHeight = 216
                    end
                  end
                  object btnLimparImagem: TBitBtn
                    Left = 6
                    Top = 244
                    Width = 135
                    Height = 30
                    Caption = 'Limpar Imagem'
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
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF1878EB1877E91674E11372DAFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFACACACAAAAAAA6A6A6A2A2A2FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF1877E31878EB1776E61573
                      DE1370D8116ED10F6BCBFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA8A8A8
                      ACACACA9A9A9A4A4A4A1A1A19D9D9D999999FF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF1574C91C7DE21877EA1675E31473DD136FD5116DCF0F6AC90D68C20C65BC
                      0A63B6FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF9C9C9CAAAAAAABABABA7A7A7A3A3A39F9F9F9B9B9B97
                      97979494949090908C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FF116EC51F82D32E97E23AA6EE37A3F237A3
                      F22286E1106CCC0E69C60D67C00B64BA0A62B4085EAD065CA70559A0FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF989898A6A6A6B6B6B6
                      C1C1C1C1C1C1C1C1C1AEAEAE9A9A9A9696969292928E8E8E8B8B8B8787878383
                      837F7F7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF19
                      7ACE2991DE37A3EB41B0F445B4F84CBDFE4DBFFF3AA6F22184D90F6AC10A63B7
                      0960B1075DAB065BA505599E035698035493FF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFA1A1A1B1B1B1BEBEBEC7C7C7CBCBCBD0D0D0D1D1D1C2C2C2AA
                      AAAA9494948D8D8D8989898585858181817D7D7D797979767676FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FF1473C7248AD9339EE73EACF23BA6EF2C8EDE41AC
                      F24CBDFF48B7FE3EA9F443B1FF2990E20B64B4075DA9055AA304589C03559603
                      5493FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BACACACBABABAC4C4C4
                      C2C2C2B3B3B3C6C6C6D1D1D1CECECEC5C5C5CCCCCCB3B3B38C8C8C8484848080
                      807C7C7C787878767676FF00FFFF00FFFF00FFFF00FFFF00FF0B647801500A13
                      70CA36A0FA2F96E62483DA1B6DC44DBFFF43B1F82E95E53AA4F241AFFF3EAAFE
                      38A1F639A3FF3097F3116CB8035495035493FF00FFFF00FFFF00FFFF00FFFF00
                      FF7272725555559B9B9BC3C3C3B8B8B8ADADAD9E9E9ED1D1D1CACACAB7B7B7C2
                      C2C2CBCBCBC9C9C9C3C3C3C7C7C7BDBDBD929292777777767676FF00FFFF00FF
                      FF00FFFF00FF01500A0F6C652D659D01500A0A4BAA1978E1166AD43DAAFC43B1
                      F82687DD2582D742B0FF3EAAFC3097E938A3FC37A0FF37A0FF37A0FF2386D9FF
                      00FFFF00FFFF00FFFF00FFFF00FF7D7D7D707070999999555555878787A8A8A8
                      A1A1A1C8C8C8CACACAAFAFAFACACACCCCCCCC8C8C8B9B9B9C5C5C5C6C6C6C6C6
                      C6C6C6C6ABABABFF00FFFF00FFFF00FFFF00FF004D00096C10188940339EEB27
                      84DD2482E601500A01500A1357B51B79E11160C0379FF2349AF62486DD3096ED
                      38A1FF37A0FF37A0FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF7B7B7B9393
                      93838383BCBCBCAFAFAFC2C2C27D7D7D7D7D7D929292BCBCBC969696C1C1C1C0
                      C0C0AEAEAEBBBBBBC6C6C6C6C6C6C6C6C6FF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF08680D20A4383CDE6745F67821AA41198366288BC21C6DC93092F20150
                      0A01500A165CAF176DC41C77D3349AF437A0FE37A0FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF909090949494BCBCBCCACACA9797979F9F9FBABABA
                      A1A1A1BDBDBD7D7D7D7D7D7D9292929B9B9BA4A4A4C0C0C0C5C5C5C6C6C6FF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF06640C1F9F353ADA6546F67939E5632A
                      CF481BB82E0D9C16067B15167D733397DE267FDA2F95F42886E301500A2C8FEE
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8D8D8D919191B9B9
                      B9CACACABDBDBDACACAC9999998F8F8F929292A0A0A0C7C7C7C0C0C0BDBDBDB2
                      B2B27D7D7DB9B9B9FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      1C9A3136D45E46F6793AE7652BD14A1CBA310FA41A048E070082000082000178
                      030C812921959960A7D31E7AD9FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF8E8E8EB5B5B5CACACABEBEBEADADAD9B9B9B8F8F8F919191
                      9393939393938F8F8F777777909090CACACAA8A8A8FF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF1890290C721321AA392DD34D1EBC3310
                      A61C05900800820000820001870409971518B43F1BB4450F8B26FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF868686919191AFAF
                      AFC1C1C19D9D9D8F8F8F9191919393939393939292929191919696969797977E
                      7E7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF004B001AA62D11A71E06910A00820000810001870307951313AB
                      3218AB3E0F8B26FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF7979799191918C8C8C919191939393939393
                      9292929191918F8F8F9292927E7E7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF004B0023AB3D32DA560FA41A00
                      8001005E00005C00026B04067611015503FF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF797979BCBC
                      BCB5B5B58888889393938282826F6F6F8282826D6D6D585858FF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      004B001A962D35DE5A13AA20018101005500FF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF7979798A8A8AB8B8B88E8E8E6C6C6C7E7E7EFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF004B0013842036E15E15AD23018202005500FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF7979797E7E7EBABABA9191
                      916D6D6D7E7E7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF08680D
                      38E36217B128028803005500FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF8D8D8DBCBCBC9494947070707E7E7EFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF02550335DA5B19B52B028904005F00FF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF7F7F7FB7B7B79797977171718383
                      83FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF035C061BB82F
                      038B05005E00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FF8686869999999B9B9B828282FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF0F8B19037F06005100FF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF7E7E7E9595957C7C7CFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 1
                    OnClick = btnLimparImagemClick
                  end
                  object btnCarregarImagem: TBitBtn
                    Left = 142
                    Top = 244
                    Width = 135
                    Height = 30
                    Caption = 'Carregar Imagem'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B2050000424DB205000000000000720300002800000018000000180000000100
                      08000000000040020000120B0000120B0000CF000000CF00000000000000FFFF
                      FF00FF00FF00FFB59E0099330000FFC39700FFC8940084838200FFC17B00FFC4
                      8200FFC58400FFC68600FFC78900FFC88A00FFC88C00FFC98D00FFC98E00FFC9
                      8F00FFCA8F00FBC78E00FFCA9100FFCA9200FFCA9300F6C89500FFBB6900FFBD
                      6B00FFBD6C00FFBF7000FFBF7300FFC07400FFC07500FFC17600FFC17800FFC2
                      7800FFC27A00FFC27C00FFC37D00FFC37E00FFC47F00FFC58100FFC58200FFC5
                      8300FFC68500FFC78700FDC68700FFC88900FFAE4100FFAF4200FFB04400FFB0
                      4500FFB04700FFB14700FFB14800FFB14900FFB24B00FFB34D00FFB34E00FFB3
                      5000FFB45000FFB45200FFB55500FFB65500FFB65600FFB65700FFB75800FFB6
                      5900FFB75900FFB75B00FFB85D00FFB95F00FFB96000FFBA6000FFB96100FFBA
                      6200FFBA6300FFBB6400FFBB6500FFBB6600FFBC6800FFBD6A00FFBE6D00FFBF
                      6E00DAC4A600918D88008C898500FF990000FF990200FF990300FF9A0400FF9A
                      0700FF9C0700FF9C0900FF9C0B00FF9D0D00FF9E0D00FF9F0F00FF9E1000FF9F
                      1300FFA01500FFA11500FFA11700FFA21A00FFA21C00FFA21D00FFA31E00FFA3
                      1F00FFA52100FFA52200FFA52400FFA52500FFA52600FFA62800FFA72900FFA7
                      2A00FFA72C00FFA82C00FFA82E00FFA82F00FFA92F00FFA93000FFAA3200FFAA
                      3300FFAB3400FFAB3500FFAB3600FFAB3700FFAC3900FFAD3A00FFAD3B00FFAD
                      3C00FFAE3E00FFAF3F00FFB04300F0D6AF00EBD2AD00ABA19200A99F91009E97
                      8D0089878400FFE2B500FBDFB300F6DBB100EFD6AE00EED5AE00E8D0AB00E3CC
                      A900DEC9A800D5C2A400D3C0A300B3A89600B1A69500A0998E00E7B66200E6BB
                      7000B8AC9800ABA293009D978D00949089008D8B8600D3BB7700D4BF8300D5C0
                      8900D6C38F0084848200C5C69D0020932000229322003D8E3D003E8E3E00458C
                      4500468C4600478C47004C8B4C004E8A4E005589550063876300648664006886
                      68006D856D006F846F0073847300788378007982790097C1A20097C8B80065C3
                      BD00AFBDBC0074CACB0058CBD90034C8DE0035C9DF0034CCE90000CCFF0004CC
                      FD0007CCFC0007CCFB000BCBF9000CCCF9000FCBF60011CCF80020CFF60023CF
                      F50088B7D00046AFF10068B2E00058B0E9008181810002020202020202020202
                      0202020202020202020202020202020202020202020202020202020202020202
                      0202020202020202040404040404040404040404040404040404040402020202
                      04201B4E453D37308078716B65615D5956555504020202020427221C4F47403A
                      33827B736C67625E5A57550402020202042D28231E194A433B35837C746E6863
                      5F5B58040202020204120D0A251E504C443C362F7E776F6964605C0402020202
                      0416140E0B26211B18483F38318179706A65610402020202041616150F2B0908
                      1C1949423A34827A726C6604020202020416161615100C29231D1A4B433B352E
                      7D756D0402020202040305061616110D2A241F514D443C362F7E760402020202
                      04CBCDCCCABA5217132C26201B4E463E37847F040202020204C0C0C0C0C1C7BF
                      BCBBB8A4A2A1A099413932040202020204C0C0C0C0C0C0C0C0C0C0C2C5C4C3BE
                      B79F98040202020204C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C6BDB90402020202
                      04C8C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C8040202020204AAACAFB2B1A9A6
                      A5ABB3B6B5B4B0ADA8A7AE040202020204CECECECECECECECECECEA397968807
                      CECECE0402020202049B538AA3CECECECECE9C93858C8D9487899D0402020202
                      048D9091929A9ECE54958F8B8B8B8B8B8D8E860402020202048B8B8B8B8B8B8B
                      8B8B8B8B8B8B8B8B8B8B8B040202020204040404040404040404040404040404
                      0404040402020202020202020202020202020202020202020202020202020202
                      02020202020202020202020202020202020202020202}
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 2
                    OnClick = btnCarregarImagemClick
                  end
                end
              end
            end
          end
        end
      end
      object tsAuditoria: TTabSheet
        Caption = 'Auditoria'
        ImageIndex = 4
        object pnlAuditoria: TPanel
          Left = 0
          Top = 0
          Width = 994
          Height = 319
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object pnlLegenda: TPanel
            Left = 5
            Top = 258
            Width = 984
            Height = 56
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentBackground = False
            ParentFont = False
            TabOrder = 0
            object grpLegenda: TGroupBox
              Left = 5
              Top = 2
              Width = 974
              Height = 49
              Align = alClient
              Caption = '| Legenda |'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBackground = False
              ParentColor = False
              ParentFont = False
              TabOrder = 0
              object img7: TImage
                Left = 543
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000005
                  5E49444154484B8D54694C545714BE4D7F1A6BEB124559ECC832304001710690
                  1191196618A12A830255441150700B5111A996C6D8A676494CEC8F26FEE80F6C
                  D3D6A54D63A2696A6D1B695D4AED0FD3466B9B26CACC9B61DE1B76B79E777ACE
                  9B79F8404CFAE3DC7BEE79E77EDF59EE3BE29010BAE47708E123B94B7A8E6E7F
                  E3C9F70967A39D7592E99D427C47F7FF215B79D42644574459B14F88919ECD5E
                  BC5CB70AF70AF190EC39FC8D0178D7453F1BEDA4CFA0FBF7BECC32616F850DF7
                  0BF12FD9EA75021B835F69A8C2B193EFE1E8C747B0E7350FB6093146DFF2FE07
                  C1EC76216E9FCE588823FBAA70A4DD0BBF555899E411F97805A5F467CFFA0A1C
                  EB7E47558E7742F858073C3A7148BD546E47FA769F9C34125D382AC33E877C7E
                  3F9918838F0E5683BC6325845A5CEAE06E0FF4BA33F97E401C10E2FA371E3B8E
                  9EE882C163ED38F4411B0E1DDD058F3FDC8B174B6D1A0981E54D91C1EC08F87C
                  7CD0E105B9D58DC1162706B63A406971E02FA5E97CD7C7CEB15473E582C386F0
                  5127816FC781B75B413EDC8C63EFEFC48B4E2BEE8994CB6620984165B9757251
                  0CDE6FAFC450AB0B02CD4E941A8B516929811B2E0B9748255F979E6E0C8104CF
                  2E49C587C7DA20F466A32A773540FFC18D30F2D616F5A78A7C6EFC63F25D42BE
                  D3B8A1A7D3E2F041FB6A086C2D05A9A95895B61441B8A518AE14A7704040BE4E
                  2EA3966E343213A5143C936BC6D1A39441E7060C1DA8C5E0FE1A18EEACC5CBA5
                  394C3248E07F9DB1C4E3C02E0F04B73A506A5A8E01066F2EC29E6549484F1509
                  B84CCFD648C0FB2226399B9D8463471AB07FDF3A94F75482D2B69A5E48255EB2
                  A7E1A7D4D0819D6518685A01810602DF6447B9A910AE16256BE00785F01831B5
                  8585D389EA268A32783E2F1587F75781B27B952AEF2C87D0F6325076B821BCA3
                  540D342E077FC33255DA940FA18602E8758C97A5CC80A3614ECE40D713B81CE7
                  ADC938DC56C14F0F03CD25D4C44839A4CD85E8ABCF83D0A63CEC2D4E420A0808
                  CC39054E646199CC4C7B1C91F8BECA8C47A5D50191A8ED206D2C507D755608D4
                  59D5AB852695C0C7C8D735E9EEB83E816D923E8D9EE29D4F4C7350D9568C52FD
                  52F46DB4A16F432E48358BB1BF361BBECD8AE1C60F91FFE267E14C3818747EE7
                  F74E99635069A292D4E7A3AF6E094AB5B928556781B42E13A5AA7450AA33F087
                  6C8DE401DD7B6A763D8B409B2DA752E6A2D268477F9D0D7CEB197C3106ABB351
                  AE790524AF05A5351690569931B4260DBFCF98A7FF8C13669746C00B4BB476DA
                  6CE98E9F8943AD45E0DF60055F4D8E2AADCB06B9360BAE15C4AB671367A242D1
                  4BAFA6A87D1E33F8CA9221546E512F24CD796A764DEE81365BBA1366E140D352
                  F051C452750E523980A2C65F0BE39132BB4FE5089C4B9E8DFD1569D0E736639F
                  C38C771D44E2B1E0F9C40809016BB38B4974026DB674C7BF84038D055C0E90D6
                  66A17F6D3A2AD5997063690283AB74B18C2ECDA797237FFD3265B2D2827D4E22
                  284906DE998433E1974598368D8096E9DCD0CF897D784B3E35301BA4AA0CD55F
                  6981704D065CB3C58ECF16BEC06993C45026C1CF16BC80F2CA34B85792A23209
                  0B91A83F5AE6E9B32B57D0EF7DF534B12AFCFCE875F8BDE92C105E9B813FE72E
                  98305BF4B4A3BB89467DF08BD8173512CE40CF26E84EC54BA973B95C7D82C6EA
                  E84D473286A889814A0BB284A98957A2E0C6D9328980776D769D229270F99372
                  49AE54BCB36C91D60F76DCF63A01DD7226AAB2D7023295A6372F6ECAD9C2A29F
                  0D766D76714F026E33F85D66F5EFE589EAE1E79FE3E00E6BD190D2C1247F142D
                  C4EBD6586EE894B3C57836DA494F2092C173A65978DB6ED2C009EF5D0EC2E8B4
                  9B521AA6BAF693EE36D8C77D8C67A33DAAC7D1DD9B54F23005DC15B10BF11F91
                  934C77AC70338C0000000049454E44AE426082}
                Proportional = True
              end
              object img1: TImage
                Left = 450
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000004724944
                  4154484BAD956D489B5714C763DDC6DAAD1FC6BE6DB0D22FDB3E6CEBCAC65E60
                  305A288C313618135A56C6B06CA55B5BC13A371553ADE25BCABA56C42AD619E2
                  2ACE051BC90B9884C4A091BCE02C51AC62A54B89254A62481E929084E7BF73EE
                  D3A8A969BB412FFCD0E7E6DEF3BFF73CE7FC1F158027429B3383EDE4E7772CFC
                  BFD49AA582C079DA09FEBDE8A6FF42992E82F2A128CEDD88A1C99616013970AB
                  43A1C59EA665DB04CE8FC7D03D9344974FC225B7840E57024DF638AAC636F0DD
                  7014C70723383A1041993682AFEE738C444EFD19458D29210236DB32B8389945
                  8B23552870C52B219095B1480FB788791998CB81E68099940CEB7A16DAC534D4
                  CE048ED3A93FBFB6BEC931ED3A2A4637D03691C6D0620E9E3804973D892D01FB
                  5A5604E780DB61118605F977C61DCFA1672E85C64949D0359B8479350B7F72EB
                  704C0B1D8686226008668A0A3CC876B165222FCAF3B39491BF5374FA842CA8B5
                  D035F202BD748A62023769136FCC6FE653F2DC12E18FC5E08EAE618E0E3A4BB1
                  98E9480ED65585337F45B7049A1D0911201FC47B3F8FD3316283D2426B272332
                  BC11C0150EE313FD977841F3229E6DD98DF7063F8661C58BD30E35C683518C2C
                  405020C095E2B827638A82B8D66438C3B278B68714AC7765D882802F9CC5C181
                  0FA13AA782AA9AA853D8DDBA07FBBB5F85ED761ABD9E9CA04080D1DDCC882096
                  1519E6DB324CCB328C4B32C616658C2E90F00A50E9D04055A3C2BBDA0FF08DA5
                  1CAF74ED4389BA4488BCD67300C6F91C3AA83C991D021AA784B15B32F4F4C646
                  02390CCF6E717D06189B4FE1A52BFB7162FC7BDE2886DADDB4798B37FADEC7A0
                  5F46BD4912D0107137057E198B43EBA37A27FA3D59F47932E8716770752A8DAB
                  6E4033E9C3D7E672DE2846FFBC0ECFB7ED456943A91078FBDA6174B964D1D90C
                  8D4201BED2456712BF4DA4F0AB33058D2389767B12AD3609CDD6143ADD414492
                  C25FC4084B514CAD7A29AD4EE8970DD005A6516F4EE0F44874333DCCA600536B
                  8AA3C19280DA1C471DFDCFB7AA36C450A99748E82E0E0D1DC1E1E123F86CF40B
                  7C6B398960E21E6D534697DF802A43083F92753C54A0421F4525B53DFFE585A7
                  C883D806D8573AFD019436EEA25C52CEE945FF603F838C4CCD42A366AA1E077A
                  3F85DA9479B4005F8F179CBC1E41B57103FD8124B8CB6F50055D9EF1E0E9A667
                  94B26CD983912503C2C975118C85AB267AD06891C5F32305F8D46C7EEE3895E6
                  0655D0520ADD3EA0CE398E5D0D4A49969C2FA1A04FE1B9F6BDA21FDE1A780777
                  72590CCC650A823305024CDE36D845CDA10C061752E8A332ADB00EE2F59E8378
                  B3EF23A534294D9CAE973BF7C1180AE00EED19260F79AC00BB25BB221B962994
                  856E214DDF08F27AD72C3A2682B844FD52A657E3D01F4771C27201C67FC2C262
                  BC6431176CF1C70B70CED91D951B2802ECEDFC11F9C920E1AC3E46250CFCEE07
                  F4745523753FAF6B9D48EC08CE143CE4E12F1B0B312CC0EFA4D1C60D44154655
                  C556CC7EAF99A21E71C445E5150BCEEC98C8C3D5F4B33106FE94D65962A82643
                  E4D37320167958C007293AF9E480EA5F0FFE04BC0B9E32850000000049454E44
                  AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object img2: TImage
                Left = 267
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000001874944
                  4154484B63F8FFFF3F4D3156416A62AC82D8307B0CF37F648C2E8F0B631544C7
                  50035100B196601544C7300B0A6E39FC2FBEEBF8BFFCA1336D2CC8BF69FF3FFB
                  862DED2C48BF6CF53FE1821918D3C482983326FFC34E1A80314D2C083EA6FBDF
                  F7901618936501481336CC1A0BB1C063AFC67FC75D2A600C12C3A616844166C1
                  308AE18480DD56A5FFE61BE4FE1BAE91828A6007C8966058907DDDE67FD279F3
                  FF51A78CFF071DD5FDEF7D40EBBFF32ED5FF365B15FF9BAE97F9AFBF4AE2BFC6
                  12D1FF4A0B04FFCBCEE1FF2F319DE7BFD0248EFF7C7D6CFF797B58FFF3F6B1E2
                  B720E5B2C5FFA83340C38F030D3FA8F9DF65AFEA7FEB6D0AFF8DD7C8FCD7592E
                  F15F6DB1C87F857902FFA5E7F0FE179BCEF55F7012FB7FDE7EA0C148982C0BB4
                  978BFD575928FC5F6E2EC4D5245B00C220096C1816C9B273F9FE8BCFE0066392
                  23191F865920360DE2621046370817C62A888E6116F04F0046249660C087B10A
                  A263D6182620F51F9C42686201CBA805C4609081C8185D1E17C62A484D8C5590
                  7AF83F030027A00FF2BDC595610000000049454E44AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object img3: TImage
                Left = 358
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B1200000B1201D2DD7EFC0000001C74455874536F66747761
                  72650041646F62652046697265776F726B732043533571B5E336000004614944
                  4154484BAD926B4C93571CC65F371797CD99ED83CBE2967D58B20FCB966D9971
                  B86C9F5C9625CB800D95A1388DE0C6B88E4BC18ECAB55C5AB90E689902AE500C
                  43E4520908589C290A58B002A21605A6146A814AB9B4B4E5B267E7BC2F360255
                  59C2499E2F27E7FC7EFFF3BC2F03605DD3B9F35D34BCB9C5B1C32496DEC1FF4D
                  54422D92131B086139FCDAE7EF61F17830C676BF8FB35B5F607799CCCA41FC4B
                  8FAE71F5DD1D65056957A69649AE176EC035976DB0057C05EDD76F43B5FD459C
                  DEF21C27B0CD2DD2836B5A5DBD23AC20BDC584A0A619FC742417FDE50C2C2A06
                  4D5F6EC4F017AFA1FDD3CD507DB209675F7F7EED820572C44E9EDAD1CD09322E
                  9B7058D2061FDF74E86BC9233A19F4CB19283EDE00C55B1B59F8498601935171
                  0736FBC212C6F99A2770B37D1133F340AB46C70AC27E57422028834CD685E6BC
                  ADAC80C6D8C849289C2C86492FBB0DEB53040B646A0A375916304ED23D3001BF
                  5F0B59B852694255D510C2FD43D05DBC09262527E83EC5C16998E3F29E270A68
                  2D16529F697601A3D3F3D099E65051A75E824FB2F0E2E25EE4E6B6C1DFFF0F84
                  FA1E40988F3BBDCAC26918B14CE3544027B790D2E9E42C7C9283D3CEEBEA1EA0
                  BA5AE7802727372234B4186E6E51F4AA034EC3880AD5B0DA48B98F2D077CC5E4
                  1CDCE01CEE1E49AF2E83D33029275A9709D85A087C92C0C7A6E7304C26576B0D
                  2CBCBE7E143535C32829B90589E42A52532F202CAC04DF79F0E1EE1942AFAF16
                  244B550E81B3C9293C2030EF89705ACBBEE0787CBF2F8222560B843917590161
                  63768EEB9C4E4E3BBF3B6675C0158A11C8E5B71DF0F070395CDD22F143800007
                  7829F03C748C109C0812339B609E9D838D8CFF782D03463BB252FC2114D6AC82
                  F378651C3CF018BC2392E01B9F87C381E984E744109F568F89691BA66C8BDCE4
                  263B0BBF396206CFFB0D4445C9515AAA8554AA8648A4C4D1A315D8B337165E41
                  B138C817E3E7949308955623885F44784E04B1A2733098AC30926A8649E7147E
                  EBC12C8A8A3250C07B197181DF90FFFE0C0BE7F339F8FEE038F8C4642128A314
                  7CD905086B34881456109E13418CB0123AA3057AF251071F12B8C18ACEFB93F8
                  C5EB4328925E4265C22B10057E84FDAEBBE0E1E68D1F4393E027942242528998
                  B216881AB5C856E9109DAA203C270241FC190C8C5A70CF348FBE713BBA746614
                  2B2EC27FEF3BA84EDC8CCC805711ECB90DBE47F6C02F361B21693244179D87B0
                  AA03E9CDFDC869334072750C02712DE1391144C79543AB37B3F01EBD15AD8326
                  B87B78C265C70E7CBBEB031C3AE88A30710178D9A5882E3887C4BF5A20AEEF45
                  966A88054B3B1EB279AAA04737831B061B3A86CCB8D467C4672E3BE1B6DB0B82
                  1C39124E29907C5A0971753B32CEF722934E7D450F897A9C05E7774E3C5BA0B9
                  370D0D99BEEDBE19CDDA0954750E41F6F74DE4375C87B4F106F22FF523FFB20E
                  92A53A1E811FE59982F6C169A87556A8FEB1A0A96F0A8A5E23CA3506C8D57AFC
                  A936A0B0631C27086425784D82DF884098403EDA3A64259C66D5C6FA06CC7F95
                  B7F1D04CBC4B7A0000000049454E44AE426082}
                Proportional = True
                Stretch = True
                Transparent = True
              end
              object lbl5: TLabel
                Left = 251
                Top = 33
                Width = 51
                Height = 13
                Caption = 'INCLUS'#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 337
                Top = 33
                Width = 60
                Height = 13
                Caption = 'ALTERA'#199#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl3: TLabel
                Left = 433
                Top = 33
                Width = 52
                Height = 13
                Caption = 'EXCLUS'#195'O'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl4: TLabel
                Left = 512
                Top = 33
                Width = 81
                Height = 13
                Caption = 'CANCELAMENTO'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
            end
          end
          object cxGrid1: TcxGrid
            Left = 5
            Top = 5
            Width = 984
            Height = 253
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdbtblvw1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'AUD_SEQUENCIA'
                  Column = cxgrdbclmnCadastroDBTableView1AUD_ACAO
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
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
              object cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_ACAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMAuditoria.ilAuditoria
                Properties.Items = <
                  item
                    Description = 'INCLUS'#195'O'
                    ImageIndex = 0
                    Value = 'I'
                  end
                  item
                    Description = 'ALTERA'#199#195'O'
                    ImageIndex = 1
                    Value = 'A'
                  end
                  item
                    Description = 'EXCLUS'#195'O'
                    ImageIndex = 2
                    Value = 'E'
                  end
                  item
                    Description = 'CANCELAMENTO'
                    ImageIndex = 3
                    Value = 'C'
                  end>
                Properties.ShowDescriptions = False
                Width = 45
              end
              object cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_DT_LANCAMENTO'
                Width = 135
              end
              object cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_TABELA_DESC'
                Width = 213
              end
              object cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_DESC_REGISTRO'
                Width = 295
              end
              object cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'AUD_USUARIO'
                Width = 82
              end
              object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'USU_NOME'
                Width = 320
              end
            end
            object cxgrdbtblvwAuditoria: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMAuditoria.dsAUDITORIA_REGISTRO_ITEM
              DataController.DetailKeyFieldNames = 'AUDI_AUDITORIA'
              DataController.KeyFieldNames = 'AUDI_AUDITORIA'
              DataController.MasterKeyFieldNames = 'AUD_SEQUENCIA'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.GroupByBox = False
              Styles.Content = cxstylCor2
              Styles.ContentEven = cxstylCor1
              OnColumnHeaderClick = cxgrdbtblvwAuditoriaColumnHeaderClick
              object cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_CAMPO_DESC'
                Width = 200
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_ANTIGO'
                Width = 235
              end
              object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn
                DataBinding.FieldName = 'AUDI_VALOR_NOVO'
                Width = 235
              end
            end
            object cxGridLevel2: TcxGridLevel
              GridView = cxgrdbtblvw1
              object cxgrdlvlCadastroLevel2: TcxGridLevel
                GridView = cxgrdbtblvwAuditoria
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 536
    Top = 416
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 472
    Top = 328
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 658
    Top = 444
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 14079702
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
    end
  end
  object dlgPictureProduto: TOpenPictureDialog
    Filter = 
      'All (*.png;*.jpg;*.jpeg;*.gif;*.tif;*.tiff;*.gif;*.png;*.jpg;*.j' +
      'peg;*.bmp;*.tif;*.tiff;*.ico;*.emf;*.wmf)|*.png;*.jpg;*.jpeg;*.g' +
      'if;*.tif;*.tiff;*.gif;*.png;*.jpg;*.jpeg;*.bmp;*.tif;*.tiff;*.ic' +
      'o;*.emf;*.wmf|PNG graphics from DevExpress (*.png)|*.png|JPEG gr' +
      'aphics from DevExpress (*.jpg)|*.jpg|JPEG graphics from DevExpre' +
      'ss (*.jpeg)|*.jpeg|GIF graphics from DevExpress (*.gif)|*.gif|TI' +
      'FF graphics from DevExpress (*.tif)|*.tif|TIFF graphics from Dev' +
      'Express (*.tiff)|*.tiff|GIF Image (*.gif)|*.gif|Portable Network' +
      ' Graphics (*.png)|*.png|JPEG Image File (*.jpg)|*.jpg|JPEG Image' +
      ' File (*.jpeg)|*.jpeg|Bitmaps (*.bmp)|*.bmp|TIFF Images (*.tif)|' +
      '*.tif|TIFF Images (*.tiff)|*.tiff|Icons (*.ico)|*.ico|Enhanced M' +
      'etafiles (*.emf)|*.emf|Metafiles (*.wmf)|*.wmf'
    Left = 582
    Top = 322
  end
  object pmOpcoes: TPopupMenu
    Left = 760
    Top = 432
    object ImprimirDados: TMenuItem
      Caption = 'Imprimir Relat'#243'rio'
      ImageIndex = 3
    end
    object Exportar1: TMenuItem
      Caption = 'Exportar'
      ImageIndex = 4
      object ExportarrExcel: TMenuItem
        Bitmap.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0002000000090000000E0000000F000000100000001000000011000000110000
          00110000001200000012000000110000000C0000000300000000000000000000
          00087B5043C0AB705CFFAB6F5AFFAB705CFFAA6F5BFFAA6E59FFA96F5AFFAA6D
          59FFAA6C59FFAA6C59FFA96C58FF794D3FC30000000B00000000000000000000
          000CAD735FFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1
          EDFFF8F1ECFFF8F0EBFFF8F0EAFFD5B6ADFF00000011000000003E5803AD5D81
          05FF5C8004FF5B7F04FF5A7E03FF5A7D03FF587C02FF577B02FF567902FF5679
          01FF557800FF537700FF547700FF537600FF537600FF385000AD5E8306FFFAF6
          F6FF5D8105FFF9F5F3FF5C7F04FFF8F2F1FFF7F2EFFFA7B678FFF7EFEDFFF6EE
          EBFFA6B476FF557801FFF4ECE7FF547700FFF3EAE5FF537600FF5F8406FFFBF7
          F6FF5D8205FFF9F5F4FF5C8004FFF8F4F2FF5A7E03FF597D03FF587C02FFA8B6
          78FFF6EEEBFF567901FFF5EDE8FF537700FFF4EBE6FF537600FF618507FFADBE
          7FFFFBF7F6FFACBD7DFF5B8104FFF9F5F2FF5B7F04FF5A7E03FFA9B879FFF6F1
          EEFF597B03FF557A01FFA6B376FFF5EDE8FFA4B274FF547700FF608606FFFCF8
          F8FF5F8406FFFBF7F6FF5F8206FFFAF5F3FF5C8004FF5B7F04FFF8F3F0FF5A7D
          03FF587C02FF577A02FFF6EEEAFF547801FFF4ECE8FF537700FF618607FFFBFA
          F9FF618507FFFAF8F7FF5D8306FFFAF7F5FF5D8105FF5D8005FFAAB97BFFF8F2
          F0FFF7F2EFFF597C02FFF6EFECFF557A01FFF5EDE9FF557801FF425B05AD6186
          07FF608507FF5F8506FF5F8406FF5E8306FF5E8305FF5D8105FF5D8005FF5B7F
          04FF5A7E03FF577C03FF567B02FF577B02FF567A01FF3A5201AD000000000000
          0006C18F7FFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5
          F0FFFAF4EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B00000000000000000000
          0006C49382FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4
          F2FFFBF5F1FFFBF5F0FFFDFBF9FFBF8C7BFF0000000B00000000000000000000
          0005C79985FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6
          F4FFFCF6F3FFFCF6F2FFFDFCFAFFC28F7FFF0000000A00000000000000000000
          0004C99A89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFE
          FDFFFEFEFDFFFEFDFDFFFEFDFDFFC49382FF0000000800000000000000000000
          0002977567C0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A
          88FFC99987FFC79887FFC89886FF927163C20000000500000000000000000000
          0001000000020000000300000004000000040000000500000005000000050000
          0006000000060000000600000006000000050000000100000000}
        Caption = 'Exportar Excel'
        ImageIndex = 0
      end
      object ExportarTexto1: TMenuItem
        Bitmap.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          00090000000E0000000F00000010000000100000001100000011000000110000
          001200000012000000110000000C000000030000000000000000000000087B50
          43C0AB705CFFAB6F5AFFAB705CFFAA6F5BFFAA6E59FFA96F5AFFAA6D59FFAA6C
          59FFAA6C59FFA96C58FF794D3FC30000000B00000000000000000000000CAD73
          5FFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1EDFFF8F1
          ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000000000000000000CB077
          62FFFDFBFAFF736962FF665C55FF645951FF60574FFF5E544CFF5C5149FF594E
          47FF564C44FF554B42FF53473FFF50463DFF4F443BFF4D423AFF0000000BB079
          66FFFDFBFBFF756B64FF675D56FFFAF7F6FF635851FF5F554EFFF9F4F2FF5B50
          48FFF7F1EFFF564C44FF544841FFF7EEECFF50453DFF4F443BFF0000000AB37C
          69FFFEFCFBFF766E66FF695F57FFFAF7F6FF645951FF61574FFFF8F5F3FF5D51
          4BFFF7F3F0FF574D45FF554B42FFF6EFEDFF51463FFF4F453BFF00000009B67F
          6CFFFEFDFCFF797169FF6A6058FFFAF8F7FF655C54FF635950FF928984FFF8F4
          F2FF8E857FFF594F47FF564C44FFF7EFEEFF53473FFF50453DFF00000009B983
          71FFFEFDFCFF7B736CFF6C615BFFFBF9F7FF665D55FF655B53FFF9F6F5FF5F55
          4DFFF9F3F2FF5B5048FF584E46FFF7F0EEFF544840FF51473FFF00000008BC88
          77FFFEFEFDFF7E746DFFFBF9F8FFFBF9F8FFFAF8F7FF665C55FFF9F7F5FF6156
          4FFFF9F5F3FF5C5149FFF8F2EFFFF7F1EFFFF7F0EDFF534840FF00000007BF8C
          7AFFFEFEFDFF7F7570FF7D746CFF7A706AFF766E66FF746A63FF706760FF6E63
          5BFF6A6058FF665C54FF635850FF60554EFF5C524BFF5A4F47FF00000006C18F
          7FFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
          EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B000000000000000000000006C493
          82FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
          F1FFFBF5F0FFFDFBF9FFBF8C7BFF0000000B000000000000000000000005C799
          85FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
          F3FFFCF6F2FFFDFCFAFFC28F7FFF0000000A000000000000000000000004C99A
          89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFEFDFFFEFE
          FDFFFEFDFDFFFEFDFDFFC49382FF000000080000000000000000000000029775
          67C0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A88FFC999
          87FFC79887FFC89886FF927163C2000000050000000000000000000000010000
          0002000000030000000400000004000000050000000500000005000000060000
          0006000000060000000600000005000000010000000000000000}
        Caption = 'Exportar Texto'
        ImageIndex = 2
      end
      object ExportarHTML: TMenuItem
        Bitmap.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          00090000000E0000000F00000010000000100000001100000011000000110000
          001200000012000000110000000C000000030000000000000000000000087B50
          43C0AB705CFFAB6F5AFFAB705CFFAA6F5BFFAA6E59FFA96F5AFFAA6D59FFAA6C
          59FFAA6C59FFA96C58FF794D3FC30000000B00000000000000000000000CAD73
          5FFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1EDFFF8F1
          ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000000000000000000CB077
          62FFFDFBFAFFD0A27DFFBD7D49FFBB7B47FFB87943FFB67741FFB4753FFFB274
          3DFFAF7239FFAE7037FFAD6F35FFAB6E33FFA96C32FF714920AD0000000BB079
          66FFFDFBFBFFC07F4CFFFAF6F6FFBC7C47FFF9F5F3FFB77942FFB57741FFF7F2
          EFFFB1743CFFAF7239FFF6EEEBFFAC6F35FFF4EDE9FFA86C30FF0000000AB37C
          69FFFEFCFBFFC0804DFFFBF7F6FFBE7D49FFF9F5F4FFB97B44FFB77942FFF8F2
          F0FFB2743DFFB0733CFFF6F0ECFFAD7036FFF5EEEAFFA96D32FF00000009B67F
          6CFFFEFDFCFFC1814EFFFBF8F7FFFBF7F6FFFAF6F5FFBA7B47FFB87A43FFF9F4
          F1FFB4753FFFB2733CFFF6F1EEFFAD7037FFF6EEEAFFAB6E33FF00000009B983
          71FFFEFDFCFFC28150FFFCF8F8FFC0804BFFFBF7F6FFBC7C48FFBA7B46FFF9F4
          F3FFB57640FFB3753FFFF7F1EFFFF7F0EDFFF6F0ECFFAB6F35FF00000008BC88
          77FFFEFEFDFFC38251FFFBFAF9FFC1804CFFFAF8F7FFBD7E49FFFAF7F5FFFAF5
          F4FFF9F4F2FFB5763FFFF8F2F0FFC79C74FFF6F0EDFFAD6F35FF00000007BF8C
          7AFFFEFEFDFFD5A885FFC28250FFC1814EFFC0804CFFBF7E4AFFBC7D49FFBA7B
          46FFB87A43FFB67741FFB3753FFFB1743CFFAF723AFF754D25AD00000006C18F
          7FFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
          EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B000000000000000000000006C493
          82FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
          F1FFFBF5F0FFFDFBF9FFBF8C7BFF0000000B000000000000000000000005C799
          85FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
          F3FFFCF6F2FFFDFCFAFFC28F7FFF0000000A000000000000000000000004C99A
          89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFEFDFFFEFE
          FDFFFEFDFDFFFEFDFDFFC49382FF000000080000000000000000000000029775
          67C0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A88FFC999
          87FFC79887FFC89886FF927163C2000000050000000000000000000000010000
          0002000000030000000400000004000000050000000500000005000000060000
          0006000000060000000600000005000000010000000000000000}
        Caption = 'Exportar HTML'
        ImageIndex = 1
      end
    end
    object SalvarGrade1: TMenuItem
      Caption = 'Salvar Grade'
      ImageIndex = 9
    end
    object RestaurarGradeDefault1: TMenuItem
      Caption = 'Resetar Grade'
      ImageIndex = 10
    end
  end
  object ilOpcoes: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 24118072
    ImageInfo = <
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0002000000090000000E0000000F000000100000001000000011000000110000
          00110000001200000012000000110000000C0000000300000000000000000000
          00085C3C32C0AB6F5BFFAB6E59FFAB6F5BFFAA6E5AFFAA6D58FFA96E59FFAA6C
          58FFAA6B58FFAA6B58FFA96B57FF5C3A2FC30000000B00000000000000000000
          000CAD725EFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1
          EDFFF8F1ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000293B02AD5C81
          04FF5B8003FF5A7E03FF597D02FF597C02FF577B01FF567A01FF557801FF5578
          00FF547700FF527600FF537600FF527500FF527500FF253600AD5D8305FFFAF6
          F6FF5C8104FFF9F5F3FF5B7E03FFF8F2F1FFF7F2EFFFA7B677FFF7EFEDFFF6EE
          EBFFA6B475FF547700FFF4ECE7FF537600FFF3EAE5FF527500FF5E8405FFFBF7
          F6FF5C8204FFF9F5F4FF5B8003FFF8F4F2FF597D02FF587C02FF577B01FFA8B6
          77FFF6EEEBFF557800FFF5EDE8FF527600FFF4EBE6FF527500FF608506FFADBE
          7EFFFBF7F6FFACBD7CFF5A8103FFF9F5F2FF5A7E03FF597D02FFA9B878FFF6F1
          EEFF587A02FF547900FFA6B375FFF5EDE8FFA4B273FF537600FF5F8605FFFCF8
          F8FF5E8405FFFBF7F6FF5E8205FFFAF5F3FF5B8003FF5A7E03FFF8F3F0FF597C
          02FF577B01FF567901FFF6EEEAFF537700FFF4ECE8FF527600FF608606FFFBFA
          F9FF608506FFFAF8F7FF5C8305FFFAF7F5FF5C8104FF5C8004FFAAB97AFFF8F2
          F0FFF7F2EFFF587B01FFF6EFECFF547900FFF5EDE9FF547700FF2C3D03AD6086
          06FF5F8506FF5E8505FF5E8405FF5D8305FF5D8304FF5C8104FF5C8004FF5A7E
          03FF597D02FF567B02FF557A01FF567A01FF557900FF273700AD000000000000
          0006C18F7EFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5
          F0FFFAF4EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B00000000000000000000
          0006C49382FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4
          F2FFFBF5F1FFFBF5F0FFFDFBF9FFBF8C7AFF0000000B00000000000000000000
          0005C79985FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6
          F4FFFCF6F3FFFCF6F2FFFDFCFAFFC28F7EFF0000000A00000000000000000000
          0004C99A89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFE
          FDFFFEFEFDFFFEFDFDFFFEFDFDFFC49382FF0000000800000000000000000000
          000272574DC0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A
          88FFC99987FFC79887FFC89886FF6F554BC20000000500000000000000000000
          0001000000020000000300000004000000040000000500000005000000050000
          0006000000060000000600000006000000050000000100000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          00090000000E0000000F00000010000000100000001100000011000000110000
          001200000012000000110000000C000000030000000000000000000000085C3C
          32C0AB6F5BFFAB6E59FFAB6F5BFFAA6E5AFFAA6D58FFA96E59FFAA6C58FFAA6B
          58FFAA6B58FFA96B57FF5C3A2FC30000000B00000000000000000000000CAD72
          5EFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1EDFFF8F1
          ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000000000000000000CB076
          61FFFDFBFAFFD0A27CFFBD7C48FFBB7A46FFB87842FFB67640FFB4743EFFB273
          3CFFAF7138FFAE6F36FFAD6E34FFAB6D32FFA96B31FF4C3115AD0000000BB078
          65FFFDFBFBFFC07E4BFFFAF6F6FFBC7B46FFF9F5F3FFB77841FFB57640FFF7F2
          EFFFB1733BFFAF7138FFF6EEEBFFAC6E34FFF4EDE9FFA86B2FFF0000000AB37B
          68FFFEFCFBFFC0804CFFFBF7F6FFBE7C48FFF9F5F4FFB97A43FFB77841FFF8F2
          F0FFB2733CFFB0723BFFF6F0ECFFAD6F35FFF5EEEAFFA96C31FF00000009B67E
          6BFFFEFDFCFFC1814DFFFBF8F7FFFBF7F6FFFAF6F5FFBA7A46FFB87942FFF9F4
          F1FFB4743EFFB2723BFFF6F1EEFFAD6F36FFF6EEEAFFAB6D32FF00000009B983
          70FFFEFDFCFFC2814FFFFCF8F8FFC0804AFFFBF7F6FFBC7B47FFBA7A45FFF9F4
          F3FFB5753FFFB3743EFFF7F1EFFFF7F0EDFFF6F0ECFFAB6E34FF00000008BC88
          76FFFEFEFDFFC38250FFFBFAF9FFC1804BFFFAF8F7FFBD7D48FFFAF7F5FFFAF5
          F4FFF9F4F2FFB5753EFFF8F2F0FFC79C73FFF6F0EDFFAD6E34FF00000007BF8C
          79FFFEFEFDFFD5A885FFC2824FFFC1814DFFC0804BFFBF7D49FFBC7C48FFBA7A
          45FFB87942FFB67640FFB3743EFFB1733BFFAF7139FF4F3419AD00000006C18F
          7EFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
          EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B000000000000000000000006C493
          82FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
          F1FFFBF5F0FFFDFBF9FFBF8C7AFF0000000B000000000000000000000005C799
          85FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
          F3FFFCF6F2FFFDFCFAFFC28F7EFF0000000A000000000000000000000004C99A
          89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFEFDFFFEFE
          FDFFFEFDFDFFFEFDFDFFC49382FF000000080000000000000000000000027257
          4DC0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A88FFC999
          87FFC79887FFC89886FF6F554BC2000000050000000000000000000000010000
          0002000000030000000400000004000000050000000500000005000000060000
          0006000000060000000600000005000000010000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          00090000000E0000000F00000010000000100000001100000011000000110000
          001200000012000000110000000C000000030000000000000000000000085C3C
          32C0AB6F5BFFAB6E59FFAB6F5BFFAA6E5AFFAA6D58FFA96E59FFAA6C58FFAA6B
          58FFAA6B58FFA96B57FF5C3A2FC30000000B00000000000000000000000CAD72
          5EFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1EDFFF8F1
          ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000000000000000000CB076
          61FFFDFBFAFF726861FF655B54FF635850FF5F564EFF5D534BFF5B5048FF584D
          46FF554B43FF544A41FF52463EFF4F453CFF4E433AFF4C4139FF0000000BB078
          65FFFDFBFBFF746A63FF665C55FFFAF7F6FF625750FF5E544DFFF9F4F2FF5A4F
          47FFF7F1EFFF554B43FF534740FFF7EEECFF4F443CFF4E433AFF0000000AB37B
          68FFFEFCFBFF756D65FF685E56FFFAF7F6FF635850FF60564EFFF8F5F3FF5C50
          4AFFF7F3F0FF564C44FF544A41FFF6EFEDFF50453EFF4E443AFF00000009B67E
          6BFFFEFDFCFF787068FF695F57FFFAF8F7FF645B53FF62584FFF928984FFF8F4
          F2FF8E857EFF584E46FF554B43FFF7EFEEFF52463EFF4F443CFF00000009B983
          70FFFEFDFCFF7A726BFF6B605AFFFBF9F7FF655C54FF645A52FFF9F6F5FF5E54
          4CFFF9F3F2FF5A4F47FF574D45FFF7F0EEFF53473FFF50463EFF00000008BC88
          76FFFEFEFDFF7D736CFFFBF9F8FFFBF9F8FFFAF8F7FF655B54FFF9F7F5FF6055
          4EFFF9F5F3FF5B5048FFF8F2EFFFF7F1EFFFF7F0EDFF52473FFF00000007BF8C
          79FFFEFEFDFF7E746FFF7C736BFF796F69FF756D65FF736962FF6F665FFF6D62
          5AFF695F57FF655B53FF62574FFF5F544DFF5B514AFF594E46FF00000006C18F
          7EFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
          EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B000000000000000000000006C493
          82FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
          F1FFFBF5F0FFFDFBF9FFBF8C7AFF0000000B000000000000000000000005C799
          85FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
          F3FFFCF6F2FFFDFCFAFFC28F7EFF0000000A000000000000000000000004C99A
          89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFEFDFFFEFE
          FDFFFEFDFDFFFEFDFDFFC49382FF000000080000000000000000000000027257
          4DC0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A88FFC999
          87FFC79887FFC89886FF6F554BC2000000050000000000000000000000010000
          0002000000030000000400000004000000050000000500000005000000060000
          0006000000060000000600000005000000010000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          000000000000000000030000000C000000120000001400000014000000150000
          0015000000140000000D00000003000000000000000000000000000000000000
          00000000000000000009684A41C2BD8A77FFBE8A77FFBD8A77FFBD8977FFBD89
          77FFBE8977FF674B41C30000000B000000000000000000000000000000030000
          000E0000001500000021C08D7BFFF6EEE9FFF5EDE9FFF5EDE9FFF5ECE8FFF4EC
          E8FFF5ECE7FFBF8D7AFF00000026000000180000000F000000040000000C5E3D
          32C5A76D5AFF9F6654FFC2917EFFF7F0ECFFE2B47CFFE2B379FFE1B076FFE0AE
          71FFF6EEEAFFC2907EFF845444FF895746FF4B3026C70000000E00000011BB7D
          6AFFECD9CCFFE3CEBEFFC59483FFF9F2F0FFE4B984FFE3B781FFE3B47BFFE0B1
          75FFF7F0EDFFC59483FFE0CBBCFFEBD8CBFFB67662FF0000001400000010BE85
          70FFF1E5DAFFECDBD0FF794734FF794734FF794734FF794734FF794734FF7947
          34FF794734FF794734FFEBDBCFFFF1E2D8FFB97B68FF000000130000000EC28B
          77FFF5EEE7FFF2E7DDFFF2E7DEFFF3E7DEFFF2E5DEFFF3E5DEFFF2E7DDFFF2E7
          DDFFF2E7DEFFF2E7DDFFF2E5DEFFF5EDE6FFBC826DFF000000120000000CC793
          7EFFFAF4F1FFCDBEB8FF6E5347FF604236FF603F34FF5E3E33FF5D3E32FF5C3C
          31FF5C3C33FF694B43FFCABCB6FFF9F5F1FFC18874FF000000100000000ACC99
          86FFFDFAFAFF7C5F53FF734F42FF734E42FF734D42FF724D42FF724D41FF714C
          41FF714B40FF714B3FFF72574CFFFDFAFAFFC58F7BFF0000000E00000008CF9F
          8DFFFFFFFFFF79594BFF8E6859FFF9F4F1FFF0E6E0FFF0E5DFFFEFE5DEFFEFE5
          DEFFF6EFEBFF866152FF6F4E42FFFFFFFFFFCA9683FF0000000B00000005AD88
          79E9F5ECE8FF866555FF977161FFFAF6F4FFF2E8E3FFF1E8E1FFF1E7E2FFF1E7
          E1FFF8F2EEFF8E695AFF795A4BFFF5EAE6FFAA8272EA00000008000000020E0B
          094585695DCC947161FFA07A69FFFCF9F8FFF3EBE6FFF4EAE5FFF2EAE5FFF3EA
          E3FFF9F5F3FF977162FF876557FF86675BCE0E0B094800000003000000000000
          0001000000030000000AC89B89FFFDFBFAFFF5EDE8FFF4EDE8FFF5EDE7FFF5EC
          E7FFFBF7F6FFC59685FF00000011000000040000000200000000000000000000
          00000000000000000005CA9E8DFFFEFCFCFFF7F0ECFFF6EFEBFFF7EFEBFFF5EF
          EAFFFCFAF8FFC89A89FF00000009000000000000000000000000000000000000
          00000000000000000003CDA291FFFEFEFDFFFEFDFDFFFEFDFCFFFEFCFCFFFEFC
          FBFFFDFBFAFFCB9F8DFF00000007000000000000000000000000000000000000
          00000000000000000001735A51BFCFA493FFCEA493FFCEA493FFCEA492FFCDA3
          91FFCDA391FF735A50C100000004000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          000A0000000F0000001000000010000000100000001100000011000000110000
          001100000011000000100000000B000000030000000000000000000000093426
          21C15F443AFF634940FFB87C4DFFB97949FFB47343FFB06B3CFFA76335FFA763
          35FF573C35FF5A3D36FF2C1E19C20000000A00000000000000000000000D6E52
          46FF947768FF694E45FFD8B07AFFD7AE76FFD7AB73FFD6A96FFFD5A66CFFD4A5
          69FF5C4039FF674A40FF533830FF0000000E00000000000000000000000C7256
          49FF987C6DFF6F554AFFFFFFFFFFF6EFEAFFF6EFE9FFF6EEE9FFF5EEE9FFF6EE
          E8FF61463EFF705247FF563A32FF0000000F00000000000000000000000B775B
          4DFF9D8272FF755B4FFFFFFFFFFFF7F0EBFFF7F0EBFFF7EFEBFFF6EFEAFFF6EF
          EAFF674D43FF71544AFF583D34FF0000000E00000000000000000000000A7B5F
          4FFFA28776FF7A6053FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBFFF1F1
          F1FF89746DFF8A7168FF5E433AFF0000000C0000000000000000000000097E62
          53FFA78E7CFF977969FF967868FF957866FF84685BFF6F5447FF8F7A72FF0A66
          36FF285C3BFF81736AFF806B62FF0000000C0000000000000000000000088366
          56FFAB9382FF624940FF60463FFF5D453CFF5B433BFF5A423AFF766660FF0966
          36FF29AF7EFF0F6036FF5A6251FF000000160000000300000000000000078669
          58FFAF9788FF664D43FFF3EAE4FFE8D9CEFFE9DFD7FFE5DBD5FFD8CFC9FF0A69
          3AFF4DDCB2FF26C48DFF0B7645FF011C0E9C000000190000000500000006886C
          5BFFB39C8CFF6A5147FFF4ECE6FFEBE3DCFF46916AFF036A37FF036A37FF046A
          37FF39D7A5FF36D6A2FF31D3A0FF189965FF033D1FD50002013A000000058B6F
          5DFFB7A091FF6F554CFFF6EFEAFFEBE4DFFF157D4DFF84EDD1FF51E1B6FF4CDF
          B3FF47DDAFFF43DBACFF3ED9A9FF39D7A6FF31BE8EFF0E653CF6000000048E71
          5FFFBBA595FF74594FFFF7F1ECFFF1EEEBFF178251FFB8F7E7FFB4F5E6FFAFF4
          E4FF85EDD2FF51E1B7FF4CDFB3FF5CE2BBFF65D0AEFF157449F6000000024F40
          36BF8F7260FF785D53FF755C51FFAFA19CFF3A8962FF0C814CFF0C804CFF0C80
          4BFF95F1DAFF64E7C2FF83ECCFFF56B28FFF044929D200020132000000010000
          000200000003000000030000000300000005000000090000000C000000140C74
          46F2AEF6E5FF94E5CEFF329065FD012011910000000F00000003000000000000
          0000000000000000000000000000000000000000000000000000000000070E78
          49F287CBB3FF0E613BE60008044C000000060000000100000000000000000000
          0000000000000000000000000000000000000000000000000000000000050F7A
          4DF102321CAE0000001700000003000000010000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008424050084240500842405008424
          0500842405000000000000000000000000000000000000000000000000000000
          0000BD4C0000BD4C0000BD4C0000C24F000084240500FFC17900E58E4000D36E
          1A00842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008323040084240500842305008323
          0400842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008424050084240500842405008424
          0500842405000000000000000000000000000000000000000000000000000000
          0000BD4C0000BD4C0000BD4C0000BD4C000084240500FFC17900E58E4000D36E
          1A00842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008323040084240500842305008323
          0400842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008424050084240500842405008424
          0500842405000000000000000000000000000000000000000000000000000000
          0000BD4C0000BD4C0000BD4C0000BD4C000084240500FFC17900E58E4000D36E
          1A00842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008323040084240500842305008323
          0400842405000000000018640C001C620C000000000000000000842405008424
          0500842405008424050084240500000000000000000000000000000000000000
          000000000000000000001C650D001C660E00000000000000000084240500FFC1
          7900E58E4000D36E1A0084240500000000000000000000000000000000000000
          00001B670F001874160018781800187617001A6D12001C650D00832304008424
          0500842305008323040084240500000000000000000000000000000000000000
          00001B670F0019731600187E1C00187B1B001A6C11001C650D00000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000018791900187919000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000001B6910001B6910000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00DC1F0000C01F0000DC1F0000DFFF0000DC1F0000C01F0000DC1F0000DFFF
          0000DC1F0000C01F0000DC13000007F3000007C0000007C00000FFF30000FFF3
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009C3B0D009C3B0D009C3B0D009C3B
          0D009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC670100CC670100CC670100D06A00009C3B0D00FFCF9200EBA45A00DD88
          2E009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009B390B009C3B0D009C3A0D009B3A
          0C009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009C3B0D009C3B0D009C3B0D009C3B
          0D009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC670100CC670100CC670100CC6701009C3B0D00FFCF9200EBA45A00DD88
          2E009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009B390B009C3B0D009C3A0D009B3A
          0C009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009C3B0D009C3B0D009C3B0D009C3B
          0D009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC670100CC670100CC670100CC6701009C3B0D00FFCF9200EBA45A00DD88
          2E009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009B390B009C3B0D009C3A0D009B3A
          0C009C3B0D0000000000000000000000000000000000000000009C3B0D009C3B
          0D009C3B0D009C3B0D009C3B0D00000000000000000000000000000000000000
          0000000000000017DD000017DD00000000000017DD000017DD009C3B0D00FFCF
          9200EBA45A00DD882E009C3B0D00000000000000000000000000000000000000
          0000000000000017DD000017DD000017DD000017DD000017DD009B390B009C3B
          0D009C3A0D009B3A0C009C3B0D00000000000000000000000000000000000000
          000000000000000000000017DD000017DD000017DD0000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000017DD000017DD000017DD000017DD000017DD00000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000017DD000017DD00000000000017DD000017DD00}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00DC1F0000C01F0000DC1F0000DFFF0000DC1F0000C01F0000DC1F0000DFFF
          0000DC1F0000C01F0000DC1F000007E4000007E0000007F10000FFE00000FFE4
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF848484FF848484FF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF8484
          84FF848484FF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FFFFFF
          FFFF9D9D9DFFE6E6E6FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF9D9D
          9DFFE6E6E6FFFFFFFFFFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FFE6E6
          E6FFFFFFFFFF848484FF848484FF848484FF848484FF00000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFF5F5F5FA6A6A6ADD0505053300000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF6A6A6ADD050505330000000000000000000000000000
          00000000000000000000848484FF848484FF848484FF848484FF848484FF8484
          84FF828282FE848484FF05050533000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000B7818300B781
          8300B7818300B7818300B7818300B7818300B7818300B7818300B7818300B781
          8300B7818300B7818300B7818300000000000000000000000000B7818300FDEF
          D900F4E1C900E4CFB400D1BCA000CDB79800DAC09A00E4C59900E9C89600EDCB
          9600EECC9700F3D19900B7818300000000000000000000000000B4817600FEF3
          E300F8E7D30049464500373C3E0051606100AE9C8200BFA88900D0B48D00E4C3
          9300EDCB9600F3D19900B7818300000000000000000000000000B4817600FFF7
          EB00F9EBDA00B0A598001B617D00097CA80018556F0066625B00A7947900C5AC
          8600DCBD8D00EECD9500B7818300000000000000000000000000BA8E8500FFFC
          F400FAEFE400F2E5D6003872860029799A008D787F00956D6F00795953009D8B
          7300BAA38000D9BC8C00B47F8100000000000000000000000000BA8E8500FFFF
          FD00FBF4EC00FAEFE300A5B3B1007C707800E5A6A300C8929200A47272007657
          510095856C00AF997800A8777900000000000000000000000000CB9A8200FFFF
          FF00FEF9F500FBF3EC00F4EBDF0085787C00EEB7B500DAA6A600C38E8E009E6E
          6E0073564F0093836B00996E6F00000000000000000000000000CB9A8200FFFF
          FF00FFFEFD00FDF8F400FBF3EC00F0E4D900A3797800E9B5B500D9A5A500C48F
          8F009D6D6D00775952008F676900000000000000000000000000DCA88700FFFF
          FF00FFFFFF00FFFEFD00FEF9F400FBF3EB00E8D9CE009E747300E8B5B500D8A4
          A400C18D8D009D6C6C007D555600000000000000000000000000DCA88700FFFF
          FF00FFFFFF00FFFFFF00FFFEFD00FDF9F400FBF3EB00E0CFC500A1767600ECB9
          B900D6A2A200C68E8E00965F5D00585C60000000000000000000E3B18E00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFEFD00FDF8F300FDF6EC00DAC5BC00AC80
          8000F3BCBB00A3878C003392B30019ADCC0019ADCC0000000000E3B18E00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFEFC00FFFEF900E3CFC900AA7A
          7100B2787300469CBA000FCAF40000A4E600021EAA0000009900EDBD9200FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E4D4D200B885
          7A00DCA76A0010A5CF0004A8E6000936C900092CC3000318AE00EDBD9200FCF7
          F400FCF7F300FBF6F300FBF6F300FAF5F300F9F5F300F9F5F300E1D0CE00B885
          7A00CF9B860000000000077DCD004860F100204ADD000416AA00EDBD9200DCA8
          8700DCA88700DCA88700DCA88700DCA88700DCA88700DCA88700DCA88700B885
          7A000000000000000000000000003E4BDB00192DC40000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00FFFF00000007000000070000000700000007000000070000000700000007
          0000000700000007000000030000000100000000000000000000001000000039
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          200000000000000400000000000000000000000000000000000000000000C058
          5900A5787800CBBEBC00F1EDEB00E5E6E500A3575600A53F3F00000000000000
          0000000000000000000000000000000000000000000000000000C4716D00CD64
          6400A46868009D454400E5D9D800FEFEFE00A9585700A53F3F00B55C5D000000
          0000000000000000000000000000000000000000000000000000C4716D00CD64
          6400B57A7A009F555400B1A1A000F1EDEB0005720A0005720A00087F0F000572
          0A00000000000000000000000000000000000000000000000000C16F6B00C058
          5900C8717100CB807F00C3727200CA787800C16F6B00CD64640005720A000C99
          18000A91140005720A0000000000000000000000000000000000B7645E00D09C
          9A00EEDCDC00EEDCDC00EEDCDC00EED8D700EFE3E100D28E8D00AD4C4D000572
          0A000FA31B000A91140005720A00000000000000000000000000B7645E00E6CC
          CA00F3F8F700EAE9E900EAE9E900EAE9E900F2F6F500D28E8D00AD4C4D00B781
          830005720A0011A9200005720A00B7818300B7818300B7818300B7645E00E5C6
          C500E5E6E500DBD7D700DDD9D900DDD9D900EAE9E900D28E8D00AD4C4D00FAE7
          C60005720A001FB6350005720A00F3D29800F9DB9B00B7818300B7645E00E5C6
          C500EAE9E900E5E6E500E5E6E500E5E6E500EFE3E100D5918F0005720A000572
          0A0005720A0033C5520005720A0005720A0005720A00B781830000000000D2B6
          B500EAE9E900E5D9D800E5D9D800E5D9D800EAE9E900C285840005720A0034B3
          510053DB800046D16C002BBB45001EA5300005720A00B7818300000000000000
          00000000000000000000000000000000000000000000CAA39800FDF9F5000572
          0A0048CB700060ED940030B34B0005720A00F6DBAC00B7818300000000000000
          00000000000000000000000000000000000000000000D1A69300FEFEFE00FDF9
          F50005720A003CBB5D0005720A00F5DDC100FBE2BA00B7818300000000000000
          00000000000000000000000000000000000000000000E2B89800FEFEFE00FEFE
          FE00FDF9F50005720A00F9EAD900FDEDD500F4E6C700B7818300000000000000
          00000000000000000000000000000000000000000000E2B89800FEFEFE00FEFE
          FE00FEFEFE00FDF9F500FCF3E800B5837800B5837800B7818300000000000000
          00000000000000000000000000000000000000000000EBC39F00FEFEFE00FEFE
          FE00FEFEFE00FEFEFE00FAF7F400B5837800E8AA6100CD8C6200000000000000
          00000000000000000000000000000000000000000000F0C8A100FAF7F400FAF7
          F400FAF7F400FDF9F500F6F0EF00B5837800D59E7D0000000000000000000000
          00000000000000000000000000000000000000000000EBC39F00DDAE9400E0B3
          9600DCA88700DCA88700DCA88700B58378000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF0080FF0000007F0000003F0000000F00000007000000000000000000000000
          000080000000FE000000FE000000FE000000FE000000FE000000FE010000FE03
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000669A0000669A0000669A0000669A0000669A000066
          9A0000669A0000669A0000669A0000669A0000669A0000000000000000000000
          00000000000000669A002497BF0049E4FF0000BFFF0000BFFF0000BFFF0000BF
          FF0000BFFF0000BFFF0000BFFF0000BFFF00048CBF0000669A00A0502700954B
          2500B17C60001679A5006CDEEC002493BA00206D9500387B9D00387B9D00387B
          9D0000669A00166B9700206D95000388BB0008BCED000173A600AB4E2100FEF4
          E900FEF6EC001177A50094FBFC001E7BA600FEEBD600FEE9D200EEE1CD000066
          9A000BA3D3002679A200FEEBD4001378A60007CCFD000172A500AB4E2100FEF8
          F200FEF8F3001B7FAB0099FFFE002B91B6002F7DA3003E86A70000669A0045DD
          F80027BFE6001D749D002F7EA4000183B60005CEFF000175A900AB4E2100D682
          0000E6B36400477E8A003DA3C20099FFFE0081FFFE0081FFFE0085F8FE006CF0
          FE004FE0F8002EC2E6001BBCE60009CFFF00018FC20000669A00AB4E2100FEFE
          FE00FEFDFB00E6EEF0003F7B8C0000669A0000669A0000669A0098FFFE008DFB
          FE0066E1F20000669A0000669A0000669A00306B8A0000000000AB4E2100FEFE
          FE00FEFEFE00FEFEFD00E6B46600FEFAF600FEF8F100CEDBDD0000669A008FF5
          F80070D8E500267AA300FEEBD600FEE7CD00934F2C0000000000AB4E2100FEFE
          FE00FEFEFE00FEFEFE00D6820000FEFCF900FEF9F300FEF9F300EEEEE9000066
          9A0056BCD2002679A100FEE2C200FEDFBD008F48230000000000AB4E2100D682
          0000D6820000D6820000D6820000D6820000D6820000D7850600E6B46600E6B4
          660000669A00206A8300D6820000D68200008F48230000000000AB4E2100FEFE
          FE00FEFEFE00FEFEFE00D6820000FEFEFE00FEFEFE00FEFDFB00FEFAF500E6B4
          6600FEF7EF00FEEFDE00FEEBD600FEE7CD008E47220000000000AB4E2100E4E4
          E400E4E4E400E4E4E400D6820000E4E4E400E4E4E400E4E4E400E4E4E400D682
          0000E4E2E100E4E0DC00E4DED600E4DACF00944D290000000000AE5C2700AE61
          2200AD5F2000AD5F2000AD5F2000AD5F2000AD5F2000AD5F2000AD5F2100AF62
          2500AE612200AF622500AC602400AA6128008F48230000000000AE5C2700EE97
          3300EE973300EE973300EE973300EE973300EE973300EE973300EE973300EE97
          3300EE973300EE973300EE973300EE973300B95D19000000000000000000CB73
          1A00CC731A00CC731A00CC731A00CC731A00CC731A00CC731A00CC741A00CD75
          1B00CC731800CD751B00CA721A00C8721E000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00F0010000E000000000000000000000000000000000000000000100000001
          000000010000000100000001000000010000000100000001000080030000FFFF
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000070000
          000B0000000C0000000C0000000C0000000C0000000C0000000C0000000C0000
          000C0000000C0000000D0000000D0000000C0000000800000002614339BEB57D
          6BFFB47C6AFFB47B69FFB47B69FFB37A69FFB37A68FFB37A68FFB27967FFB279
          66FFB27866FFB17866FFB27765FFB17765FF5E3F36BF00000007B8816FFFFCF8
          F6FFFCF7F5FFFBF7F4FFFBF7F4FFFBF7F4FFFBF7F3FFFBF6F3FFFAF5F3FFFBF5
          F2FFFBF5F2FFFAF5F1FFFAF5F1FFFAF4F1FFB27867FF0000000BBA8572FFFCF9
          F7FFF8EFEAFFF8EFEAFFF8EFE9FFF8EFE9FFF7EFE9FFF8EFE9FFF7EEE8FFF7EE
          E7FFF7EEE7FFF7EDE7FFF7EDE6FFFBF6F2FFB47B69FF0000000BBC8876FFFDFB
          F9FFF9F1EDFF4E3C35FFF9F1EBFFF8F0EBFFF8F0EBFFF9F0EAFFF8F0EAFFF8EF
          EAFFF8EFEAFF4D3A33FFF7EFE9FFFBF7F5FFB67E6CFF0000000ABF8B79FFFDFB
          FAFFF9F3EFFF58453CFFC3B8B3FF503D36FFD9D0CBFF4F3D36FFC2B7B1FF4E3C
          35FFD9CEC9FF56433AFFF8F0EBFFFCF9F7FFB98270FF00000009C18F7DFFFEFC
          FCFFFAF4F1FF5A473DFFC7BCB6FF5A463DFFDCD3CDFF58453CFFC6BBB6FF5845
          3CFFDBD2CCFF58453BFFF9F1EDFFFDFAF8FFBB8674FF00000008C49482FFFEFD
          FDFFFBF6F3FF5C483EFFC8BEB9FF5B473DFFDDD4D0FF5B463DFFC8BCB7FF5A46
          3CFFDCD3CEFF59453CFFF9F3F0FFFDFBFAFFBD8A77FF00000008C69786FFFEFE
          FDFFFCF7F5FF5D493FFFC9BFBBFF5C493EFFDDD5D2FF5C483EFFC8BEB9FF5B48
          3EFFDDD5D0FF5B483DFFFAF4F1FFFEFCFBFFBF8D7BFF00000007C89B8AFFFFFE
          FEFFFCF8F7FF5E4B40FFCAC0BCFF5E4A40FFDED7D4FF5D4A3FFFCAC0BBFF5D49
          3FFFDDD6D2FF5D493FFFFBF7F4FFFEFDFCFFC39180FF00000006CB9E8DFFFFFF
          FEFFFCFAF9FFFDFAF9FFFCF9F8FFFDF9F7FFFCF9F8FFFCF9F7FFFCF9F7FFFDF8
          F7FFFCF8F6FFFCF8F6FFFCF8F6FFFEFEFDFFC59484FF00000006CDA191FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFFFE
          FEFFFFFEFEFFFFFEFEFFFFFEFEFFFFFEFEFFC89987FF00000005735A51BFCFA3
          93FFCEA393FFCEA292FFCDA292FFCDA191FFCDA090FFCDA08FFFCC9F8FFFCB9F
          8EFFCC9E8EFFCB9D8DFFCB9D8CFFCA9D8CFF71574DC000000003000000020000
          0003000000030000000300000003000000030000000300000003000000030000
          0003000000040000000400000004000000030000000200000001000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          20000000000000040000000000000000000000000000000000000000000C0000
          0007000000030000000A00000010000000050000000000000000000000000000
          0000000000030000000C000000100000000F00000008000000021115A0FF0304
          1F470000000B090C467B0C0F94FF000000100000000000000000000000000000
          00000000000A00632FFF00612EFF005929FF002611860000000912168AD40709
          4A8C0000001E0F1373BA090C66BA0000000D0000000000000000000000000000
          00000000000B00622EFF00190C5A001B0D5A005929FF000B052F12186696212A
          BDFF1F28BCFF161BACFF06083F79000000070000000000000000000000000000
          000000000009006934FF001B0D57001D0F5600602DFF0006031C0A0D3451171E
          AEFF05061A43161CAAFF02031633000000020000000000000000000000000000
          000000000007007B3FFF00783EFF007138FF00361B930000000800000009242D
          C1FF1A2083B5131997E10000000A000000000000000000000000000000000000
          000000000006007B3FFF0020105000211250007037FF00070418000000041D26
          89B0242EC1FF0E11619100000005000000000000000000000000000000000000
          000000000004008444FF0022124D001B0F3D00793EFF00100828000000021419
          546B212BC3FF070A314B00000002000000000000000000000000000000000000
          000000000002009653FF009351FF008A49FF0045238C000000030000000E0000
          00140000001700000013000000070000000200000000000000020000000B0000
          0014000000170000001800000019000000190000001300000005A86D49EEB576
          4FFFB5754FFFB5754DFF3220155C0000000600000000000000065837258CB26F
          49FFB16E48FFB06E47FFAF6D46FFB06C46FFAF6B45FF00000011855A3FC0DDB9
          94FFE7C696FFC39469FF623B23B0040302190000000600000004000000135635
          219BCC9F78FFE7C493FFE4BD86FFE1B780FFB3734DFF000000144531236ACD9D
          79FFEFD6B1FFE6C495FFB9865DFF623C23AE2D1B115A0604021E2E1D125C6942
          2AB1C29069FFE6C495FFE8C597FFE3BD88FFB97B55FF000000120202010D9F76
          56D2E1C1A2FFF2DDB9FFEACBA0FFC79D73FFB27C54FFA46740FFB6815AFFCEA2
          7AFFE5C59BFFEFD5AEFFE6C6A2FFEBCDA1FFC0845EFF0000000F000000021D16
          102EB98D6AEAE0C09FFFF5E5C8FFF4E0BBFFF3DEB6FFF2DCB2FFF2DCB4FFF3DD
          B6FFF3DFBEFFDCB894FFBD8B65F5DBB691FFC58F67FF0000000D000000000000
          0002110D0A1D8F6D53B4D7AE89FFEBD4B7FFF5E5CAFFF9ECD2FFF3E2C6FFEAD0
          B0FFD3A984FF8B694EB6110D0925644C388BC9986FFF0000000A000000000000
          000000000001000000043E3125517C61499CA68163CDCEA079F9A68162CD7C60
          499D3E302453000000060000000200000006664F3A8400000004}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          00000000000000000000242424464949498D676767C77C7C7CF07C7C7CF06767
          67C74949498D2424244600000000000000000000000000000000000000000000
          0000111111204848488C646464C14242427F2121213F09090912090909122121
          213F4242427F646464C14848488C111111200000000000000000000000001111
          1120545454A34F4F4F981616162A000000000000000000000000000000000000
          0000000000001616162A4F4F4F98545454A31111112000000000000000004848
          488C4F4F4F980F0D0A1900000000000000000000000000000000000000000000
          000000000000000000000A0C131B4F4F4F984848488C00000000242424466464
          64C128221C42785532A6261B103400000000000000008A8A8AFF8A8A8AFF0000
          0000000000001018343D2D428FA91B1F2C42646464C1242424464949498D4242
          427F51392270B8824DFF825C36B40705030A3E3E3E738A8A8AFF8A8A8AFF0000
          000003050A0C31479CB84463D8FF1E2B5F704242427F4949498D676767C72121
          213F845D37B7B8824DFF4A341F661C1C1C338A8A8AFF3E3E3E73000000000000
          0000000000001B2856664463D8FF31479BB72121213F676767C77C7C7CF00909
          0912A97747EAB8824DFF1610091F8A8A8AFF1C1C1C3300000000000000000000
          000000000000080C1A1F4463D8FF3E5BC6EA090909127C7C7CF07C7C7CF00909
          0912A97747EAB8824DFF1610091F000000000000000000000000000000000000
          000000000000080C1A1F4463D8FF3E5BC6EA090909127C7C7CF0676767C72121
          213F845D37B7B8824DFF4A341F66000000000000000000000000000000000000
          0000000000001B2856664463D8FF31479BB72121213F676767C74949498D4242
          427F51392270B8824DFF8A613ABF251A0F330000000000000000000000000000
          00000C11262D334AA2BF4463D8FF1E2B5F704242427F4949498D242424466464
          64C128221C427F5A35B0B8824DFF8A613ABF4A341F661610091F1610091F4A34
          1F66694A2C921F2B596D2F4495B01B1F2C42646464C124242446000000004848
          488C4F4F4F982F2317447F5A35B0B8824DFFB8824DFFB8824DFFB8824DFFB882
          4DFFB8824DFF61452987131A313E4F4F4F984848488C00000000000000001111
          1120545454A34F4F4F9828221C4251392270845D37B7A97747EAA97747EA845D
          37B75139227028221C424F4F4F98545454A31111112000000000000000000000
          0000111111204848488C646464C14242427F2121213F09090912090909122121
          213F4242427F646464C14848488C111111200000000000000000000000000000
          00000000000000000000242424464949498D676767C77C7C7CF07C7C7CF06767
          67C74949498D2424244600000000000000000000000000000000}
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    Left = 464
    Top = 368
  end
end
