inherited FrmManNotaFiscalRecebida: TFrmManNotaFiscalRecebida
  Caption = 'Manuten'#231#227'o de Nota Fiscal Recebida'
  ClientHeight = 570
  ClientWidth = 1138
  OnClose = FormClose
  ExplicitWidth = 1154
  ExplicitHeight = 609
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 510
    Width = 1138
    ExplicitTop = 510
    ExplicitWidth = 1133
    inherited btnCancelar: TcxButton
      Left = 710
      Width = 142
      LookAndFeel.SkinName = ''
      TabOrder = 4
      ExplicitLeft = 705
      ExplicitWidth = 142
    end
    inherited btnConfirmar: TcxButton
      Left = 852
      Width = 142
      LookAndFeel.SkinName = ''
      TabOrder = 1
      ExplicitLeft = 847
      ExplicitWidth = 142
    end
    inherited btnFechar: TcxButton
      Left = 994
      Width = 142
      LookAndFeel.SkinName = ''
      TabOrder = 3
      ExplicitLeft = 989
      ExplicitWidth = 142
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
      TabOrder = 2
    end
    object btnLancarItens: TcxButton
      Left = 568
      Top = 2
      Width = 142
      Height = 56
      Align = alRight
      Caption = 'Itens [F9]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 1
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnLancarItensClick
      ExplicitLeft = 563
    end
    object btnAtualizaDados: TcxButton
      Left = 426
      Top = 2
      Width = 142
      Height = 56
      Align = alRight
      Caption = 'Atualizar Dados (NCM)'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 8
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnAtualizaDadosClick
      ExplicitLeft = 421
    end
    object btnImportarXml: TcxButton
      Left = 284
      Top = 2
      Width = 142
      Height = 56
      Align = alRight
      Caption = 'Importar XML [F1]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 26
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 6
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnImportarXmlClick
      ExplicitLeft = 279
    end
  end
  inherited pnlDados: TPanel
    Width = 1138
    Height = 510
    Padding.Left = 3
    Padding.Right = 3
    Padding.Bottom = 3
    ExplicitWidth = 1133
    ExplicitHeight = 510
    inherited pgcManutencao: TcxPageControl
      Left = 5
      Width = 1128
      Height = 431
      ParentFont = False
      OnChange = pgcManutencaoChange
      ExplicitLeft = 5
      ExplicitTop = 2
      ExplicitWidth = 1123
      ExplicitHeight = 431
      ClientRectBottom = 431
      ClientRectRight = 1128
      inherited tsDadosPrincipais: TcxTabSheet
        ExplicitTop = 24
        ExplicitWidth = 1123
        ExplicitHeight = 407
        inherited pnlDadosPrincipais: TPanel
          Width = 1128
          Height = 407
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitTop = 0
          ExplicitWidth = 1123
          ExplicitHeight = 407
          object lblVlrConferencia: TLabel
            Left = 936
            Top = 352
            Width = 130
            Height = 16
            Caption = 'Valor Confer'#234'ncia [F8]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label7: TLabel
            Left = 140
            Top = 358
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
          object btnIncluirContaDebito: TSpeedButton
            Left = 83
            Top = 374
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
            OnClick = btnIncluirContaDebitoClick
          end
          object btnAlterarContaDebito: TSpeedButton
            Left = 109
            Top = 374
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
            OnClick = btnAlterarContaDebitoClick
          end
          object Label5: TLabel
            Left = 234
            Top = 358
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label4: TLabel
            Left = 16
            Top = 358
            Width = 63
            Height = 13
            Caption = 'Conta D'#233'bito'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label8: TLabel
            Left = 475
            Top = 358
            Width = 67
            Height = 13
            Caption = 'Conta Cr'#233'dito'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label9: TLabel
            Left = 693
            Top = 358
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object btnAlterarContaCredito: TSpeedButton
            Left = 568
            Top = 374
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
            OnClick = btnAlterarContaCreditoClick
          end
          object btnIncluirContaCredito: TSpeedButton
            Left = 542
            Top = 374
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
            OnClick = btnIncluirContaCreditoClick
          end
          object Label10: TLabel
            Left = 599
            Top = 358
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
          object grpCabecalho: TGroupBox
            Left = 12
            Top = 2
            Width = 953
            Height = 106
            Caption = '| Cabe'#231'alho |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Label6: TLabel
              Left = 9
              Top = 61
              Width = 64
              Height = 13
              Caption = 'Data Entrada'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label21: TLabel
              Left = 126
              Top = 19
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
            object Label3: TLabel
              Left = 276
              Top = 19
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
            object Label12: TLabel
              Left = 397
              Top = 19
              Width = 27
              Height = 13
              Caption = 'CFOP'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label19: TLabel
              Left = 483
              Top = 19
              Width = 158
              Height = 13
              Caption = 'Descri'#231#227'o Natureza de Opera'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label16: TLabel
              Left = 591
              Top = 61
              Width = 34
              Height = 13
              Caption = 'Modelo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label14: TLabel
              Left = 739
              Top = 61
              Width = 24
              Height = 13
              Caption = 'S'#233'rie'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label15: TLabel
              Left = 816
              Top = 61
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
            object Label1: TLabel
              Left = 9
              Top = 19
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
            object Label48: TLabel
              Left = 124
              Top = 61
              Width = 83
              Height = 13
              Caption = 'Chave de Acesso'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtNF_DT_EMISSAO: TJvDBDateEdit
              Left = 9
              Top = 77
              Width = 109
              Height = 21
              DataField = 'NF_DT_EMISSAO'
              DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
              CheckOnExit = True
              DefaultToday = True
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
            object dbcbbNF_STATUS: TJvDBComboBox
              Left = 124
              Top = 35
              Width = 145
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'NF_STATUS'
              DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'DIGITADA'
                'GERADA'
                'VALIDADA'
                'ASSINADA'
                'TRANSMITIDA'
                'PENDENTE DE RETORNO'
                'ENVIADA POR EMAIL'
                'CANCELADA')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'D'
                'G'
                'V'
                'A'
                'T'
                'P'
                'E'
                'C')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtNF_NATUREZA_OPERACAO: TJvDBComboEdit
              Left = 275
              Top = 35
              Width = 116
              Height = 21
              DataField = 'NF_NATUREZA_OPERACAO'
              DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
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
              TabOrder = 2
              OnButtonClick = dbedtNF_NATUREZA_OPERACAOButtonClick
              OnExit = dbedtNF_NATUREZA_OPERACAOExit
              OnKeyDown = dbedtNF_NATUREZA_OPERACAOKeyDown
            end
            object edtDescricaoNatOp: TcxTextEdit
              Left = 483
              Top = 35
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 4
              Width = 461
            end
            object edtCFOP: TcxTextEdit
              Left = 397
              Top = 35
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 3
              Width = 80
            end
            object dbedtNF_SERIE: TcxDBTextEdit
              Left = 739
              Top = 77
              DataBinding.DataField = 'NF_SERIE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 8
              Width = 71
            end
            object dbedtNF_ID: TcxDBTextEdit
              Left = 9
              Top = 35
              DataBinding.DataField = 'NF_ID'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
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
              Width = 109
            end
            object dbedtNF_NUMERO: TJvDBCalcEdit
              Left = 816
              Top = 77
              Width = 128
              Height = 21
              CheckOnExit = True
              DecimalPlaces = 0
              DisplayFormat = ',0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              MaxValue = 999999999.000000000000000000
              ParentFont = False
              TabOrder = 9
              Value = 1.000000000000000000
              DecimalPlacesAlwaysShown = False
              DataField = 'NF_NUMERO'
              DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
            end
            object dbcbbNF_MODELO: TJvDBComboBox
              Left = 591
              Top = 77
              Width = 142
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'NF_MODELO'
              DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                '55 - ELETR'#212'NICA'
                '01 - NORMAL'
                '04 - PRODUTOR RURAL'
                '06 - ENERGIA EL'#201'TRICA'
                '22 - TELEFONE'
                '57 - CON. TRANSPORTE'
                '29 - '#193'GUA'
                '98 - GUIA TRANSP. VALORES')
              ParentFont = False
              TabOrder = 7
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '55'
                '01'
                '04'
                '06'
                '22'
                '57'
                '29'
                '98')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbNF_MODELOChange
            end
            object dbedtNFE_CHAVE_ACESSO: TcxDBTextEdit
              Left = 124
              Top = 77
              DataBinding.DataField = 'NFE_CHAVE_ACESSO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL_NFE
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 6
              OnExit = dbedtNFE_CHAVE_ACESSOExit
              Width = 461
            end
          end
          object grpSaida: TGroupBox
            Left = 970
            Top = 0
            Width = 145
            Height = 106
            Caption = '| Emiss'#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object Label18: TLabel
              Left = 17
              Top = 18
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
            object Label20: TLabel
              Left = 17
              Top = 60
              Width = 52
              Height = 13
              Caption = 'Hora Sa'#237'da'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtNF_DATA_SAIDA: TJvDBDateEdit
              Left = 17
              Top = 33
              Width = 110
              Height = 21
              DataField = 'NF_DATA_SAIDA'
              DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
              CheckOnExit = True
              DefaultToday = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 0
            end
            object dbtmrNF_HORA_SAIDA: TcxDBTimeEdit
              Left = 17
              Top = 76
              DataBinding.DataField = 'NF_HORA_SAIDA'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 110
            end
          end
          object grpObservacao: TGroupBox
            Left = 319
            Top = 240
            Width = 786
            Height = 110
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
            TabOrder = 11
            object dbmmoNF_DADOS_ADICIONAIS: TcxDBMemo
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'NF_DADOS_ADICIONAIS'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 0
              Height = 87
              Width = 776
            end
          end
          object grpValores: TGroupBox
            Left = 13
            Top = 240
            Width = 199
            Height = 110
            Caption = '| Frete |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 3
            object Label51: TLabel
              Left = 10
              Top = 20
              Width = 34
              Height = 13
              Caption = 'Seguro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label29: TLabel
              Left = 104
              Top = 20
              Width = 53
              Height = 13
              Caption = 'Valor Frete'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl1: TLabel
              Left = 10
              Top = 62
              Width = 49
              Height = 13
              Caption = 'Tipo Frete'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtFC_VALOR_SEGURO: TcxDBCurrencyEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'FC_VALOR_SEGURO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 87
            end
            object dbedtFC_VALOR_FRETE: TcxDBCurrencyEdit
              Left = 103
              Top = 36
              DataBinding.DataField = 'FC_VALOR_FRETE'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 88
            end
            object dbcbbNF_TIPO_FRETE: TJvDBComboBox
              Left = 10
              Top = 78
              Width = 181
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'NF_TIPO_FRETE'
              DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                '0 - CONTRATA'#199#195'O POR CONTA REMETENTE'
                '1 - CONTRATA'#199#195'O POR CONTA  DESTINAT'#193'RIO'
                '2 - CONTRATA'#199#195'O POR CONTA TERCEIROS'
                '3 - TRANSP. PR'#211'PRIO POR CONTA  REM.'
                '4 - TRANSP. PR'#211'PRIO POR CONTA  DEST.'
                '9 - SEM FRETE')
              ParentFont = False
              TabOrder = 2
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '0'
                '1'
                '2'
                '3'
                '4'
                '9')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object grpVolume: TGroupBox
            Left = 217
            Top = 240
            Width = 107
            Height = 110
            Caption = '| Dados Volume |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 4
            object Label28: TLabel
              Left = 12
              Top = 20
              Width = 59
              Height = 13
              Caption = 'Peso Liqu'#237'do'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label27: TLabel
              Left = 12
              Top = 62
              Width = 52
              Height = 13
              Caption = 'Peso Bruto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtNF_PESO_LIQUIDO: TJvDBCalcEdit
              Left = 12
              Top = 36
              Width = 86
              Height = 21
              CheckOnExit = True
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              DecimalPlacesAlwaysShown = True
              DataField = 'NF_PESO_LIQUIDO'
              DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
            end
            object dbedtNF_PESO_BRUTO: TJvDBCalcEdit
              Left = 12
              Top = 78
              Width = 86
              Height = 21
              CheckOnExit = True
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              DecimalPlacesAlwaysShown = True
              DataField = 'NF_PESO_BRUTO'
              DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
            end
          end
          object edtCodDebito: TcxTextEdit
            Left = 140
            Top = 374
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            StyleDisabled.TextStyle = [fsBold]
            TabOrder = 6
            Width = 88
          end
          object dbedtNF_CONTA_CREDITO: TJvDBComboEdit
            Left = 475
            Top = 374
            Width = 66
            Height = 21
            DataField = 'NF_CONTA_CREDITO'
            DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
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
            OnButtonClick = dbedtNF_CONTA_CREDITOButtonClick
            OnExit = dbedtNF_CONTA_CREDITOExit
          end
          object edtDescDebito: TcxTextEdit
            Left = 234
            Top = 374
            Enabled = False
            ParentFont = False
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            TabOrder = 7
            Width = 234
          end
          object dbedtNF_CONTA_DEBITO: TJvDBComboEdit
            Left = 14
            Top = 374
            Width = 66
            Height = 21
            DataField = 'NF_CONTA_DEBITO'
            DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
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
            TabOrder = 5
            OnButtonClick = dbedtNF_CONTA_DEBITOButtonClick
            OnExit = dbedtNF_CONTA_DEBITOExit
          end
          object edtDescCredito: TcxTextEdit
            Left = 693
            Top = 374
            Enabled = False
            ParentFont = False
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            TabOrder = 10
            Width = 234
          end
          object edtCodigoCredito: TcxTextEdit
            Left = 599
            Top = 374
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.AutoSelect = False
            Properties.HideSelection = False
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            StyleDisabled.TextStyle = [fsBold]
            TabOrder = 9
            Width = 88
          end
          object pgcDestinatario: TcxPageControl
            Left = 12
            Top = 112
            Width = 1103
            Height = 126
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            Properties.ActivePage = tsNFReferenciada
            Properties.CustomButtons.Buttons = <>
            OnEnter = pgcDestinatarioEnter
            ClientRectBottom = 126
            ClientRectRight = 1103
            ClientRectTop = 24
            object tsCliente: TcxTabSheet
              Caption = 'Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              object pnlCliente: TPanel
                Left = 0
                Top = 0
                Width = 1103
                Height = 102
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlCliente'
                ShowCaption = False
                TabOrder = 0
                object Label22: TLabel
                  Left = 10
                  Top = 10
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
                object btnPesquisarCliente: TSpeedButton
                  Left = 294
                  Top = 26
                  Width = 25
                  Height = 21
                  Hint = 'Pesquisar Cliente'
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
                  OnClick = btnPesquisarClienteClick
                end
                object Label31: TLabel
                  Left = 634
                  Top = 10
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
                object Label32: TLabel
                  Left = 748
                  Top = 10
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
                object Label33: TLabel
                  Left = 377
                  Top = 10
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
                object Label34: TLabel
                  Left = 10
                  Top = 52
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
                object Label35: TLabel
                  Left = 290
                  Top = 52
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
                object Label37: TLabel
                  Left = 371
                  Top = 52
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
                object Label38: TLabel
                  Left = 550
                  Top = 52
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
                object Label39: TLabel
                  Left = 766
                  Top = 52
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
                  Left = 798
                  Top = 52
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
                object btnIncluirCliente: TSpeedButton
                  Left = 320
                  Top = 26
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
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    000000000000000000000000000000000000000000000000000000000000B882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000B882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000}
                  ParentFont = False
                  OnClick = btnIncluirClienteClick
                end
                object btnAlterarCliente: TSpeedButton
                  Left = 346
                  Top = 26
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
                object dbcbbNF_CLIENTE: TcxDBLookupComboBox
                  Left = 5
                  Top = 25
                  DataBinding.DataField = 'NF_CLIENTE'
                  DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ImmediatePost = True
                  Properties.KeyFieldNames = 'CLI_ID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'CLI_RSOCIAL_NOME'
                    end
                    item
                      FieldName = 'cli_id'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListSource = DMCliente.dsPESQUISA_CLIENTE
                  Properties.OnChange = dbcbbNF_CLIENTEPropertiesChange
                  TabOrder = 0
                  OnExit = dbcbbNF_CLIENTEExit
                  Width = 283
                end
                object edtCNPJCPF: TcxTextEdit
                  Left = 634
                  Top = 26
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 1
                  Width = 108
                end
                object edtIERG: TcxTextEdit
                  Left = 748
                  Top = 26
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 2
                  Width = 111
                end
                object edtNomeFantasiaApelido: TcxTextEdit
                  Left = 377
                  Top = 26
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 3
                  Width = 248
                end
                object edtEndereco: TcxTextEdit
                  Left = 10
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 4
                  Width = 274
                end
                object edtNumero: TcxTextEdit
                  Left = 290
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 5
                  Width = 75
                end
                object edtBairro: TcxTextEdit
                  Left = 371
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 6
                  Width = 173
                end
                object edtCidade: TcxTextEdit
                  Left = 550
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 7
                  Width = 210
                end
                object edtUF: TcxTextEdit
                  Left = 766
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 8
                  Width = 26
                end
                object edtCEP: TcxTextEdit
                  Left = 798
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 9
                  Width = 61
                end
              end
            end
            object tsFornecedor: TcxTabSheet
              Caption = 'Fornecedor'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageIndex = 1
              ParentFont = False
              object pnlFornecedor: TPanel
                Left = 0
                Top = 0
                Width = 1103
                Height = 102
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlFornecedor'
                ShowCaption = False
                TabOrder = 0
                object Label30: TLabel
                  Left = 10
                  Top = 10
                  Width = 55
                  Height = 13
                  Caption = 'Fornecedor'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object btnPesquisarFornecedor: TSpeedButton
                  Left = 361
                  Top = 27
                  Width = 25
                  Height = 21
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
                  OnClick = btnPesquisarFornecedorClick
                end
                object Label79: TLabel
                  Left = 799
                  Top = 10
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
                object Label86: TLabel
                  Left = 919
                  Top = 10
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
                object Label87: TLabel
                  Left = 444
                  Top = 10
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
                object Label88: TLabel
                  Left = 10
                  Top = 52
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
                object Label89: TLabel
                  Left = 366
                  Top = 52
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
                object Label90: TLabel
                  Left = 447
                  Top = 52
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
                object Label91: TLabel
                  Left = 687
                  Top = 52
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
                object Label92: TLabel
                  Left = 919
                  Top = 52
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
                object Label93: TLabel
                  Left = 951
                  Top = 52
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
                object btnAlterarFornecedor: TSpeedButton
                  Left = 413
                  Top = 27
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
                  OnClick = btnAlterarFornecedorClick
                end
                object btnIncluirFornecedor: TSpeedButton
                  Left = 387
                  Top = 27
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
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    000000000000000000000000000000000000000000000000000000000000B882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000B882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000}
                  ParentFont = False
                  OnClick = btnIncluirFornecedorClick
                end
                object dbcbbNF_FORNECEDOR: TcxDBLookupComboBox
                  Left = 10
                  Top = 27
                  DataBinding.DataField = 'NF_FORNECEDOR'
                  DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ImmediatePost = True
                  Properties.KeyFieldNames = 'FOR_ID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'FOR_RSOCIAL_NOME'
                    end
                    item
                      FieldName = 'FOR_ID'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListOptions.SyncMode = True
                  Properties.ListSource = DMFornecedor.dsPESQUISA_FORNECEDOR
                  Properties.OnChange = dbcbbNF_FORNECEDORPropertiesChange
                  TabOrder = 0
                  OnExit = dbcbbNF_FORNECEDORExit
                  Width = 349
                end
                object edtFor_CNPJCPF: TcxTextEdit
                  Left = 799
                  Top = 27
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 1
                  Width = 113
                end
                object edtFor_IERG: TcxTextEdit
                  Left = 919
                  Top = 27
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 2
                  Width = 162
                end
                object edtFor_FantasiaApelido: TcxTextEdit
                  Left = 444
                  Top = 27
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 3
                  Width = 349
                end
                object edtFor_Endereco: TcxTextEdit
                  Left = 10
                  Top = 66
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 4
                  Width = 349
                end
                object edtFor_Numero: TcxTextEdit
                  Left = 366
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 5
                  Width = 75
                end
                object edtFor_Bairro: TcxTextEdit
                  Left = 447
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 6
                  Width = 234
                end
                object edtFor_Cidade: TcxTextEdit
                  Left = 687
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 7
                  Width = 225
                end
                object edtFor_UF: TcxTextEdit
                  Left = 919
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 8
                  Width = 26
                end
                object edtFor_CEP: TcxTextEdit
                  Left = 951
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 9
                  Width = 130
                end
              end
            end
            object tsRemetente: TcxTabSheet
              Caption = 'Remetente'
              ImageIndex = 2
              object pnlRemetente: TPanel
                Left = 0
                Top = 0
                Width = 1103
                Height = 102
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                ShowCaption = False
                TabOrder = 0
                object Label23: TLabel
                  Left = 81
                  Top = 9
                  Width = 97
                  Height = 13
                  Caption = 'Raz'#227'o Social / Nome'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label24: TLabel
                  Left = 430
                  Top = 9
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
                object Label25: TLabel
                  Left = 582
                  Top = 9
                  Width = 87
                  Height = 13
                  Caption = 'Inscri'#231#227'o Estadual'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label26: TLabel
                  Left = 727
                  Top = 9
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
                object Label41: TLabel
                  Left = 999
                  Top = 9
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
                object Label47: TLabel
                  Left = 300
                  Top = 52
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
                object Label49: TLabel
                  Left = 582
                  Top = 52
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
                object Label50: TLabel
                  Left = 753
                  Top = 52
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
                object Label52: TLabel
                  Left = 876
                  Top = 52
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
                object Label53: TLabel
                  Left = 10
                  Top = 52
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
                object Label54: TLabel
                  Left = 787
                  Top = 52
                  Width = 79
                  Height = 13
                  Caption = 'C'#243'digo Munic'#237'pio'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label55: TLabel
                  Left = 966
                  Top = 52
                  Width = 42
                  Height = 13
                  Caption = 'Telefone'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label102: TLabel
                  Left = 11
                  Top = 9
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
                object dbedtNF_REMETENTE: TJvDBComboEdit
                  Left = 11
                  Top = 25
                  Width = 64
                  Height = 21
                  DataField = 'NF_REMETENTE'
                  DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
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
                end
                object edtRemNome: TcxTextEdit
                  Left = 81
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 1
                  Width = 343
                end
                object edtRemCNPJ: TcxTextEdit
                  Left = 430
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 2
                  Width = 146
                end
                object edtRemIE: TcxTextEdit
                  Left = 582
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 3
                  Width = 139
                end
                object edtRemEndereco: TcxTextEdit
                  Left = 727
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 4
                  Width = 266
                end
                object edtRemNumero: TcxTextEdit
                  Left = 999
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 5
                  Width = 82
                end
                object edtRemComplemento: TcxTextEdit
                  Left = 10
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 6
                  Width = 284
                end
                object edtRemBairro: TcxTextEdit
                  Left = 300
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 7
                  Width = 276
                end
                object edtRemCidade: TcxTextEdit
                  Left = 582
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 8
                  Width = 164
                end
                object edtRemUF: TcxTextEdit
                  Left = 753
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 9
                  Width = 28
                end
                object edtRemCodMun: TcxTextEdit
                  Left = 787
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 10
                  Width = 84
                end
                object edtRemCEP: TcxTextEdit
                  Left = 876
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 11
                  Width = 84
                end
                object edtRemTelefone: TcxTextEdit
                  Left = 966
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 12
                  Width = 115
                end
              end
            end
            object tsDestinatario: TcxTabSheet
              Caption = 'Destinatario'
              ImageIndex = 3
              object Panel2: TPanel
                Left = 0
                Top = 0
                Width = 1103
                Height = 102
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                ShowCaption = False
                TabOrder = 0
                object Label56: TLabel
                  Left = 81
                  Top = 9
                  Width = 97
                  Height = 13
                  Caption = 'Raz'#227'o Social / Nome'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label57: TLabel
                  Left = 430
                  Top = 9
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
                object Label58: TLabel
                  Left = 582
                  Top = 9
                  Width = 87
                  Height = 13
                  Caption = 'Inscri'#231#227'o Estadual'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label59: TLabel
                  Left = 727
                  Top = 9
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
                object Label61: TLabel
                  Left = 999
                  Top = 9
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
                object Label62: TLabel
                  Left = 300
                  Top = 52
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
                object Label63: TLabel
                  Left = 582
                  Top = 52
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
                object Label64: TLabel
                  Left = 753
                  Top = 52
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
                object Label65: TLabel
                  Left = 876
                  Top = 52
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
                object Label66: TLabel
                  Left = 10
                  Top = 52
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
                object Label67: TLabel
                  Left = 787
                  Top = 52
                  Width = 79
                  Height = 13
                  Caption = 'C'#243'digo Munic'#237'pio'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label68: TLabel
                  Left = 966
                  Top = 52
                  Width = 42
                  Height = 13
                  Caption = 'Telefone'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label69: TLabel
                  Left = 11
                  Top = 9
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
                object dbedtNF_DESTINATARIO: TJvDBComboEdit
                  Left = 11
                  Top = 25
                  Width = 64
                  Height = 21
                  DataField = 'NF_DESTINATARIO'
                  DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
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
                end
                object edtDestNome: TcxTextEdit
                  Left = 81
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 1
                  Width = 343
                end
                object edtDestCNPJ: TcxTextEdit
                  Left = 430
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 2
                  Width = 146
                end
                object edtDestIE: TcxTextEdit
                  Left = 582
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 3
                  Width = 139
                end
                object edtDestEndereco: TcxTextEdit
                  Left = 727
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 4
                  Width = 266
                end
                object edtDestNumero: TcxTextEdit
                  Left = 999
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 5
                  Width = 82
                end
                object edtDestComplemento: TcxTextEdit
                  Left = 10
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 6
                  Width = 284
                end
                object edtDestBairro: TcxTextEdit
                  Left = 300
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 7
                  Width = 276
                end
                object edtDestCidade: TcxTextEdit
                  Left = 582
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 8
                  Width = 164
                end
                object edtDestUF: TcxTextEdit
                  Left = 753
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 9
                  Width = 28
                end
                object edtDestCodMunicipio: TcxTextEdit
                  Left = 787
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 10
                  Width = 84
                end
                object edtDestCEP: TcxTextEdit
                  Left = 876
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 11
                  Width = 84
                end
                object edtDestTelefone: TcxTextEdit
                  Left = 966
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 12
                  Width = 115
                end
              end
            end
            object tsExpedidor: TcxTabSheet
              Caption = 'Expedidor'
              ImageIndex = 4
              object Panel3: TPanel
                Left = 0
                Top = 0
                Width = 1103
                Height = 102
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                ShowCaption = False
                TabOrder = 0
                object Label70: TLabel
                  Left = 81
                  Top = 9
                  Width = 97
                  Height = 13
                  Caption = 'Raz'#227'o Social / Nome'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label71: TLabel
                  Left = 430
                  Top = 9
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
                object Label72: TLabel
                  Left = 582
                  Top = 9
                  Width = 87
                  Height = 13
                  Caption = 'Inscri'#231#227'o Estadual'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label73: TLabel
                  Left = 727
                  Top = 9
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
                object Label74: TLabel
                  Left = 999
                  Top = 9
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
                object Label75: TLabel
                  Left = 300
                  Top = 52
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
                object Label76: TLabel
                  Left = 582
                  Top = 52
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
                object Label77: TLabel
                  Left = 753
                  Top = 52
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
                object Label78: TLabel
                  Left = 876
                  Top = 52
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
                object Label80: TLabel
                  Left = 10
                  Top = 52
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
                object Label81: TLabel
                  Left = 787
                  Top = 52
                  Width = 79
                  Height = 13
                  Caption = 'C'#243'digo Munic'#237'pio'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label82: TLabel
                  Left = 966
                  Top = 52
                  Width = 42
                  Height = 13
                  Caption = 'Telefone'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label83: TLabel
                  Left = 11
                  Top = 9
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
                object dbedtNF_EXPEDIDOR: TJvDBComboEdit
                  Left = 11
                  Top = 25
                  Width = 64
                  Height = 21
                  DataField = 'NF_EXPEDIDOR'
                  DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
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
                end
                object edtExpNome: TcxTextEdit
                  Left = 81
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 1
                  Width = 343
                end
                object edtExpCNPJ: TcxTextEdit
                  Left = 430
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 2
                  Width = 146
                end
                object edtEXPIE: TcxTextEdit
                  Left = 582
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 3
                  Width = 139
                end
                object edtExpEndereco: TcxTextEdit
                  Left = 727
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 4
                  Width = 266
                end
                object edtExpNumero: TcxTextEdit
                  Left = 999
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 5
                  Width = 82
                end
                object edtExpComplemento: TcxTextEdit
                  Left = 10
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 6
                  Width = 284
                end
                object edtExpBairro: TcxTextEdit
                  Left = 300
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 7
                  Width = 276
                end
                object edtExpCidade: TcxTextEdit
                  Left = 582
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 8
                  Width = 164
                end
                object edtExpUF: TcxTextEdit
                  Left = 753
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 9
                  Width = 28
                end
                object edtExpCodMun: TcxTextEdit
                  Left = 787
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 10
                  Width = 84
                end
                object edtExpCEP: TcxTextEdit
                  Left = 876
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 11
                  Width = 84
                end
                object edtExpTelefone: TcxTextEdit
                  Left = 966
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 12
                  Width = 115
                end
              end
            end
            object tsRecebedor: TcxTabSheet
              Caption = 'Recebedor'
              ImageIndex = 5
              object Panel4: TPanel
                Left = 0
                Top = 0
                Width = 1103
                Height = 102
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                ShowCaption = False
                TabOrder = 0
                object Label84: TLabel
                  Left = 81
                  Top = 9
                  Width = 97
                  Height = 13
                  Caption = 'Raz'#227'o Social / Nome'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label85: TLabel
                  Left = 430
                  Top = 9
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
                object Label94: TLabel
                  Left = 582
                  Top = 9
                  Width = 87
                  Height = 13
                  Caption = 'Inscri'#231#227'o Estadual'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label95: TLabel
                  Left = 727
                  Top = 9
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
                object Label96: TLabel
                  Left = 999
                  Top = 9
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
                object Label97: TLabel
                  Left = 300
                  Top = 52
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
                object Label98: TLabel
                  Left = 582
                  Top = 52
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
                object Label99: TLabel
                  Left = 753
                  Top = 52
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
                object Label100: TLabel
                  Left = 876
                  Top = 52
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
                object Label101: TLabel
                  Left = 10
                  Top = 52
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
                object Label103: TLabel
                  Left = 787
                  Top = 52
                  Width = 79
                  Height = 13
                  Caption = 'C'#243'digo Munic'#237'pio'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label104: TLabel
                  Left = 966
                  Top = 52
                  Width = 42
                  Height = 13
                  Caption = 'Telefone'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label105: TLabel
                  Left = 11
                  Top = 9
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
                object dbedtNF_RECEBEDOR: TJvDBComboEdit
                  Left = 11
                  Top = 25
                  Width = 64
                  Height = 21
                  DataField = 'NF_RECEBEDOR'
                  DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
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
                end
                object edtRecNome: TcxTextEdit
                  Left = 81
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 1
                  Width = 343
                end
                object edtRecCNPJ: TcxTextEdit
                  Left = 430
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 2
                  Width = 146
                end
                object edtRecIE: TcxTextEdit
                  Left = 582
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 3
                  Width = 139
                end
                object edtRecEndereco: TcxTextEdit
                  Left = 727
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 4
                  Width = 266
                end
                object edtRecNumero: TcxTextEdit
                  Left = 999
                  Top = 25
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 5
                  Width = 82
                end
                object edtRecComplemento: TcxTextEdit
                  Left = 10
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 6
                  Width = 284
                end
                object edtRecBairro: TcxTextEdit
                  Left = 300
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 7
                  Width = 276
                end
                object edtRecCidade: TcxTextEdit
                  Left = 582
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 8
                  Width = 164
                end
                object edtRecUF: TcxTextEdit
                  Left = 753
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 9
                  Width = 28
                end
                object edtRecCodMun: TcxTextEdit
                  Left = 787
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 10
                  Width = 84
                end
                object edtRecCEP: TcxTextEdit
                  Left = 876
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 11
                  Width = 84
                end
                object edtRecTelefone: TcxTextEdit
                  Left = 966
                  Top = 68
                  Enabled = False
                  ParentFont = False
                  Properties.AutoSelect = False
                  Properties.HideSelection = False
                  StyleDisabled.Color = clWindow
                  StyleDisabled.TextColor = clBackground
                  TabOrder = 12
                  Width = 115
                end
              end
            end
            object tsNFReferenciada: TcxTabSheet
              Caption = 'Nota Fiscal do CT-e'
              ImageIndex = 6
              object pnl4: TPanel
                Left = 0
                Top = 0
                Width = 1103
                Height = 102
                Align = alClient
                TabOrder = 0
                object lbl9: TLabel
                  Left = 10
                  Top = 9
                  Width = 83
                  Height = 13
                  Caption = 'Chave de Acesso'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtNF_NFE_REFERENCIADA: TcxDBTextEdit
                  Left = 10
                  Top = 25
                  DataBinding.DataField = 'NF_NFE_REFERENCIADA'
                  DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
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
                  Width = 535
                end
              end
            end
          end
          object grpObservacao2: TGroupBox
            Left = 329
            Top = 241
            Width = 786
            Height = 110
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
            TabOrder = 12
            object cxDBMemo1: TcxDBMemo
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'NF_DADOS_ADICIONAIS'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 0
              Height = 87
              Width = 776
            end
          end
          object edtValorConferencia: TcxCalcEdit
            Left = 936
            Top = 369
            EditValue = 0.000000000000000000
            ParentFont = False
            Properties.Alignment.Horz = taRightJustify
            Properties.ButtonGlyph.SourceDPI = 96
            Properties.ButtonGlyph.Data = {
              89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
              610000001974455874536F6674776172650041646F626520496D616765526561
              647971C9653C0000001F744558745469746C650043616C63756C6174696F6E3B
              43616C63756C6174696F6E733BF443BC3C000001FE49444154785E9592CF6B13
              5110C7BF9B6C543C08E2C183D7A48A170F8AE0A569AAA7C67AF32F10515210A1
              08ED59C49FA752D083770F828762C14BDA18F1EA4D68936AD3BA5643526DD676
              DB8664C637B3FBB2293988C3BE7DEFB3F366E63BC33A2F5F7F2A2592C92CFED3
              BADD4EF9E6F5F397DD7ADDCF4E17B26030D418B1290E1A11E3FECCC23080842B
              C0CC785CAE87011C47D240B80326C6C4C5E312A31F5CD9E5585D6FE1D2991338
              9C7270249594BB885E7A396877B1BFDFC5C7CF0DB0494064134419BC8D2D548E
              1D02096BD0807E55E479BEFA285640DAFFABC2B9B01EDB38213B993EBE722A4A
              4EEA7089C26A73C50AAC5D1B3D8DB985E51E5FCD0DA13E3FD9E393F967205270
              120CD21E7FFC6C61DC046E985658A47EDFC2782E836FDE6F2DBE59ABE06C7A17
              CDD52530707088B27C3FC0D31725C0F29F004F9EBF074533DAF177F0EECD52E8
              EC9F01111900266FD97F8975DDBB1DB123C4B830558C7CCA7AB20A14DF2EC633
              C88F0C61BED4CF99033C369206132B248859616DFD17F2A6E7D5B54D006CF6A6
              B998C1D75A53ABADD41A18CBA651FDD290C2FD33606DC1DF0EF06876D10AD419
              3C9C2D1A94CBC0766B170F6684211CB7200A644D1572B1C3F0F4C428180E4233
              7C47187014D92A60B7BABC52BE71D71BD68FEAB64E076CCFF2F47291748E4E3B
              F800A023114701A46C72DDFF6D0CA00D60EF2F70DB422AC97AB57F0000000049
              454E44AE426082}
            Properties.DisplayFormat = ',0.00'
            Properties.ValidationErrorIconAlignment = taRightJustify
            Style.Color = clInfoBk
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clGreen
            Style.Font.Height = -16
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            TabOrder = 13
            OnEnter = edtValorConferenciaEnter
            Width = 178
          end
        end
      end
      object tsItens: TcxTabSheet
        Caption = 'Itens da Nota Fiscal'
        ImageIndex = 1
        ExplicitWidth = 1123
        object pnlItens: TPanel
          Left = 0
          Top = 0
          Width = 1128
          Height = 407
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          ExplicitWidth = 1123
          object cxgrdItensNotaFiscal: TcxGrid
            Left = 2
            Top = 35
            Width = 1124
            Height = 314
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '3'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 1119
            object cxGridDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMNotaFiscalRecebida.dsLISTA_NOTA_FISCAL_ITEM
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxGridDBTableView1NFI_SEQUENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_SEQUENCIA'
                Width = 51
              end
              object cxGridDBTableView1NFI_PRODUTO: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_PRODUTO'
                Width = 79
              end
              object cxgrdbclmnPRD_COD_BARRAS: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_COD_BARRAS'
                Width = 95
              end
              object cxGridDBTableView1NFI_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_DESCRICAO'
                Width = 282
              end
              object cxGridDBTableView1NFI_UNIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_UNIDADE'
                Width = 26
              end
              object cxGridDBTableView1NFI_QUANTIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_QUANTIDADE'
                Width = 80
              end
              object cxGridDBTableView1NFI_VALOR_UNITARIO: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_VALOR_UNITARIO'
                Styles.Content = cxstylCor3
                Width = 90
              end
              object cxGridDBTableView1NFI_VALOR_DESCONTO: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_VALOR_DESCONTO'
                Styles.Content = cxstylCor3
                Width = 68
              end
              object cxGridDBTableView1NFI_VALOR_DESPESAS: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_VALOR_DESPESAS'
                Styles.Content = cxstylCor3
                Width = 90
              end
              object cxGridDBTableView1NFI_VALOR_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_VALOR_TOTAL'
                Styles.Content = cxstylCor3
                Width = 79
              end
              object cxGridDBTableView1NFI_CFOP: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_CFOP'
                Width = 45
              end
              object cxGridDBTableView1NFI_NCM: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_NCM'
                OnCustomDrawCell = cxGridDBTableView1NFI_NCMCustomDrawCell
                Width = 71
              end
              object gridItensDBTableView1NFI_CEST: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_CEST'
                OnCustomDrawCell = gridItensDBTableView1NFI_CESTCustomDrawCell
                Width = 71
              end
              object cxGridDBTableView1NFI_CST: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_ICMS_CST'
                Width = 53
              end
              object gridItensDBTableView1NFI_ICMS_CSOSN: TcxGridDBColumn
                Caption = 'CSOSN'
                DataBinding.FieldName = 'NFI_ICMS_CSOSN'
                Width = 42
              end
              object cxGridDBTableView1NFI_BC_ICMS: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_ICMS_BC'
                Width = 60
              end
              object cxGridDBTableView1NFI_ALIQ_ICMS: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_ICMS_ALIQ'
                Width = 61
              end
              object cxGridDBTableView1NFI_VALOR_ICMS: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_ICMS_VALOR'
                Width = 67
              end
              object cxgrdbclmnGridDBTableView1NFI_ICMS_ST_BC: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_ICMS_ST_BC'
                Width = 56
              end
              object cxgrdbclmnGridDBTableView1NFI_ICMS_ST_ALIQ: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_ICMS_ST_ALIQ'
                Width = 60
              end
              object cxgrdbclmnGridDBTableView1NFI_ICMS_ST_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_ICMS_ST_VALOR'
                Width = 65
              end
              object cxGridDBTableView1NFI_ALIQ_IPI: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_IPI_ALIQ'
                Width = 65
              end
              object cxGridDBTableView1NFI_VALOR_IPI: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_IPI_VALOR'
                Width = 66
              end
              object cxGridDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_DESCRICAO'
              end
              object cxGridDBTableView1NFIV_CHASSI: TcxGridDBColumn
                DataBinding.FieldName = 'NFIV_CHASSI'
                Width = 141
              end
              object cxGridDBTableView1NFIV_NUMERO_MOTOR: TcxGridDBColumn
                DataBinding.FieldName = 'NFIV_NUMERO_MOTOR'
              end
              object cxgrdbclmnGridDBTableView1NFI_QTDE_ESTOQUE: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_QTDE_ESTOQUE'
                Width = 82
              end
              object gridItensDBTableView1NCM_STATUS: TcxGridDBColumn
                Caption = 'NCM Status'
                DataBinding.FieldName = 'NCM_STATUS'
                Visible = False
              end
              object gridItensDBTableView1NCM_CODIGO: TcxGridDBColumn
                Caption = 'C'#243'd. NCM'
                DataBinding.FieldName = 'NCM_CODIGO'
                Visible = False
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxGridDBTableView1
            end
          end
          object pnlControlesItens: TPanel
            AlignWithMargins = True
            Left = 5
            Top = 352
            Width = 1118
            Height = 50
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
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
            TabOrder = 1
            ExplicitWidth = 1113
            object btnLancarCustos: TBitBtn
              AlignWithMargins = True
              Left = 788
              Top = 8
              Width = 150
              Height = 34
              Align = alLeft
              Caption = 'Incluir Custos [F7]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000000000000000
                0002000000070000000B0000000C0000000C0000000C0000000C0000000D0000
                000D0000000D0000000D0000000C000000080000000200000000000000000000
                000619563DBE207151FF207050FF206F4FFF216D4EFF206C4DFF216B4CFF216A
                4BFF21694BFF21684AFF21674AFF174935C00000000800000000000000000000
                000925825FFF53D0A8FF45CB9FFF44CB9FFF44CB9EFF64D7B3FF82E1C5FF63D7
                B2FF43CA9DFF42CA9CFF48CCA0FF1E7754FF0000000C00000000000000000000
                0009278662FF5CD4AEFF48CDA1FF58D2ABFF70DBBBFF1C724FFF1C7350FF7CE0
                C1FF66D8B4FF4CCEA4FF4ECFA3FF207956FF0000000C00000000000000000000
                00082B8A66FF65D7B3FF4ACEA3FF3E9F7CFF2B8360FF176745FF1A6D4BFF348C
                6CFF69C5A7FF65D7B4FF53D1A7FF227C58FF0000000B00000000000000000000
                00072C8D6AFF6EDBBAFF4ECFA5FF227957FF43A886FF63C4A5FF207756FF2078
                55FF257D59FF61D6B1FF58D3ACFF237E5BFF0000000A00000000000000000000
                000730916DFF77DEC0FF51D1A8FF60D4B0FF4CA887FF27805CFF227A57FF1F74
                51FF2B8362FF4DCFA5FF5ED6B0FF26805EFF0000000900000000000000000000
                0006329471FF80E1C5FF54D2AAFF3F9F7DFF227A58FF247F5BFF287F5BFF48A9
                87FF77DBBEFF65D8B4FF65D8B4FF288361FF0000000900000000000000000000
                0005349875FF8BE6CCFF5ED9B4FF359471FF1F7351FF257E5AFF7AD0B6FF54AB
                8EFF409978FF67DAB9FF6DDBBBFF2A8663FF0000000800000000000000000000
                0005389D79FF98EBD6FF63DCB9FF5CD0ADFF318C6AFF227956FF288460FF2980
                5EFF42AA87FF5FDAB6FF79E1C5FF2E8B68FF0000000700000000000000000000
                000440A380FFA1EDD9FF69DFBDFF68DFBDFF68DEBCFF1E6F4DFF1D6F4DFF66DD
                BBFF65DCBBFF65DDBAFF80E4C9FF36926EFF0000000700000000000000000000
                000445A884FFA6F0DEFFA6F0DEFFA6EFDDFFA6EFDDFFA5EFDCFFA4EFDCFFA4EF
                DCFFA3EFDCFFA3EEDCFFA2EEDBFF3A9772FF0000000600000000000000000000
                000348AC86FF389976FF379976FF379875FF379774FF369673FF369673FF3595
                72FF349471FF339370FF32936FFF3D9A76FF0000000500000000000000000000
                000252B38FFFAFD3C5FFFEFEFEFFFDFCFCFFFCFAF9FFFAF8F6FFF8F5F3FFF7F2
                F0FFF6F0ECFFF4EDE9FFF2ECE7FF47A27FFF0000000400000000000000000000
                00013F876DBF55B693FF55B693FF56B592FF55B592FF55B592FF55B492FF55B4
                91FF55B491FF54B490FF54B390FF3E856BC00000000300000000000000000000
                0000000000010000000200000002000000020000000200000003000000030000
                0003000000030000000300000003000000020000000100000000}
              ParentFont = False
              TabOrder = 5
              OnClick = btnLancarCustosClick
            end
            object btnLancarFinanceiro: TBitBtn
              AlignWithMargins = True
              Left = 632
              Top = 8
              Width = 150
              Height = 34
              Align = alLeft
              Caption = 'Financeiro [F9]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000000000000000
                0000070C0F102845545A4576909A5C9EC0CE6CBAE2F26CBAE2F26CBAE2F25C9E
                C0CE4576909A2845545A070C0F10000000000000000000000000000000001626
                2F324A7F9AA572C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
                EEFF72C4EEFF72C4EEFF4A7F9AA516262F320000000000000000000000004678
                929C72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
                EEFF72C4EEFF72C4EEFF72C4EEFF4678929C0000000000000000000000006AB7
                DEEE64ACD1E04576909A2A48585E14232A2D05090B0C05090B0C05090B0C1423
                2A2D2A48585E4576909A64ACD1E06AB7DEEE0000000000000000000000002E4E
                5F66213844492845545A4576909A5C9EC0CE6CBAE2F26CBAE2F26CBAE2F25C9E
                C0CE4576909A2845545A213844492E4E5F66000000000000000000000000182A
                32364A7F9AA572C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
                EEFF72C4EEFF72C4EEFF4A7F9AA5182A32360000000000000000000000004678
                929C72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
                EEFF72C4EEFF72C4EEFF72C4EEFF4678929C0000000000000000000000006AB7
                DEEE64ACD1E04576909A2A48585E14232A2D05090B0C05090B0C05090B0C1423
                2A2D2A48585E4576909A64ACD1E06AB7DEEE0000000000000000000000002E4E
                5F66213844492845545A4576909A5C9EC0CE6CBAE2F26CBAE2F26CBAE2F25C9E
                C0CE4576909A2845545A213844492E4E5F66000000000000000000000000182A
                32364A7F9AA572C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
                EEFF72C4EEFF72C4EEFF4A7F9AA5182A32360000000000000000000000004678
                929C72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
                EEFF72C4EEFF72C4EEFF72C4EEFF4678929C0000000000000000000000006AB7
                DEEE72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
                EEFF72C4EEFF72C4EEFF72C4EEFF6AB7DEEE0000000000000000000000006AB7
                DEEE72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
                EEFF72C4EEFF72C4EEFF72C4EEFF6AB7DEEE0000000000000000000000004678
                929C72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
                EEFF72C4EEFF72C4EEFF72C4EEFF4678929C0000000000000000000000001626
                2F324A7F9AA572C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4EEFF72C4
                EEFF72C4EEFF72C4EEFF4A7F9AA516262F320000000000000000000000000000
                0000070C0F102845545A4576909A5C9EC0CE6CBAE2F26CBAE2F26CBAE2F25C9E
                C0CE4576909A2845545A070C0F10000000000000000000000000}
              ParentFont = False
              Spacing = 0
              TabOrder = 4
              Visible = False
              OnClick = btnLancarFinanceiroClick
            end
            object btnIncluirItem: TBitBtn
              AlignWithMargins = True
              Left = 164
              Top = 8
              Width = 150
              Height = 34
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
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                000000000000000000000000000000000000000000000000000000000000B882
                4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000B882
                4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000}
              ParentFont = False
              Spacing = 2
              TabOrder = 1
              OnClick = btnIncluirItemClick
            end
            object btnAlterarItem: TBitBtn
              AlignWithMargins = True
              Left = 320
              Top = 8
              Width = 150
              Height = 34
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
              Spacing = 2
              TabOrder = 2
              OnClick = btnAlterarItemClick
            end
            object btnExcluirItem: TBitBtn
              AlignWithMargins = True
              Left = 476
              Top = 8
              Width = 150
              Height = 34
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
              Spacing = 2
              TabOrder = 3
              OnClick = btnExcluirItemClick
            end
            object btnVisualizarItem: TBitBtn
              AlignWithMargins = True
              Left = 8
              Top = 8
              Width = 150
              Height = 34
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
              Spacing = 2
              TabOrder = 0
              OnClick = btnVisualizarItemClick
            end
            object btnPedidoCompra: TBitBtn
              AlignWithMargins = True
              Left = 944
              Top = 8
              Width = 150
              Height = 34
              Align = alLeft
              Caption = 'Compra [F11]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                200000000000000400000000000000000000000000000000000080584ABCB076
                62FFAF7562FFB07461FFAF7460FFAF7460FFAF7360FFAE745FFFAE735FFFAE73
                5FFFAE725EFFAD725EFF7D5143BD000000060000000000000000B57C69FFFAF5
                F2FFF9F5F2FFF9F4F1FFF9F4F1FFF9F4F1FFF9F3F0FFF8F2F0FFF8F2EFFFF8F2
                EEFFF8F2EEFFF7F1EDFFAE725FFF000000090000000000000000B77F6DFFFAF7
                F4FF66564FFFF6EEEBFFBAAFA9FF66574FFFBAAEA9FFF5EEEAFFB9AFA9FF6656
                4FFFBAAFA9FFF9F2EFFFAF7460FF000000080000000000000000B88270FFFBF8
                F6FF695952FFF7EFECFF6A5952FFF7EFEBFF6A5952FFF7EFEBFF695A52FFF6EF
                EBFF6A5952FFF9F5F1FFBE9182FF0000000F0000000D0000000ABA8572FFFCF9
                F8FF6D5D55FFF7F1EDFF6C5C55FFF7F1ECFF6D5C55FFF7F0ECFF6D5D55FFF7F0
                EBFF6C5C55FFF9F6F4FFCFB3AAFF0B14318029458CFA1D2F58A0BC8775FFFDFB
                FAFF6F5E57FFF8F1EEFFBFB3AFFF6F5E57FFBEB3AEFFF7F1EDFFBEB3AEFF6F5E
                57FFCAC2BEFFF2F1F0FF787590FF386BB2FF55AFF9FF325196F3BE8A78FFFDFC
                FBFFF8F3F0FFF8F3EFFFF8F3EFFFF9F4F2FFF6F2F0FFF3F0EEFFEFECEBFFF1ED
                ECFFEDEBE8FF8D9AB9FF4177BCFF64BCFFFF417AC3FF1726447EC08D7BFFFDFD
                FCFFF8F4F0FFF9F3F0FFF9F6F4FFF1EDECFFBFA8A2FF9B756BFF8A5B4DFF9570
                65FF867A85FF4C7FC1FF71C5FFFF4982C7FF142343810000000AC1907FFFFEFD
                FDFFF9F4F2FFF9F6F3FFF2EFEDFFAC8A7FFFB79589FFE3D4CDFFF4ECE6FFE4D4
                CDFFAF8E83FF837577FF5188C9FF1525457E0000000900000001C39281FFFEFE
                FEFFF9F5F3FFF8F5F4FFC7B1AAFFBE9D93FFF1E4DDFFCDA384FFBD875CFFCFA7
                86FFF0E3D8FFB29287FF84717AFF000000110000000100000000C49583FFFFFE
                FEFFF9F6F4FFF6F4F3FFB28C80FFEDE2DEFFCC9B83FFD9955FFFF6B06DFFDBA2
                69FFCDA382FFECE0DBFF7E584CE30000000A0000000000000000C59686FFFFFF
                FFFFFAF7F4FFF5F4F3FFB3887AFFFAF6F5FFBC7E60FFF9D8C7FFFCDFCEFFF3AF
                6CFFBE8961FFF9F4F0FF976D5EFA0000000A0000000000000000C79889FFFFFF
                FFFFFFFFFFFFFAFAFAFFBD988CFFF0E7E3FFCB9A84FFDCAC96FFFCDFD0FFD894
                5FFFCDA182FFEFE6E2FF8E695CE2000000080000000000000000947266BEC89A
                8AFFC89A89FFDCC3BAFFC9ABA0FFCCAEA4FFF7EFEBFFCEA08AFFBC7C5CFFCEA2
                8BFFF6EEE9FFC8AAA0FF513D3782000000040000000000000000000000000000
                00010000000100000002020202098E7065C4CFB2A8FFF0E7E4FFFEFEFEFFEFE6
                E4FFCEB2A8FF8A6B60C50202010A000000010000000000000000000000000000
                00000000000000000000000000010202020856433D7898786DCFBA9185F99575
                69CD54413B790202020900000001000000000000000000000000}
              ParentFont = False
              TabOrder = 6
              OnClick = btnPedidoCompraClick
            end
          end
          object pnlTituloItens: TPanel
            Tag = 50
            Left = 2
            Top = 2
            Width = 1124
            Height = 33
            Align = alTop
            Alignment = taLeftJustify
            BevelInner = bvLowered
            Caption = '  Visualizando:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            ExplicitWidth = 1119
            object dbedtNFI_PRODUTO: TcxDBTextEdit
              Left = 129
              Top = 7
              DataBinding.DataField = 'NFI_PRODUTO'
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
              Left = 247
              Top = 7
              DataBinding.DataField = 'NFI_DESCRICAO'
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
              Width = 866
            end
          end
        end
      end
      object tsFinanceiro: TcxTabSheet
        Caption = 'Financeiro'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 2
        ParentFont = False
        ExplicitWidth = 1123
        object pnlFinanceiro: TPanel
          Left = 0
          Top = 0
          Width = 1128
          Height = 407
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlFinanceiro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          ExplicitWidth = 1123
          object pnlNFeCabecalho: TPanel
            Tag = 50
            Left = 2
            Top = 2
            Width = 1124
            Height = 32
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Pagamentos'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 1119
          end
          object cxgrdPagamentos: TcxGrid
            Left = 2
            Top = 34
            Width = 1124
            Height = 327
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 1119
            object cxgrdbtblvwPagamentosDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              OnEditValueChanged = cxgrdbtblvwPagamentosDBTableView1EditValueChanged
              DataController.DataSource = DMNotaFiscalRecebida.dsLISTA_PAGAMENTO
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
                  FieldName = 'VALOR_DOCUMENTO'
                  Column = cxgrdbclmnRecebimentosDBTableView1VALOR_DOCUMENTO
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
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbclmnRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = ilFinanceiro
                Properties.Items = <
                  item
                    Description = 'ABERTO'
                    ImageIndex = 0
                    Value = 'AB'
                  end
                  item
                    Description = 'CANCELADO'
                    ImageIndex = 1
                    Value = 'CN'
                  end
                  item
                    Description = 'BAIXADO'
                    ImageIndex = 2
                    Value = 'BX'
                  end
                  item
                    Description = 'PARCIALMENTE BAIXADO'
                    ImageIndex = 3
                    Value = 'PB'
                  end>
                Properties.PopupAlignment = taCenter
                Properties.ShowDescriptions = False
                Options.Editing = False
                Width = 44
              end
              object cxgrdbclmnPagamentosDBTableView1PAG_ID: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_ID'
              end
              object cxgrdbclmnRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_DOCUMENTO'
                Options.Editing = False
                Width = 104
              end
              object cxgrdbtblvwPagamentosDBTableView1PARCELA: TcxGridDBColumn
                DataBinding.FieldName = 'PARCELA'
                Width = 60
              end
              object cxgrdbclmnPagamentosDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn
                Caption = 'Emiss'#227'o'
                DataBinding.FieldName = 'NF_DATA_SAIDA'
                Width = 75
              end
              object cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_DT_VENCIMENTO'
                Width = 81
              end
              object cxgrdCadastroDBTableView1PagamentosDBTableView1PAG_PRAZO: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_PRAZO'
              end
              object cxgrdbclmnRecebimentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_VALOR'
                Styles.Content = cxstylCor3
                Width = 92
              end
              object cxgrdbclmnRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn
                DataBinding.FieldName = 'VALOR_ABERTO'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 90
              end
            end
            object cxgrdPagamentosLevel1: TcxGridLevel
              GridView = cxgrdbtblvwPagamentosDBTableView1
            end
          end
          object pnlControleRecebimentos: TPanel
            Left = 2
            Top = 361
            Width = 1124
            Height = 44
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
            ExplicitWidth = 1119
            object jvshp7: TJvShape
              Left = 843
              Top = 6
              Width = 264
              Height = 32
              Shape = stRoundRect
            end
            object lbl8: TLabel
              Left = 847
              Top = 8
              Width = 111
              Height = 19
              Alignment = taRightJustify
              Caption = 'Total '#224' Pagar'
              FocusControl = dbedtFC_TOTAL_RECEBER
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
            end
            object btnIncluirPag: TBitBtn
              AlignWithMargins = True
              Left = 123
              Top = 5
              Width = 112
              Height = 34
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
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                000000000000000000000000000000000000000000000000000000000000B882
                4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF0000000000000000B882
                4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000B8824DFFB8824DFF0000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000}
              ParentFont = False
              Spacing = 2
              TabOrder = 0
              OnClick = btnIncluirPagClick
            end
            object btnAlterarPag: TBitBtn
              AlignWithMargins = True
              Left = 241
              Top = 5
              Width = 112
              Height = 34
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
              Spacing = 2
              TabOrder = 1
              OnClick = btnAlterarPagClick
            end
            object btnExcluirPag: TBitBtn
              AlignWithMargins = True
              Left = 359
              Top = 5
              Width = 112
              Height = 34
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
              Spacing = 2
              TabOrder = 2
              OnClick = btnExcluirPagClick
            end
            object btnVisualizarPag: TBitBtn
              AlignWithMargins = True
              Left = 5
              Top = 5
              Width = 112
              Height = 34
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
              Spacing = 2
              TabOrder = 3
              OnClick = btnVisualizarPagClick
            end
            object dbedtFC_TOTAL_RECEBER: TcxDBCurrencyEdit
              Left = 964
              Top = 8
              DataBinding.DataField = 'FC_TOTAL_RECEBER'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
              Enabled = False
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
              StyleDisabled.BorderColor = clWhite
              StyleDisabled.Color = clWhite
              StyleDisabled.TextColor = clNavy
              TabOrder = 4
              Width = 140
            end
            object btnLancarCustos1: TBitBtn
              AlignWithMargins = True
              Left = 477
              Top = 5
              Width = 120
              Height = 34
              Align = alLeft
              Caption = 'Custos [F7]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000000000000000
                0002000000070000000B0000000C0000000C0000000C0000000C0000000D0000
                000D0000000D0000000D0000000C000000080000000200000000000000000000
                000619563DBE207151FF207050FF206F4FFF216D4EFF206C4DFF216B4CFF216A
                4BFF21694BFF21684AFF21674AFF174935C00000000800000000000000000000
                000925825FFF53D0A8FF45CB9FFF44CB9FFF44CB9EFF64D7B3FF82E1C5FF63D7
                B2FF43CA9DFF42CA9CFF48CCA0FF1E7754FF0000000C00000000000000000000
                0009278662FF5CD4AEFF48CDA1FF58D2ABFF70DBBBFF1C724FFF1C7350FF7CE0
                C1FF66D8B4FF4CCEA4FF4ECFA3FF207956FF0000000C00000000000000000000
                00082B8A66FF65D7B3FF4ACEA3FF3E9F7CFF2B8360FF176745FF1A6D4BFF348C
                6CFF69C5A7FF65D7B4FF53D1A7FF227C58FF0000000B00000000000000000000
                00072C8D6AFF6EDBBAFF4ECFA5FF227957FF43A886FF63C4A5FF207756FF2078
                55FF257D59FF61D6B1FF58D3ACFF237E5BFF0000000A00000000000000000000
                000730916DFF77DEC0FF51D1A8FF60D4B0FF4CA887FF27805CFF227A57FF1F74
                51FF2B8362FF4DCFA5FF5ED6B0FF26805EFF0000000900000000000000000000
                0006329471FF80E1C5FF54D2AAFF3F9F7DFF227A58FF247F5BFF287F5BFF48A9
                87FF77DBBEFF65D8B4FF65D8B4FF288361FF0000000900000000000000000000
                0005349875FF8BE6CCFF5ED9B4FF359471FF1F7351FF257E5AFF7AD0B6FF54AB
                8EFF409978FF67DAB9FF6DDBBBFF2A8663FF0000000800000000000000000000
                0005389D79FF98EBD6FF63DCB9FF5CD0ADFF318C6AFF227956FF288460FF2980
                5EFF42AA87FF5FDAB6FF79E1C5FF2E8B68FF0000000700000000000000000000
                000440A380FFA1EDD9FF69DFBDFF68DFBDFF68DEBCFF1E6F4DFF1D6F4DFF66DD
                BBFF65DCBBFF65DDBAFF80E4C9FF36926EFF0000000700000000000000000000
                000445A884FFA6F0DEFFA6F0DEFFA6EFDDFFA6EFDDFFA5EFDCFFA4EFDCFFA4EF
                DCFFA3EFDCFFA3EEDCFFA2EEDBFF3A9772FF0000000600000000000000000000
                000348AC86FF389976FF379976FF379875FF379774FF369673FF369673FF3595
                72FF349471FF339370FF32936FFF3D9A76FF0000000500000000000000000000
                000252B38FFFAFD3C5FFFEFEFEFFFDFCFCFFFCFAF9FFFAF8F6FFF8F5F3FFF7F2
                F0FFF6F0ECFFF4EDE9FFF2ECE7FF47A27FFF0000000400000000000000000000
                00013F876DBF55B693FF55B693FF56B592FF55B592FF55B592FF55B492FF55B4
                91FF55B491FF54B490FF54B390FF3E856BC00000000300000000000000000000
                0000000000010000000200000002000000020000000200000003000000030000
                0003000000030000000300000003000000020000000100000000}
              ParentFont = False
              TabOrder = 5
              OnClick = btnLancarCustos1Click
            end
          end
        end
      end
      object tsCusto: TcxTabSheet
        Caption = 'Custos dos Produtos'
        ImageIndex = 4
        ExplicitWidth = 1123
        object pnl1: TPanel
          Left = 0
          Top = 0
          Width = 1128
          Height = 407
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlFinanceiro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          ExplicitWidth = 1123
          object cxgrdCustoProdutos: TcxGrid
            Left = 2
            Top = 49
            Width = 1124
            Height = 312
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 1119
            object cxgrdbtblvw2: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMNotaFiscalRecebida.dsLISTA_PRODUTO_CUSTO
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'REC_ID'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'VALOR_DOCUMENTO'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'VALOR_ABERTO'
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.CellAutoHeight = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbclmnPRDC_SELECIONADO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_SELECIONADO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnChange = cxgrdbclmnPRDC_SELECIONADOPropertiesChange
                Width = 41
              end
              object cxgrdbtblvw2PRDC_GONDOLA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_GONDOLA'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.ImmediatePost = True
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Width = 52
              end
              object cxgrdbtblvw2PRD_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMBase.ilCirculosStatus
                Properties.Items = <
                  item
                    Description = 'ATIVO'
                    ImageIndex = 0
                    Value = 'A'
                  end
                  item
                    Description = 'PROMO'#199#195'O'
                    ImageIndex = 1
                    Value = 'P'
                  end
                  item
                    Description = 'INATIVO'
                    ImageIndex = 2
                    Value = 'I'
                  end
                  item
                    Description = 'LIGA'#199#195'O'
                    ImageIndex = 3
                    Value = 'L'
                  end>
                Properties.ShowDescriptions = False
                Options.Editing = False
                Width = 44
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_PRODUTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRODUTO'
                PropertiesClassName = 'TcxButtonEditProperties'
                Properties.Buttons = <
                  item
                    Action = actAlterarProduto
                    Default = True
                    Glyph.SourceDPI = 96
                    Glyph.Data = {
                      89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                      6100000020744558745469746C6500456469743B426172733B526962626F6E3B
                      5374616E646172643B3013C3DB0000028449444154785E5D515D48145114FEEE
                      CE9AA662FE942B1499246108D94B106588D24B461914843DD443500FF590D81F
                      F550D443692F86A1A084AB581AD90F124260A4596AB14A96B556AC6192FDA045
                      AEB3BBCE9DB9B77BE732BBEA99F9CEB9C39CEF3BDF9C219C731042B496CEB167
                      9AA6157170C89045BE53C758A286D177F4C0A69D826700801B2A5C42A4E85069
                      2E9CE08B12711EE07DFC6907004DD16202C4B254834119B823C2559297BA092C
                      66D9FD4B05603135832D602BBEE348C134B923B0D40175BE3B4A8AED80280191
                      2D93D9FDAF6E6C4744A70B05542B63311224513A23CA8D26EAE6BC3400482C3C
                      DB6F00A02E47C0A41694650E0680896AC933E1F699886ACCCF636EB419DD97B6
                      FC6A3ABEB10A4092E300865A22989CCA17FF46108648288C89170DC84D1B41CE
                      E17BF0B7579CBAFE3DE88E3A60A6691319531305D462B920EB3AC69FD7211583
                      C8D9530DFAB5067F3E04A045CC93D11D50CA94804CB610E0727184F520023DF5
                      58A5F9B07E5F0DC21FABF1A6B907C8F4E0CBCFC9A69880A5044489EE7D6EF61F
                      C67BEA904986B0E1602D667D573174A70FD64A0FDA6E0FB77AC782179C25C2B2
                      991CC9091A92E25D6086B47D0B19F435F2CA6B31DD7BD19E1C4E4E87D7FBB65D
                      90CF0198761C987A48EFBD7CB3BF880358E34900D7032808FA905F598FA9AE4A
                      8C3E194638291D775BDFDFEF98089F01F0BBDCB3CC74362D9D2C1748115821B0
                      2E6FEB91879D0DD7B83E39C8BB8E65F3F613F9BC6C75FC0300D902EE40DB2EEC
                      CF888314588497D5DB00606D4149C58F77034F794BD5797EA538979766C53F02
                      902310E76F2C81BFB1187B5335B8B12422212A0BF9F67924ABB0AC6F8646FE0E
                      249A531D33A1F96E697B778A464F57F6AA8100FE037C7D7091F11B3976000000
                      0049454E44AE426082}
                    Kind = bkGlyph
                  end>
                Properties.OnEditValueChanged = cxgrdbclmncxgrdbtblvw2PRDC_PRODUTOPropertiesEditValueChanged
                Width = 99
              end
              object cxgrdbclmncxgrdbtblvw2PRD_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_DESCRICAO'
                Options.Editing = False
                Width = 170
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_PRECO_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_CUSTO'
                Options.Editing = False
                Width = 72
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_LUCRO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_LUCRO'
                Options.Editing = False
                Width = 83
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_PRECO_VENDA'
                OnCustomDrawCell = cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDACustomDrawCell
                Options.Editing = False
                Width = 72
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_PRECO_NOTA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_NOTA'
                Options.Editing = False
                Width = 71
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_CUSTO_ADICIONAL: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_CUSTO_ADICIONAL'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 81
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_PRECO_CUSTO_NOVO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_CUSTO_NOVO'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 73
              end
              object cxgrdbtblvw2PRDC_PRECO_CUSTO_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_CUSTO_TOTAL'
                Styles.Content = cxstylCor3
                Width = 78
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_LUCRO_NOVO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_LUCRO_NOVO'
                OnCustomDrawCell = cxgrdbclmncxgrdbtblvw2PRDC_LUCRO_NOVOCustomDrawCell
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 59
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA_SUG: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_VENDA_SUG'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 83
              end
            end
            object cxgrdlvl1: TcxGridLevel
              GridView = cxgrdbtblvw2
            end
          end
          object pnl3: TPanel
            Left = 2
            Top = 361
            Width = 1124
            Height = 44
            Margins.Top = 8
            Margins.Bottom = 8
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlControleRecebimentos'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 3
            Padding.Top = 1
            Padding.Bottom = 1
            ParentFont = False
            ShowCaption = False
            TabOrder = 1
            ExplicitWidth = 1119
            object jvshp8: TJvShape
              Left = 910
              Top = 6
              Width = 197
              Height = 32
              Shape = stRoundRect
            end
            object JvShape5: TJvShape
              Left = 693
              Top = 6
              Width = 201
              Height = 32
              Shape = stRoundRect
            end
            object lbl6: TLabel
              Left = 915
              Top = 15
              Width = 71
              Height = 14
              AutoSize = False
              Caption = 'Custo Total'
              FocusControl = dbedtNF_TOTAL_CUSTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 699
              Top = 15
              Width = 70
              Height = 14
              Caption = 'Custo Adic.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -12
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object btnAlterarCusto: TBitBtn
              Left = 143
              Top = 3
              Width = 132
              Height = 38
              Hint = 'Alterar Custos'
              Margins.Left = 8
              Margins.Top = 8
              Margins.Right = 8
              Margins.Bottom = 8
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
              ParentShowHint = False
              ShowHint = True
              Spacing = 2
              TabOrder = 1
              OnClick = btnAlterarCustoClick
            end
            object btnVisualizarCusto: TBitBtn
              Left = 5
              Top = 3
              Width = 138
              Height = 38
              Hint = 'Visualizar Custo'
              Margins.Left = 8
              Margins.Top = 8
              Margins.Right = 8
              Margins.Bottom = 8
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
              ParentShowHint = False
              ShowHint = True
              Spacing = 2
              TabOrder = 0
              OnClick = btnVisualizarCustoClick
            end
            object dbedtNF_TOTAL_CUSTO: TcxDBCurrencyEdit
              Left = 988
              Top = 9
              DataBinding.DataField = 'NF_TOTAL_CUSTO'
              DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
              Enabled = False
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
              StyleDisabled.BorderColor = clWhite
              StyleDisabled.Color = clWhite
              StyleDisabled.TextColor = clNavy
              TabOrder = 4
              Width = 113
            end
            object btnAtualizarCustos: TBitBtn
              Left = 551
              Top = 3
              Width = 138
              Height = 38
              Hint = 'Atualizar Custos'
              Margins.Left = 8
              Margins.Top = 8
              Margins.Right = 8
              Margins.Bottom = 8
              Align = alLeft
              Caption = 'Atualizar [F9]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000000000000000
                000000000002000000070000000700000004000000070000000D0000000F0000
                000F0000000C0000000800000002000000010000000000000000000000000000
                000100000009072C1B95143829950000000E112F227D184732D21E5B40FF1E5C
                41FF184A34D3102F22910204031C000000050000000100000000000000000000
                0004020C0837146744FB2A7B5CFB06100C390C21185D37886AFF39CF9DFF24CA
                92FF23B481FF23966DFF22674CE70A1C14570000000800000001000000010000
                000C0C3E28BF1EB07DFF27B786FF1E523DBF000000161F533FBF5FC6A6FF6FE5
                C2FF59E0B7FF3BDAA8FF28B586FF2E8867FF0D251C650000000600000005051B
                125C1D805AFF28D59EFF28D59EFF2F9671FF0E241B5D07120D362F7D60FA3A8B
                6EFF53AB8EFF65CEADFF42DDADFF2BBA8BFF308062F6040A08220001010F1454
                38E026C592FF2AD7A0FF29D8A1FF2ACC98FF2B7357E101030216020504150409
                072014362A7545987CF95ECFAEFF2DDAA5FF3CAC88FF194434900B2A1C77479D
                7FFF88EDD0FF34DBA8FF2BDAA5FF83ECCFFF60B89CFF19413284000000060000
                000100000007194133815CB699FF30DDA9FF38C79BFF2A7258D4317E61EF3488
                6AFF358A6BFF38D7A7FF30DCA8FF419A7BFF378F70FF36896CF40205040F0000
                000000000002040A081E3F9475FF61E8C2FF50DFB6FF358C6DF2000000070000
                000F1D6749F24DDAB1FF43E2B3FF3F9675FF0205041900000007000000020000
                000000000001040B0820398E6DFF8DF1D8FF98EDD8FF3B997AFA000000000000
                00061E6047D46ECEB2FF8BF1D7FF59B092FF1237287600000005000000010000
                0001000000061138268157A98BFF9AF4DEFF98E1CFFF34856AD3000000000000
                00031642328C6FB8A0FFAAF6E5FF84DFC7FF3D8E6EF90E322275030C0823030C
                08230E3523833A8767FB82D3BCFFB4F9EAFF81CFBAFF2359478A000000000000
                0001030A0719419477F59ADAC9FFB5F8EAFF85D4BDFF54A386FF2D7B59FF2D7B
                59FF56A386FF94E5D0FFBCFAEDFFA5E5D5FF55B295F5050D0A18000000000000
                000000000002123026575CB096FFA6E5D5FFC7FCF2FFBEFBEEFFB8F9EBFFBAF9
                ECFFC1FBEFFFCBFDF3FFAAE7D9FF69C6AAFF173A2F5600000002000000000000
                000000000000000000020F29204450A78CE487D4BFFFB1EADCFFCEF9F1FFCEF9
                F1FFB2EADDFF8AD7C2FF53AB90E3122E26440000000200000000000000000000
                000000000000000000000000000103090710255B4A82399075C849B795FC49B8
                96FC3A9076C8255D4C810409070F000000010000000000000000000000000000
                0000000000000000000000000000000000000000000100000002000000020000
                0002000000020000000100000000000000000000000000000000}
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Spacing = 2
              TabOrder = 3
              OnClick = btnAtualizarCustosClick
            end
            object dbedtNF_CUSTO_ADICIONAL: TJvDBCalcEdit
              Left = 770
              Top = 11
              Width = 119
              Height = 21
              BevelInner = bvNone
              BevelOuter = bvNone
              BorderStyle = bsNone
              CheckOnExit = True
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = []
              MaxValue = 999999999.000000000000000000
              ParentFont = False
              ShowButton = False
              TabOrder = 5
              Value = 1.000000000000000000
              DisabledTextColor = clWhite
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtNF_CUSTO_ADICIONALExit
              DataField = 'NF_CUSTO_ADICIONAL'
              DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
            end
            object btnLigacao: TBitBtn
              Left = 275
              Top = 3
              Width = 138
              Height = 38
              Hint = 'Alterar Liga'#231#227'o do Produto'
              Margins.Left = 8
              Margins.Top = 8
              Margins.Right = 8
              Margins.Bottom = 8
              Align = alLeft
              Caption = 'Liga'#231#227'o [F6]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000060000
                0016000000180000000800000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000005000000270D24
                44B30E294FC70001033C0000000C000000010000000000000000000000000000
                00000000000500000012000000140000000700000005000000200F2A4AB3387B
                B6FF2169AFFF113668E702060D56000000120000000300000000000000010000
                00070103062A0F2951B90F2952C3010307390000001A112F50A53781BCFF67B4
                E2FF2782CAFF2271B9FF16417CF5050E1D75000000190000000400000007050E
                184119457CE3397FBBFF2069AFFF143A71EC040C1A722464A3FF54B0E2FF7FC1
                E8FF2884CBFF257FC8FF2276C0FF194C8DFD09193295000000110D243C6B2764
                A0F94398D2FF55A8DEFF257FC8FF2174BDFF18498AFD266AA9FF5BB7E5FF9CD1
                EEFF2986CCFF2782CAFF257DC8FF2278C4FF16417FFF0000001B2465A4FF52AC
                DFFF4FAADFFF67B4E2FF2782CAFF247CC7FF206EB8FF2870AEFF61BEE8FFDDF0
                FAFFBEDBF0FF4093D1FF2680C9FF237BC6FF194585FF00000017266AAAFF5AB6
                E4FF54B0E2FF7FC1E8FF2884CBFF257FC8FF2171B9FF2A75B3FFB4E2F5FFB4E6
                F3FF93DAEEFFD6EEF8FF76B3DFFF267FC8FF1A4B89FF000000102870AEFF60BD
                E7FF5BB7E5FF9CD1EEFF2986CCFF2782CAFF2374BDFF3981BCFFAFE4F4FF69CE
                EAFF65CAE7FF65C8E6FF9CDAEEFF99CEE9FF336AA2FF000000092A75B3FF67C4
                EBFF61BEE8FFBBE1F4FF2A89CEFF2885CBFF257CC4FF246FB4FF2E78B4FF5CB9
                DEFF67CCE8FF61C7E6FF59C2E3FF4697C5FB1129426E000000032D7AB9FF6DCB
                EDFF67C5EBFFEBF7FCFFBEDCF0FF4196D3FF2781C9FF237AC3FF216FB7FF256C
                AEFF307EBAFF43A1D4FF225E91D8050F182800000001000000002F7FBCFF73D2
                F0FFB7E6F7FFB4E6F3FF93DAEEFFD6EEF8FF77B5E0FF2881C9FF247BC4FF2072
                BDFF1B4C8BFF1B4B73A9010406090000000000000000000000003083C1FFA1D9
                EFFFB6E8F5FF69CEEAFF65CAE7FF65C8E6FF9CDAEEFF99CEEAFF3A8ECEFF237A
                C6FF1A4A88FF00000009000000000000000000000000000000000C202E3C2463
                90C04CA3D0FF69CBE9FF67CCE8FF61C7E6FF59C2E3FF63C2E4FF81C9E6FF3B88
                C4FF1C4F8EFF0000000500000000000000000000000000000000000000000000
                00000B1F2D3C23608DC03B91C7FF55B9E0FF50B6DEFF3790C6FF24639FF51337
                5C9B06111D370000000100000000000000000000000000000000000000000000
                000000000000000000000B1D2C3C215A88C0215A8CC90F2A42630205080C0000
                0001000000000000000000000000000000000000000000000000}
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Spacing = 2
              TabOrder = 2
              OnClick = btnLigacaoClick
            end
            object btnRefazerCustos: TBitBtn
              Left = 413
              Top = 3
              Width = 138
              Height = 38
              Margins.Left = 8
              Margins.Top = 8
              Margins.Right = 8
              Margins.Bottom = 8
              Align = alLeft
              Caption = 'Refazer Custos [F7]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000000000000000
                0002000000070000000B0000000C0000000C0000000C0000000C0000000D0000
                000D0000000D0000000D0000000C000000080000000200000000000000000000
                000619563DBE207151FF207050FF206F4FFF216D4EFF206C4DFF216B4CFF216A
                4BFF21694BFF21684AFF21674AFF174935C00000000800000000000000000000
                000925825FFF53D0A8FF45CB9FFF44CB9FFF44CB9EFF64D7B3FF82E1C5FF63D7
                B2FF43CA9DFF42CA9CFF48CCA0FF1E7754FF0000000C00000000000000000000
                0009278662FF5CD4AEFF48CDA1FF58D2ABFF70DBBBFF1C724FFF1C7350FF7CE0
                C1FF66D8B4FF4CCEA4FF4ECFA3FF207956FF0000000C00000000000000000000
                00082B8A66FF65D7B3FF4ACEA3FF3E9F7CFF2B8360FF176745FF1A6D4BFF348C
                6CFF69C5A7FF65D7B4FF53D1A7FF227C58FF0000000B00000000000000000000
                00072C8D6AFF6EDBBAFF4ECFA5FF227957FF43A886FF63C4A5FF207756FF2078
                55FF257D59FF61D6B1FF58D3ACFF237E5BFF0000000A00000000000000000000
                000730916DFF77DEC0FF51D1A8FF60D4B0FF4CA887FF27805CFF227A57FF1F74
                51FF2B8362FF4DCFA5FF5ED6B0FF26805EFF0000000900000000000000000000
                0006329471FF80E1C5FF54D2AAFF3F9F7DFF227A58FF247F5BFF287F5BFF48A9
                87FF77DBBEFF65D8B4FF65D8B4FF288361FF0000000900000000000000000000
                0005349875FF8BE6CCFF5ED9B4FF359471FF1F7351FF257E5AFF7AD0B6FF54AB
                8EFF409978FF67DAB9FF6DDBBBFF2A8663FF0000000800000000000000000000
                0005389D79FF98EBD6FF63DCB9FF5CD0ADFF318C6AFF227956FF288460FF2980
                5EFF42AA87FF5FDAB6FF79E1C5FF2E8B68FF0000000700000000000000000000
                000440A380FFA1EDD9FF69DFBDFF68DFBDFF68DEBCFF1E6F4DFF1D6F4DFF66DD
                BBFF65DCBBFF65DDBAFF80E4C9FF36926EFF0000000700000000000000000000
                000445A884FFA6F0DEFFA6F0DEFFA6EFDDFFA6EFDDFFA5EFDCFFA4EFDCFFA4EF
                DCFFA3EFDCFFA3EEDCFFA2EEDBFF3A9772FF0000000600000000000000000000
                000348AC86FF389976FF379976FF379875FF379774FF369673FF369673FF3595
                72FF349471FF339370FF32936FFF3D9A76FF0000000500000000000000000000
                000252B38FFFAFD3C5FFFEFEFEFFFDFCFCFFFCFAF9FFFAF8F6FFF8F5F3FFF7F2
                F0FFF6F0ECFFF4EDE9FFF2ECE7FF47A27FFF0000000400000000000000000000
                00013F876DBF55B693FF55B693FF56B592FF55B592FF55B592FF55B492FF55B4
                91FF55B491FF54B490FF54B390FF3E856BC00000000300000000000000000000
                0000000000010000000200000002000000020000000200000003000000030000
                0003000000030000000300000003000000020000000100000000}
              ParentFont = False
              TabOrder = 6
              OnClick = btnRefazerCustosClick
            end
          end
          object pnl2: TPanel
            Tag = 50
            Left = 2
            Top = 2
            Width = 1124
            Height = 47
            Align = alTop
            Alignment = taLeftJustify
            BevelInner = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            ExplicitWidth = 1119
            object grp1: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 5
              Width = 68
              Height = 37
              Align = alLeft
              Caption = '| Alterar |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -9
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object chkAlterar: TcxCheckBox
                Left = 27
                Top = 14
                Margins.Left = 0
                Margins.Top = 0
                Margins.Right = 0
                Margins.Bottom = 0
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnEditValueChanged = chkAlterarPropertiesEditValueChanged
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                TabOrder = 0
              end
            end
            object GroupBox1: TGroupBox
              AlignWithMargins = True
              Left = 79
              Top = 5
              Width = 114
              Height = 37
              Align = alLeft
              Caption = '| G'#244'ndola |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -9
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object chkGondola: TCheckBox
                Left = 31
                Top = 11
                Width = 78
                Height = 25
                Caption = 'Enviar Qtde Comprada?'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -9
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                WordWrap = True
              end
              object chkGondolaMarcar: TcxCheckBox
                Left = 10
                Top = 15
                Margins.Left = 0
                Margins.Top = 0
                Margins.Right = 0
                Margins.Bottom = 0
                ParentFont = False
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnEditValueChanged = chkGondolaMarcarPropertiesEditValueChanged
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                TabOrder = 1
              end
            end
            object grp2: TGroupBox
              AlignWithMargins = True
              Left = 199
              Top = 5
              Width = 920
              Height = 37
              Align = alClient
              Caption = '| Visualizando |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -9
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              ExplicitWidth = 915
              object dbedt2: TcxDBTextEdit
                Left = 10
                Top = 13
                DataBinding.DataField = 'PRDC_PRODUTO'
                DataBinding.DataSource = DMNotaFiscalRecebida.dsLISTA_PRODUTO_CUSTO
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
              object dbedt3: TcxDBTextEdit
                Left = 123
                Top = 12
                DataBinding.DataField = 'PRD_DESCRICAO'
                DataBinding.DataSource = DMNotaFiscalRecebida.dsLISTA_PRODUTO_CUSTO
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
                Width = 786
              end
            end
          end
        end
      end
      object tsAuditoria: TcxTabSheet
        Caption = 'Auditoria'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 3
        ParentFont = False
        ExplicitWidth = 1123
        object pnlAuditoria: TPanel
          Left = 0
          Top = 0
          Width = 1128
          Height = 407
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
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          ExplicitWidth = 1123
          object pnlLegenda: TPanel
            Left = 5
            Top = 346
            Width = 1118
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
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 1113
            object grpLegenda: TGroupBox
              Left = 5
              Top = 2
              Width = 1108
              Height = 49
              Align = alClient
              Caption = '| Legenda |'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 1103
              object img7: TImage
                Left = 670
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
                Left = 577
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
                Left = 394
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
                Left = 485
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
                Left = 378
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
                Left = 464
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
                Left = 560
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
                Left = 639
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
            Width = 1118
            Height = 341
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 1113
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
            object cxGridLevel2: TcxGridLevel
              GridView = cxgrdbtblvw1
              object cxgrdlvlCadastroLevel2: TcxGridLevel
                GridView = cxgrdbtblvwCadastroDBTableView2
              end
            end
          end
        end
      end
      object tsXML: TcxTabSheet
        Caption = 'XML'
        ImageIndex = 5
        ExplicitWidth = 1123
        object wbXML: TWebBrowser
          Left = 0
          Top = 0
          Width = 1128
          Height = 407
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Align = alClient
          TabOrder = 0
          ExplicitWidth = 1115
          ExplicitHeight = 403
          ControlData = {
            4C00000095740000112A00000000000000000000000000000000000000000000
            000000004C000000000000000000000001000000E0D057007335CF11AE690800
            2B2E126208000000000000004C0000000114020000000000C000000000000046
            8000000000000000000000000000000000000000000000000000000000000000
            00000000000000000100000000000000000000000000000000000000}
        end
      end
    end
    object pnlTotais: TPanel
      Left = 5
      Top = 433
      Width = 1128
      Height = 72
      Align = alBottom
      BevelOuter = bvNone
      Caption = 'pnlTotais'
      Enabled = False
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
      ExplicitWidth = 1114
      object jvshp1: TJvShape
        AlignWithMargins = True
        Left = 6
        Top = 8
        Width = 1116
        Height = 58
        Margins.Top = 8
        Align = alClient
        Brush.Color = clInfoBk
        Shape = stRoundRect
        ExplicitTop = 32
        ExplicitWidth = 1115
      end
      object Label11: TLabel
        Left = 258
        Top = 17
        Width = 62
        Height = 13
        Caption = 'Vlr Base ST'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label36: TLabel
        Left = 381
        Top = 17
        Width = 78
        Height = 13
        Caption = 'Valor ICMS ST'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label42: TLabel
        Left = 996
        Top = 17
        Width = 58
        Height = 13
        Caption = 'Total Nota'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label43: TLabel
        Left = 504
        Top = 17
        Width = 49
        Height = 13
        Caption = 'Valor IPI'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label44: TLabel
        Left = 628
        Top = 17
        Width = 83
        Height = 13
        Caption = 'Total Produtos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label45: TLabel
        Left = 750
        Top = 17
        Width = 62
        Height = 13
        Caption = 'Total Desc.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label46: TLabel
        Left = 873
        Top = 17
        Width = 73
        Height = 13
        Caption = 'Total Acr'#233'sc.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 13
        Top = 17
        Width = 77
        Height = 13
        Caption = 'Vlr Base ICMS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label60: TLabel
        Left = 135
        Top = 17
        Width = 47
        Height = 13
        Caption = 'Vlr ICMS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object JvShape1: TJvShape
        Left = 10
        Top = 32
        Width = 121
        Height = 29
        Brush.Color = clInfoBk
        Shape = stRoundRect
      end
      object JvShape2: TJvShape
        Left = 133
        Top = 32
        Width = 121
        Height = 29
        Brush.Color = clInfoBk
        Shape = stRoundRect
      end
      object JvShape3: TJvShape
        Left = 256
        Top = 32
        Width = 121
        Height = 29
        Brush.Color = clInfoBk
        Shape = stRoundRect
      end
      object jvshp2: TJvShape
        Left = 379
        Top = 32
        Width = 121
        Height = 29
        Brush.Color = clInfoBk
        Shape = stRoundRect
      end
      object jvshp3: TJvShape
        Left = 502
        Top = 32
        Width = 121
        Height = 29
        Brush.Color = clInfoBk
        Shape = stRoundRect
      end
      object jvshp4: TJvShape
        Left = 625
        Top = 32
        Width = 121
        Height = 29
        Brush.Color = clInfoBk
        Shape = stRoundRect
      end
      object jvshp5: TJvShape
        Left = 871
        Top = 32
        Width = 121
        Height = 29
        Brush.Color = clInfoBk
        Shape = stRoundRect
      end
      object jvshp6: TJvShape
        Left = 748
        Top = 32
        Width = 121
        Height = 29
        Brush.Color = clInfoBk
        Shape = stRoundRect
      end
      object JvShape4: TJvShape
        Left = 994
        Top = 32
        Width = 121
        Height = 29
        Brush.Color = clInfoBk
        Shape = stRoundRect
      end
      object dbedtFC_BC_ST: TcxDBCurrencyEdit
        Left = 258
        Top = 35
        DataBinding.DataField = 'FC_BC_ST'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clInfoBk
        Style.Color = clInfoBk
        Style.Edges = []
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.TransparentBorder = True
        Style.IsFontAssigned = True
        TabOrder = 0
        Width = 117
      end
      object dbedtFC_VALOR_ST: TcxDBCurrencyEdit
        Left = 381
        Top = 35
        DataBinding.DataField = 'FC_VALOR_ST'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clInfoBk
        Style.Color = clInfoBk
        Style.Edges = []
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.TransparentBorder = True
        Style.IsFontAssigned = True
        TabOrder = 1
        Width = 117
      end
      object dbedtFC_TOTAL_NOTA: TcxDBCurrencyEdit
        Left = 999
        Top = 35
        DataBinding.DataField = 'FC_TOTAL_NOTA'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clInfoBk
        Style.BorderStyle = ebsFlat
        Style.Color = clInfoBk
        Style.Edges = []
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -15
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.HotTrack = True
        Style.Shadow = False
        Style.TextColor = clGreen
        Style.TransparentBorder = True
        Style.IsFontAssigned = True
        TabOrder = 2
        Width = 110
      end
      object dbedtFC_VALOR_IPI: TcxDBCurrencyEdit
        Left = 504
        Top = 35
        DataBinding.DataField = 'FC_VALOR_IPI'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clInfoBk
        Style.Color = clInfoBk
        Style.Edges = []
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.TransparentBorder = True
        Style.IsFontAssigned = True
        TabOrder = 3
        Width = 117
      end
      object dbedtFC_TOTAL_PRODUTOS: TcxDBCurrencyEdit
        Left = 629
        Top = 36
        DataBinding.DataField = 'FC_TOTAL_PRODUTOS'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clInfoBk
        Style.Color = clInfoBk
        Style.Edges = []
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.TransparentBorder = True
        Style.IsFontAssigned = True
        TabOrder = 4
        Width = 116
      end
      object dbedtFC_TOTAL_DESC: TcxDBCurrencyEdit
        Left = 750
        Top = 35
        DataBinding.DataField = 'FC_TOTAL_DESC'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clInfoBk
        Style.Color = clInfoBk
        Style.Edges = []
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.TransparentBorder = True
        Style.IsFontAssigned = True
        TabOrder = 5
        Width = 117
      end
      object dbedtFC_TOTAL_ACREC: TcxDBCurrencyEdit
        Left = 873
        Top = 35
        DataBinding.DataField = 'FC_TOTAL_ACREC'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clInfoBk
        Style.Color = clInfoBk
        Style.Edges = []
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.TransparentBorder = True
        Style.IsFontAssigned = True
        TabOrder = 6
        Width = 117
      end
      object dbedtFC_BC_ICMS: TcxDBCurrencyEdit
        Left = 13
        Top = 35
        DataBinding.DataField = 'FC_BC_ICMS'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clInfoBk
        Style.Color = clInfoBk
        Style.Edges = []
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.BorderColor = clWhite
        TabOrder = 7
        Width = 115
      end
      object dbedtFC_VALOR_ICMS: TcxDBCurrencyEdit
        Left = 135
        Top = 35
        DataBinding.DataField = 'FC_VALOR_ICMS'
        DataBinding.DataSource = DMNotaFiscalRecebida.dsTB_NOTA_FISCAL
        ParentFont = False
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.BorderColor = clInfoBk
        Style.Color = clInfoBk
        Style.Edges = []
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.TransparentBorder = True
        Style.IsFontAssigned = True
        TabOrder = 8
        Width = 117
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 32
    Top = 537
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 8
    Top = 513
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 32
    Top = 521
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
    end
  end
  object ilFinanceiro: TImageList
    ColorDepth = cd32Bit
    Left = 392
    Top = 288
    Bitmap = {
      494C010104001800040010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000002000000001002000000000000020
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000202
      02030000000000000000131313152526252D2525252D13131315000000000000
      0000030303040000000000000000000000000000000000000000000000000000
      000100000000000000000B0B0B0C1C1C1C1D2222222318181819070707080000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000909090A222222234242424442424244222222230909090A0000
      0000000000000000000000000000000000000000000000000000000000000101
      0102000000000000000108080809131313141313131408080809000000010000
      0000020202030000000000000000000000000000000000000000000000010000
      000031343140475F489D3C6B3FD23C713FE9477A4AE9527A53D25065509D3034
      3040000000000000000100000000000000000000000000000000000000000000
      00001717171858585F6863638AAB52529CD05050A2DB6464A0CD6F6F879F4C4C
      4F54070707080000000000000000000000000000000000000000000000000606
      0607535252568C7C77A9915B4DDD924D3CED9A594AED9F7468DD90827FA95352
      5256060606070000000000000000000000000000000000000000000000000000
      0000323232337777747BA4A487B4B2B27BCCB3B380CCA6A68CB47878747B3232
      323300000000000000000000000000000000000000000000000000000000495A
      4A81226825FF226925FF307232FF468248FF5B915DFF6F9F71FF6E9F70FF4985
      4CFF495A4A810000000000000000000000000000000000000000000000002727
      2728606094B903039BFF02029FFF1A1AA8FF3737B3FF5050BDFF5555BFFF3636
      B0FF6868889E11111112000000000000000000000000000000000D0D0D0E887A
      779B771400FF791400FF85240CFF933C28FFA15440FFAD6A5AFFAE6756FF943F
      2BFF887B789B0D0D0D0E00000000000000000000000000000000000000006565
      6366BABA2FF1BCBC00FFC0C00AFFC7C723FFCECE3DFFD4D452FFD2D24BFFC2C2
      4AF165656366000000000000000000000000000000000000000049604B912268
      25FF226825FF216724FF2D7030FF407D42FF538C55FF609563FF629665FF5C92
      5EFF3D7B3FFF49604B91000000000000000000000000000000001E1E1E1F4747
      9DD6000099FF000098FF05059DFF1B1BA6FF2F2FAEFF3F3FB4FF4848B6FF4040
      B5FF1F1FA8FF616194B70A0A0A0B0000000000000000060606078F7C77A97816
      00FF781600FF771400FF811F08FF8D331EFF984631FF9D523EFFA25746FFA155
      43FF8D3319FF8F7C78A90606060700000000000000000000000080807A84BABA
      00FFBBBB00FFBABA00FFC0C009FFC7C720FFCCCC33FFD2D244FFD5D54DFFD3D3
      40FFCACA16FF81817A84000000000000000000000000363B3648226724FF2268
      25FF226825FF216724FF276B29FF387639FF458247FF4D874EFF4E874FFF4984
      4AFF3E7A3FFF286B2AFF363B364800000000000000000404040565658DA80000
      98FF000098FF000099FF00009AFF0B0B9FFF1F1FA6FF2727A9FF2929A9FF2929
      AAFF1A1AA5FF06069DFF5E5E6A7300000000000000005D5B5A60781500FF7714
      00FF771500FF771300FF791600FF83260FFF8D3420FF903A27FF8F3A26FF9039
      26FF8A2F1AFF7A1801FF5D5B5A6000000000000000004C4C4C4DBFBF00FFC2C2
      00FFC3C300FFC5C500FFC8C800FFCECE12FFD3D323FFD5D52BFFD7D72AFFD8D8
      29FFD7D71CFFD2D201FF4C4C4C4D0000000000000000416A43C3276C2AFF266B
      29FF216925FF226926FF206925FF256D2BFF327637FF377A3DFF377B3DFF367A
      3DFF2A7432FF216F2BFF406F46C300000000000000003C3C3E4009099EFD0000
      99FF00009AFF00009AFF00009AFF00009AFF07079FFF0D0DA2FF0F0FA3FF0E0E
      A4FF0505A1FF00009CFF3434A2E41E1E1E1F1010101194695ECF801D04FF7A1B
      02FF771400FF791800FF781600FF7A1800FF832207FF87280CFF872B10FF8729
      0DFF831F02FF801C00FF986D5ECF1010101108080809B8B879CACCCC00FFCFCF
      00FFCFCF00FFD1D100FFD2D200FFD5D500FFD9D90DFFDBDB13FFDCDC12FFDEDE
      11FFDDDD05FFDDDD00FFBEBE79CA080808092F34303C267334F3348342FF2E81
      3EFF1D752EFF1E762FFF1D7731FF227C36FF25803AFF26823CFF207D37FF1E80
      36FF1C7D35FF1C8036FF25813EF32F34303C080808096767899D0909A6FF2424
      B0FF0707A4FF0000A1FF0000A4FF0000A3FF0000A5FF0000A5FF0000A6FF0000
      A7FF0000A8FF0000A8FF0000AAFF66667A8556555559852603FE943B18FF8F34
      10FF852200FF882700FF882600FF8B2700FF8A2900FF8B2C00FF8C2B00FF8C2D
      00FF8E2D00FF8F3000FF8F3400FE5755555958585759D4D402FEDCDC17FFDCDC
      0BFFDADA00FFDCDC00FFDDDD00FFDFDF00FFE0E000FFE1E100FFE3E300FFE5E5
      00FFE6E600FFE8E800FFE8E800FE58585759445A4B751E853DFE439B5DFF3A98
      56FF158537FF1B893DFF359854FF47A264FF47A365FF46A364FF349A55FF1A8E
      41FF188E40FF198F42FF1A8F44FE445D4D75181818194545A9DB2222B8FF5959
      CBFF1212B4FF0000A9FF0808B2FF1D1DBAFF2020BBFF2020BBFF1111B8FF0000
      B1FF0000B2FF0000B4FF0000B3FF5555ACD1887E7797973B05FFA75928FFA14E
      17FF933300FF953600FF9F480DFFA7571EFFA75920FFA8591EFFA14C0DFF993F
      00FF9C4100FF9D4400FF9D4500FF8A8077979F9F87A4E2E204FFE8E832FFE8E8
      1DFFE4E400FFE7E700FFE9E906FFECEC16FFEEEE15FFEFEF14FFEFEF04FFEFEF
      00FFF1F100FFF4F400FFF4F400FFA2A287A44463507D1B9648FF279D53FF1194
      43FF219C50FF2FA35BFF50B377FF6DC08FFF70C393FF6CC190FF53B77AFF2FA8
      60FF129C4BFF149E4DFF159F4EFF4466537D1C1C1C1D2F2FB5EC1C1CC0FF1F1F
      C1FF0202B7FF0E0EBCFF2323C4FF4646CFFF5151D1FF5151D2FF3C3CCDFF1111
      C3FF0000BBFF0000BDFF0000BEFF3D3DB9E6928478A2A34E03FFA6520AFFA348
      00FFA75106FFAA590EFFB7702DFFC28A4BFFC48E51FFC58C4DFFBC7835FFAF5E
      0CFFA85100FFAB5600FFAC5700FF948678A2B3B384B9ECEC05FFEFEF15FFEFEF
      00FFF0F003FFF4F406FFF7F728FFF9F945FFFAFA48FFFBFB45FFFBFB2EFFFBFB
      08FFFBFB00FFFEFE00FFFEFE00FFB8B886B9394840521AA252F90AA14BFF34B2
      6AFF86D2A8FF7DCFA2FF68C894FF89D5ABFF9DDCB9FF8DD7AFFF63C993FF3ABC
      75FF1AB15FFF15B15DFF16AF5DF9394A4153131313145858AFCB0000BDFF0404
      BDFF6262DCFF9494E7FF5A5ADBFF6666DEFF8383E3FF7A7AE3FF5454DCFF2525
      D0FF0202C7FF0000C7FF0000C9FF6565A9BD6C696670AE5A00FFAC5700FFBC74
      23FFD3A667FFD2A262FFCE9C55FFD7AE72FFDDB886FFD9B177FFCF9A50FFC181
      22FFB96B03FFB96B03FFBA6B00FF6C6A66708C8C808EF7F700FFF8F800FFFAFA
      23FFFEFE70FFFEFE5CFFFFFF4DFFFFFF6FFFFFFF82FFFFFF74FFFFFF54FFFFFF
      2DFFFFFF13FFFFFF15FFFFFF19FF8E8E818E0808080927A262D932C177FF91DF
      B7FFA5E6C5FFBFEED6FFC3EFD9FFBEEDD5FFC3F0DAFFA4E7C6FF79DCACFF54D4
      96FF2ECB7DFF14C56DFF28AD6DD908080809020203036060757B0303CCFF7878
      E5FFD0D0F8FFD2D2F7FFCBCBF7FFB8B8F1FFBFBFF4FFA9A9F0FF7575E7FF4D4D
      E0FF2424D9FF0000D2FF0000D4FF51515A5C22222223B8843CE6C88B26FFE3C1
      8CFFE7CB9AFFEED7B0FFEED9B5FFEDD8B4FFF1DDBDFFE8CD9EFFDEB46AFFD49F
      40FFCD8D1DFFC78304FFBF913CE62222222335353435F6F621F6FFFF31FFFFFF
      9DFFFFFFB4FFFFFFC4FFFFFFBAFFFFFFB6FFFFFFC2FFFFFFABFFFFFF84FFFFFF
      60FFFFFF46FFFFFF37FFF6F64EF635353435000000003F6653721CCE78FF9BE9
      C4FFC3F2DCFFD5F6E7FFDDF9ECFFDAF8EBFFCAF5E1FFB3F1D4FF88E8BBFF58E0
      A2FF26D786FF09D375FF416856720000000000000000242424252626CDED9191
      EFFFFFFFFEFFE0E0FAFFE9E9FEFFEDEDFEFFE3E3FCFFCDCDF9FFA7A7F3FF7878
      EEFF3838E4FF0000DEFF5454B6C50808090900000000827C7287D3971DFFEED6
      A9FFF6ECD8FFF7ECD5FFFAF0DAFFF9EDD5FFF5E6C6FFF0D8A6FFE9C678FFE0B3
      51FFD89C1CFFD49200FF837E72870000000000000000A1A189A1FFFF4EFFFFFF
      C9FFFFFFD7FFFFFFE0FFFFFFEBFFFFFFE6FFFFFFDEFFFFFFCAFFFFFFA8FFFFFF
      8AFFFFFF62FFFFFF50FFA1A18FA100000000000000000405040529AF71CA31E1
      93FFC8F7E2FFFDFEFEFFEDFCF5FFD0F9E6FFB7F5D9FF9CF2CBFF73EDB8FF40E7
      9FFF0BE285FF2CB77BCA040504050000000000000000000000005B5B70741010
      E3FFC5C5F9FFFFFFFFFFFCFCFFFFE1E1FCFFCFCFFAFFBFBFFAFFACACF6FF7272
      F1FF1616E9FF0000E8FF4141454600000000000000001919191AC29D52D9E3B0
      35FFFCF7EAFFFFFFFFFFFCF5ECFFF7E8C4FFF3DDA9FFEFD38FFFECC76BFFE6B5
      38FFE1A602FFC8A852D91919191A000000000000000025252425E8E86AE8FFFF
      84FFFFFFF4FFFFFFFFFFFFFFEEFFFFFFDDFFFFFFD0FFFFFFC3FFFFFFACFFFFFF
      8EFFFFFF6CFFE7E78CE725252425000000000000000000000000111212132DB4
      77C41FED96FF8FF8CBFFC9FBE5FFBFFAE1FF9DF8D1FF73F6C0FF35F3A4FF05F0
      8FFF2DBA7FC41112121300000000000000000000000000000000070708086161
      93991515EEFF8D8DF8FFEFEFFEFFF0F0FCFFD1D1FBFFB2B2FAFF7676F6FF2020
      F4FF0000F2FF5D5D7072000000000000000000000000000000002D2D2D2EC6A5
      56D6EDBD31FFF7E199FFF9EDC9FFF8E5B4FFF5DA8DFFF2CE5EFFF0C12FFFEDB7
      05FFCBAF56D62D2D2D2E000000000000000000000000000000003F3F3E3FE6E6
      7FE6FFFF90FFFFFFD3FFFFFFE8FFFFFFDEFFFFFFCFFFFFFFBDFFFFFFA4FFFFFF
      8BFFE6E69EE63E3E3D3E00000000000000000000000000000000000000000001
      01013E68566B28C882CD16EE97F31DFCA3FF17FCA0FF11F096F328C988CD3E69
      586B000101010000000000000000000000000000000000000000000000000606
      0707525260614646CCD32D2DF9FF4949FCFF4949FCFF2E2EFCFF0E0EFAFF5454
      BDC145454A4B0000000000000000000000000000000000000000000000001C1C
      1C1D7C776D7DD2B555DAF8C820FFFACE28FFF9CB1CFFF9C80BFFD4B850DA7C79
      6D7D1C1C1C1D0000000000000000000000000000000000000000000000002424
      232491918791E8E89EE8FFFFA1FFFFFFADFFFFFFA9FFFFFFA1FFE8E8A7E89191
      8A91242423240000000000000000000000000000000000000000000000000000
      0000000000000001010132463D463F765E763F765E7632463E46000101010000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001A1A1A1B5D5D74755656C7C73838E3E36161BBBB53535F5F0D0D
      0E0E000000000000000000000000000000000000000000000000000000000000
      0000020101021E1E1E1F64635E659892779A9993779B66645F66201F1F200202
      0102000000000000000000000000000000000000000000000000000000000000
      000004040304262625267B7B777BB0B09EB0B0B09EB07B7B777B262625260404
      030400000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000200000000100010000000000000100000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000EC37EC1FF81FE817D00BF007E007F00F
      E007E003C003E007C003C0018001C00380018001800180018001800000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000080018000800180018001C00180018001C003C003C003C003
      E007E007E007E007F81FF80FF00FF00F00000000000000000000000000000000
      000000000000}
  end
  object actlstProduto: TActionList
    Images = DMBase.ilOpcoes
    Left = 664
    Top = 136
    object actAlterarProduto: TAction
      Caption = 'actAlterarProduto'
      ImageIndex = 30
      OnExecute = actAlterarProdutoExecute
    end
  end
end
