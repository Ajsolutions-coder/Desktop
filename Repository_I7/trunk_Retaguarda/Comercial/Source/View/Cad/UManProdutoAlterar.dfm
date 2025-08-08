inherited FrmManProdutoAlterar: TFrmManProdutoAlterar
  Caption = 'Manuten'#231#227'o de Produtos - Alterar V'#225'rios Produtos'
  ClientHeight = 708
  ClientWidth = 1071
  OnClose = FormClose
  ExplicitWidth = 1077
  ExplicitHeight = 737
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 668
    Width = 1071
    Height = 40
    ExplicitTop = 668
    ExplicitWidth = 1071
    ExplicitHeight = 40
    inherited btnFechar: TBitBtn
      Left = 942
      Top = 4
      ExplicitLeft = 942
      ExplicitTop = 4
    end
    inherited btnCancelar: TBitBtn
      Left = 815
      Top = 4
      ExplicitLeft = 815
      ExplicitTop = 4
    end
    inherited btnConfirmar: TBitBtn
      Left = 941
      Top = 4
      ExplicitLeft = 941
      ExplicitTop = 4
    end
  end
  inherited pnlDados: TPanel
    Width = 1071
    Height = 668
    ExplicitWidth = 1071
    ExplicitHeight = 668
    inherited pgcManutencao: TPageControl
      Width = 1067
      Height = 664
      ExplicitWidth = 1067
      ExplicitHeight = 664
      inherited tsDadosPrincipais: TTabSheet
        TabVisible = False
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 1059
        ExplicitHeight = 654
        inherited pnlDadosPrincipais: TPanel
          Width = 1059
          Height = 654
          ExplicitWidth = 1059
          ExplicitHeight = 654
          object grpDadosFiscais: TGroupBox
            Tag = 1
            AlignWithMargins = True
            Left = 5
            Top = 118
            Width = 1049
            Height = 531
            Align = alClient
            Caption = '| Dados Fiscais |'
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
            ExplicitTop = 125
            ExplicitHeight = 524
            DesignSize = (
              1049
              531)
            object Label26: TLabel
              Left = 9
              Top = 20
              Width = 61
              Height = 13
              Caption = 'Tipo Produto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label51: TLabel
              Left = 9
              Top = 62
              Width = 34
              Height = 13
              Caption = 'Origem'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl34: TLabel
              Left = 887
              Top = 20
              Width = 22
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'NCM'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 731
            end
            object btnAlterarNCM: TSpeedButton
              Left = 1008
              Top = 36
              Width = 25
              Height = 21
              Hint = 'Editar Cliente'
              Anchors = [akTop, akRight]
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
              OnClick = btnAlterarNCMClick
              ExplicitLeft = 852
            end
            object btnIncluirNCM: TSpeedButton
              Left = 982
              Top = 36
              Width = 25
              Height = 21
              Hint = 'Incluir Cliente'
              Anchors = [akTop, akRight]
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
              OnClick = btnIncluirNCMClick
              ExplicitLeft = 826
            end
            object Label29: TLabel
              Left = 313
              Top = 20
              Width = 54
              Height = 13
              Caption = 'Grupo Trib.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnAlterarGrupoTrib: TSpeedButton
              Left = 417
              Top = 36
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
              OnClick = btnAlterarGrupoTribClick
            end
            object btnIncluirGrupoNCM: TSpeedButton
              Left = 391
              Top = 36
              Width = 25
              Height = 21
              Hint = 'Incluir Cliente'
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
              OnClick = btnIncluirGrupoNCMClick
            end
            object Label30: TLabel
              Left = 443
              Top = 20
              Width = 147
              Height = 13
              Caption = 'Descri'#231#227'o Grupo de Tributa'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object grpIPI: TGroupBox
              Left = 5
              Top = 253
              Width = 1039
              Height = 62
              Align = alBottom
              Caption = '| IPI |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 5
              ExplicitTop = 246
              DesignSize = (
                1039
                62)
              object Label19: TLabel
                Left = 920
                Top = 18
                Width = 61
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Aliquota (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
                ExplicitLeft = 764
              end
              object Label8: TLabel
                Left = 11
                Top = 17
                Width = 155
                Height = 13
                Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtPRDT_IPI_ALIQ: TJvDBCalcEdit
                Left = 920
                Top = 33
                Width = 82
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Anchors = [akTop, akRight]
                ParentFont = False
                TabOrder = 1
                DecimalPlacesAlwaysShown = True
                DataField = 'PRDT_IPI_ALIQ'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
              end
              object dbcbbPRDT_IPI_CST: TJvDBComboBox
                Left = 11
                Top = 33
                Width = 903
                Height = 21
                Style = csOwnerDrawVariable
                DataField = 'PRDT_IPI_CST'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Anchors = [akLeft, akTop, akRight]
                ItemHeight = 15
                Items.Strings = (
                  ''
                  '00 - ENTRADA COM RECUPERA'#199#195'O DE CR'#201'DITO'
                  '01 - ENTRADA TRIBUT'#193'VEL COM AL'#205'QUOTA ZERO'
                  '02 - ENTRADA ISENTA'
                  '03 - ENTRADA N'#195'O-TRIBUTADA'
                  '04 - ENTRADA IMUNE'
                  '05 - ENTRADA COM SUSPENS'#195'O'
                  '49 - OUTRAS ENTRADAS'
                  '50 - SA'#205'DA TRIBUTADA'
                  '51 - SA'#205'DA TRIBUT'#193'VEL COM AL'#205'QUOTA ZERO'
                  '52 - SA'#205'DA ISENTA'
                  '53 - SA'#205'DA N'#195'O-TRIBUTADA'
                  '54 - SA'#205'DA IMUNE'
                  '55 - SA'#205'DA COM SUSPENS'#195'O'
                  '99 - OUTRAS SA'#205'DAS')
                ParentFont = False
                TabOrder = 0
                Values.Strings = (
                  ''
                  '00'
                  '01'
                  '02'
                  '03'
                  '04'
                  '05'
                  '49'
                  '50'
                  '51'
                  '52'
                  '53'
                  '54'
                  '55'
                  '99')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
            end
            object dbcbbPRDT_TIPO_PRODUTO: TJvDBComboBox
              Left = 9
              Top = 36
              Width = 299
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PRDT_TIPO_PRODUTO'
              DataSource = DMProduto.dsPRODUTO_ALTERAR
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '2'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                ''
                '00 - MERCADORIA PARA REVENDA'
                '01 - MAT'#201'RIA-PRIMA'
                '02 - EMBALAGEM'
                '03 - PRODUTO EM PROCESSO'
                '04 - PRODUTO ACABADO'
                '05 - SUBPRODUTO'
                '06 - PRODUTO INTERMEDI'#193'RIO'
                '07 - MATERIAL DE USO E CONSUMO'
                '08 - ATIVO IMOBILIZADO'
                '09 - SERVI'#199'OS'
                '10 - OUTROS INSUMOS'
                '99 - OUTRAS')
              ParentFont = False
              TabOrder = 0
              UpdateFieldImmediatelly = True
              Values.Strings = (
                ''
                '00'
                '01'
                '02'
                '03'
                '04'
                '05'
                '06'
                '07'
                '08'
                '09'
                '10'
                '99')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object grpPIS: TGroupBox
              Left = 5
              Top = 315
              Width = 1039
              Height = 106
              Align = alBottom
              Caption = '| PIS |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 6
              ExplicitTop = 308
              DesignSize = (
                1039
                106)
              object Label38: TLabel
                Left = 921
                Top = 18
                Width = 61
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Al'#237'quota (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
                ExplicitLeft = 764
              end
              object Label39: TLabel
                Left = 11
                Top = 18
                Width = 225
                Height = 13
                Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria - PIS de Sa'#237'da'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label43: TLabel
                Left = 11
                Top = 61
                Width = 237
                Height = 13
                Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria - PIS de Entrada'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label44: TLabel
                Left = 921
                Top = 61
                Width = 61
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Al'#237'quota (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
                ExplicitLeft = 764
              end
              object Label40: TLabel
                Left = 809
                Top = 18
                Width = 40
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Nat. PIS'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
                ExplicitLeft = 652
              end
              object dbedtPRDT_PIS_ALIQ_SAI: TJvDBCalcEdit
                Left = 921
                Top = 34
                Width = 82
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Anchors = [akTop, akRight]
                ParentFont = False
                TabOrder = 2
                DecimalPlacesAlwaysShown = True
                DataField = 'PRDT_PIS_ALIQ_SAI'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
              end
              object dbcbbPRDT_PIS_CST_SAI: TJvDBComboBox
                Left = 11
                Top = 34
                Width = 790
                Height = 21
                Style = csOwnerDrawVariable
                DataField = 'PRDT_PIS_CST_SAI'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Anchors = [akLeft, akTop, akRight]
                ItemHeight = 15
                Items.Strings = (
                  ''
                  '01 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA B'#193'SICA'
                  '02 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA DIFERENCIADA'
                  
                    '03 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA POR UNIDADE DE MEDIDA DE P' +
                    'RODUTO'
                  '04 - OPERA'#199#195'O TRIBUT'#193'VEL MONOF'#193'SICA - REVENDA A AL'#205'QUOTA ZERO'
                  '05 - OPERA'#199#195'O TRIBUT'#193'VEL POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '06 - OPERA'#199#195'O TRIBUT'#193'VEL A AL'#205'QUOTA ZERO'
                  '07 - OPERA'#199#195'O ISENTA DA CONTRIBUI'#199#195'O'
                  '08 - OPERA'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '09 - OPERA'#199#195'O COM SUSPENS'#195'O DA CONTRIBUI'#199#195'O'
                  '49 - OUTRAS OPERA'#199#213'ES DE SA'#205'DA'
                  
                    '50 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '51 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '52 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA DE EXPORTA'#199#195'O'
                  
                    '53 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '54 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '55 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS N'#195'O T' +
                    'RIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '56 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '60 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '61 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '62 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA DE EXPORTA'#199#195'O'
                  
                    '63 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '64 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '65 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '66 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199 +
                    #195'O'
                  '67 - CR'#201'DITO PRESUMIDO - OUTRAS OPERA'#199#213'ES'
                  '70 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM DIREITO A CR'#201'DITO'
                  '71 - OPERA'#199#195'O DE AQUISI'#199#195'O COM ISEN'#199#195'O'
                  '72 - OPERA'#199#195'O DE AQUISI'#199#195'O COM SUSPENS'#195'O'
                  '73 - OPERA'#199#195'O DE AQUISI'#199#195'O A AL'#205'QUOTA ZERO'
                  '74 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '75 - OPERA'#199#195'O DE AQUISI'#199#195'O POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '98 - OUTRAS OPERA'#199#213'ES DE ENTRADA'
                  '99 - OUTRAS OPERA'#199#213'ES')
                ParentFont = False
                TabOrder = 0
                Values.Strings = (
                  ''
                  '01'
                  '02'
                  '03'
                  '04'
                  '05'
                  '06'
                  '07'
                  '08'
                  '09'
                  '49'
                  '50'
                  '51'
                  '52'
                  '53'
                  '54'
                  '55'
                  '56'
                  '60'
                  '61'
                  '62'
                  '63'
                  '64'
                  '65'
                  '66'
                  '67'
                  '70'
                  '71'
                  '72'
                  '73'
                  '74'
                  '75'
                  '98'
                  '99')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbcbbPRDT_PIS_CST_ENT: TJvDBComboBox
                Left = 11
                Top = 77
                Width = 904
                Height = 21
                Style = csOwnerDrawVariable
                DataField = 'PRDT_PIS_CST_ENT'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Anchors = [akLeft, akTop, akRight]
                ItemHeight = 15
                Items.Strings = (
                  ''
                  '01 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA B'#193'SICA'
                  '02 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA DIFERENCIADA'
                  
                    '03 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA POR UNIDADE DE MEDIDA DE P' +
                    'RODUTO'
                  '04 - OPERA'#199#195'O TRIBUT'#193'VEL MONOF'#193'SICA - REVENDA A AL'#205'QUOTA ZERO'
                  '05 - OPERA'#199#195'O TRIBUT'#193'VEL POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '06 - OPERA'#199#195'O TRIBUT'#193'VEL A AL'#205'QUOTA ZERO'
                  '07 - OPERA'#199#195'O ISENTA DA CONTRIBUI'#199#195'O'
                  '08 - OPERA'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '09 - OPERA'#199#195'O COM SUSPENS'#195'O DA CONTRIBUI'#199#195'O'
                  '49 - OUTRAS OPERA'#199#213'ES DE SA'#205'DA'
                  
                    '50 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '51 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '52 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA DE EXPORTA'#199#195'O'
                  
                    '53 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '54 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '55 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS N'#195'O T' +
                    'RIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '56 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '60 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '61 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '62 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA DE EXPORTA'#199#195'O'
                  
                    '63 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '64 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '65 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '66 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199 +
                    #195'O'
                  '67 - CR'#201'DITO PRESUMIDO - OUTRAS OPERA'#199#213'ES'
                  '70 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM DIREITO A CR'#201'DITO'
                  '71 - OPERA'#199#195'O DE AQUISI'#199#195'O COM ISEN'#199#195'O'
                  '72 - OPERA'#199#195'O DE AQUISI'#199#195'O COM SUSPENS'#195'O'
                  '73 - OPERA'#199#195'O DE AQUISI'#199#195'O A AL'#205'QUOTA ZERO'
                  '74 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '75 - OPERA'#199#195'O DE AQUISI'#199#195'O POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '98 - OUTRAS OPERA'#199#213'ES DE ENTRADA'
                  '99 - OUTRAS OPERA'#199#213'ES')
                ParentFont = False
                TabOrder = 3
                Values.Strings = (
                  ''
                  '01'
                  '02'
                  '03'
                  '04'
                  '05'
                  '06'
                  '07'
                  '08'
                  '09'
                  '49'
                  '50'
                  '51'
                  '52'
                  '53'
                  '54'
                  '55'
                  '56'
                  '60'
                  '61'
                  '62'
                  '63'
                  '64'
                  '65'
                  '66'
                  '67'
                  '70'
                  '71'
                  '72'
                  '73'
                  '74'
                  '75'
                  '98'
                  '99')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtPRDT_PIS_ALIQ_ENT: TJvDBCalcEdit
                Left = 921
                Top = 78
                Width = 82
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Anchors = [akTop, akRight]
                ParentFont = False
                TabOrder = 4
                DecimalPlacesAlwaysShown = True
                DataField = 'PRDT_PIS_ALIQ_ENT'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
              end
              object dbedtPRDT_PIS_NAT: TcxDBTextEdit
                Left = 809
                Top = 34
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'PRDT_PIS_NAT'
                DataBinding.DataSource = DMProduto.dsPRODUTO_ALTERAR
                ParentFont = False
                TabOrder = 1
                Width = 106
              end
            end
            object grpCONFINS: TGroupBox
              Left = 5
              Top = 421
              Width = 1039
              Height = 105
              Align = alBottom
              Caption = '| COFINS |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 7
              ExplicitTop = 414
              DesignSize = (
                1039
                105)
              object Label42: TLabel
                Left = 920
                Top = 17
                Width = 64
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Al'#237'quota  (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
                ExplicitLeft = 764
              end
              object Label45: TLabel
                Left = 11
                Top = 17
                Width = 247
                Height = 13
                Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria - COFINS de Sa'#237'da'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label46: TLabel
                Left = 11
                Top = 60
                Width = 259
                Height = 13
                Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria - COFINS de Entrada'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label48: TLabel
                Left = 920
                Top = 60
                Width = 61
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Al'#237'quota (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
                ExplicitLeft = 764
              end
              object Label49: TLabel
                Left = 808
                Top = 17
                Width = 62
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Nat. COFINS'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
                ExplicitLeft = 652
              end
              object dbedtPRDT_CONFINS_ALIQ_SAI: TJvDBCalcEdit
                Left = 920
                Top = 33
                Width = 82
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Anchors = [akTop, akRight]
                ParentFont = False
                TabOrder = 2
                DecimalPlacesAlwaysShown = True
                DataField = 'PRDT_CONFINS_ALIQ_SAI'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
              end
              object dbcbbPRDT_CONFINS_CST_SAI: TJvDBComboBox
                Left = 11
                Top = 33
                Width = 789
                Height = 21
                Style = csOwnerDrawVariable
                DataField = 'PRDT_CONFINS_CST_SAI'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Anchors = [akLeft, akTop, akRight]
                ItemHeight = 15
                Items.Strings = (
                  ''
                  '01 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA B'#193'SICA'
                  '02 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA DIFERENCIADA'
                  
                    '03 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA POR UNIDADE DE MEDIDA DE P' +
                    'RODUTO'
                  '04 - OPERA'#199#195'O TRIBUT'#193'VEL MONOF'#193'SICA - REVENDA A AL'#205'QUOTA ZERO'
                  '05 - OPERA'#199#195'O TRIBUT'#193'VEL POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '06 - OPERA'#199#195'O TRIBUT'#193'VEL A AL'#205'QUOTA ZERO'
                  '07 - OPERA'#199#195'O ISENTA DA CONTRIBUI'#199#195'O'
                  '08 - OPERA'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '09 - OPERA'#199#195'O COM SUSPENS'#195'O DA CONTRIBUI'#199#195'O'
                  '49 - OUTRAS OPERA'#199#213'ES DE SA'#205'DA'
                  
                    '50 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '51 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '52 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA DE EXPORTA'#199#195'O'
                  
                    '53 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '54 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '55 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS N'#195'O T' +
                    'RIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '56 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '60 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '61 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '62 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA DE EXPORTA'#199#195'O'
                  
                    '63 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '64 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '65 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '66 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199 +
                    #195'O'
                  '67 - CR'#201'DITO PRESUMIDO - OUTRAS OPERA'#199#213'ES'
                  '70 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM DIREITO A CR'#201'DITO'
                  '71 - OPERA'#199#195'O DE AQUISI'#199#195'O COM ISEN'#199#195'O'
                  '72 - OPERA'#199#195'O DE AQUISI'#199#195'O COM SUSPENS'#195'O'
                  '73 - OPERA'#199#195'O DE AQUISI'#199#195'O A AL'#205'QUOTA ZERO'
                  '74 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '75 - OPERA'#199#195'O DE AQUISI'#199#195'O POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '98 - OUTRAS OPERA'#199#213'ES DE ENTRADA'
                  '99 - OUTRAS OPERA'#199#213'ES')
                ParentFont = False
                TabOrder = 0
                Values.Strings = (
                  ''
                  '01'
                  '02'
                  '03'
                  '04'
                  '05'
                  '06'
                  '07'
                  '08'
                  '09'
                  '49'
                  '50'
                  '51'
                  '52'
                  '53'
                  '54'
                  '55'
                  '56'
                  '60'
                  '61'
                  '62'
                  '63'
                  '64'
                  '65'
                  '66'
                  '67'
                  '70'
                  '71'
                  '72'
                  '73'
                  '74'
                  '75'
                  '98'
                  '99')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbcbbPRDT_CONFINS_CST_ENT: TJvDBComboBox
                Left = 11
                Top = 76
                Width = 903
                Height = 21
                Style = csOwnerDrawVariable
                DataField = 'PRDT_CONFINS_CST_ENT'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Anchors = [akLeft, akTop, akRight]
                ItemHeight = 15
                Items.Strings = (
                  ''
                  '01 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA B'#193'SICA'
                  '02 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA DIFERENCIADA'
                  
                    '03 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA POR UNIDADE DE MEDIDA DE P' +
                    'RODUTO'
                  '04 - OPERA'#199#195'O TRIBUT'#193'VEL MONOF'#193'SICA - REVENDA A AL'#205'QUOTA ZERO'
                  '05 - OPERA'#199#195'O TRIBUT'#193'VEL POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '06 - OPERA'#199#195'O TRIBUT'#193'VEL A AL'#205'QUOTA ZERO'
                  '07 - OPERA'#199#195'O ISENTA DA CONTRIBUI'#199#195'O'
                  '08 - OPERA'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '09 - OPERA'#199#195'O COM SUSPENS'#195'O DA CONTRIBUI'#199#195'O'
                  '49 - OUTRAS OPERA'#199#213'ES DE SA'#205'DA'
                  
                    '50 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '51 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '52 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA DE EXPORTA'#199#195'O'
                  
                    '53 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '54 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '55 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS N'#195'O T' +
                    'RIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '56 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '60 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '61 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '62 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA DE EXPORTA'#199#195'O'
                  
                    '63 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '64 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '65 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '66 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199 +
                    #195'O'
                  '67 - CR'#201'DITO PRESUMIDO - OUTRAS OPERA'#199#213'ES'
                  '70 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM DIREITO A CR'#201'DITO'
                  '71 - OPERA'#199#195'O DE AQUISI'#199#195'O COM ISEN'#199#195'O'
                  '72 - OPERA'#199#195'O DE AQUISI'#199#195'O COM SUSPENS'#195'O'
                  '73 - OPERA'#199#195'O DE AQUISI'#199#195'O A AL'#205'QUOTA ZERO'
                  '74 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '75 - OPERA'#199#195'O DE AQUISI'#199#195'O POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '98 - OUTRAS OPERA'#199#213'ES DE ENTRADA'
                  '99 - OUTRAS OPERA'#199#213'ES')
                ParentFont = False
                TabOrder = 3
                Values.Strings = (
                  ''
                  '01'
                  '02'
                  '03'
                  '04'
                  '05'
                  '06'
                  '07'
                  '08'
                  '09'
                  '49'
                  '50'
                  '51'
                  '52'
                  '53'
                  '54'
                  '55'
                  '56'
                  '60'
                  '61'
                  '62'
                  '63'
                  '64'
                  '65'
                  '66'
                  '67'
                  '70'
                  '71'
                  '72'
                  '73'
                  '74'
                  '75'
                  '98'
                  '99')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtPRDT_CONFINS_ALIQ_ENT: TJvDBCalcEdit
                Left = 920
                Top = 77
                Width = 82
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Anchors = [akTop, akRight]
                ParentFont = False
                TabOrder = 4
                DecimalPlacesAlwaysShown = True
                DataField = 'PRDT_CONFINS_ALIQ_ENT'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
              end
              object dbedtPRDT_CONFINS_NAT: TcxDBTextEdit
                Left = 808
                Top = 33
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'PRDT_CONFINS_NAT'
                DataBinding.DataSource = DMProduto.dsPRODUTO_ALTERAR
                ParentFont = False
                TabOrder = 1
                Width = 106
              end
            end
            object dbcbbPRDT_ICMS_ORIGEM: TJvDBComboBox
              Left = 9
              Top = 78
              Width = 1024
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'PRDT_ICMS_ORIGEM'
              DataSource = DMProduto.dsPRODUTO_ALTERAR
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Anchors = [akLeft, akTop, akRight]
              ItemHeight = 15
              Items.Strings = (
                ''
                '0 - NACIONAL, EXCETO AS INDICADAS NOS C'#211'DIGOS 3, 4, 5 E 8.'
                
                  '1 - ESTRANGEIRA - IMPORTA'#199#195'O DIRETA, EXCETO A INDICADA NO C'#211'DIGO' +
                  ' 6.'
                
                  '2 - ESTRANGEIRA - ADQUIRIDA NO MERCADO INTERNO, EXCETO A INDICAD' +
                  'A NO C'#211'DIGO 7.'
                
                  '3 - NACIONAL, MERCADORIA OU BEM COM CONTE'#218'DO DE IMPORTA'#199#195'O SUPER' +
                  'IOR A 40% E INFERIOR OU IGUAL A 70%.'
                
                  '4 - NACIONAL, CUJA PRODU'#199#195'O TENHA SIDO FEITA EM CONFORMIDADE COM' +
                  ' OS PROCESSOS PRODUTIVOS B'#193'SICOS DE QUE TRATAM AS LEGISLA'#199#213'ES CI' +
                  'TADAS NOS AJUSTES.'
                
                  '5 - NACIONAL, MERCADORIA OU BEM COM CONTE'#218'DO DE IMPORTA'#199#195'O INFER' +
                  'IOR OU IGUAL A 40%.'
                
                  '6 - ESTRANGEIRA - IMPORTA'#199#195'O DIRETA, SEM SIMILAR NACIONAL, CONST' +
                  'ANTE EM LISTA DA CAMEX E G'#193'S NATURAL.'
                
                  '7 - ESTRANGEIRA - ADQUIRIDA NO MERCADO INTERNO, SEM SIMILAR NACI' +
                  'ONAL, CONSTANTE EM LISTA DA CAMEX E G'#193'S NATURAL.'
                
                  '8 - NACIONAL, MERCADORIA OU BEM COM CONTE'#218'DO DE IMPORTA'#199#195'O SUPER' +
                  'IOR A 70%.')
              ParentFont = False
              TabOrder = 4
              Values.Strings = (
                ''
                '0'
                '1'
                '2'
                '3'
                '4'
                '5'
                '6'
                '7'
                '8')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPRD_NCM: TJvDBComboEdit
              Left = 887
              Top = 36
              Width = 94
              Height = 21
              DataField = 'PRD_NCM'
              DataSource = DMProduto.dsPRODUTO_ALTERAR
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
              Anchors = [akTop, akRight]
              NumGlyphs = 2
              ParentFont = False
              TabOrder = 3
              OnButtonClick = dbedtPRD_NCMButtonClick
              OnExit = dbedtPRD_NCMExit
            end
            object dbedtPRDT_GRUPO_TRIB: TJvDBComboEdit
              Left = 313
              Top = 36
              Width = 77
              Height = 21
              DataField = 'PRDT_GRUPO_TRIB'
              DataSource = DMProduto.dsPRODUTO_ALTERAR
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
              TabOrder = 1
              OnButtonClick = dbedtPRDT_GRUPO_TRIBButtonClick
              OnExit = dbedtPRDT_GRUPO_TRIBExit
            end
            object edtGrupoTributacao: TcxTextEdit
              Left = 443
              Top = 36
              Anchors = [akLeft, akTop, akRight]
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 2
              Width = 437
            end
            object pgcICMS: TPageControl
              Left = 5
              Top = 114
              Width = 1039
              Height = 139
              ActivePage = tsSimplesNacional
              Align = alBottom
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              MultiLine = True
              ParentFont = False
              TabOrder = 8
              ExplicitTop = 107
              object tsSimplesNacional: TTabSheet
                Caption = 'Simples Nacional'
                ImageIndex = 1
                object pnl2: TPanel
                  Left = 0
                  Top = 0
                  Width = 1031
                  Height = 111
                  Align = alClient
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnl2'
                  Padding.Left = 3
                  Padding.Right = 3
                  Padding.Bottom = 3
                  ParentBackground = False
                  ShowCaption = False
                  TabOrder = 0
                  DesignSize = (
                    1031
                    111)
                  object lbl9: TLabel
                    Left = 10
                    Top = 5
                    Width = 245
                    Height = 13
                    Caption = 'CSOSN - C'#243'digo Situa'#231#227'o Optante Simples Nacional'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl10: TLabel
                    Left = 915
                    Top = 5
                    Width = 73
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Al'#237'q.Cr'#233'd.ICMS'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    ExplicitLeft = 955
                  end
                  object dbedtPRDT_ICMS_ALIQ_CRED: TJvDBCalcEdit
                    Left = 915
                    Top = 21
                    Width = 82
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Anchors = [akTop, akRight]
                    ParentFont = False
                    TabOrder = 0
                    DecimalPlacesAlwaysShown = True
                    DataField = 'PRDT_ICMS_ALIQ_CRED'
                    DataSource = DMProduto.dsPRODUTO_ALTERAR
                  end
                  object dbcbbPRDT_ICMS_CSOSN: TJvDBComboBox
                    Left = 10
                    Top = 21
                    Width = 899
                    Height = 21
                    Style = csOwnerDrawFixed
                    DataField = 'PRDT_ICMS_CSOSN'
                    DataSource = DMProduto.dsPRODUTO_ALTERAR
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = '2'
                    Font.Style = []
                    Anchors = [akLeft, akTop, akRight]
                    ItemHeight = 15
                    Items.Strings = (
                      ''
                      '101 - TRIBUTADA PELO SIMPLES NACIONAL COM PERMISS'#195'O DE CR'#201'DITO.'
                      '102 - TRIBUTADA PELO SIMPLES NACIONAL SEM PERMISS'#195'O DE CR'#201'DITO.'
                      
                        '103 - ISEN'#199#195'O DO ICMS NO SIMPLES NACIONAL PARA FAIXA DE RECEITA ' +
                        'BRUTA.'
                      
                        '201 - TRIBUTADA PELO SIMPLES NACIONAL COM PERMISS'#195'O DE CR'#201'DITO E' +
                        ' COM COBRAN'#199'A DO ICMS POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA.'
                      
                        '202 - TRIBUTADA PELO SIMPLES NACIONAL SEM PERMISS'#195'O DE CR'#201'DITO E' +
                        ' COM COBRAN'#199'A DO ICMS POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA.'
                      
                        '203 - ISEN'#199#195'O DO ICMS NO SIMPLES NACIONAL PARA FAIXA DE RECEITA ' +
                        'BRUTA E COM COBRAN'#199'A DO ICMS POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA.'
                      '300 - IMUNE.'
                      '400 - N'#195'O TRIBUTADA PELO SIMPLES NACIONAL.'
                      
                        '500 - ICMS COBRADO ANTERIORMENTE POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA (SU' +
                        'BSTITU'#205'DO) OU POR ANTECIPA'#199#195'O.'
                      '900 - OUTROS.')
                    ParentFont = False
                    TabOrder = 1
                    UpdateFieldImmediatelly = True
                    Values.Strings = (
                      ''
                      '101'
                      '102'
                      '103'
                      '201'
                      '202'
                      '203'
                      '300'
                      '400'
                      '500'
                      '900')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object GroupBox3: TGroupBox
                    AlignWithMargins = True
                    Left = 10
                    Top = 46
                    Width = 319
                    Height = 60
                    Caption = '| ICMS ST |'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentBackground = False
                    ParentColor = False
                    ParentFont = False
                    TabOrder = 2
                    object Label10: TLabel
                      Left = 11
                      Top = 16
                      Width = 58
                      Height = 13
                      Caption = 'Al'#237'q. ST (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object Label12: TLabel
                      Left = 110
                      Top = 16
                      Width = 43
                      Height = 13
                      Caption = 'MVA (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object Label13: TLabel
                      Left = 209
                      Top = 16
                      Width = 56
                      Height = 13
                      Caption = 'FCP ST (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object dbedtPRDT_ICMS_ST_ALIQ2: TJvDBCalcEdit
                      Left = 11
                      Top = 32
                      Width = 93
                      Height = 21
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 0
                      DecimalPlacesAlwaysShown = True
                      DataField = 'PRDT_ICMS_ST_ALIQ'
                      DataSource = DMProduto.dsPRODUTO_ALTERAR
                    end
                    object dbedtPRDT_ICMS_MVA2: TJvDBCalcEdit
                      Left = 110
                      Top = 32
                      Width = 93
                      Height = 21
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 1
                      DecimalPlacesAlwaysShown = True
                      DataField = 'PRDT_ICMS_MVA'
                      DataSource = DMProduto.dsPRODUTO_ALTERAR
                    end
                    object dbedtPRDT_FCP_ST_ALIQ2: TJvDBCalcEdit
                      Left = 209
                      Top = 32
                      Width = 99
                      Height = 21
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 2
                      DecimalPlacesAlwaysShown = True
                      DataField = 'PRDT_FCP_ST_ALIQ'
                      DataSource = DMProduto.dsPRODUTO_ALTERAR
                    end
                  end
                end
              end
              object tsRegimeNormal: TTabSheet
                Caption = 'Regime Normal - ECF'
                object pnlICMSRegimeNormal: TPanel
                  Left = 0
                  Top = 0
                  Width = 1031
                  Height = 111
                  Align = alClient
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlICMSRegimeNormal'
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
                  DesignSize = (
                    1031
                    111)
                  object lbl11: TLabel
                    Left = 7
                    Top = 4
                    Width = 155
                    Height = 13
                    Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl57: TLabel
                    Left = 864
                    Top = 4
                    Width = 149
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'CEST - C'#243'digo Especificador ST'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ExplicitLeft = 709
                  end
                  object btnAlterarCest: TSpeedButton
                    Left = 999
                    Top = 19
                    Width = 25
                    Height = 21
                    Hint = 'Editar Cliente'
                    Anchors = [akTop, akRight]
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
                    OnClick = btnAlterarCestClick
                    ExplicitLeft = 844
                  end
                  object btnIncluirCest: TSpeedButton
                    Left = 973
                    Top = 19
                    Width = 25
                    Height = 21
                    Hint = 'Incluir Cliente'
                    Anchors = [akTop, akRight]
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
                    OnClick = btnIncluirCestClick
                    ExplicitLeft = 818
                  end
                  object Panel5: TPanel
                    Left = 5
                    Top = 40
                    Width = 1021
                    Height = 66
                    Align = alBottom
                    BevelOuter = bvNone
                    Caption = 'pnl1'
                    ShowCaption = False
                    TabOrder = 2
                    object grpICMS: TGroupBox
                      AlignWithMargins = True
                      Left = 3
                      Top = 3
                      Width = 306
                      Height = 60
                      Align = alLeft
                      Caption = '| ICMS |'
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
                      object lbl12: TLabel
                        Left = 8
                        Top = 16
                        Width = 61
                        Height = 13
                        Caption = 'Al'#237'quota (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label28: TLabel
                        Left = 107
                        Top = 16
                        Width = 61
                        Height = 13
                        Caption = 'Red. BC (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label52: TLabel
                        Left = 206
                        Top = 16
                        Width = 41
                        Height = 13
                        Caption = 'FCP (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object dbedtPRDT_ICMS_ALIQ: TJvDBCalcEdit
                        Left = 8
                        Top = 32
                        Width = 93
                        Height = 21
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 0
                        DecimalPlacesAlwaysShown = True
                        DataField = 'PRDT_ICMS_ALIQ'
                        DataSource = DMProduto.dsPRODUTO_ALTERAR
                      end
                      object dbedtPRDT_ICMS_RED_BC: TJvDBCalcEdit
                        Left = 107
                        Top = 32
                        Width = 93
                        Height = 21
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 1
                        DecimalPlacesAlwaysShown = True
                        DataField = 'PRDT_ICMS_RED_BC'
                        DataSource = DMProduto.dsPRODUTO_ALTERAR
                      end
                      object dbedtPRDT_FCP_ALIQ: TJvDBCalcEdit
                        Left = 206
                        Top = 32
                        Width = 93
                        Height = 21
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 2
                        DecimalPlacesAlwaysShown = True
                        DataField = 'PRDT_FCP_ALIQ'
                        DataSource = DMProduto.dsPRODUTO_ALTERAR
                      end
                    end
                    object grpICMSST: TGroupBox
                      AlignWithMargins = True
                      Left = 315
                      Top = 3
                      Width = 416
                      Height = 60
                      Align = alLeft
                      Caption = '| ICMS ST |'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentBackground = False
                      ParentColor = False
                      ParentFont = False
                      TabOrder = 1
                      object Label33: TLabel
                        Left = 11
                        Top = 16
                        Width = 58
                        Height = 13
                        Caption = 'Al'#237'q. ST (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label34: TLabel
                        Left = 209
                        Top = 16
                        Width = 80
                        Height = 13
                        Caption = 'Red. BC. ST (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object lbl18: TLabel
                        Left = 110
                        Top = 16
                        Width = 43
                        Height = 13
                        Caption = 'MVA (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object Label53: TLabel
                        Left = 308
                        Top = 16
                        Width = 56
                        Height = 13
                        Caption = 'FCP ST (%)'
                        Color = clBtnFace
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clNavy
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentColor = False
                        ParentFont = False
                      end
                      object dbedtPRDT_ICMS_ST_ALIQ: TJvDBCalcEdit
                        Left = 11
                        Top = 32
                        Width = 93
                        Height = 21
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 0
                        DecimalPlacesAlwaysShown = True
                        DataField = 'PRDT_ICMS_ST_ALIQ'
                        DataSource = DMProduto.dsPRODUTO_ALTERAR
                      end
                      object dbedtPRDT_ICMS_ST_RED_BC: TJvDBCalcEdit
                        Left = 209
                        Top = 32
                        Width = 93
                        Height = 21
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 2
                        DecimalPlacesAlwaysShown = True
                        DataField = 'PRDT_ICMS_ST_RED_BC'
                        DataSource = DMProduto.dsPRODUTO_ALTERAR
                      end
                      object dbedtPRDT_ICMS_MVA: TJvDBCalcEdit
                        Left = 110
                        Top = 32
                        Width = 93
                        Height = 21
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 1
                        DecimalPlacesAlwaysShown = True
                        DataField = 'PRDT_ICMS_MVA'
                        DataSource = DMProduto.dsPRODUTO_ALTERAR
                      end
                      object dbedtPRDT_FCP_ST_ALIQ: TJvDBCalcEdit
                        Left = 308
                        Top = 32
                        Width = 99
                        Height = 21
                        DisplayFormat = ',0.00'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 3
                        DecimalPlacesAlwaysShown = True
                        DataField = 'PRDT_FCP_ST_ALIQ'
                        DataSource = DMProduto.dsPRODUTO_ALTERAR
                      end
                    end
                    object GroupBox1: TGroupBox
                      AlignWithMargins = True
                      Left = 737
                      Top = 3
                      Width = 281
                      Height = 60
                      Align = alClient
                      Caption = '| Tributa'#231#227'o ECF |'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentBackground = False
                      ParentColor = False
                      ParentFont = False
                      TabOrder = 2
                      DesignSize = (
                        281
                        60)
                      object dbcbbPRDT_TRIBUTACAO_ECF: TJvDBComboBox
                        Left = 9
                        Top = 27
                        Width = 261
                        Height = 21
                        Style = csOwnerDrawVariable
                        DataField = 'PRDT_TRIBUTACAO_ECF'
                        DataSource = DMProduto.dsPRODUTO_ALTERAR
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = '2'
                        Font.Style = []
                        Anchors = [akLeft, akTop, akRight]
                        ItemHeight = 15
                        Items.Strings = (
                          ''
                          'TRIBUTADO'
                          'SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                          'ISENTO'
                          'N'#195'O INCID'#202'NCIA'
                          'ISS TRIBUTADO')
                        ParentFont = False
                        TabOrder = 0
                        UpdateFieldImmediatelly = True
                        Values.Strings = (
                          ''
                          'T'
                          'F'
                          'I'
                          'N'
                          'S')
                        ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                        ListSettings.OutfilteredValueFont.Color = clRed
                        ListSettings.OutfilteredValueFont.Height = -11
                        ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                        ListSettings.OutfilteredValueFont.Style = []
                      end
                    end
                  end
                  object dbcbbPRDT_ICMS_CST: TJvDBComboBox
                    Left = 7
                    Top = 19
                    Width = 851
                    Height = 21
                    Style = csOwnerDrawVariable
                    DataField = 'PRDT_ICMS_CST'
                    DataSource = DMProduto.dsPRODUTO_ALTERAR
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = '2'
                    Font.Style = []
                    Anchors = [akLeft, akTop, akRight]
                    ItemHeight = 15
                    Items.Strings = (
                      ''
                      '00 - TRIBUTADA INTEGRALMENTE '
                      '10 - TRIBUTADA E COM COBRAN'#199'A DO ICMS POR ST TRIBUT'#193'RIA '
                      '20 - COM REDU'#199#195'O DE BASE DE C'#193'LCULO '
                      '30 - ISENTA OU N'#195'O TRIBUTADA E COM COBRAN'#199'A DO ICMS POR ST '
                      '40 - ISENTA '
                      '41 - N'#195'O TRIBUTADA '
                      '50 - SUSPENS'#195'O '
                      '51 - DIFERIMENTO '
                      '60 - ICMS COBRADO ANTERIORMENTE POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA '
                      '70 - COM REDU'#199#195'O DE BASE DE C'#193'LCULO E COBRAN'#199'A DO ICMS POR ST '
                      '90 - OUTRAS  ')
                    ParentFont = False
                    TabOrder = 0
                    UpdateFieldImmediatelly = True
                    Values.Strings = (
                      ''
                      '00'
                      '10'
                      '20'
                      '30'
                      '40'
                      '41'
                      '50'
                      '51'
                      '60'
                      '70'
                      '90')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                    OnExit = dbcbbPRDT_ICMS_CSTExit
                  end
                  object dbedtPRDT_CEST: TJvDBComboEdit
                    Left = 864
                    Top = 19
                    Width = 108
                    Height = 21
                    DataField = 'PRDT_CEST'
                    DataSource = DMProduto.dsPRODUTO_ALTERAR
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
                    Anchors = [akTop, akRight]
                    NumGlyphs = 2
                    ParentFont = False
                    TabOrder = 1
                    OnButtonClick = dbedtPRDT_CESTButtonClick
                    OnExit = dbedtPRDT_CESTExit
                  end
                end
              end
            end
          end
          object pnlTopo: TPanel
            Left = 2
            Top = 2
            Width = 1055
            Height = 113
            Align = alTop
            BevelOuter = bvNone
            Caption = 'pnlTopo'
            ShowCaption = False
            TabOrder = 1
            object grpDadosProduto: TGroupBox
              Tag = 1
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 891
              Height = 107
              Align = alLeft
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
              ExplicitHeight = 113
              object lbl37: TLabel
                Left = 9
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
              object Label1: TLabel
                Left = 157
                Top = 20
                Width = 29
                Height = 13
                Caption = 'Grupo'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label2: TLabel
                Left = 219
                Top = 20
                Width = 81
                Height = 13
                Caption = 'Descri'#231#227'o Grupo '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label3: TLabel
                Left = 401
                Top = 20
                Width = 50
                Height = 13
                Caption = 'Sub Grupo'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label4: TLabel
                Left = 463
                Top = 20
                Width = 102
                Height = 13
                Caption = 'Descri'#231#227'o Sub Grupo '
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label5: TLabel
                Left = 645
                Top = 20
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
              object Label6: TLabel
                Left = 707
                Top = 20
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
              object lbl58: TLabel
                Left = 297
                Top = 62
                Width = 53
                Height = 13
                Caption = 'Fracionado'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl32: TLabel
                Left = 9
                Top = 62
                Width = 72
                Height = 13
                Caption = 'Unidade Venda'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl54: TLabel
                Left = 235
                Top = 62
                Width = 45
                Height = 13
                Caption = 'Comiss'#227'o'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label11: TLabel
                Left = 122
                Top = 62
                Width = 79
                Height = 13
                Caption = 'Unidade Compra'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl28: TLabel
                Left = 358
                Top = 62
                Width = 42
                Height = 13
                Caption = 'Exportar'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbPRD_STATUS: TJvDBComboBox
                Left = 9
                Top = 36
                Width = 142
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'PRD_STATUS'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  ''
                  'ATIVO'
                  'INATIVO'
                  'BALAN'#199'A')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  ''
                  'A'
                  'I'
                  'B')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtPRD_GRUPO: TJvDBComboEdit
                Left = 157
                Top = 36
                Width = 56
                Height = 21
                DataField = 'PRD_GRUPO'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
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
                TabOrder = 1
                OnButtonClick = dbedtPRD_GRUPOButtonClick
                OnExit = dbedtPRD_GRUPOExit
              end
              object edtDescricaoGrupo: TcxTextEdit
                Left = 219
                Top = 36
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 2
                Width = 176
              end
              object dbedtPRD_SUB_GRUPO: TJvDBComboEdit
                Left = 401
                Top = 36
                Width = 56
                Height = 21
                DataField = 'PRD_SUB_GRUPO'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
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
                OnButtonClick = dbedtPRD_SUB_GRUPOButtonClick
                OnExit = dbedtPRD_SUB_GRUPOExit
              end
              object edtDescricaoSubGrupo: TcxTextEdit
                Left = 463
                Top = 36
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 4
                Width = 176
              end
              object dbedtPRD_MARCA: TJvDBComboEdit
                Left = 645
                Top = 36
                Width = 56
                Height = 21
                DataField = 'PRD_MARCA'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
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
                OnExit = dbedtPRD_MARCAExit
              end
              object edtDescricaoMarca: TcxTextEdit
                Left = 707
                Top = 36
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 6
                Width = 176
              end
              object dbcbbPRD_FRACIONADO: TJvDBComboBox
                Left = 297
                Top = 78
                Width = 55
                Height = 21
                Hint = 
                  'Informe se o produto '#233' Fracionado. Esta informa'#231#227'o ser'#225' '#250'til par' +
                  'a a gera'#231#227'o do invent'#225'rio.'
                Style = csOwnerDrawFixed
                DataField = 'PRD_FRACIONADO'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'N'#195'O'
                  'SIM')
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                TabOrder = 10
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'N'
                  'S')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object cbbPRD_UN_VENDA: TcxDBLookupComboBox
                Left = 9
                Top = 78
                DataBinding.DataField = 'PRD_UN_VENDA'
                DataBinding.DataSource = DMProduto.dsPRODUTO_ALTERAR
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.KeyFieldNames = 'UN_SIGLA'
                Properties.ListColumns = <
                  item
                    FieldName = 'UN_DESCRICAO'
                  end>
                Properties.ListOptions.ShowHeader = False
                Properties.ListSource = DMUnidadeMedida.dsPESQUISA_UNIDADE_MEDIDA
                TabOrder = 7
                Width = 107
              end
              object dbedtPRD_COMISSAO: TJvDBCalcEdit
                Left = 235
                Top = 78
                Width = 56
                Height = 21
                DisplayFormat = '#,##'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 9
                DecimalPlacesAlwaysShown = False
                DataField = 'PRD_COMISSAO'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
              end
              object dbcbbPRD_UN_COMPRA: TcxDBLookupComboBox
                Left = 122
                Top = 78
                DataBinding.DataField = 'PRD_UN_COMPRA'
                DataBinding.DataSource = DMProduto.dsPRODUTO_ALTERAR
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.KeyFieldNames = 'UN_SIGLA'
                Properties.ListColumns = <
                  item
                    FieldName = 'UN_DESCRICAO'
                  end>
                Properties.ListOptions.ShowHeader = False
                Properties.ListSource = DMUnidadeMedida.dsPESQUISA_UNIDADE_MEDIDA
                TabOrder = 8
                Width = 107
              end
              object dbcbbPRD_EXPORTAR: TJvDBComboBox
                Left = 358
                Top = 78
                Width = 50
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'PRD_EXPORTAR'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'SIM'
                  'N'#195'O')
                ParentFont = False
                TabOrder = 11
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'S'
                  'N')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
            end
            object GroupBox2: TGroupBox
              AlignWithMargins = True
              Left = 899
              Top = 3
              Width = 153
              Height = 107
              Align = alRight
              Caption = '| Alterar Pre'#231'o Venda |'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBackground = False
              ParentColor = False
              ParentFont = False
              TabOrder = 1
              ExplicitHeight = 114
              object Label7: TLabel
                Left = 12
                Top = 62
                Width = 46
                Height = 13
                Caption = 'Valor (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label9: TLabel
                Left = 12
                Top = 20
                Width = 24
                Height = 13
                Caption = 'A'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtPRD_PRECO_VALOR: TJvDBCalcEdit
                Left = 12
                Top = 78
                Width = 127
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                DecimalPlacesAlwaysShown = True
                DataField = 'PRD_PRECO_VALOR'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
              end
              object dbcbbPRD_PRECO_ACAO: TJvDBComboBox
                Left = 12
                Top = 36
                Width = 127
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'PRD_PRECO_ACAO'
                DataSource = DMProduto.dsPRODUTO_ALTERAR
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  ''
                  'AUMENTAR'
                  'DIMINUIR')
                ParentFont = False
                TabOrder = 1
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  ''
                  'A'
                  'D')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 672
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 88
    Top = 680
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 128
    Top = 640
    PixelsPerInch = 96
  end
end
