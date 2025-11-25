inherited FrmManPedidoLocacao: TFrmManPedidoLocacao
  Caption = 'Manuten'#231#227'o de Pedido de Loca'#231#227'o'
  ClientHeight = 695
  ClientWidth = 1122
  ExplicitWidth = 1134
  ExplicitHeight = 733
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 635
    Width = 1122
    Padding.Left = 3
    Padding.Top = 3
    Padding.Right = 3
    Padding.Bottom = 3
    ExplicitTop = 634
    ExplicitWidth = 1118
    inherited btnCancelar: TcxButton
      Left = 814
      Top = 5
      Height = 50
      LookAndFeel.SkinName = ''
      ExplicitLeft = 810
      ExplicitTop = 5
      ExplicitHeight = 50
    end
    inherited btnConfirmar: TcxButton
      Left = 915
      Top = 5
      Height = 50
      LookAndFeel.SkinName = ''
      ExplicitLeft = 911
      ExplicitTop = 5
      ExplicitHeight = 50
    end
    inherited btnFechar: TcxButton
      Left = 1016
      Top = 5
      Height = 50
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1012
      ExplicitTop = 5
      ExplicitHeight = 50
    end
    object btnLancarItens: TcxButton
      Left = 410
      Top = 5
      Width = 101
      Height = 50
      Align = alRight
      Caption = 'Itens [F9]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 63
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 4
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnLancarItensClick
      ExplicitLeft = 406
    end
    object btnDesbloquear: TcxButton
      Left = 511
      Top = 5
      Width = 101
      Height = 50
      Align = alRight
      Caption = 'Liberar [F9]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 25
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnDesbloquearClick
      ExplicitLeft = 507
    end
    object btnAplicarDesconto: TcxButton
      Left = 612
      Top = 5
      Width = 101
      Height = 50
      Align = alRight
      Caption = 'Desconto [F7]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 94
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 6
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnAplicarDescontoClick
      ExplicitLeft = 608
    end
    object btnAplicaAcrescimo: TcxButton
      Left = 713
      Top = 5
      Width = 101
      Height = 50
      Align = alRight
      Caption = 'Acr'#233'scimo [F6]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 93
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 7
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnAplicaAcrescimoClick
      ExplicitLeft = 709
    end
  end
  inherited pnlDados: TPanel
    Width = 1122
    Height = 635
    ExplicitWidth = 1118
    ExplicitHeight = 634
    inherited pgcManutencao: TPageControl
      Width = 1118
      Height = 563
      ParentFont = False
      OnChange = pgcManutencaoChange
      ExplicitWidth = 1118
      ExplicitHeight = 563
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1110
        ExplicitHeight = 535
        inherited pnlDadosPrincipais: TPanel
          Width = 1110
          Height = 535
          ExplicitWidth = 1110
          ExplicitHeight = 535
          object grpCabecalho: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 1100
            Height = 68
            Align = alTop
            Caption = '| Cabe'#231'alho |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl11: TLabel
              Left = 329
              Top = 20
              Width = 64
              Height = 13
              Caption = 'Data Entrega'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl12: TLabel
              Left = 95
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
            object lbl20: TLabel
              Left = 10
              Top = 20
              Width = 38
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 231
              Top = 20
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
            object lbl35: TLabel
              Left = 406
              Top = 74
              Width = 88
              Height = 13
              Caption = 'Data Faturamento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              Visible = False
            end
            object btnOrcamento: TSpeedButton
              Left = 205
              Top = 36
              Width = 25
              Height = 21
              Hint = 'Alterar para Or'#231'amento'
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
              ParentShowHint = False
              ShowHint = True
              OnClick = btnOrcamentoClick
            end
            object lbl8: TLabel
              Left = 427
              Top = 20
              Width = 87
              Height = 13
              Caption = 'Forma Pagamento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnIncluirFormaPagto: TSpeedButton
              Left = 489
              Top = 36
              Width = 25
              Height = 21
              Hint = 'Incluir Forma de Pgto'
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
              OnClick = btnIncluirFormaPagtoClick
            end
            object btnAlterarFormaPagto: TSpeedButton
              Left = 515
              Top = 36
              Width = 25
              Height = 21
              Hint = 'Editar Forma de Pgto'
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
              OnClick = btnAlterarFormaPagtoClick
            end
            object lbl6: TLabel
              Left = 784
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
            object btnIncluirVendedor: TSpeedButton
              Left = 845
              Top = 36
              Width = 25
              Height = 21
              Hint = 'Incluir Vendedor'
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
              OnClick = btnIncluirVendedorClick
            end
            object btnAlterarVendedor: TSpeedButton
              Left = 871
              Top = 36
              Width = 25
              Height = 21
              Hint = 'Editar Vendedor'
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
              OnClick = btnAlterarVendedorClick
            end
            object dbedtPEV_DT_ENTREGA: TJvDBDateEdit
              Left = 329
              Top = 36
              Width = 92
              Height = 21
              DataField = 'PEV_DT_ENTREGA'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 5
              DisabledTextColor = clWindowText
            end
            object dbcbbPEV_STATUS: TJvDBComboBox
              Left = 95
              Top = 36
              Width = 109
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PEV_STATUS'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'ABERTO'
                'FATURADO'
                'EM CARGA'
                'CANCELADO'
                'OR'#199'AMENTO'
                'BLOQUEADO')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'F'
                'G'
                'C'
                'O'
                'B')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPEV_ID: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'PEV_ID'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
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
              Width = 79
            end
            object dbedtPEV_DT_EMISSAO: TJvDBDateEdit
              Left = 231
              Top = 36
              Width = 92
              Height = 21
              DataField = 'PEV_DT_EMISSAO'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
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
              DisabledTextColor = clWindowText
            end
            object dbedtPEV_DT_FATURAMENTO: TJvDBDateEdit
              Left = 406
              Top = 90
              Width = 92
              Height = 21
              DataField = 'PEV_DT_FATURAMENTO'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
              CheckOnExit = True
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 4
              Visible = False
              DisabledTextColor = clWindowText
            end
            object dbcbbPEV_STATUS1: TJvDBComboBox
              Left = 95
              Top = 36
              Width = 109
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PEV_STATUS'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'ABERTO'
                'FATURADO'
                'EM CARGA'
                'CANCELADO'
                'CONSIGNADO'
                'BLOQUEADO')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'F'
                'G'
                'C'
                'O'
                'B')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPEV_FORMA_PAGAMENTO: TJvDBComboEdit
              Left = 427
              Top = 36
              Width = 61
              Height = 21
              DataField = 'PEV_FORMA_PAGAMENTO'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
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
              TabOrder = 6
              OnButtonClick = dbedtPEV_FORMA_PAGAMENTOButtonClick
              OnEnter = dbedtPEV_FORMA_PAGAMENTOEnter
              OnExit = dbedtPEV_FORMA_PAGAMENTOExit
              OnKeyDown = dbedtPEV_FORMA_PAGAMENTOKeyDown
            end
            object edtDescricaoFormaPagto: TcxTextEdit
              Left = 541
              Top = 35
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 7
              Width = 236
            end
            object dbedtPEV_VENDEDOR: TJvDBComboEdit
              Left = 783
              Top = 36
              Width = 61
              Height = 21
              DataField = 'PEV_VENDEDOR'
              DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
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
              TabOrder = 8
              OnButtonClick = dbedtPEV_VENDEDORButtonClick
              OnExit = dbedtPEV_VENDEDORExit
              OnKeyDown = dbedtPEV_VENDEDORKeyDown
            end
            object edtVendedor: TcxTextEdit
              Left = 897
              Top = 35
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 9
              Width = 193
            end
          end
          object pgcInformacoes: TPageControl
            Left = 2
            Top = 242
            Width = 1106
            Height = 291
            ActivePage = tsObservacao
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            object tsObservacao: TTabSheet
              Caption = 'Observa'#231#245'es'
              object pnlObservacoes: TPanel
                Left = 0
                Top = 0
                Width = 1098
                Height = 263
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlObservacoes'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object dbmmoPEV_OBSERVACAO: TcxDBMemo
                  Left = 2
                  Top = 2
                  Align = alClient
                  DataBinding.DataField = 'PEV_OBSERVACAO'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 0
                  Height = 259
                  Width = 1094
                end
              end
            end
            object tsMsgBloqueio: TTabSheet
              Caption = 'Mensagem Bloqueio'
              ImageIndex = 4
              object Panel5: TPanel
                Left = 0
                Top = 0
                Width = 1098
                Height = 263
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlObservacoes'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object grpDadosLiberacao: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 200
                  Width = 1088
                  Height = 58
                  Margins.Top = 0
                  Align = alBottom
                  Caption = ' | Dados Libera'#231#227'o | '
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  object Label13: TLabel
                    Left = 76
                    Top = 16
                    Width = 66
                    Height = 13
                    Caption = 'Nome Usu'#225'rio'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label14: TLabel
                    Left = 10
                    Top = 16
                    Width = 36
                    Height = 13
                    Caption = 'Usu'#225'rio'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label17: TLabel
                    Left = 348
                    Top = 16
                    Width = 119
                    Height = 13
                    Caption = 'Data e Hora Desbloqueio'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtPEV_USUARIO_LIBERACAO: TcxDBTextEdit
                    Left = 10
                    Top = 32
                    DataBinding.DataField = 'PEV_USUARIO_LIBERACAO'
                    DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                    Enabled = False
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Properties.OnEditValueChanged = dbedtPEV_USUARIO_LIBERACAOPropertiesEditValueChanged
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clWindowText
                    TabOrder = 0
                    Width = 60
                  end
                  object edtNomeUsuarioBloqueio: TcxTextEdit
                    Left = 76
                    Top = 32
                    AutoSize = False
                    Enabled = False
                    ParentFont = False
                    Properties.Alignment.Horz = taLeftJustify
                    Properties.CharCase = ecUpperCase
                    Properties.HideSelection = False
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.TextStyle = []
                    Style.IsFontAssigned = True
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    StyleDisabled.TextStyle = []
                    TabOrder = 1
                    Height = 21
                    Width = 265
                  end
                  object dbedtPEV_DT_LIBERACAO: TcxDBTextEdit
                    Left = 348
                    Top = 32
                    DataBinding.DataField = 'PEV_DT_LIBERACAO'
                    DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                    Enabled = False
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.TextColor = clWindowText
                    TabOrder = 2
                    Width = 127
                  end
                end
                object dbmmoPEV_MENSAGEM_ALERTA: TcxDBMemo
                  Left = 2
                  Top = 2
                  Align = alClient
                  DataBinding.DataField = 'PEV_MENSAGEM_ALERTA'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  Enabled = False
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -13
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.TextStyle = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.TextColor = clRed
                  TabOrder = 1
                  Height = 198
                  Width = 1094
                end
              end
            end
          end
          object pgcCliente: TPageControl
            Left = 2
            Top = 76
            Width = 1106
            Height = 166
            ActivePage = tsCliente
            Align = alTop
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object tsCliente: TTabSheet
              Caption = 'Dados Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              object pnlCliente: TPanel
                Left = 0
                Top = 0
                Width = 1098
                Height = 138
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlCliente'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                ExplicitLeft = -3
                ExplicitTop = 40
                object lbl17: TLabel
                  Left = 9
                  Top = 8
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
                object btnAlterarCliente: TSpeedButton
                  Left = 136
                  Top = 24
                  Width = 25
                  Height = 21
                  Hint = 'Editar Cliente'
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
                  OnClick = btnAlterarClienteClick
                end
                object btnIncluirCliente: TSpeedButton
                  Left = 110
                  Top = 24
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
                  OnClick = btnIncluirClienteClick
                end
                object lbl19: TLabel
                  Left = 616
                  Top = 92
                  Width = 80
                  Height = 13
                  Caption = 'Limite de Cr'#233'dito'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl33: TLabel
                  Left = 741
                  Top = 92
                  Width = 70
                  Height = 13
                  Caption = 'Limite Utilizado'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl34: TLabel
                  Left = 865
                  Top = 92
                  Width = 78
                  Height = 13
                  Caption = 'Limite Dispon'#237'vel'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label30: TLabel
                  Left = 989
                  Top = 92
                  Width = 62
                  Height = 13
                  Caption = 'Utilizar pre'#231'o'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object lbl23: TLabel
                  Left = 814
                  Top = 8
                  Width = 54
                  Height = 13
                  Caption = 'CNPJ / CPF'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl24: TLabel
                  Left = 952
                  Top = 8
                  Width = 111
                  Height = 13
                  Caption = 'Inscri'#231#227'o Estadual / RG'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl25: TLabel
                  Left = 530
                  Top = 8
                  Width = 116
                  Height = 13
                  Caption = 'Nome Fantasia / Apelido'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl27: TLabel
                  Left = 384
                  Top = 50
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
                  Left = 465
                  Top = 50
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
                object lbl29: TLabel
                  Left = 678
                  Top = 50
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
                object lbl30: TLabel
                  Left = 952
                  Top = 50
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
                  Left = 989
                  Top = 50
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
                object Label10: TLabel
                  Left = 168
                  Top = 8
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
                  Left = 10
                  Top = 91
                  Width = 58
                  Height = 13
                  Caption = 'Observa'#231#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl26: TLabel
                  Left = 10
                  Top = 50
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
                object dbedtPEV_CLIENTE: TJvDBComboEdit
                  Left = 9
                  Top = 24
                  Width = 100
                  Height = 21
                  DataField = 'PEV_CLIENTE'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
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
                  TabOrder = 0
                  OnButtonClick = dbedtPEV_CLIENTEButtonClick
                  OnEnter = dbedtPEV_CLIENTEEnter
                  OnExit = dbedtPEV_CLIENTEExit
                  OnKeyDown = dbedtPEV_CLIENTEKeyDown
                end
                object dbedtPEV_LIMITE_CREDITO: TcxDBCurrencyEdit
                  Left = 616
                  Top = 108
                  DataBinding.DataField = 'PEV_LIMITE_CREDITO'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  Enabled = False
                  Style.Color = clCream
                  StyleDisabled.Color = clCream
                  StyleDisabled.TextColor = clDefault
                  TabOrder = 12
                  Width = 118
                end
                object dbedtPEV_LIMITE_UTILIZADO: TcxDBCurrencyEdit
                  Left = 741
                  Top = 108
                  DataBinding.DataField = 'PEV_LIMITE_UTILIZADO'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  Enabled = False
                  Style.Color = clCream
                  StyleDisabled.Color = clCream
                  StyleDisabled.TextColor = clDefault
                  TabOrder = 13
                  Width = 118
                end
                object dbedtPEV_LIMITE_DISPONIVEL: TcxDBCurrencyEdit
                  Left = 865
                  Top = 108
                  DataBinding.DataField = 'PEV_LIMITE_DISPONIVEL'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  Enabled = False
                  Style.Color = clCream
                  StyleDisabled.Color = clCream
                  StyleDisabled.TextColor = clDefault
                  TabOrder = 14
                  Width = 118
                end
                object dbcbbPEV_PRECO_VENDA_CUSTO: TJvDBComboBox
                  Left = 989
                  Top = 108
                  Width = 100
                  Height = 21
                  Hint = 'Utlizar pre'#231'o de venda ou custo'
                  Style = csOwnerDrawFixed
                  DataField = 'PEV_PRECO_VENDA_CUSTO'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  Enabled = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ItemHeight = 15
                  Items.Strings = (
                    'VENDA'
                    'CUSTO')
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 15
                  UpdateFieldImmediatelly = True
                  Values.Strings = (
                    'V'
                    'C')
                  ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                  ListSettings.OutfilteredValueFont.Color = clRed
                  ListSettings.OutfilteredValueFont.Height = -11
                  ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                  ListSettings.OutfilteredValueFont.Style = []
                end
                object edtRazaoSocial: TcxDBTextEdit
                  Left = 168
                  Top = 23
                  DataBinding.DataField = 'PEV_RSOCIAL_NOME'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 1
                  Width = 356
                end
                object edtNomeFantasiaApelido: TcxDBTextEdit
                  Left = 530
                  Top = 23
                  DataBinding.DataField = 'PEV_FANTASIA_APELIDO'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 2
                  Width = 278
                end
                object edtCNPJCPF: TcxDBTextEdit
                  Left = 814
                  Top = 23
                  DataBinding.DataField = 'PEV_CNPJ_CPF'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 3
                  Width = 132
                end
                object edtIERG: TcxDBTextEdit
                  Left = 952
                  Top = 23
                  DataBinding.DataField = 'PEV_IE_RG'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 4
                  Width = 137
                end
                object edtCEP: TcxDBTextEdit
                  Left = 989
                  Top = 66
                  DataBinding.DataField = 'PEV_CEP'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 10
                  Width = 100
                end
                object edtUF: TcxDBTextEdit
                  Left = 952
                  Top = 66
                  DataBinding.DataField = 'PEV_UF'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 9
                  Width = 32
                end
                object edtCidade: TcxDBTextEdit
                  Left = 678
                  Top = 66
                  DataBinding.DataField = 'PEV_CIDADE'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 8
                  Width = 268
                end
                object edtBairro: TcxDBTextEdit
                  Left = 465
                  Top = 65
                  DataBinding.DataField = 'PEV_BAIRRO'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 7
                  Width = 207
                end
                object edtNumero: TcxDBTextEdit
                  Left = 384
                  Top = 66
                  DataBinding.DataField = 'PEV_NUMERO'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 6
                  Width = 75
                end
                object edtEndereco: TcxDBTextEdit
                  Left = 10
                  Top = 66
                  DataBinding.DataField = 'PEV_ENDERECO'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 5
                  Width = 368
                end
                object edtObservacao: TcxTextEdit
                  Left = 10
                  Top = 105
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.CharCase = ecUpperCase
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 11
                  Width = 600
                end
              end
            end
            object tsLocalEntrega: TTabSheet
              Caption = 'Local Entrega'
              ImageIndex = 1
              object pnlLocalEntrega: TPanel
                Left = 0
                Top = 0
                Width = 1098
                Height = 138
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlEndereco'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object Label33: TLabel
                  Left = 14
                  Top = 47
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
                object Label34: TLabel
                  Left = 572
                  Top = 5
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
                object Label35: TLabel
                  Left = 337
                  Top = 47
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
                object Label36: TLabel
                  Left = 14
                  Top = 89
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
                object Label37: TLabel
                  Left = 468
                  Top = 89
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
                object Label38: TLabel
                  Left = 337
                  Top = 89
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
                object Label40: TLabel
                  Left = 373
                  Top = 89
                  Width = 79
                  Height = 13
                  Caption = 'C'#243'digo Municipio'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label52: TLabel
                  Left = 14
                  Top = 5
                  Width = 45
                  Height = 13
                  Caption = 'Endere'#231'o'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object btnIncluirEnderecoEntrega: TSpeedButton
                  Left = 94
                  Top = 21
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
                  OnClick = btnIncluirEnderecoEntregaClick
                end
                object btnalterarEndereco: TSpeedButton
                  Left = 120
                  Top = 21
                  Width = 25
                  Height = 21
                  Hint = 'Editar Cliente'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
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
                  OnClick = btnalterarEnderecoClick
                end
                object Label25: TLabel
                  Left = 572
                  Top = 89
                  Width = 54
                  Height = 13
                  Caption = 'CNPJ / CPF'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object dbedtPEV_ENDERECO_ENTREGA: TJvDBComboEdit
                  Left = 14
                  Top = 21
                  Width = 79
                  Height = 21
                  DataField = 'PEV_ENDERECO_ENTREGA'
                  DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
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
                  TabOrder = 0
                  OnButtonClick = dbedtPEV_ENDERECO_ENTREGAButtonClick
                  OnExit = dbedtPEV_ENDERECO_ENTREGAExit
                end
                object edtEntEndereco: TcxTextEdit
                  Left = 146
                  Top = 21
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 1
                  Width = 420
                end
                object edtEntNumero: TcxTextEdit
                  Left = 572
                  Top = 21
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 2
                  Width = 126
                end
                object edtEntCompl: TcxTextEdit
                  Left = 14
                  Top = 63
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 3
                  Width = 317
                end
                object edtEntBairro: TcxTextEdit
                  Left = 337
                  Top = 63
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 4
                  Width = 361
                end
                object edtEntCidade: TcxTextEdit
                  Left = 14
                  Top = 105
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 5
                  Width = 317
                end
                object edtEntUF: TcxTextEdit
                  Left = 337
                  Top = 105
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 6
                  Width = 30
                end
                object edtEntCodMunicipio: TcxTextEdit
                  Left = 373
                  Top = 105
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 7
                  Width = 89
                end
                object edtEntCEP: TcxTextEdit
                  Left = 468
                  Top = 105
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 8
                  Width = 98
                end
                object edtEntCNPJ: TcxTextEdit
                  Left = 572
                  Top = 105
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 9
                  Width = 126
                end
              end
            end
            object TabSheet1: TTabSheet
              Caption = 'Observa'#231#227'o Cliente'
              ImageIndex = 2
              object Panel6: TPanel
                Left = 0
                Top = 0
                Width = 1098
                Height = 138
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlEndereco'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object dbmmoPEV_RELATO_CLIENTE: TcxDBMemo
                  Left = 2
                  Top = 2
                  Align = alClient
                  DataBinding.DataField = 'PEV_RELATO_CLIENTE'
                  DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 0
                  Height = 134
                  Width = 1094
                end
              end
            end
          end
        end
      end
      object tsItens: TTabSheet
        Caption = 'Itens da Loca'#231#227'o'
        ImageIndex = 2
        object pnlItens: TPanel
          Left = 0
          Top = 0
          Width = 1110
          Height = 535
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
          ExplicitLeft = -7
          ExplicitWidth = 1106
          ExplicitHeight = 534
          object pnlTituloItens: TPanel
            Tag = 50
            Left = 2
            Top = 2
            Width = 1106
            Height = 33
            Align = alTop
            Alignment = taLeftJustify
            BevelInner = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 1102
            object lbl57: TLabel
              Left = 55
              Top = 5
              Width = 134
              Height = 23
              Align = alLeft
              Caption = '   Visualizando:  '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ExplicitHeight = 19
            end
            object lbl60: TLabel
              Left = 300
              Top = 5
              Width = 5
              Height = 23
              Align = alLeft
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ExplicitHeight = 19
            end
            object dbedtNFI_PRODUTO: TcxDBTextEdit
              Left = 189
              Top = 5
              Margins.Left = 10
              Margins.Right = 10
              Align = alLeft
              DataBinding.DataField = 'PEVI_PRODUTO'
              DataBinding.DataSource = DMPedidoVenda.dsLISTA_PEDIDO_VENDA_ITEM
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 111
            end
            object dbedtNFI_DESCRICAO: TcxDBTextEdit
              Left = 305
              Top = 5
              Align = alLeft
              Anchors = [akLeft, akTop, akRight]
              DataBinding.DataField = 'PRD_DESCRICAO'
              DataBinding.DataSource = DMPedidoVenda.dsLISTA_PEDIDO_VENDA_ITEM
              Enabled = False
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              ExplicitWidth = 790
              Width = 794
            end
            object btnDesmarcar: TBitBtn
              Left = 30
              Top = 5
              Width = 25
              Height = 23
              Hint = 'Desmarcar Todos'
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
              TabOrder = 2
              OnClick = btnDesmarcarClick
            end
            object btnMarcar: TBitBtn
              Left = 5
              Top = 5
              Width = 25
              Height = 23
              Hint = 'Marcar Todos'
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
              TabOrder = 3
              OnClick = btnMarcarClick
            end
          end
          object cxgrdItensPedido: TcxGrid
            Left = 2
            Top = 35
            Width = 1106
            Height = 460
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '3'
            Font.Style = []
            ParentFont = False
            PopupMenu = pmOpcoes
            TabOrder = 0
            ExplicitWidth = 1102
            ExplicitHeight = 459
            object cxgrdbtblvwItens: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMPedidoVenda.dsLISTA_PEDIDO_VENDA_ITEM
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'NFI_SEQUENCIA'
                  Column = cxgrdbclmnItensPEVI_SEQUENCIA
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PEVI_QUANTIDADE'
                  Column = cxgrdbclmnItensPEVI_QUANTIDADE
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PEVI_SUB_TOTAL'
                  Column = cxgrdbclmnItensPEVI_VALOR_TOTAL
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PEVI_VALOR_DESCONTO'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PEVI_VALOR_ACRESCIMO'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PEVI_VALOR_TOTAL'
                  Column = cxgrdbtblvwItensPEVI_VALOR_TOTAL
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PEVI_DESC_RATEADO'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PEVI_ACRESC_RATEADO'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PEVI_VALOR_COMISSAO'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PEVI_DESP_ACESSORIA'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PEVI_VALOR_DOLLAR'
                end
                item
                  Format = ',0'
                  FieldName = 'PEVI_VOLUME_ITEM'
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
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
              object cxgrdbclmnItensPEVI_SELECIONADO: TcxGridDBColumn
                DataBinding.FieldName = 'PEVI_SELECIONADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Options.Moving = False
                Width = 23
              end
              object cxgrdbclmnItensPEVI_SEQUENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'PEVI_SEQUENCIA'
                Options.Editing = False
                Width = 39
              end
              object cxgrdbclmnItensPEVI_TIPO_PRODUTO: TcxGridDBColumn
                DataBinding.FieldName = 'PEVI_TIPO_PRODUTO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Alignment.Horz = taCenter
                Properties.Items = <
                  item
                    Description = 'NORMAL'
                    ImageIndex = 0
                    Value = 'N'
                  end
                  item
                    Description = 'SERVI'#199'O'
                    Value = 'S'
                  end
                  item
                    Description = 'PROD.ACABADO'
                    Value = 'P'
                  end
                  item
                    Description = 'MAT. PRIMA'
                    Value = 'M'
                  end
                  item
                    Description = 'GRADE'
                    Value = 'G'
                  end
                  item
                    Description = 'BALAN'#199'A'
                    Value = 'B'
                  end
                  item
                    Description = 'USO E CONSUMO'
                    Value = 'U'
                  end>
                Options.Editing = False
                Width = 94
              end
              object cxgrdbclmnItensPEVI_PRODUTO: TcxGridDBColumn
                DataBinding.FieldName = 'PEVI_PRODUTO'
                Options.Editing = False
              end
              object cxgrdbtblvwItensPRD_REFERENCIA: TcxGridDBColumn
                Caption = 'Ref. Prod.'
                DataBinding.FieldName = 'PRD_REFERENCIA'
                Visible = False
                Width = 68
              end
              object cxgrdbclmnPEVI_REFERENCIA: TcxGridDBColumn
                Caption = 'C'#243'd. Barras'
                DataBinding.FieldName = 'PEVI_REFERENCIA'
                Visible = False
                Width = 68
              end
              object cxgrdbclmnItensPEVI_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'PEVI_DESCRICAO'
                Options.Editing = False
                Width = 516
              end
              object cxgrdbclmnItensPEVI_UN_VENDA: TcxGridDBColumn
                DataBinding.FieldName = 'PEVI_UN_VENDA'
                Options.Editing = False
                Width = 31
              end
              object cxgrdbclmnItensPEVI_QUANTIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'PEVI_QUANTIDADE'
                Options.Editing = False
                Width = 72
              end
              object cxgrdbclmnItensPEVI_VALOR_UNITARIO: TcxGridDBColumn
                Caption = 'Vlr Unit'#225'rio'
                DataBinding.FieldName = 'PEVI_VALOR_UNITARIO'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 72
              end
              object cxgrdbtblvwItensPEVI_VALOR_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'PEVI_VALOR_TOTAL'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 69
              end
              object cxgrdbclmnItensPEVI_VALOR_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'PEVI_SUB_TOTAL'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 74
              end
            end
            object cxgrdbndtblvwItensPedidoBandedTableView1: TcxGridBandedTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              Bands = <
                item
                end>
            end
            object cxgrdbtblvwGrade: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMPedidoVenda.dsLISTA_PEDIDO_VENDA_GRADE
              DataController.DetailKeyFieldNames = 'PEVG_PEDIDO_VENDA_ITEM'
              DataController.KeyFieldNames = 'PEVG_PEDIDO_VENDA_ITEM'
              DataController.MasterKeyFieldNames = 'PEVI_SEQUENCIA'
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              OptionsData.Editing = False
              OptionsSelection.CellSelect = False
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbtblvwGradePEVG_GRADE: TcxGridDBColumn
                DataBinding.FieldName = 'PEVG_GRADE'
              end
              object cxgrdbtblvwGradeGRA_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'GRA_DESCRICAO'
                Width = 329
              end
              object cxgrdbtblvwGradePEVG_QUANTIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'PEVG_QUANTIDADE'
                Styles.Content = cxstylCor3
                Width = 109
              end
            end
            object cxgrdlvl1: TcxGridLevel
              GridView = cxgrdbtblvwItens
              object cxgrdlvlGrade: TcxGridLevel
                GridView = cxgrdbtblvwGrade
              end
            end
          end
          object pnlControlesItens: TPanel
            Left = 2
            Top = 495
            Width = 1106
            Height = 38
            Align = alBottom
            Caption = 'pnlControlesItens'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            ShowCaption = False
            TabOrder = 2
            ExplicitTop = 494
            ExplicitWidth = 1102
            object btnVisualizarItem: TBitBtn
              Left = 4
              Top = 4
              Width = 127
              Height = 30
              Align = alLeft
              Caption = 'Visualizar [F4]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000000000000020000000E0B14308329448DFB1D2F58A5000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000020000000E0D1937883C6DB2FF5BB1F9FF325196F4000000000000
                00000000000100000004000000090000000D0000000F0000000F0000000C0000
                00070000000E0F1D3C864A7CBCFF73C4FFFF467CC3FF17254485000000000000
                0002000000081C130F465A3B31BC7C5043F87F5244FF7B4E42FA57382FC11E14
                1059112142875686C2FF88D0FFFF5186C7FF142343880000000F000000010302
                02104A332C91946B5DFDC6ACA1FFE4D1C6FFEDDDD2FFE2D0C5FFC0A599FF855C
                50FF6E6B7EFF98D4F8FF5B8ECBFF152545840000000D00000002000000076046
                3DA6B39288FFE9DAD0FFDAC0A1FFCBA87AFFC49B66FFCCAA7EFFDCC2A5FFE5D2
                C6FF9A766AFF736A77FF162747850000000E00000002000000002A201D4AAE88
                7CFFEFE6DFFFCDA67CFFCDA26BFFE3C28CFFEDD5A2FFE7CD9EFFD3B182FFD0AE
                88FFE7D5CAFF885F53FF25181464000000070000000000000000755B53ACDFCE
                C9FFDDC1A8FFC99865FFE8BE83FFE9C388FFEDCA97FFEFD3A7FFF2D9B0FFD5B1
                87FFDBBEA6FFC5ACA2FF5A3D33C10000000C0000000000000000A9877CE9F8F4
                F2FFC79873FFDEAB77FFEFCDABFFF0D0B1FFEDC9A1FFECC69AFFEFCFA9FFE9C9
                A4FFC89B77FFE6D6CEFF7C5448F10000000F0000000000000000C09C90FFFDFD
                FCFFBE875FFFEDCFB9FFF5DFD2FFF2D6C1FFF1CFB4FFEDC6A4FFECC19BFFEFC8
                A6FFC08B67FFF1E6DFFF8B6154FF0000000F0000000000000000AF9186E6F9F5
                F4FFC69474FFE8CDC3FFF9E8E4FFF6DED2FFF3D4C2FFF0CBB2FFEBB78EFFE5B7
                92FFC59172FFEBDFD9FF866055EE0000000D0000000000000000876F68B0E7D9
                D4FFE2C6B7FFC89072FFFAEFF2FFF9E7E4FFF6DDD3FFF1C8B2FFEBAF88FFC98E
                6CFFDCBBAAFFD3C0B7FF6B4F46BC00000009000000000000000026201E36CCAF
                A7FAFBF8F7FFCF9F88FFC78E72FFE9CDC6FFEDC7B5FFDD9F79FFC88865FFCE9D
                84FFF5EFEBFFB39387FF2A201D52000000040000000000000000000000036454
                4F84D9C2BAFFFDFBFAFFE2C6B8FFCB977EFFC08163FFCB977DFFE0C4B4FFFAF6
                F5FFC9B0A7FF6B564EA700000009000000010000000000000000000000000202
                020762534D81CEB2A9FAEADDD8FFF9F5F4FFFFFFFFFFF9F5F4FFE9DCD7FFC8AC
                A2FC62504B900404031000000002000000000000000000000000000000000000
                000000000003241F1D3486726BADB69B91E6CCADA1FFB99C92E988736CB22822
                1F3E000000060000000100000000000000000000000000000000}
              ParentFont = False
              Spacing = 5
              TabOrder = 0
              OnClick = btnVisualizarItemClick
            end
            object btnIncluirItem: TBitBtn
              Left = 131
              Top = 4
              Width = 127
              Height = 30
              Align = alLeft
              Caption = 'Incluir [F2]'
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
              Spacing = 5
              TabOrder = 1
              OnClick = btnIncluirItemClick
            end
            object btnAlterarItem: TBitBtn
              Left = 258
              Top = 4
              Width = 127
              Height = 30
              Align = alLeft
              Caption = 'Alterar [F3]'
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
              Spacing = 5
              TabOrder = 2
              OnClick = btnAlterarItemClick
              ExplicitLeft = 252
              ExplicitTop = 6
            end
            object btnExcluirItem: TBitBtn
              Left = 385
              Top = 4
              Width = 127
              Height = 30
              Align = alLeft
              Caption = 'Excluir [F10]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000000000000000
                0000000000000000000200000007000000070000000400000007000000070000
                0004000000070000000700000002000000000000000000000000000000000000
                000000000000352A288A614D4AFF6B5955FF7A6865FF786865FF756460FF705D
                5AFF604D49FF5B4743FF33272687000000000000000000000000000000000000
                0000000000005C4843EAAE9E95FFB5A69EFF9C887DFFBEB1AAFFBAACA5FF957F
                74FFB2A39AFFA99990FF574540E3000000000000000000000000000000000000
                00000000000068524CFFD9CBC3FFD1C6BFFF9E8B81FFDFD3CDFFD5CAC3FF9682
                77FFD9CBC3FFCCC0B8FF67514BFF000000000000000000000000000000000000
                0000000000006A5550FFD9CBC3FFD1C6BFFFA18E83FFDFD3CDFFD4CAC3FF9A86
                7BFFD9CBC3FFCCC0B8FF69544FFF000000000000000000000000000000000000
                0000000000006E5953FFD9CBC3FFD1C6BEFFA49188FFDED3CCFFD4C9C3FF9D89
                7FFFD9CBC3FFCCC0B8FF6D5852FF000000000000000000000000000000000000
                000000000000725C56FFD8CBC3FFD1C5BEFFA6958BFFDED3CCFFD4C9C2FFA08D
                83FFD8CBC3FFCCC0B8FF715B55FF000000000000000000000000000000010000
                000100000003755F58FFD5C7BFFFCDC1BBFFA6968DFFDACFC8FFD0C5BFFFA190
                86FFD5C7BFFFC8BCB5FF745E57FF000000030000000100000001000000010000
                00030101010874605AFFCDC0B9FFC5BAB3FFA6958DFFD3C8C1FFC8BEB8FFA08F
                85FFCCBFB7FFC0B5AEFF735F59FF010101090101010400000001000000010101
                01060202020E76625BFFC1B6AFFFBAAFA9FFA3948DFFC6BBB5FFBDB3ADFF9E8F
                87FFC0B4ADFFB6ABA4FF76625BFF0202020F0101010600000002000000010101
                010669514BFF6A524CFF6B534DFF6E5751FF725B56FF735D57FF725B56FF6E57
                51FF6B534DFF6A524CFF69514BFF69514BFF0101010600000002000000010000
                00036B544DFFAB9588FFB29D91FFBFAEA4FFCEC0B9FFD3C8C1FFCEC0B9FFBFAE
                A4FFB29D91FFAB9588FFAA9386FF6B544DFF0000000300000001000000000000
                000141332E97907E78FFB0A39FFFC5BBB8FFD2CAC8FFD6D0CDFFD2CAC8FFC7BE
                BBFFBAAFABFFAA9D98FF8D7A73FF40322E950000000100000000000000000000
                00000000000055433EC46F5852FF8D7971FF8E7A72FF715B55FF715A54FF8D79
                71FF8C7870FF6E5751FF55433EC4000000000000000000000000000000000000
                0000000000000000000001010101725B55FF453836900C0C0C0C0B0B0B0B4236
                348C725B55FF0000000000000000000000000000000000000000000000000000
                00000000000000000000010101015A4844C4887570FF8F7D78FF8E7D78FF8976
                71FF594743C40000000000000000000000000000000000000000}
              ParentFont = False
              Spacing = 5
              TabOrder = 3
              OnClick = btnExcluirItemClick
            end
          end
        end
      end
      object tsFinanceiro: TTabSheet
        Caption = 'Financeiro'
        ImageIndex = 3
        object pnlFinanceiro: TPanel
          Left = 0
          Top = 0
          Width = 1110
          Height = 535
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlFinanceiro'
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
          ShowCaption = False
          TabOrder = 0
          object grpAVista: TGroupBox
            Left = 558
            Top = 2
            Width = 547
            Height = 464
            Align = alRight
            Caption = '| Receber '#224' Vista |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object pnlControleRec2: TPanel
              Left = 2
              Top = 62
              Width = 543
              Height = 400
              Align = alClient
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'Recebimentos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBackground = False
              ParentFont = False
              ShowCaption = False
              TabOrder = 0
              object cxgrdRecebimentos2: TcxGrid
                Left = 2
                Top = 2
                Width = 539
                Height = 396
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object cxgrdbtblvw2: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataSource = DMPedidoVenda.dsLISTA_RECEBIMENTO_2
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'REC_ID'
                      Column = cxgrdbclmn1
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'REC_VALOR'
                      Column = cxgrdbclmn4
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'VALOR_ABERTO'
                      Column = cxgrdbclmn5
                    end>
                  DataController.Summary.SummaryGroups = <>
                  OptionsData.CancelOnExit = False
                  OptionsData.Deleting = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Inserting = False
                  OptionsView.Footer = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  object cxgrdbclmn1: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_STATUS'
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Images = DMBase.ilCirculosStatus
                    Properties.Items = <
                      item
                        Description = 'ABERTO'
                        ImageIndex = 0
                        Value = 'AB'
                      end
                      item
                        Description = 'CANCELADO'
                        ImageIndex = 2
                        Value = 'CN'
                      end
                      item
                        Description = 'BAIXADO'
                        ImageIndex = 1
                        Value = 'BX'
                      end
                      item
                        Description = 'PARCIALMENTE BAIXADO'
                        ImageIndex = 5
                        Value = 'PB'
                      end
                      item
                        Description = 'PAGO NO CART'#195'O'
                        ImageIndex = 6
                        Value = 'PC'
                      end
                      item
                        Description = 'BOLETO'
                        ImageIndex = 3
                        Value = 'BL'
                      end>
                    Properties.PopupAlignment = taCenter
                    Properties.ShowDescriptions = False
                    Options.Editing = False
                    Width = 49
                  end
                  object cxgrdbclmncxgrdbtblvw2REC_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_ID'
                    Width = 90
                  end
                  object cxgrdbclmn2: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_DOCUMENTO'
                    Options.Editing = False
                    Width = 94
                  end
                  object cxgrdbclmn3: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_DT_VENCIMENTO'
                    PropertiesClassName = 'TcxDateEditProperties'
                    Properties.ImmediatePost = True
                    Width = 81
                  end
                  object cxgrdbclmn4: TcxGridDBColumn
                    Caption = 'Valor '#224' receber'
                    DataBinding.FieldName = 'REC_VALOR'
                    Options.Editing = False
                    Styles.Content = cxstylCor3
                    Width = 94
                  end
                  object cxgrdbclmn5: TcxGridDBColumn
                    DataBinding.FieldName = 'VALOR_ABERTO'
                    Options.Editing = False
                    Styles.Content = cxstylCor3
                    Width = 94
                  end
                end
                object cxgrdlvl2: TcxGridLevel
                  GridView = cxgrdbtblvw2
                end
              end
            end
            object pnl2: TPanel
              Left = 2
              Top = 15
              Width = 543
              Height = 47
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 1
              DesignSize = (
                543
                47)
              object lbl16: TLabel
                Left = 9
                Top = 4
                Width = 83
                Height = 13
                Caption = 'Valor em Dinheiro'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl42: TLabel
                Left = 117
                Top = 4
                Width = 60
                Height = 13
                Caption = 'Valor Cart'#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl38: TLabel
                Left = 215
                Top = 4
                Width = 86
                Height = 13
                Caption = 'Cr'#233'dito do Cliente'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl55: TLabel
                Left = 390
                Top = 4
                Width = 91
                Height = 13
                Caption = 'Descri'#231#227'o do Caixa'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl56: TLabel
                Left = 318
                Top = 4
                Width = 27
                Height = 13
                Caption = 'Caixa'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtPEV_VALOR_RECEBIDO_DINHEIRO: TJvDBCalcEdit
                Left = 9
                Top = 20
                Width = 97
                Height = 21
                DisplayFormat = ',0.00'
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                DisabledTextColor = clDefault
                DecimalPlacesAlwaysShown = True
                DataField = 'PEV_VALOR_RECEBIDO_DINHEIRO'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
              end
              object dbedtPEV_VALOR_RECEBIDO_CARTAO: TJvDBCalcEdit
                Left = 112
                Top = 20
                Width = 97
                Height = 21
                DisplayFormat = ',0.00'
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                DisabledTextColor = clDefault
                DecimalPlacesAlwaysShown = True
                DataField = 'PEV_VALOR_RECEBIDO_CARTAO'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
              end
              object dbedtPEV_VALOR_RECEBIDO_CREDITO: TJvDBCalcEdit
                Left = 215
                Top = 20
                Width = 97
                Height = 21
                DisplayFormat = ',0.00'
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
                DisabledTextColor = clDefault
                DecimalPlacesAlwaysShown = True
                DataField = 'PEV_VALOR_RECEBIDO_CREDITO'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
              end
              object dbedtPEV_CAIXA: TJvDBComboEdit
                Left = 318
                Top = 20
                Width = 66
                Height = 21
                DataField = 'PEV_CAIXA'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                Enabled = False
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
                TabOrder = 3
                OnButtonClick = dbedtPEV_CAIXAButtonClick
                OnKeyDown = dbedtPEV_CAIXAKeyDown
                DisabledTextColor = clBlack
              end
              object edtNomeCaixa: TcxTextEdit
                Left = 390
                Top = 20
                Anchors = [akLeft, akTop, akRight]
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 4
                Width = 143
              end
            end
          end
          object grpRecebimentos: TGroupBox
            Left = 5
            Top = 2
            Width = 547
            Height = 464
            Align = alLeft
            Caption = '| Recebimentos |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object btnAlterarMarca: TSpeedButton
              Left = 270
              Top = 172
              Width = 25
              Height = 21
              Hint = 'Editar Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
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
            end
            object btnIncluirMarca: TSpeedButton
              Left = 244
              Top = 172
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
            end
            object pnlRecebimento: TPanel
              Left = 2
              Top = 62
              Width = 543
              Height = 400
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
              object cxgrdRecebimentos: TcxGrid
                Left = 2
                Top = 2
                Width = 539
                Height = 396
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataSource = DMPedidoVenda.dsLISTA_RECEBIMENTO
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'REC_ID'
                      Column = cxgrdbclmnRecebimentosDBTableView1REC_STATUS
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'REC_VALOR'
                      Column = cxgrdbclmnRecebimentosDBTableView1REC_VALOR
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'VALOR_ABERTO'
                      Column = cxgrdbclmnRecebimentosDBTableView1VALOR_ABERTO
                    end>
                  DataController.Summary.SummaryGroups = <>
                  OptionsData.CancelOnExit = False
                  OptionsData.Deleting = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Inserting = False
                  OptionsView.Footer = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  object cxgrdbclmnRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_STATUS'
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Images = DMBase.ilCirculosStatus
                    Properties.Items = <
                      item
                        Description = 'ABERTO'
                        ImageIndex = 0
                        Value = 'AB'
                      end
                      item
                        Description = 'CANCELADO'
                        ImageIndex = 2
                        Value = 'CN'
                      end
                      item
                        Description = 'BAIXADO'
                        ImageIndex = 1
                        Value = 'BX'
                      end
                      item
                        Description = 'PARCIALMENTE BAIXADO'
                        ImageIndex = 5
                        Value = 'PB'
                      end
                      item
                        Description = 'PAGO NO CART'#195'O'
                        ImageIndex = 6
                        Value = 'PC'
                      end
                      item
                        Description = 'BOLETO'
                        ImageIndex = 3
                        Value = 'BL'
                      end>
                    Properties.PopupAlignment = taCenter
                    Properties.ShowDescriptions = False
                    Options.Editing = False
                    Width = 49
                  end
                  object cxgrdbclmnRecebimentosDBTableView1REC_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_ID'
                    Width = 90
                  end
                  object cxgrdbclmnRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_DOCUMENTO'
                    Options.Editing = False
                    Width = 94
                  end
                  object cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn
                    DataBinding.FieldName = 'REC_DT_VENCIMENTO'
                    PropertiesClassName = 'TcxDateEditProperties'
                    Properties.ImmediatePost = True
                    Width = 81
                  end
                  object cxgrdbclmnRecebimentosDBTableView1REC_VALOR: TcxGridDBColumn
                    Caption = 'Valor '#224' receber'
                    DataBinding.FieldName = 'REC_VALOR'
                    Options.Editing = False
                    Styles.Content = cxstylCor3
                    Width = 94
                  end
                  object cxgrdbclmnRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn
                    DataBinding.FieldName = 'VALOR_ABERTO'
                    Options.Editing = False
                    Styles.Content = cxstylCor3
                    Width = 94
                  end
                end
                object cxgrdlvlRecebimentosLevel1: TcxGridLevel
                  GridView = cxgrdbtblvwRecebimentosDBTableView1
                end
              end
            end
            object pnl1: TPanel
              Left = 2
              Top = 15
              Width = 543
              Height = 47
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 1
              object lbl39: TLabel
                Left = 9
                Top = 4
                Width = 87
                Height = 13
                Caption = 'Forma Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl40: TLabel
                Left = 117
                Top = 4
                Width = 49
                Height = 13
                Caption = 'Descri'#231#227'o '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtDescricaoFormaPagto2: TcxTextEdit
                Left = 117
                Top = 20
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 0
                Width = 416
              end
              object dbedtPEV_FORMA_PAGAMENTO2: TJvDBComboEdit
                Left = 9
                Top = 20
                Width = 102
                Height = 21
                DataField = 'PEV_FORMA_PAGAMENTO'
                DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
                Enabled = False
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
                OnButtonClick = dbedtPEV_FORMA_PAGAMENTOButtonClick
                OnExit = dbedtPEV_FORMA_PAGAMENTOExit
                OnKeyDown = dbedtPEV_FORMA_PAGAMENTOKeyDown
                DisabledTextColor = clDefault
              end
            end
          end
          object pnlControleRecebimentos: TPanel
            Left = 5
            Top = 466
            Width = 1100
            Height = 64
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlControleRecebimentos'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 2
            object lbl43: TLabel
              Left = 207
              Top = 9
              Width = 89
              Height = 13
              Caption = 'Total '#224' Receber'
              FocusControl = dbedtPEV_VALOR_TOTAL2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl44: TLabel
              Left = 578
              Top = 9
              Width = 84
              Height = 13
              Caption = 'Total Recebido'
              FocusControl = dbedtFC_VALOR_RECEBER_APRAZO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl45: TLabel
              Left = 763
              Top = 9
              Width = 74
              Height = 13
              Caption = 'Total '#224' Prazo'
              FocusControl = dbedtPEV_VALOR_TOTAL_RECEBIDO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl46: TLabel
              Left = 392
              Top = 9
              Width = 88
              Height = 13
              Caption = 'Receber '#224' Vista'
              FocusControl = dbedtPEV_VALOR_RECEBER_AVISTA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object dbedtPEV_VALOR_TOTAL2: TcxDBCurrencyEdit
              Left = 207
              Top = 25
              DataBinding.DataField = 'PEV_VALOR_TOTAL'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clDefault
              TabOrder = 0
              Width = 129
            end
            object dbedtFC_VALOR_RECEBER_APRAZO: TcxDBCurrencyEdit
              Left = 763
              Top = 25
              DataBinding.DataField = 'FC_VALOR_RECEBER_RESTANTE'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clDefault
              TabOrder = 1
              Width = 129
            end
            object dbedtPEV_VALOR_TOTAL_RECEBIDO: TcxDBCurrencyEdit
              Left = 578
              Top = 25
              DataBinding.DataField = 'PEV_VALOR_TOTAL_RECEBIDO'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clDefault
              TabOrder = 2
              Width = 129
            end
            object dbedtPEV_VALOR_RECEBER_AVISTA: TcxDBCurrencyEdit
              Left = 392
              Top = 25
              DataBinding.DataField = 'PEV_VALOR_RECEBER_AVISTA'
              DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clRed
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clDefault
              TabOrder = 3
              Width = 129
            end
            object btnBoleto: TBitBtn
              Left = 5
              Top = 6
              Width = 93
              Height = 53
              Caption = 'Boletos [F3]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                B60D0000424DB60D000000000000360000002800000030000000180000000100
                180000000000800D0000120B0000120B00000000000000000000F7F7F7EEEEEE
                EBEBEBECECECECECECECECECECECECECECECECECECECECECECECECECECECECEC
                ECECECECECECECECECECECECECECECECECECECECECECECECECECECECEDEDEDF6
                F6F6F8F8F8EEEEEEEAEAEAEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEB
                EBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEBEB
                EBEBEBEBEDEDEDF6F6F6F1F1F1F1F1F1F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                F3F3F3F3F3F3F3F3F3F3F3F3F2F2F2EDEDEDF0F0F0EFEFEFF2F2F2F2F2F2F2F2
                F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2
                F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F1F1F1ECECECEBEBEBFBFBFB
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEEB
                EBEBEBEBEBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFEFEFEEAEAEAECECECFAFAFAFFFFFFFBFBFBF6F6F6FEFEFEFFFFFFFE
                FEFEF1F1F1FDFDFDFEFEFEFCFCFCFFFFFFF5F5F5F5F5F5FFFFFFFCFCFCF8F8F8
                FFFFFFF1F1F1FFFFFFFFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFFF7F7F7EEEE
                EEFAFAFAFFFFFFFEFEFEEAEAEAFBFBFBFEFEFEF9F9F9FFFFFFEFEFEFF0F0F0FF
                FFFFFBFBFBF4F4F4FFFFFFE3E3E3DFDFDFFFFFFFFCFCFCEBEBEBECECECF9F9F9
                FFFFFF898989212121545454EDEDEDD1D1D1333333919191F3F3F3959595EAEA
                EA626262414141EDEDEDA6A6A68C8C8CDBDBDB3E3E3E848484FFFFFFFDFDFDEB
                EBEBECECECF9F9F9FFFFFFB3B3B36161615F5F5FD2D2D2D5D5D58E8E8EBEBEBE
                E8E8E8A6A6A6E5E5E5919191969696CACACABEBEBEC5C5C5CACACA8E8E8EB0B0
                B0FFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFF808080C5C5C58A8A8AA8A8A893
                9393BBBBBB8B8B8BC3C3C3999999BCBCBC8C8C8CB4B4B4C9C9C99A9A9AC9C9C9
                8E8E8EB7B7B77F7F7FDDDDDDFFFFFFEBEBEBECECECF9F9F9FFFFFFB3B3B3CDCD
                CD949494B5B5B5C2C2C2B9B9B97F7F7FC0C0C0B0B0B0D8D8D8BEBEBE9F9F9FC9
                C9C9989898BCBCBCC7C7C7C7C7C7979797D8D8D8FFFFFFEBEBEBECECECF9F9F9
                FFFFFF838383DADADAA0A0A0A6A6A6959595E7E7E79E9E9EB3B3B3A2A2A2C2C2
                C2313131525252C8C8C8A6A6A6D4D4D4979797D5D5D5959595C6C6C6FFFFFFEB
                EBEBECECECF9F9F9FFFFFFB3B3B3DEDEDEBEBEBECCCCCCBBBBBBEFEFEF9C9C9C
                ADADADB3B3B3DADADA939393959595CFCFCFA5A5A5CCCCCCC0C0C0E2E2E28F8F
                8FC3C3C3FFFFFFEBEBEBECECECF9F9F9FFFFFF7E7E7E202020393939EBEBEB8A
                8A8ABEBEBE8B8B8BC2C2C29D9D9DC1C1C17A7A7A8A8A8ABDBDBDA0A0A0D0D0D0
                8C8C8CBABABA808080DBDBDBFFFFFFEBEBEBECECECF9F9F9FFFFFFB4B4B45F5F
                5F696969E0E0E0BFBFBFBBBBBB808080C0C0C0B1B1B1DEDEDEA2A2A2A4A4A4CC
                CCCCA0A0A0CFCFCFC3C3C3CACACA979797D7D7D7FFFFFFEBEBEBECECECF9F9F9
                FFFFFF838383D0D0D0959595BBBBBBD8D8D83232328F8F8FF2F2F28A8A8AE9E9
                E9666666535353E7E7E74E4E4E949494DDDDDD3C3C3C808080FFFFFFFDFDFDEB
                EBEBECECECF9F9F9FFFFFFB3B3B3B4B4B4A3A3A3D4D4D4D5D5D58F8F8FC1C1C1
                E5E5E5A5A5A5E4E4E48E8E8E949494E9E9E9939393D0D0D0CCCCCC8C8C8CB0B0
                B0FFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFF7B7B7B999999717171B1B1B1FF
                FFFFF6F6F6FFFFFFD5D5D57D7D7DF3F3F3FAFAFAFAFAFAF8F8F88D8D8DB2B2B2
                FFFFFFF1F1F1FFFFFFFFFFFFFCFCFCEBEBEBECECECF9F9F9FFFFFFB3B3B39292
                928E8E8ECBCBCBF9F9F9F3F3F3ECECECB6B6B6A0A0A0F8F8F8F4F4F4F5F5F5F7
                F7F7898989AEAEAEFFFFFFDFDFDFCFCFCFFFFFFFFCFCFCEBEBEBECECECF9F9F9
                FFFFFF9D9D9D383838979797CECECE787878CECECE838383A7A7A7B9B9B9DDDD
                DDCBCBCBA8A8A8AFAFAFEDEDEDDDDDDDD0D0D0D8D8D8C6C6C6FEFEFEFEFEFEEB
                EBEBECECECF9F9F9FFFFFFB3B3B38F8F8FABABABB1B1B17E7E7EC3C3C3979797
                A9A9A9AAAAAADFDFDFBABABA9C9C9CA4A4A4ECECECE1E1E1CFCFCFD3D3D3AEAE
                AEFFFFFFFDFDFDEBEBEBECECECF9F9F9FFFFFFFFFFFFFFFFFFFFFFFF8585855C
                5C5C8787873A3A3AA8A8A8FFFFFFCDCDCD8E8E8E5F5F5F7D7D7DDCDCDCE5E5E5
                B8B8B8ABABAB9B9B9BFFFFFFFEFEFEEBEBEBECECECF9F9F9FFFFFFFCFCFCF7F7
                F7FEFEFEB7B7B78F8F8F888888939393BABABAF8F8F8C3C3C3ACACAC94949497
                9797B0B0B0CBCBCBB8B8B8ACACACACACACFEFEFEFEFEFEEBEBEBECECECFAFAFA
                FFFFFFCCCCCCACACACACACAC5C5C5C6767679292924B4B4B898989989898A2A2
                A2A1A1A16D6D6D777777737373767676C2C2C2B5B5B5A2A2A2FFFFFFFEFEFEEB
                EBEBECECECFAFAFAFFFFFFCCCCCCB1B1B1A1A1A19393939999998E8E8E9A9A9A
                9999999494949E9E9EB9B9B9939393999999989898979797B9B9B9B5B5B5ACAC
                ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFB9B9B988888899999962626266
                66669191914F4F4F828282707070A2A2A2A1A1A16B6B6B7B7B7B7373736F6F6F
                C6C6C6B5B5B5A1A1A1FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB4B4B48383
                838C8C8C9A9A9A9999999090909A9A9A999999969696A1A1A1B9B9B993939399
                99999898989A9A9ABBBBBBB6B6B6ACACACFFFFFFFDFDFDEBEBEBECECECFAFAFA
                FFFFFFBCBCBC8D8D8D9D9D9D6161616666669191914E4E4E838383777777A2A2
                A2A0A0A06B6B6B7A7A7A747474717171C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEB
                EBEBECECECFAFAFAFFFFFFBABABA8D8D8D9292929999999999999090909A9A9A
                999999969696A1A1A1B9B9B99393939999999898989A9A9ABBBBBBB6B6B6ACAC
                ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFBCBCBC8D8D8D9D9D9D61616166
                66669191914E4E4E838383777777A2A2A2A0A0A06B6B6B7A7A7A747474717171
                C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB9B9B98B8B
                8B9191919999999999999090909A9A9A999999969696A1A1A1B9B9B993939399
                99999898989A9A9ABBBBBBB6B6B6ACACACFFFFFFFDFDFDEBEBEBECECECFAFAFA
                FFFFFFBCBCBC8D8D8D9D9D9D6161616666669191914E4E4E838383777777A2A2
                A2A0A0A06B6B6B7A7A7A747474717171C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEB
                EBEBECECECFAFAFAFFFFFFB9B9B98B8B8B9191919999999999999090909A9A9A
                999999969696A1A1A1B9B9B99393939999999898989A9A9ABBBBBBB6B6B6ACAC
                ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFBCBCBC8D8D8D9D9D9D61616166
                66669191914E4E4E838383777777A2A2A2A0A0A06B6B6B7A7A7A747474717171
                C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB9B9B98B8B
                8B9191919999999999999090909A9A9A999999969696A1A1A1B9B9B993939399
                99999898989A9A9ABBBBBBB6B6B6ACACACFFFFFFFDFDFDEBEBEBECECECFAFAFA
                FFFFFFBCBCBC8D8D8D9D9D9D6161616666669191914E4E4E838383777777A2A2
                A2A0A0A06B6B6B7A7A7A747474717171C5C5C5B4B4B4A1A1A1FFFFFFFEFEFEEB
                EBEBECECECFAFAFAFFFFFFB9B9B98B8B8B9191919999999797978F8F8F9A9A9A
                999999969696A1A1A1B9B9B99393939999999898989A9A9ABBBBBBB6B6B6ACAC
                ACFFFFFFFDFDFDEBEBEBECECECFAFAFAFFFFFFB8B8B88585859494945E5E5E60
                60608888884141417A7A7A6E6E6E9B9B9B999999606060707070696969676767
                C0C0C0AFAFAF999999FFFFFFFEFEFEEBEBEBECECECFAFAFAFFFFFFB4B4B48383
                838888889696969A9A9A979797999999999999979797A5A5A5B5B5B594949499
                9999999999969696B5B5B5B1B1B1ACACACFEFEFEFEFEFEEBEBEBECECECFAFAFA
                FFFFFFD8D8D8BDBDBDC4C4C4A1A1A1A5A5A5BEBEBE969696B5B5B5AFAFAFC9C9
                C9C6C6C6A7A7A7B5B5B5AFAFAFABABABDDDDDDD2D2D2C7C7C7FFFFFFFDFDFDEB
                EBEBECECECFAFAFAFFFFFFD4D4D4B8B8B8C0C0C0A9A9A9949494A4A4A49C9C9C
                BCBCBCAAAAAAC5C5C5C3C3C3A5A5A5B0B0B0AAAAAAA8A8A8DADADACFCFCFC5C5
                C5FFFFFFFDFDFDEBEBEBEBEBEBFAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEEBEBEBEBEBEBF9F9F9FFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCE9E9E9F3F3F3EEEEEE
                F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
                F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0EEEEEEEF
                EFEFF2F2F2EDEDEDEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEF
                EFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEF
                EFEFEFEFEEEEEEEFEFEFF8F8F8F4F4F4F2F2F2F3F3F3F3F3F3F3F3F3F3F3F3F3
                F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                F3F3F3F3F3F3F3F3F3F2F2F2F3F3F3F8F8F8F8F8F8F5F5F5F2F2F2F3F3F3F3F3
                F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3
                F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F3F2F2F2F3F3F3F7F7F7}
              Layout = blGlyphTop
              NumGlyphs = 2
              ParentFont = False
              TabOrder = 4
              OnClick = btnBoletoClick
            end
          end
        end
      end
      object tsAuditoria: TTabSheet
        Caption = 'Auditoria'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 2
        ParentFont = False
        object pnlAuditoria: TPanel
          Left = 0
          Top = 0
          Width = 1110
          Height = 535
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
            Top = 474
            Width = 1100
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
              Width = 1090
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
                Left = 666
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
                Left = 573
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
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
                Left = 390
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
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
                Left = 481
                Top = 13
                Width = 18
                Height = 18
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                  000000180806000000E0773DF80000000467414D410000B18F0BFC6105000000
                  097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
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
              object Label1: TLabel
                Left = 374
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
              object Label2: TLabel
                Left = 460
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
              object Label3: TLabel
                Left = 556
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
              object Label4: TLabel
                Left = 635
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
            Top = 84
            Width = 1100
            Height = 390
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
                Width = 278
              end
            end
            object cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView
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
            object cxGridLevel3: TcxGridLevel
              GridView = cxgrdbtblvw1
              object cxgrdlvlCadastroLevel2: TcxGridLevel
                GridView = cxgrdbtblvwCadastroDBTableView2
              end
            end
          end
          object gpbDadosLocalizacao: TGroupBox
            Left = 5
            Top = 5
            Width = 1100
            Height = 79
            Align = alTop
            Caption = ' Dados de localiza'#231#227'o geogr'#225'fica do envio do pedido '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object lbl62: TLabel
              Left = 7
              Top = 19
              Width = 108
              Height = 13
              Caption = 'C'#243'd. Pedido Recep'#231#227'o'
              FocusControl = dbedtLOC_PEDIDO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl63: TLabel
              Left = 121
              Top = 19
              Width = 58
              Height = 13
              Caption = 'Data e Hora'
              FocusControl = dbedtLOC_DATA_HORA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl64: TLabel
              Left = 251
              Top = 19
              Width = 51
              Height = 13
              Caption = 'Endere'#231'o*'
              FocusControl = dbedtLOC_ENDERECO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl65: TLabel
              Left = 862
              Top = 19
              Width = 39
              Height = 13
              Caption = 'Latitude'
              FocusControl = dbedtLOC_LATITUDE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl66: TLabel
              Left = 978
              Top = 19
              Width = 47
              Height = 13
              Caption = 'Longitude'
              FocusControl = dbedtLOC_LONGITUDE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl67: TLabel
              Left = 7
              Top = 61
              Width = 1081
              Height = 13
              Caption = 
                '* Endere'#231'o mais pr'#243'ximo obtido atrav'#233's das coordenas geogr'#225'ficas' +
                ' fornecidas pelo aparelho. Os valores e a precis'#227'o podem variar ' +
                'de acordo com diversos fatores. A localiza'#231#227'o '#233' aproximada e ser' +
                've apenas como refer'#234'ncia.'
              FocusControl = dbedtLOC_ENDERECO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtLOC_PEDIDO: TDBEdit
              Left = 7
              Top = 35
              Width = 108
              Height = 21
              DataField = 'LOC_PEDIDO'
              DataSource = DMPedidoVenda.dsLOCALIZACAO_GEOGRAFICA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ReadOnly = True
              TabOrder = 0
            end
            object dbedtLOC_DATA_HORA: TDBEdit
              Left = 121
              Top = 35
              Width = 124
              Height = 21
              DataField = 'LOC_DATA_HORA'
              DataSource = DMPedidoVenda.dsLOCALIZACAO_GEOGRAFICA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ReadOnly = True
              TabOrder = 1
            end
            object dbedtLOC_ENDERECO: TDBEdit
              Left = 251
              Top = 35
              Width = 605
              Height = 21
              DataField = 'LOC_ENDERECO'
              DataSource = DMPedidoVenda.dsLOCALIZACAO_GEOGRAFICA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ReadOnly = True
              TabOrder = 2
            end
            object dbedtLOC_LATITUDE: TDBEdit
              Left = 862
              Top = 35
              Width = 110
              Height = 21
              DataField = 'LOC_LATITUDE'
              DataSource = DMPedidoVenda.dsLOCALIZACAO_GEOGRAFICA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ReadOnly = True
              TabOrder = 3
            end
            object dbedtLOC_LONGITUDE: TDBEdit
              Left = 978
              Top = 35
              Width = 110
              Height = 21
              DataField = 'LOC_LONGITUDE'
              DataSource = DMPedidoVenda.dsLOCALIZACAO_GEOGRAFICA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ReadOnly = True
              TabOrder = 4
            end
          end
        end
      end
    end
    object pnlTotais: TPanel
      Left = 2
      Top = 565
      Width = 1118
      Height = 68
      Align = alBottom
      BevelOuter = bvNone
      Caption = 'pnlTotais'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      Padding.Left = 3
      Padding.Right = 3
      Padding.Bottom = 3
      ParentFont = False
      ShowCaption = False
      TabOrder = 1
      ExplicitTop = 564
      ExplicitWidth = 1114
      object grpTotalizadores: TGroupBox
        Left = 3
        Top = 0
        Width = 1112
        Height = 65
        Align = alClient
        Caption = '| Totalizadores |'
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 1108
        object lbl13: TLabel
          Left = 973
          Top = 15
          Width = 70
          Height = 13
          Caption = 'Total Pedido'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl10: TLabel
          Left = 838
          Top = 15
          Width = 85
          Height = 13
          Caption = 'Total Desconto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl32: TLabel
          Left = 703
          Top = 15
          Width = 53
          Height = 13
          Caption = 'Sub Total'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object dbedtFC_TOTAL_NOTA: TcxDBCurrencyEdit
          Left = 973
          Top = 31
          DataBinding.DataField = 'PEV_VALOR_TOTAL'
          DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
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
          TabOrder = 0
          Width = 129
        end
        object dbedtPEV_VALOR_DESCONTO: TcxDBCurrencyEdit
          Left = 838
          Top = 31
          DataBinding.DataField = 'PEV_VALOR_DESCONTO'
          DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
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
          TabOrder = 1
          Width = 129
        end
        object dbedtFC_PEDIDO_SUBTOTAL: TcxDBCurrencyEdit
          Left = 703
          Top = 31
          DataBinding.DataField = 'FC_PEDIDO_SUBTOTAL'
          DataBinding.DataSource = DMPedidoVenda.dsTB_PEDIDO_VENDA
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
          TabOrder = 2
          Width = 129
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 288
    Top = 469
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 184
    Top = 445
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 672
    Top = 341
    PixelsPerInch = 96
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxgrdItensPedido
    PopupMenus = <>
    Left = 456
    Top = 248
  end
  object pmOpcoes: TPopupMenu
    Images = DMBase.ilOpcoes
    Left = 240
    Top = 248
    object Exportar1: TMenuItem
      Caption = 'Exportar'
      ImageIndex = 4
      object ImprimirDados: TMenuItem
        Caption = 'Imprimir Dados'
        ImageIndex = 3
        OnClick = ImprimirDadosClick
      end
      object ExportarrExcel: TMenuItem
        Caption = 'Exportar Excel'
        ImageIndex = 0
        OnClick = ExportarrExcelClick
      end
      object ExportarTexto1: TMenuItem
        Caption = 'Exportar Texto'
        ImageIndex = 2
        OnClick = ExportarTexto1Click
      end
      object ExportarHTML: TMenuItem
        Caption = 'Exportar HTML'
        ImageIndex = 1
        OnClick = ExportarHTMLClick
      end
    end
    object ExpandirAgrupamentos1: TMenuItem
      Caption = 'Expandir Agrupamentos'
      ImageIndex = 5
      OnClick = ExpandirAgrupamentos1Click
    end
    object FecharGrupos1: TMenuItem
      Caption = 'Fechar Agrupamentos'
      ImageIndex = 6
      OnClick = FecharGrupos1Click
    end
    object SalvarGrade1: TMenuItem
      Caption = 'Salvar Grade'
      ImageIndex = 9
      OnClick = SalvarGrade1Click
    end
    object RestaurarGradeDefault1: TMenuItem
      Caption = 'Resetar Grade'
      ImageIndex = 10
      OnClick = RestaurarGradeDefault1Click
    end
  end
  object ilImagem: TImageList
    ColorDepth = cd32Bit
    Left = 768
    Top = 184
  end
  object dxComponentPrinter: TdxComponentPrinter
    CurrentLink = dxComponentPrinterLink1
    PreviewOptions.ShowExplorer = True
    Version = 0
    Left = 336
    Top = 248
    PixelsPerInch = 96
    object dxComponentPrinterLink1: TdxGridReportLink
      PrinterPage.DMPaper = 9
      PrinterPage.Footer = 6350
      PrinterPage.GrayShading = True
      PrinterPage.Header = 6350
      PrinterPage.Margins.Bottom = 12700
      PrinterPage.Margins.Left = 12700
      PrinterPage.Margins.Right = 12700
      PrinterPage.Margins.Top = 12700
      PrinterPage.PageHeader.LeftTitle.Strings = (
        '')
      PrinterPage.PageSize.X = 210000
      PrinterPage.PageSize.Y = 297000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 2
      ReportDocument.CreationDate = 42404.579660092590000000
      OptionsCards.AutoWidth = True
      OptionsCards.InterCardsSpaceHorz = 2
      OptionsCards.InterCardsSpaceVert = 2
      OptionsCards.KeepSameHeight = False
      OptionsSelection.ProcessExactSelection = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 176
    Top = 208
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
    end
  end
end
