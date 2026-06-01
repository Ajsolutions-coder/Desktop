inherited FrmManNotaFiscalServico: TFrmManNotaFiscalServico
  Caption = 'Manuten'#231#227'o de Nota Fiscal de Servi'#231'o - NFS-e'
  ClientHeight = 638
  ClientWidth = 990
  OnClose = FormClose
  ExplicitWidth = 1006
  ExplicitHeight = 677
  TextHeight = 13
  object Label67: TLabel [0]
    Left = 23
    Top = 62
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
  inherited pnlControles: TPanel
    Top = 578
    Width = 990
    ExplicitTop = 551
    ExplicitWidth = 1000
    inherited btnCancelar: TcxButton
      Left = 685
      LookAndFeel.SkinName = ''
      ExplicitLeft = 695
    end
    inherited btnConfirmar: TcxButton
      Left = 786
      LookAndFeel.SkinName = ''
      ExplicitLeft = 796
    end
    inherited btnFechar: TcxButton
      Left = 887
      LookAndFeel.SkinName = ''
      ExplicitLeft = 897
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 990
    Height = 578
    ExplicitWidth = 1000
    ExplicitHeight = 551
    inherited pgcManutencao: TcxPageControl
      Width = 986
      Height = 574
      ExplicitWidth = 996
      ExplicitHeight = 547
      ClientRectBottom = 574
      ClientRectRight = 986
      inherited tsDadosPrincipais: TcxTabSheet
        ExplicitWidth = 978
        ExplicitHeight = 546
        inherited pnlDadosPrincipais: TPanel
          Width = 986
          Height = 550
          ExplicitWidth = 988
          ExplicitHeight = 519
          object grpCliente: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 50
            Width = 976
            Height = 100
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = ' Tomador Servi'#231'o '
            Color = clBtnFace
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentBackground = False
            ParentColor = False
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 978
            DesignSize = (
              976
              100)
            object Label22: TLabel
              Left = 155
              Top = 15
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
            object Label31: TLabel
              Left = 571
              Top = 14
              Width = 54
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'CNPJ / CPF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 569
            end
            object Label32: TLabel
              Left = 703
              Top = 14
              Width = 87
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Inscri'#231#227'o Estadual'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 701
            end
            object Label33: TLabel
              Left = 366
              Top = 14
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
              Left = 9
              Top = 57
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
              Left = 366
              Top = 57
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
              Left = 447
              Top = 57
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
              Left = 621
              Top = 57
              Width = 33
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Cidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 619
            end
            object Label39: TLabel
              Left = 786
              Top = 57
              Width = 13
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'UF'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 784
            end
            object btnAlterarPessoa: TSpeedButton
              Left = 129
              Top = 31
              Width = 25
              Height = 21
              Hint = 'Editar Cliente'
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
              OnClick = btnAlterarPessoaClick
            end
            object btnIncluirPessoa: TSpeedButton
              Left = 103
              Top = 31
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
              OnClick = btnIncluirPessoaClick
            end
            object lbl17: TLabel
              Left = 10
              Top = 15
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
            object Label41: TLabel
              Left = 822
              Top = 57
              Width = 69
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'C'#243'd. Munic'#237'pio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 820
            end
            object Label40: TLabel
              Left = 822
              Top = 14
              Width = 89
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Inscri'#231#227'o Municipal'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 820
            end
            object dbedtNS_DEST_UF: TcxDBTextEdit
              Left = 786
              Top = 73
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'NS_DEST_UF'
              DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
              StyleDisabled.TextColor = clBlack
              TabOrder = 6
              ExplicitLeft = 796
              Width = 30
            end
            object dbedtNS_DEST_CIDADE_NOME: TcxDBTextEdit
              Left = 621
              Top = 73
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'NS_DEST_CIDADE_NOME'
              DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
              StyleDisabled.TextColor = clBlack
              TabOrder = 5
              ExplicitLeft = 631
              Width = 151
            end
            object dbedtNS_DEST_BAIRRO: TcxDBTextEdit
              Left = 447
              Top = 73
              Anchors = [akLeft, akTop, akRight]
              DataBinding.DataField = 'NS_DEST_BAIRRO'
              DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
              StyleDisabled.TextColor = clBlack
              TabOrder = 4
              Width = 168
            end
            object dbedtNS_DEST_NUMER: TcxDBTextEdit
              Left = 366
              Top = 73
              DataBinding.DataField = 'NS_DEST_NUMERO'
              DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
              StyleDisabled.TextColor = clBlack
              TabOrder = 3
              Width = 75
            end
            object dbedtNS_DEST_LOGRADOURO: TcxDBTextEdit
              Left = 10
              Top = 73
              DataBinding.DataField = 'NS_DEST_LOGRADOURO'
              DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
              StyleDisabled.TextColor = clBlack
              TabOrder = 2
              Width = 351
            end
            object dbedtNS_DEST_IE: TcxDBTextEdit
              Left = 703
              Top = 30
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'NS_DEST_IE'
              DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
              StyleDisabled.TextColor = clBlack
              TabOrder = 1
              ExplicitLeft = 713
              Width = 113
            end
            object dbedtNS_PESSOA: TJvDBComboEdit
              Left = 10
              Top = 31
              Width = 92
              Height = 21
              DataField = 'NS_PESSOA'
              DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
              OnButtonClick = dbedtNS_PESSOAButtonClick
              OnExit = dbedtNS_PESSOAExit
            end
            object edtNomeFantasia: TcxTextEdit
              Left = 366
              Top = 30
              Anchors = [akLeft, akTop, akRight]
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
              StyleDisabled.TextColor = clBlack
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 7
              Height = 21
              Width = 199
            end
            object dbedtNS_DEST_COD_MUNICIPIO: TcxDBTextEdit
              Left = 822
              Top = 73
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'NS_DEST_COD_MUNICIPIO'
              DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
              StyleDisabled.TextColor = clBlack
              TabOrder = 8
              ExplicitLeft = 832
              Width = 112
            end
            object dbmskNS_DEST_CNPJ_CPF: TcxDBMaskEdit
              Left = 571
              Top = 30
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'NS_DEST_CNPJ_CPF'
              DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
              Enabled = False
              ParentFont = False
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.IgnoreMaskBlank = True
              Properties.IncrementalSearch = False
              Properties.EditMask = '000\.000\.000\-00;1;_'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 9
              ExplicitLeft = 581
              Width = 126
            end
            object dbedtNS_DEST_INSC_MUNICIPAL: TcxDBTextEdit
              Left = 822
              Top = 30
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'NS_DEST_INSC_MUNICIPAL'
              DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
              StyleDisabled.TextColor = clBlack
              TabOrder = 10
              ExplicitLeft = 832
              Width = 112
            end
            object edtRazaoSocial: TcxTextEdit
              Left = 155
              Top = 30
              Anchors = [akLeft, akTop, akRight]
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
              StyleDisabled.TextColor = clBlack
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 11
              Height = 21
              Width = 199
            end
          end
          object grpCabecalho: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 2
            Width = 976
            Height = 48
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 978
            DesignSize = (
              976
              48)
            object Label21: TLabel
              Left = 108
              Top = 5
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
              Left = 349
              Top = 5
              Width = 47
              Height = 13
              Caption = 'Opera'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label19: TLabel
              Left = 460
              Top = 5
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
            object Label14: TLabel
              Left = 674
              Top = 5
              Width = 24
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'S'#233'rie'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 672
            end
            object Label15: TLabel
              Left = 712
              Top = 5
              Width = 59
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'N'#250'mero RPS'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 710
            end
            object Label17: TLabel
              Left = 10
              Top = 5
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
            object btnIncluirNatOp: TSpeedButton
              Left = 408
              Top = 21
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
              OnClick = btnIncluirNatOpClick
            end
            object btnAlterarNatOp: TSpeedButton
              Left = 434
              Top = 21
              Width = 25
              Height = 21
              Hint = 'Editar Cliente'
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
              OnClick = btnAlterarNatOpClick
            end
            object Label2: TLabel
              Left = 254
              Top = 5
              Width = 38
              Height = 13
              Caption = 'Emiss'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label45: TLabel
              Left = 822
              Top = 5
              Width = 69
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'N'#250'mero NFS-e'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 820
            end
            object dbcbbNS_STATUS_NFSE: TJvDBComboBox
              Left = 108
              Top = 21
              Width = 140
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'NS_STATUS_NFSE'
              DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'N'#195'O TRANSMITIDA'
                'SEM CONFIMA'#199#195'O'
                'TRANSMITIDA'
                'NORMAL'
                'CANCELADA'
                'DENEGADA'
                'INUTILIZADA')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'S'
                'T'
                'N'
                'C'
                'D'
                'I')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtNS_NATUREZA_OPERACAO: TJvDBComboEdit
              Left = 349
              Top = 21
              Width = 58
              Height = 21
              DataField = 'NS_NATUREZA_OPERACAO'
              DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
              OnButtonClick = dbedtNS_NATUREZA_OPERACAOButtonClick
              OnExit = dbedtNS_NATUREZA_OPERACAOExit
            end
            object dbedtNS_NUMERO_RPS: TJvDBComboEdit
              Left = 712
              Top = 21
              Width = 104
              Height = 21
              CharCase = ecUpperCase
              DataField = 'NS_NUMERO_RPS'
              DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FF006600006600FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0066001EB2311FB13300
                6600FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF00660031C24F22B7381AB02D21B437006600FF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF00660047D36D3BCB5E25A83B0066001B
                A92E1DB132006600FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF006600
                4FD67953DE7F31B54D006600FF00FF006600179D271EAE31006600FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FF00660041C563006600FF00FFFF00FFFF
                00FFFF00FF00660019AA2B006600FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF006600FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF006600149D210066
                00FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FF006600006600FF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FF006600006600FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
              Anchors = [akTop, akRight]
              ParentFont = False
              ReadOnly = True
              TabOrder = 5
              OnButtonClick = dbedtNS_NUMERO_RPSButtonClick
              OnKeyDown = dbedtNS_NUMERO_RPSKeyDown
              ExplicitLeft = 722
            end
            object dbedtNS_SERIE: TcxDBTextEdit
              Left = 674
              Top = 21
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'NS_SERIE'
              DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 4
              ExplicitLeft = 684
              Width = 32
            end
            object dbedtNS_ID: TcxDBTextEdit
              Left = 10
              Top = 21
              DataBinding.DataField = 'NS_ID'
              DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
              Width = 92
            end
            object dbmskNS_DT_EMISSAO: TcxDBMaskEdit
              Left = 254
              Top = 21
              DataBinding.DataField = 'NS_DT_EMISSAO'
              DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
              ParentFont = False
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.IgnoreMaskBlank = True
              Properties.IncrementalSearch = False
              Properties.EditMask = '!99/99/0000 00:00:00;1;_'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 2
              Width = 89
            end
            object dbedtNS_NUMERO: TcxDBTextEdit
              Left = 822
              Top = 21
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'NS_NUMERO'
              DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
              StyleDisabled.TextColor = clBlack
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 6
              ExplicitLeft = 832
              Width = 112
            end
            object edtDescricaoNatOp: TcxTextEdit
              Left = 460
              Top = 21
              Anchors = [akLeft, akTop, akRight]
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
              StyleDisabled.TextColor = clBlack
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 7
              Height = 21
              Width = 208
            end
          end
          object pgcTributos: TPageControl
            Left = 2
            Top = 150
            Width = 982
            Height = 398
            ActivePage = tsInfTrib
            Align = alClient
            TabOrder = 2
            ExplicitWidth = 984
            ExplicitHeight = 367
            object tsInfTrib: TTabSheet
              Caption = 'Informa'#231#245'es Tribut'#225'rias'
              object pnlInfTrib: TPanel
                Left = 0
                Top = 0
                Width = 974
                Height = 370
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlInfTrib'
                ShowCaption = False
                TabOrder = 0
                ExplicitWidth = 966
                ExplicitHeight = 366
                object grpOutras: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 190
                  Width = 964
                  Height = 48
                  Margins.Top = 0
                  Margins.Bottom = 0
                  Align = alTop
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  StyleElements = [seFont, seBorder]
                  ExplicitWidth = 956
                  object Label1: TLabel
                    Left = 423
                    Top = 4
                    Width = 64
                    Height = 13
                    Caption = 'Exig'#234'ncia ISS'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label13: TLabel
                    Left = 10
                    Top = 4
                    Width = 92
                    Height = 13
                    Caption = 'Tributa'#231#227'o Especial'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label25: TLabel
                    Left = 646
                    Top = 4
                    Width = 83
                    Height = 13
                    Caption = 'N'#250'mero Processo'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label26: TLabel
                    Left = 273
                    Top = 4
                    Width = 110
                    Height = 13
                    Caption = 'Respons'#225'vel Reten'#231#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbcbbNS_EXIGIBILIDADE_ISS: TJvDBComboBox
                    Left = 423
                    Top = 20
                    Width = 217
                    Height = 21
                    Style = csOwnerDrawFixed
                    DataField = 'NS_EXIGIBILIDADE_ISS'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'EXIG'#205'VEL'
                      'N'#195'O INCID'#202'NCIA'
                      'ISENTO'
                      'EXPORTA'#199#194'O'
                      'IMUNIDADE'
                      'SUSPENSA DECIS'#195'O JUDICIAL'
                      'SUSPENSA POR PROCESSO')
                    ParentFont = False
                    TabOrder = 2
                    UpdateFieldImmediatelly = True
                    Values.Strings = (
                      '1'
                      '2'
                      '3'
                      '4'
                      '5'
                      '6'
                      '7')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object dbcbbNS_REGIME_TRIBUTACAO: TJvDBComboBox
                    Left = 10
                    Top = 20
                    Width = 257
                    Height = 21
                    Style = csOwnerDrawFixed
                    DataField = 'NS_REGIME_TRIBUTACAO'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'NENHUM'
                      'MICROEMPRESA MUNICIPAL'
                      'ESTIMATIVA'
                      'SOCIEDADE DE PROFISSIONAIS'
                      'COOPERATIVA'
                      'MICROEMPRES'#193'RIO INDIVIDUAL (MEI)'
                      'MICROEMPRES'#193'RIO (ME EPP)'
                      'LUCRO REAL'
                      'LUCRO PRESUMIDO'
                      'SIMPLES NACIONAL'
                      'IMUNE'
                      'EMPRESA INDIVIDUAL (RELI)'
                      'EMPRESA PP'
                      'MICRO EMPRESARIO'
                      'OUTROS')
                    ParentFont = False
                    TabOrder = 0
                    UpdateFieldImmediatelly = True
                    Values.Strings = (
                      '0'
                      '1'
                      '2'
                      '3'
                      '4'
                      '5'
                      '6'
                      '7'
                      '8'
                      '9'
                      '10'
                      '11'
                      '12'
                      '13'
                      '14')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object dbedtNS_NR_PROCESSO: TcxDBTextEdit
                    Left = 646
                    Top = 20
                    DataBinding.DataField = 'NS_NR_PROCESSO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Color = clWhite
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 3
                    Width = 184
                  end
                  object dbcbbNS_RESP_RETENCAO: TJvDBComboBox
                    Left = 273
                    Top = 20
                    Width = 144
                    Height = 21
                    Style = csOwnerDrawFixed
                    DataField = 'NS_RESP_RETENCAO'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'TOMADOR'
                      'PRESTADOR'
                      'INTERMEDIARIO'
                      'NENHUM')
                    ParentFont = False
                    TabOrder = 1
                    UpdateFieldImmediatelly = True
                    Values.Strings = (
                      '1'
                      '2'
                      '3'
                      '4')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object dbchkNS_INCENTIVADOR_CULTURAL: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 836
                    Top = 4
                    Caption = 'Incentivador Cultural'
                    DataBinding.DataField = 'NS_INCENTIVADOR_CULTURAL'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.ImmediatePost = True
                    Properties.MultiLine = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Properties.OnEditValueChanged = dbchkNS_CSLL_RETIDOPropertiesEditValueChanged
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 4
                    Transparent = True
                    Width = 84
                  end
                end
                object GroupBox1: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 238
                  Width = 97
                  Height = 127
                  Margins.Top = 0
                  Margins.Right = 0
                  Align = alLeft
                  Caption = '| ISS |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 1
                  ExplicitHeight = 123
                  object Label23: TLabel
                    Left = 10
                    Top = 15
                    Width = 39
                    Height = 13
                    Caption = 'Al'#237'quota'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label24: TLabel
                    Left = 10
                    Top = 57
                    Width = 43
                    Height = 13
                    Caption = 'Valor ISS'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtNS_ALIQ_ISS: TJvDBCalcEdit
                    Left = 10
                    Top = 31
                    Width = 80
                    Height = 21
                    DecimalPlaceRound = True
                    DecimalPlaces = 4
                    DisplayFormat = ',0.0000'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_ALIQ_ISSExit
                    DataField = 'NS_ALIQ_ISS'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbedtNS_VALOR_ISS: TJvDBCalcEdit
                    Left = 10
                    Top = 73
                    Width = 80
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 1
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_VALOR_ISSExit
                    DataField = 'NS_VALOR_ISS'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbchkNS_ISS_RETIDO: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 10
                    Top = 97
                    Caption = 'Retido'
                    DataBinding.DataField = 'NS_ISS_RETIDO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Properties.OnEditValueChanged = dbchkNS_ISS_RETIDOPropertiesEditValueChanged
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 2
                  end
                end
                object grpPIS: TGroupBox
                  AlignWithMargins = True
                  Left = 105
                  Top = 238
                  Width = 97
                  Height = 127
                  Margins.Top = 0
                  Margins.Right = 0
                  Align = alLeft
                  Caption = '| PIS |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 2
                  ExplicitHeight = 123
                  object Label134: TLabel
                    Left = 10
                    Top = 15
                    Width = 39
                    Height = 13
                    Caption = 'Al'#237'quota'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label135: TLabel
                    Left = 10
                    Top = 57
                    Width = 43
                    Height = 13
                    Caption = 'Valor PIS'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtNS_ALIQ_PIS: TJvDBCalcEdit
                    Left = 10
                    Top = 31
                    Width = 80
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_ALIQ_PISExit
                    DataField = 'NS_ALIQ_PIS'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbedtNS_VALOR_PIS: TJvDBCalcEdit
                    Left = 10
                    Top = 73
                    Width = 80
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 1
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_VALOR_PISExit
                    DataField = 'NS_VALOR_PIS'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbchkNS_PIS_RETIDO: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 10
                    Top = 97
                    Caption = 'Retido'
                    DataBinding.DataField = 'NS_PIS_RETIDO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Properties.OnEditValueChanged = dbchkNS_PIS_RETIDOPropertiesEditValueChanged
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 2
                  end
                end
                object grpCOFINS: TGroupBox
                  AlignWithMargins = True
                  Left = 205
                  Top = 238
                  Width = 97
                  Height = 127
                  Margins.Top = 0
                  Margins.Right = 0
                  Align = alLeft
                  Caption = '| COFINS |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 3
                  ExplicitHeight = 123
                  object Label132: TLabel
                    Left = 10
                    Top = 15
                    Width = 39
                    Height = 13
                    Caption = 'Al'#237'quota'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label133: TLabel
                    Left = 10
                    Top = 57
                    Width = 65
                    Height = 13
                    Caption = 'Valor COFINS'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtNS_ALIQ_COFINS: TJvDBCalcEdit
                    Left = 10
                    Top = 31
                    Width = 80
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_ALIQ_COFINSExit
                    DataField = 'NS_ALIQ_COFINS'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbedtNS_VALOR_COFINS: TJvDBCalcEdit
                    Left = 10
                    Top = 73
                    Width = 80
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 1
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_VALOR_COFINSExit
                    DataField = 'NS_VALOR_COFINS'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbchkNS_COFINS_RETIDO: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 10
                    Top = 97
                    Caption = 'Retido'
                    DataBinding.DataField = 'NS_COFINS_RETIDO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Properties.OnEditValueChanged = dbchkNS_COFINS_RETIDOPropertiesEditValueChanged
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 2
                  end
                end
                object grpIR: TGroupBox
                  AlignWithMargins = True
                  Left = 305
                  Top = 238
                  Width = 97
                  Height = 127
                  Margins.Top = 0
                  Margins.Right = 0
                  Align = alLeft
                  Caption = '| IR |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 4
                  ExplicitHeight = 123
                  object Label130: TLabel
                    Left = 10
                    Top = 15
                    Width = 39
                    Height = 13
                    Caption = 'Al'#237'quota'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label131: TLabel
                    Left = 10
                    Top = 57
                    Width = 38
                    Height = 13
                    Caption = 'Valor IR'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtNS_ALIQ_IR: TJvDBCalcEdit
                    Left = 10
                    Top = 31
                    Width = 80
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_ALIQ_IRExit
                    DataField = 'NS_ALIQ_IR'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbedtNS_VALOR_IR: TJvDBCalcEdit
                    Left = 10
                    Top = 73
                    Width = 80
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 1
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_VALOR_IRExit
                    DataField = 'NS_VALOR_IR'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbchkNS_IR_RETIDO: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 10
                    Top = 97
                    Caption = 'Retido'
                    DataBinding.DataField = 'NS_IR_RETIDO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Properties.OnEditValueChanged = dbchkNS_IR_RETIDOPropertiesEditValueChanged
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 2
                  end
                end
                object grpINSS: TGroupBox
                  AlignWithMargins = True
                  Left = 405
                  Top = 238
                  Width = 97
                  Height = 127
                  Margins.Top = 0
                  Margins.Right = 0
                  Align = alLeft
                  Caption = '| INSS |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 5
                  ExplicitHeight = 123
                  object Label121: TLabel
                    Left = 10
                    Top = 15
                    Width = 39
                    Height = 13
                    Caption = 'Al'#237'quota'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label127: TLabel
                    Left = 10
                    Top = 57
                    Width = 50
                    Height = 13
                    Caption = 'Valor INSS'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtNS_ALIQ_INSS: TJvDBCalcEdit
                    Left = 10
                    Top = 31
                    Width = 80
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_ALIQ_INSSExit
                    DataField = 'NS_ALIQ_INSS'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbedtNS_VALOR_INSS: TJvDBCalcEdit
                    Left = 10
                    Top = 73
                    Width = 80
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 1
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_VALOR_INSSExit
                    DataField = 'NS_VALOR_INSS'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbchkNS_INSS_RETIDO: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 10
                    Top = 97
                    Caption = 'Retido'
                    DataBinding.DataField = 'NS_INSS_RETIDO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Properties.OnEditValueChanged = dbchkNS_INSS_RETIDOPropertiesEditValueChanged
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 2
                  end
                end
                object grpCSLL: TGroupBox
                  AlignWithMargins = True
                  Left = 505
                  Top = 238
                  Width = 97
                  Height = 127
                  Margins.Top = 0
                  Margins.Right = 0
                  Align = alLeft
                  Caption = '| CSLL |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 6
                  ExplicitHeight = 123
                  object Label128: TLabel
                    Left = 10
                    Top = 15
                    Width = 39
                    Height = 13
                    Caption = 'Al'#237'quota'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label129: TLabel
                    Left = 10
                    Top = 57
                    Width = 50
                    Height = 13
                    Caption = 'Valor CSLL'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtNS_ALIQ_CSLL: TJvDBCalcEdit
                    Left = 10
                    Top = 31
                    Width = 80
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_ALIQ_CSLLExit
                    DataField = 'NS_ALIQ_CSLL'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbedtNS_VALOR_CSLL: TJvDBCalcEdit
                    Left = 10
                    Top = 73
                    Width = 80
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 1
                    DisabledTextColor = clBtnText
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_VALOR_CSLLExit
                    DataField = 'NS_VALOR_CSLL'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbchkNS_CSLL_RETIDO: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 11
                    Top = 97
                    Caption = 'Retido'
                    DataBinding.DataField = 'NS_CSLL_RETIDO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Properties.OnEditValueChanged = dbchkNS_CSLL_RETIDOPropertiesEditValueChanged
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 2
                    Transparent = True
                  end
                end
                object grpImpostoServico: TGroupBox
                  AlignWithMargins = True
                  Left = 605
                  Top = 238
                  Width = 364
                  Height = 127
                  Margins.Top = 0
                  Align = alClient
                  Caption = '| Total |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 7
                  ExplicitWidth = 356
                  ExplicitHeight = 123
                  object Label8: TLabel
                    Left = 10
                    Top = 57
                    Width = 60
                    Height = 13
                    Caption = 'Base C'#225'lculo'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label10: TLabel
                    Left = 85
                    Top = 15
                    Width = 74
                    Height = 13
                    Caption = 'Valor Dedu'#231#245'es'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label16: TLabel
                    Left = 267
                    Top = 15
                    Width = 89
                    Height = 13
                    Caption = 'Desc. Condicionais'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label18: TLabel
                    Left = 176
                    Top = 15
                    Width = 67
                    Height = 13
                    Caption = 'Desc. Incond.'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label20: TLabel
                    Left = 234
                    Top = 57
                    Width = 54
                    Height = 13
                    Caption = 'Valor Total '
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
                    Left = 130
                    Top = 57
                    Width = 87
                    Height = 13
                    Caption = 'Outras Reten'#231#245'es'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label105: TLabel
                    Left = 10
                    Top = 15
                    Width = 64
                    Height = 13
                    Caption = 'Dedu'#231#227'o (%)'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object dbedtNS_VALOR_BC_ISS: TJvDBCalcEdit
                    Left = 10
                    Top = 73
                    Width = 114
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 4
                    DisabledTextColor = clBlack
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_VALOR_BC_ISSExit
                    DataField = 'NS_VALOR_BC_ISS'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbedtNS_VALOR_DEDUCOES: TJvDBCalcEdit
                    Left = 85
                    Top = 31
                    Width = 85
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 1
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_VALOR_DEDUCOESExit
                    DataField = 'NS_VALOR_DEDUCOES'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbedtNS_VALOR_DESC_CONDIC: TJvDBCalcEdit
                    Left = 267
                    Top = 31
                    Width = 89
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 3
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_VALOR_DESC_CONDICExit
                    DataField = 'NS_VALOR_DESC_CONDIC'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbedtNS_VALOR_DESC_INCOND: TJvDBCalcEdit
                    Left = 176
                    Top = 31
                    Width = 85
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 2
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_VALOR_DESC_INCONDExit
                    DataField = 'NS_VALOR_DESC_INCOND'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbedtNS_VALOR_TOTAL: TJvDBCalcEdit
                    Left = 234
                    Top = 73
                    Width = 122
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ReadOnly = True
                    TabOrder = 6
                    DisabledTextColor = clBlack
                    DecimalPlacesAlwaysShown = True
                    DataField = 'NS_VALOR_TOTAL'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbedtNS_VALOR_OUT_RETENCOES: TJvDBCalcEdit
                    Left = 130
                    Top = 73
                    Width = 98
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 5
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_VALOR_OUT_RETENCOESExit
                    DataField = 'NS_VALOR_OUT_RETENCOES'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbchkNS_CALCULAR_MANUAL: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 10
                    Top = 97
                    Caption = 'Informar valores manualmente'
                    DataBinding.DataField = 'NS_CALCULAR_MANUAL'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Properties.OnEditValueChanged = dbchkNS_CALCULAR_MANUALPropertiesEditValueChanged
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 7
                  end
                  object dbedtNS_ALIQ_DEDUCAO: TJvDBCalcEdit
                    Left = 10
                    Top = 31
                    Width = 69
                    Height = 21
                    DecimalPlaceRound = True
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_ALIQ_DEDUCAOExit
                    DataField = 'NS_ALIQ_DEDUCAO'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                end
                object grpServico: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 2
                  Width = 964
                  Height = 188
                  Margins.Top = 0
                  Margins.Bottom = 0
                  Align = alTop
                  Caption = ' Servi'#231'o '
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 8
                  ExplicitWidth = 956
                  DesignSize = (
                    964
                    188)
                  object Label4: TLabel
                    Left = 709
                    Top = 15
                    Width = 79
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'C'#243'digo Municipal'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ExplicitLeft = 707
                  end
                  object Label5: TLabel
                    Left = 10
                    Top = 15
                    Width = 172
                    Height = 13
                    Caption = 'LC116 - C'#243'digo Nacional do Servi'#231'o '
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label11: TLabel
                    Left = 10
                    Top = 99
                    Width = 177
                    Height = 13
                    Caption = 'Munic'#237'pio onde ser'#225' prestado servi'#231'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object btnIncluirCidade: TSpeedButton
                    Left = 107
                    Top = 115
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
                    OnClick = btnIncluirCidadeClick
                  end
                  object btnAlterarCidade: TSpeedButton
                    Left = 133
                    Top = 115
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
                    OnClick = btnAlterarCidadeClick
                  end
                  object Label6: TLabel
                    Left = 11
                    Top = 141
                    Width = 109
                    Height = 13
                    Caption = 'Munic'#237'pio de Incid'#234'ncia'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object btnIncluirCidIncidencia: TSpeedButton
                    Left = 107
                    Top = 160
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
                    OnClick = btnIncluirCidIncidenciaClick
                  end
                  object btnAlterarCidIncidencia: TSpeedButton
                    Left = 133
                    Top = 160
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
                    OnClick = btnAlterarCidIncidenciaClick
                  end
                  object Label9: TLabel
                    Left = 822
                    Top = 57
                    Width = 67
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Valor Servi'#231'os'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    ExplicitLeft = 820
                  end
                  object Label30: TLabel
                    Left = 822
                    Top = 15
                    Width = 27
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'CNAE'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ExplicitLeft = 820
                  end
                  object Label36: TLabel
                    Left = 11
                    Top = 57
                    Width = 193
                    Height = 13
                    Caption = 'NBS - Nomeclatura Brasileira de Servi'#231'os'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtNS_SERVICO_COD_MUNICIPAL: TcxDBTextEdit
                    Left = 709
                    Top = 31
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'NS_SERVICO_COD_MUNICIPAL'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Color = clWhite
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 2
                    Width = 107
                  end
                  object dbcbbNS_CIDADE_SERVICO: TcxDBLookupComboBox
                    Left = 159
                    Top = 115
                    DataBinding.DataField = 'NS_CIDADE_SERVICO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.DropDownSizeable = True
                    Properties.GridMode = True
                    Properties.KeyFieldNames = 'CID_ID'
                    Properties.ListColumns = <
                      item
                        Width = 200
                        FieldName = 'CID_NOME'
                      end
                      item
                        FieldName = 'est_sigla'
                      end>
                    Properties.ListSource = DMCidade.dsPESQUISA_CIDADE
                    TabOrder = 8
                    OnExit = dbedtNS_CIDADE_SERVICOExit
                    Width = 237
                  end
                  object dbedtNS_CIDADE_SERVICO: TJvDBComboEdit
                    Left = 10
                    Top = 115
                    Width = 96
                    Height = 21
                    DataField = 'NS_CIDADE_SERVICO'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
                    TabOrder = 7
                    OnButtonClick = dbedtNS_CIDADE_SERVICOButtonClick
                    OnExit = dbedtNS_CIDADE_SERVICOExit
                  end
                  object dbcbbNS_CIDADE_INCIDENCIA: TcxDBLookupComboBox
                    Left = 159
                    Top = 160
                    DataBinding.DataField = 'NS_CIDADE_INCIDENCIA'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.DropDownSizeable = True
                    Properties.GridMode = True
                    Properties.KeyFieldNames = 'CID_ID'
                    Properties.ListColumns = <
                      item
                        Width = 200
                        FieldName = 'CID_NOME'
                      end
                      item
                        FieldName = 'est_sigla'
                      end>
                    Properties.ListSource = DMCidade.dsPESQUISA_CIDADE
                    TabOrder = 10
                    OnExit = dbedtNS_CIDADE_INCIDENCIAExit
                    Width = 237
                  end
                  object dbedtNS_CIDADE_INCIDENCIA: TJvDBComboEdit
                    Left = 10
                    Top = 160
                    Width = 96
                    Height = 21
                    DataField = 'NS_CIDADE_INCIDENCIA'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
                    TabOrder = 9
                    OnButtonClick = dbedtNS_CIDADE_INCIDENCIAButtonClick
                    OnExit = dbedtNS_CIDADE_INCIDENCIAExit
                  end
                  object dbedtNS_VALOR_SERVICOS: TJvDBCalcEdit
                    Left = 822
                    Top = 73
                    Width = 112
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Anchors = [akTop, akRight]
                    ParentFont = False
                    TabOrder = 6
                    DecimalPlacesAlwaysShown = True
                    OnExit = dbedtNS_VALOR_SERVICOSExit
                    DataField = 'NS_VALOR_SERVICOS'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  end
                  object dbedtNS_SERVICO_COD_NACIONAL: TJvDBComboEdit
                    Left = 10
                    Top = 31
                    Width = 96
                    Height = 21
                    DataField = 'NS_SERVICO_COD_NACIONAL'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
                    OnButtonClick = dbedtNS_SERVICO_COD_NACIONALButtonClick
                    OnExit = dbedtNS_SERVICO_COD_NACIONALExit
                  end
                  object edtDescricaoNCM: TcxTextEdit
                    Left = 107
                    Top = 31
                    Anchors = [akLeft, akTop, akRight]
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
                    Style.Font.Style = []
                    Style.TextStyle = []
                    Style.IsFontAssigned = True
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBlack
                    StyleDisabled.TextStyle = []
                    TabOrder = 1
                    Height = 21
                    Width = 596
                  end
                  object dbedtNS_SERVICO_CNAE: TcxDBTextEdit
                    Left = 822
                    Top = 31
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'NS_SERVICO_CNAE'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Color = clWhite
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 3
                    Width = 112
                  end
                  object dbedtNS_NBS: TJvDBComboEdit
                    Left = 11
                    Top = 73
                    Width = 96
                    Height = 21
                    DataField = 'NS_NBS'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
                    TabOrder = 4
                    OnButtonClick = dbedtNS_NBSButtonClick
                    OnExit = dbedtNS_NBSExit
                  end
                  object edtDescricaoNBS: TcxTextEdit
                    Left = 107
                    Top = 73
                    Anchors = [akLeft, akTop, akRight]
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
                    Style.Font.Style = []
                    Style.TextStyle = []
                    Style.IsFontAssigned = True
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBlack
                    StyleDisabled.TextStyle = []
                    TabOrder = 5
                    Height = 21
                    Width = 709
                  end
                  object pgcDescricao: TPageControl
                    Left = 402
                    Top = 100
                    Width = 532
                    Height = 80
                    ActivePage = tsDescricao
                    Anchors = [akLeft, akTop, akRight, akBottom]
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 11
                    object tsDescricao: TTabSheet
                      Caption = 'Descri'#231#227'o'
                      object dbmmoNS_SERVICO_DESCRICAO: TcxDBMemo
                        Left = 0
                        Top = 0
                        Margins.Left = 7
                        Margins.Right = 5
                        Align = alClient
                        DataBinding.DataField = 'NS_SERVICO_DESCRICAO'
                        DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                        ParentFont = False
                        Properties.ScrollBars = ssVertical
                        Style.Font.Charset = DEFAULT_CHARSET
                        Style.Font.Color = clWindowText
                        Style.Font.Height = -11
                        Style.Font.Name = 'Tahoma'
                        Style.Font.Style = []
                        Style.IsFontAssigned = True
                        TabOrder = 0
                        Height = 52
                        Width = 524
                      end
                    end
                    object tsOutrasInf: TTabSheet
                      Caption = 'Outras Informa'#231#245'es'
                      ImageIndex = 1
                      object cxdbmemNS_OUTRAS_INFORMACOES: TcxDBMemo
                        Left = 0
                        Top = 0
                        Margins.Left = 7
                        Margins.Right = 5
                        Align = alClient
                        DataBinding.DataField = 'NS_OUTRAS_INFORMACOES'
                        DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                        ParentFont = False
                        Properties.ScrollBars = ssVertical
                        Style.Font.Charset = DEFAULT_CHARSET
                        Style.Font.Color = clWindowText
                        Style.Font.Height = -11
                        Style.Font.Name = 'Tahoma'
                        Style.Font.Style = []
                        Style.IsFontAssigned = True
                        TabOrder = 0
                        Height = 52
                        Width = 524
                      end
                    end
                  end
                end
              end
            end
            object tsReformaTrib: TTabSheet
              Caption = 'Reforma Tribut'#225'ria'
              ImageIndex = 1
              object Panel6: TPanel
                Left = 0
                Top = 0
                Width = 974
                Height = 370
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
                ExplicitWidth = 976
                ExplicitHeight = 339
                object Panel1: TPanel
                  Left = 2
                  Top = 162
                  Width = 970
                  Height = 206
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
                  ExplicitWidth = 972
                  ExplicitHeight = 175
                  object pgcIBSCBS: TPageControl
                    Left = 2
                    Top = 2
                    Width = 966
                    Height = 202
                    ActivePage = tsCompraGov
                    Align = alClient
                    TabOrder = 0
                    ExplicitWidth = 968
                    ExplicitHeight = 171
                    object tsIBSCBS: TTabSheet
                      Caption = 'IBS / CBS'
                      object Panel2: TPanel
                        Left = 0
                        Top = 0
                        Width = 950
                        Height = 170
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
                        ExplicitWidth = 960
                        ExplicitHeight = 143
                        object pnlPresumido: TPanel
                          Left = 480
                          Top = 2
                          Width = 468
                          Height = 166
                          Align = alClient
                          BevelOuter = bvNone
                          Caption = 'pnlCredPres'
                          ShowCaption = False
                          TabOrder = 0
                          ExplicitWidth = 478
                          ExplicitHeight = 139
                          object GroupBox17: TGroupBox
                            AlignWithMargins = True
                            Left = 3
                            Top = 68
                            Width = 462
                            Height = 65
                            Margins.Top = 0
                            Align = alTop
                            Caption = 'IBS/CBS Presumido'
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clWindowText
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = [fsBold]
                            ParentFont = False
                            TabOrder = 0
                            ExplicitWidth = 472
                            DesignSize = (
                              470
                              65)
                            object Label282: TLabel
                              Left = 727
                              Top = 20
                              Width = 41
                              Height = 13
                              Anchors = [akTop]
                              Caption = 'CBS (%)'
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
                            object Label283: TLabel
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
                            object Label284: TLabel
                              Left = 965
                              Top = 20
                              Width = 82
                              Height = 13
                              Anchors = [akTop, akRight]
                              Caption = 'IBS Estadual (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                              ExplicitLeft = 752
                            end
                            object Label285: TLabel
                              Left = 812
                              Top = 20
                              Width = 84
                              Height = 13
                              Anchors = [akTop]
                              Caption = 'IBS Municipal (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                              ExplicitLeft = 852
                            end
                            object Label286: TLabel
                              Left = 243
                              Top = 20
                              Width = 41
                              Height = 13
                              Caption = 'CBS (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label287: TLabel
                              Left = 311
                              Top = 20
                              Width = 46
                              Height = 13
                              Caption = 'Valor CBS'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label279: TLabel
                              Left = 78
                              Top = 20
                              Width = 38
                              Height = 13
                              Caption = 'IBS (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label280: TLabel
                              Left = 146
                              Top = 20
                              Width = 43
                              Height = 13
                              Caption = 'Valor IBS'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object JvDBCalcEdit76: TJvDBCalcEdit
                              Left = 713
                              Top = 36
                              Width = 94
                              Height = 21
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              Anchors = [akTop]
                              ParentFont = False
                              TabOrder = 0
                              DecimalPlacesAlwaysShown = True
                              DataField = 'RTB_REG_CBS_ALIQ'
                              ExplicitLeft = 716
                            end
                            object dbedtNST_CPRES_COD: TJvDBComboEdit
                              Left = 10
                              Top = 36
                              Width = 62
                              Height = 21
                              DataField = 'NST_CPRES_COD'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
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
                            end
                            object JvDBCalcEdit77: TJvDBCalcEdit
                              Left = 762
                              Top = 36
                              Width = 94
                              Height = 21
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              Anchors = [akTop]
                              ParentFont = False
                              TabOrder = 2
                              DecimalPlacesAlwaysShown = True
                              DataField = 'RTB_REG_IBS_UF_ALIQ'
                              ExplicitLeft = 765
                            end
                            object JvDBCalcEdit78: TJvDBCalcEdit
                              Left = 810
                              Top = 36
                              Width = 94
                              Height = 21
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              Anchors = [akTop]
                              ParentFont = False
                              TabOrder = 3
                              DecimalPlacesAlwaysShown = True
                              DataField = 'RTB_REG_IBS_UF_ALIQ'
                              ExplicitLeft = 813
                            end
                            object dbedtNFT_CBS_CPRES_ALIQ: TJvDBCalcEdit
                              Left = 243
                              Top = 36
                              Width = 62
                              Height = 21
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentFont = False
                              TabOrder = 4
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_CBS_CPRES_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_CBS_CPRES_VALOR: TJvDBCalcEdit
                              Left = 311
                              Top = 36
                              Width = 91
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = [fsBold]
                              ParentFont = False
                              TabOrder = 5
                              DisabledColor = clCream
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_CBS_CPRES_VALOR'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_IBS_CPRES_ALIQ: TJvDBCalcEdit
                              Left = 78
                              Top = 36
                              Width = 62
                              Height = 21
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentFont = False
                              TabOrder = 6
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_IBS_CPRES_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_IBS_CPRES_VALOR: TJvDBCalcEdit
                              Left = 146
                              Top = 36
                              Width = 91
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = [fsBold]
                              ParentFont = False
                              TabOrder = 7
                              DisabledColor = clCream
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_IBS_CPRES_VALOR'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                          end
                          object GroupBox14: TGroupBox
                            AlignWithMargins = True
                            Left = 3
                            Top = 0
                            Width = 470
                            Height = 65
                            Margins.Top = 0
                            Align = alTop
                            Caption = 'IBS Estadual'
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clWindowText
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = [fsBold]
                            ParentFont = False
                            TabOrder = 1
                            ExplicitWidth = 472
                            object Label257: TLabel
                              Left = 10
                              Top = 18
                              Width = 54
                              Height = 13
                              Caption = 'IBS UF (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label258: TLabel
                              Left = 146
                              Top = 18
                              Width = 35
                              Height = 13
                              Caption = 'Dif (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label259: TLabel
                              Left = 78
                              Top = 18
                              Width = 45
                              Height = 13
                              Caption = 'Red. (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label260: TLabel
                              Left = 214
                              Top = 18
                              Width = 56
                              Height = 13
                              Caption = 'Efetiva (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label262: TLabel
                              Left = 282
                              Top = 18
                              Width = 82
                              Height = 13
                              Caption = 'Valor Diferimento'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label263: TLabel
                              Left = 376
                              Top = 18
                              Width = 59
                              Height = 13
                              Caption = 'Valor IBS UF'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object dbedtNFT_IBS_UF_ALIQ: TJvDBCalcEdit
                              Left = 10
                              Top = 34
                              Width = 62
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
                              DataField = 'NST_IBS_UF_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_IBS_UF_DIF_ALIQ: TJvDBCalcEdit
                              Left = 146
                              Top = 34
                              Width = 62
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentFont = False
                              TabOrder = 2
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_IBS_UF_DIF_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_IBS_UF_RED: TJvDBCalcEdit
                              Left = 78
                              Top = 34
                              Width = 62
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
                              DataField = 'NST_IBS_UF_RED'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_IBS_UF_EFET_ALIQ: TJvDBCalcEdit
                              Left = 214
                              Top = 34
                              Width = 62
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentFont = False
                              TabOrder = 3
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_IBS_UF_EFET_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_IBS_UF_DIF_VALOR: TJvDBCalcEdit
                              Left = 282
                              Top = 34
                              Width = 88
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentFont = False
                              TabOrder = 4
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_IBS_UF_DIF_VALOR'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_IBS_UF_VALOR: TJvDBCalcEdit
                              Left = 376
                              Top = 34
                              Width = 88
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = [fsBold]
                              ParentFont = False
                              TabOrder = 5
                              DisabledColor = clCream
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_IBS_UF_VALOR'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                          end
                        end
                        object pnlEsq: TPanel
                          Left = 2
                          Top = 2
                          Width = 478
                          Height = 170
                          Align = alLeft
                          BevelOuter = bvNone
                          Caption = 'pnlEsq'
                          ShowCaption = False
                          TabOrder = 1
                          ExplicitHeight = 139
                          object GroupBox12: TGroupBox
                            AlignWithMargins = True
                            Left = 3
                            Top = 68
                            Width = 472
                            Height = 65
                            Margins.Top = 0
                            Align = alTop
                            Caption = 'CBS'
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clWindowText
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = [fsBold]
                            ParentFont = False
                            TabOrder = 0
                            object Label243: TLabel
                              Left = 10
                              Top = 18
                              Width = 41
                              Height = 13
                              Caption = 'CBS (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label244: TLabel
                              Left = 146
                              Top = 18
                              Width = 35
                              Height = 13
                              Caption = 'Dif (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label245: TLabel
                              Left = 78
                              Top = 18
                              Width = 64
                              Height = 13
                              Caption = 'Redu'#231#227'o (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label246: TLabel
                              Left = 214
                              Top = 18
                              Width = 56
                              Height = 13
                              Caption = 'Efetiva (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label248: TLabel
                              Left = 282
                              Top = 18
                              Width = 82
                              Height = 13
                              Caption = 'Valor Diferimento'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label249: TLabel
                              Left = 376
                              Top = 18
                              Width = 46
                              Height = 13
                              Caption = 'Valor CBS'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object dbedtNFT_CBS_ALIQ: TJvDBCalcEdit
                              Left = 10
                              Top = 34
                              Width = 62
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
                              DataField = 'NST_CBS_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_CBS_DIF_ALIQ: TJvDBCalcEdit
                              Left = 146
                              Top = 34
                              Width = 62
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentFont = False
                              TabOrder = 2
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_CBS_DIF_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_CBS_RED: TJvDBCalcEdit
                              Left = 78
                              Top = 34
                              Width = 62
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
                              DataField = 'NST_CBS_RED'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_CBS_EFET_ALIQ: TJvDBCalcEdit
                              Left = 214
                              Top = 34
                              Width = 62
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentFont = False
                              TabOrder = 3
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_CBS_EFET_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_CBS_DIF_VALOR: TJvDBCalcEdit
                              Left = 282
                              Top = 34
                              Width = 88
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentFont = False
                              TabOrder = 4
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_CBS_DIF_VALOR'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_CBS_VALOR: TJvDBCalcEdit
                              Left = 376
                              Top = 34
                              Width = 88
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = [fsBold]
                              ParentFont = False
                              TabOrder = 5
                              DisabledColor = clCream
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_CBS_VALOR'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                          end
                          object GroupBox13: TGroupBox
                            AlignWithMargins = True
                            Left = 3
                            Top = 0
                            Width = 472
                            Height = 65
                            Margins.Top = 0
                            Align = alTop
                            Caption = 'IBS Municipal'
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clWindowText
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = [fsBold]
                            ParentFont = False
                            TabOrder = 1
                            object Label250: TLabel
                              Left = 10
                              Top = 18
                              Width = 61
                              Height = 13
                              Caption = 'IBS Mun (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label251: TLabel
                              Left = 146
                              Top = 18
                              Width = 35
                              Height = 13
                              Caption = 'Dif (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label252: TLabel
                              Left = 78
                              Top = 18
                              Width = 64
                              Height = 13
                              Caption = 'Redu'#231#227'o (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label253: TLabel
                              Left = 214
                              Top = 18
                              Width = 56
                              Height = 13
                              Caption = 'Efetiva (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label255: TLabel
                              Left = 282
                              Top = 18
                              Width = 82
                              Height = 13
                              Caption = 'Valor Diferimento'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label256: TLabel
                              Left = 376
                              Top = 18
                              Width = 66
                              Height = 13
                              Caption = 'Valor IBS Mun'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object dbedtNFT_IBS_MUN_ALIQ: TJvDBCalcEdit
                              Left = 10
                              Top = 34
                              Width = 62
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
                              DataField = 'NST_IBS_MUN_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_IBS_MUN_DIF_ALIQ: TJvDBCalcEdit
                              Left = 146
                              Top = 34
                              Width = 62
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentFont = False
                              TabOrder = 2
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_IBS_MUN_DIF_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_IBS_MUN_RED: TJvDBCalcEdit
                              Left = 78
                              Top = 34
                              Width = 62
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
                              DataField = 'NST_IBS_MUN_RED'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_IBS_MUN_EFET_ALIQ: TJvDBCalcEdit
                              Left = 214
                              Top = 34
                              Width = 62
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentFont = False
                              TabOrder = 3
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_IBS_MUN_EFET_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_IBS_MUN_DIF_VALOR: TJvDBCalcEdit
                              Left = 282
                              Top = 34
                              Width = 88
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentFont = False
                              TabOrder = 4
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_IBS_MUN_DIF_VALOR'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_IBS_MUN_VALOR: TJvDBCalcEdit
                              Left = 376
                              Top = 34
                              Width = 88
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = [fsBold]
                              ParentFont = False
                              TabOrder = 5
                              DisabledColor = clCream
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_IBS_MUN_VALOR'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                          end
                        end
                      end
                    end
                    object tsTribregular: TTabSheet
                      Caption = 'Tributa'#231#227'o Regular'
                      ImageIndex = 1
                      object pnlTribreg: TPanel
                        Left = 0
                        Top = 0
                        Width = 950
                        Height = 170
                        Align = alClient
                        BevelInner = bvRaised
                        BevelOuter = bvLowered
                        Caption = 'pnlTribreg'
                        ShowCaption = False
                        TabOrder = 0
                        ExplicitWidth = 960
                        ExplicitHeight = 143
                        object GroupBox6: TGroupBox
                          AlignWithMargins = True
                          Left = 5
                          Top = 2
                          Width = 940
                          Height = 95
                          Margins.Top = 0
                          Align = alTop
                          Caption = 'Classifica'#231#227'o Tribut'#225'ria Regular'
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clWindowText
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = [fsBold]
                          ParentFont = False
                          TabOrder = 0
                          ExplicitWidth = 950
                          DesignSize = (
                            948
                            95)
                          object Label204: TLabel
                            Left = 846
                            Top = 17
                            Width = 50
                            Height = 13
                            Anchors = [akTop, akRight]
                            Caption = 'CClassTrib'
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clNavy
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = []
                            ParentFont = False
                            ExplicitLeft = 848
                          end
                          object Label205: TLabel
                            Left = 10
                            Top = 17
                            Width = 19
                            Height = 13
                            Caption = 'CST'
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clNavy
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = []
                            ParentFont = False
                          end
                          object Label206: TLabel
                            Left = 110
                            Top = 17
                            Width = 139
                            Height = 13
                            Caption = 'Descri'#231#227'o Situa'#231#227'o Tribut'#225'ria'
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clNavy
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = []
                            ParentFont = False
                          end
                          object dbedtNFT_REG_CLASS_TRIB: TJvDBComboEdit
                            Left = 846
                            Top = 33
                            Width = 89
                            Height = 21
                            DataField = 'NST_REG_CLASS_TRIB'
                            DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clWindowText
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = [fsBold]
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
                            TabOrder = 0
                            ExplicitLeft = 848
                          end
                          object dbedtNFT_REG_CST: TJvDBComboEdit
                            Left = 10
                            Top = 33
                            Width = 94
                            Height = 21
                            DataField = 'NST_REG_CST'
                            DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clWindowText
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = [fsBold]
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
                          end
                          object dbcbbNFT_REG_CST: TcxDBLookupComboBox
                            Left = 110
                            Top = 33
                            Anchors = [akLeft, akTop, akRight]
                            DataBinding.DataField = 'NST_REG_CST'
                            DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            ParentFont = False
                            Properties.CharCase = ecUpperCase
                            Properties.KeyFieldNames = 'CST_CODIGO'
                            Properties.ListColumns = <
                              item
                                FieldName = 'CST_DESCRICAO'
                              end>
                            Properties.ListOptions.ShowHeader = False
                            Properties.ListSource = DMCST.dsPESQUISA_CST
                            Style.Font.Charset = DEFAULT_CHARSET
                            Style.Font.Color = clWindowText
                            Style.Font.Height = -11
                            Style.Font.Name = 'Tahoma'
                            Style.Font.Style = [fsBold]
                            Style.HotTrack = False
                            Style.IsFontAssigned = True
                            TabOrder = 2
                            ExplicitWidth = 722
                            Width = 730
                          end
                          object cxMemo1: TcxMemo
                            AlignWithMargins = True
                            Left = 5
                            Top = 59
                            Align = alBottom
                            Anchors = [akLeft, akTop, akRight, akBottom]
                            Properties.ReadOnly = True
                            Properties.ScrollBars = ssVertical
                            TabOrder = 3
                            ExplicitWidth = 930
                            Height = 31
                            Width = 938
                          end
                        end
                        object pnlTribRegIBSCBS: TPanel
                          Left = 2
                          Top = 100
                          Width = 954
                          Height = 72
                          Align = alClient
                          BevelOuter = bvNone
                          Caption = 'pnlTribRegIBSCBS'
                          ShowCaption = False
                          TabOrder = 1
                          ExplicitWidth = 956
                          ExplicitHeight = 41
                          object GroupBox7: TGroupBox
                            AlignWithMargins = True
                            Left = 3
                            Top = 0
                            Width = 210
                            Height = 65
                            Margins.Top = 0
                            Align = alLeft
                            Caption = 'CBS'
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clWindowText
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = [fsBold]
                            ParentFont = False
                            TabOrder = 0
                            ExplicitHeight = 38
                            object Label207: TLabel
                              Left = 10
                              Top = 18
                              Width = 41
                              Height = 13
                              Caption = 'CBS (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label213: TLabel
                              Left = 96
                              Top = 18
                              Width = 46
                              Height = 13
                              Caption = 'Valor CBS'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object dbedtNFT_REG_CBS_ALIQ: TJvDBCalcEdit
                              Left = 10
                              Top = 34
                              Width = 80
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
                              DataField = 'NST_REG_CBS_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_REG_CBS_VALOR: TJvDBCalcEdit
                              Left = 96
                              Top = 34
                              Width = 105
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = [fsBold]
                              ParentFont = False
                              TabOrder = 1
                              DisabledColor = clCream
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_REG_CBS_VALOR'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                          end
                          object GroupBox8: TGroupBox
                            AlignWithMargins = True
                            Left = 219
                            Top = 0
                            Width = 210
                            Height = 65
                            Margins.Top = 0
                            Align = alLeft
                            Caption = 'IBS Estadual'
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clWindowText
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = [fsBold]
                            ParentFont = False
                            TabOrder = 1
                            ExplicitHeight = 38
                            object Label208: TLabel
                              Left = 10
                              Top = 18
                              Width = 54
                              Height = 13
                              Caption = 'IBS UF (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label209: TLabel
                              Left = 96
                              Top = 18
                              Width = 59
                              Height = 13
                              Caption = 'Valor IBS UF'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object dbedtNFT_REG_IBS_UF_ALIQ: TJvDBCalcEdit
                              Left = 10
                              Top = 34
                              Width = 80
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
                              DataField = 'NST_REG_IBS_UF_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_REG_IBS_UF_VALOR: TJvDBCalcEdit
                              Left = 96
                              Top = 34
                              Width = 105
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = [fsBold]
                              ParentFont = False
                              TabOrder = 1
                              DisabledColor = clCream
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_REG_IBS_UF_VALOR'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                          end
                          object GroupBox10: TGroupBox
                            AlignWithMargins = True
                            Left = 435
                            Top = 0
                            Width = 210
                            Height = 65
                            Margins.Top = 0
                            Align = alLeft
                            Caption = 'IBS Municipal'
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clWindowText
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = [fsBold]
                            ParentFont = False
                            TabOrder = 2
                            ExplicitHeight = 38
                            object Label210: TLabel
                              Left = 10
                              Top = 18
                              Width = 61
                              Height = 13
                              Caption = 'IBS Mun (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label211: TLabel
                              Left = 96
                              Top = 18
                              Width = 66
                              Height = 13
                              Caption = 'Valor IBS Mun'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object dbedtNFT_REG_IBS_MUN_ALIQ: TJvDBCalcEdit
                              Left = 10
                              Top = 34
                              Width = 80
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
                              DataField = 'NST_REG_IBS_MUN_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_REG_IBS_MUN_VALOR: TJvDBCalcEdit
                              Left = 96
                              Top = 34
                              Width = 105
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = [fsBold]
                              ParentFont = False
                              TabOrder = 1
                              DisabledColor = clCream
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_REG_IBS_MUN_VALOR'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                          end
                        end
                      end
                    end
                    object tsCompraGov: TTabSheet
                      Caption = 'Compra Governamental'
                      ImageIndex = 3
                      object pnlCompraGov: TPanel
                        Left = 0
                        Top = 0
                        Width = 958
                        Height = 174
                        Align = alClient
                        BevelInner = bvRaised
                        BevelOuter = bvLowered
                        Caption = 'pnlTribreg'
                        ShowCaption = False
                        TabOrder = 0
                        ExplicitWidth = 960
                        ExplicitHeight = 143
                        object Panel10: TPanel
                          Left = 2
                          Top = 2
                          Width = 954
                          Height = 68
                          Align = alTop
                          BevelOuter = bvNone
                          Caption = 'pnlTribRegIBSCBS'
                          ShowCaption = False
                          TabOrder = 0
                          ExplicitWidth = 956
                          DesignSize = (
                            954
                            68)
                          object Label81: TLabel
                            Left = 650
                            Top = 18
                            Width = 65
                            Height = 13
                            Anchors = [akTop, akRight]
                            Caption = 'Tipo Entidade'
                            Color = clBtnFace
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clNavy
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = []
                            ParentColor = False
                            ParentFont = False
                            ExplicitLeft = 660
                          end
                          object GroupBox18: TGroupBox
                            AlignWithMargins = True
                            Left = 3
                            Top = 0
                            Width = 210
                            Height = 65
                            Margins.Top = 0
                            Align = alLeft
                            Caption = 'CBS'
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clWindowText
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = [fsBold]
                            ParentFont = False
                            TabOrder = 0
                            object Label203: TLabel
                              Left = 10
                              Top = 18
                              Width = 41
                              Height = 13
                              Caption = 'CBS (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label212: TLabel
                              Left = 96
                              Top = 18
                              Width = 46
                              Height = 13
                              Caption = 'Valor CBS'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object dbedtNFT_GOV_CBS_ALIQ: TJvDBCalcEdit
                              Left = 10
                              Top = 34
                              Width = 80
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
                              DataField = 'NST_GOV_CBS_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_GOV_CBS_VALOR: TJvDBCalcEdit
                              Left = 96
                              Top = 34
                              Width = 105
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = [fsBold]
                              ParentFont = False
                              TabOrder = 1
                              DisabledColor = clCream
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_GOV_CBS_VALOR'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                          end
                          object GroupBox19: TGroupBox
                            AlignWithMargins = True
                            Left = 219
                            Top = 0
                            Width = 210
                            Height = 65
                            Margins.Top = 0
                            Align = alLeft
                            Caption = 'IBS Estadual'
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clWindowText
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = [fsBold]
                            ParentFont = False
                            TabOrder = 1
                            object Label214: TLabel
                              Left = 10
                              Top = 18
                              Width = 54
                              Height = 13
                              Caption = 'IBS UF (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label215: TLabel
                              Left = 96
                              Top = 18
                              Width = 59
                              Height = 13
                              Caption = 'Valor IBS UF'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object dbedtNFT_GOV_IBS_UF_ALIQ: TJvDBCalcEdit
                              Left = 10
                              Top = 34
                              Width = 80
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
                              DataField = 'NST_GOV_IBS_UF_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_GOV_IBS_UF_VALOR: TJvDBCalcEdit
                              Left = 96
                              Top = 34
                              Width = 105
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = [fsBold]
                              ParentFont = False
                              TabOrder = 1
                              DisabledColor = clCream
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_GOV_IBS_UF_VALOR'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                          end
                          object GroupBox20: TGroupBox
                            AlignWithMargins = True
                            Left = 435
                            Top = 0
                            Width = 210
                            Height = 65
                            Margins.Top = 0
                            Align = alLeft
                            Caption = 'IBS Municipal'
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clWindowText
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = [fsBold]
                            ParentFont = False
                            TabOrder = 2
                            object Label216: TLabel
                              Left = 10
                              Top = 18
                              Width = 61
                              Height = 13
                              Caption = 'IBS Mun (%)'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object Label217: TLabel
                              Left = 96
                              Top = 18
                              Width = 66
                              Height = 13
                              Caption = 'Valor IBS Mun'
                              Color = clBtnFace
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clNavy
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = []
                              ParentColor = False
                              ParentFont = False
                            end
                            object dbedtNFT_GOV_IBS_MUN_ALIQ: TJvDBCalcEdit
                              Left = 10
                              Top = 34
                              Width = 80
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
                              DataField = 'NST_GOV_IBS_MUN_ALIQ'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                            object dbedtNFT_GOV_IBS_MUN_VALOR: TJvDBCalcEdit
                              Left = 96
                              Top = 34
                              Width = 105
                              Height = 21
                              Hint = 'Percentual diferimento CST 51'
                              DisplayFormat = ',0.00'
                              Font.Charset = DEFAULT_CHARSET
                              Font.Color = clWindowText
                              Font.Height = -11
                              Font.Name = 'Tahoma'
                              Font.Style = [fsBold]
                              ParentFont = False
                              TabOrder = 1
                              DisabledColor = clCream
                              DecimalPlacesAlwaysShown = True
                              DataField = 'NST_GOV_IBS_MUN_VALOR'
                              DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                            end
                          end
                          object dbcbbNF_ENTE_GOV: TJvDBComboBox
                            Left = 650
                            Top = 34
                            Width = 111
                            Height = 21
                            Style = csOwnerDrawFixed
                            DataField = 'NS_ENTE_GOV'
                            DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                            Font.Charset = DEFAULT_CHARSET
                            Font.Color = clWindowText
                            Font.Height = -11
                            Font.Name = 'Tahoma'
                            Font.Style = []
                            Anchors = [akTop, akRight]
                            ItemHeight = 15
                            Items.Strings = (
                              'UNI'#195'O'
                              'ESTADO'
                              'DISTRITO FEDERAL'
                              'MUNIC'#205'PIO')
                            ParentFont = False
                            TabOrder = 3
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
                      end
                    end
                    object tsRegras: TTabSheet
                      Caption = 'Regras'
                      ImageIndex = 6
                      object pnlREgras: TPanel
                        Left = 0
                        Top = 0
                        Width = 950
                        Height = 170
                        Align = alClient
                        BevelInner = bvRaised
                        BevelOuter = bvLowered
                        Caption = 'pnlTribreg'
                        ShowCaption = False
                        TabOrder = 0
                        ExplicitWidth = 960
                        ExplicitHeight = 143
                        object Label236: TLabel
                          Left = 9
                          Top = 10
                          Width = 70
                          Height = 13
                          Caption = 'Regra Produto'
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clNavy
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentFont = False
                        end
                        object Label237: TLabel
                          Left = 142
                          Top = 10
                          Width = 72
                          Height = 13
                          Caption = 'Regra Aplicada'
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clNavy
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentFont = False
                        end
                        object dbedtNS_REGRA_NAT2: TcxDBTextEdit
                          Left = 9
                          Top = 26
                          DataBinding.DataField = 'NS_REGRA_NAT'
                          DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
                          TabOrder = 0
                          Width = 103
                        end
                        object btnAlterarRegra: TcxButton
                          Left = 113
                          Top = 26
                          Width = 23
                          Height = 21
                          LookAndFeel.NativeStyle = True
                          LookAndFeel.SkinName = ''
                          OptionsImage.ImageIndex = 30
                          OptionsImage.Images = DMBase.ilOpcoes
                          SpeedButtonOptions.CanBeFocused = False
                          TabOrder = 1
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clWindowText
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = [fsBold]
                          ParentFont = False
                        end
                        object dbedtNS_REGRA_APLICADA: TcxDBTextEdit
                          Left = 142
                          Top = 26
                          DataBinding.DataField = 'NS_REGRA_APLICADA'
                          DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
                          TabOrder = 2
                          Width = 103
                        end
                      end
                    end
                  end
                end
                object GroupBox4: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 48
                  Width = 964
                  Height = 111
                  Margins.Top = 0
                  Align = alTop
                  Caption = 'Classifica'#231#227'o Tribut'#225'ria'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 1
                  ExplicitWidth = 966
                  DesignSize = (
                    964
                    111)
                  object Label188: TLabel
                    Left = 100
                    Top = 18
                    Width = 50
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'CClassTrib'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ExplicitLeft = 110
                  end
                  object Label189: TLabel
                    Left = 210
                    Top = 18
                    Width = 19
                    Height = 13
                    Caption = 'CST'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label190: TLabel
                    Left = 285
                    Top = 18
                    Width = 139
                    Height = 13
                    Caption = 'Descri'#231#227'o Situa'#231#227'o Tribut'#225'ria'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label238: TLabel
                    Left = 10
                    Top = 18
                    Width = 78
                    Height = 13
                    Caption = 'Regra Tribut'#225'ria'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label201: TLabel
                    Left = 552
                    Top = 18
                    Width = 55
                    Height = 13
                    Caption = 'BC IBS/CBS'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object mmoDescricaoClassTrib: TcxMemo
                    AlignWithMargins = True
                    Left = 5
                    Top = 63
                    Align = alBottom
                    Anchors = [akLeft, akTop, akRight, akBottom]
                    Properties.ReadOnly = True
                    Properties.ScrollBars = ssVertical
                    TabOrder = 0
                    ExplicitWidth = 946
                    Height = 43
                    Width = 954
                  end
                  object edtCSTDescricao: TcxTextEdit
                    Left = 285
                    Top = 34
                    AutoSize = False
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 1
                    Height = 21
                    Width = 262
                  end
                  object dbedtNST_IBS_CBS_CST: TcxDBTextEdit
                    Left = 210
                    Top = 34
                    DataBinding.DataField = 'NST_IBS_CBS_CST'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                    Enabled = False
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.Color = clWhite
                    StyleDisabled.TextColor = clBlack
                    StyleDisabled.TextStyle = [fsBold]
                    TabOrder = 2
                    Width = 71
                  end
                  object dbedtNST_IBS_CBS_CLASS_TRIB: TJvDBComboEdit
                    Left = 100
                    Top = 34
                    Width = 94
                    Height = 21
                    DataField = 'NST_IBS_CBS_CLASS_TRIB'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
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
                    OnButtonClick = dbedtNST_IBS_CBS_CLASS_TRIBButtonClick
                    OnExit = dbedtNST_IBS_CBS_CLASS_TRIBExit
                    ExplicitLeft = 110
                  end
                  object dbedtNST_IBS_CBS_BC: TJvDBCalcEdit
                    Left = 552
                    Top = 34
                    Width = 93
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 4
                    DecimalPlacesAlwaysShown = True
                    DataField = 'NST_IBS_CBS_BC'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
                  end
                  object dbedtNS_REGRA_NAT: TJvDBComboEdit
                    Left = 0
                    Top = 34
                    Width = 94
                    Height = 21
                    DataField = 'NS_REGRA_NAT'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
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
                    TabOrder = 5
                    OnButtonClick = dbedtNS_REGRA_NATButtonClick
                    OnExit = dbedtNS_REGRA_NATExit
                    ExplicitLeft = 10
                  end
                end
                object Panel40: TPanel
                  Left = 2
                  Top = 2
                  Width = 970
                  Height = 46
                  Align = alTop
                  BevelOuter = bvNone
                  Caption = 'pnl1'
                  ParentBackground = False
                  ShowCaption = False
                  TabOrder = 2
                  ExplicitWidth = 972
                  DesignSize = (
                    970
                    46)
                  object Label187: TLabel
                    Left = 131
                    Top = 3
                    Width = 125
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Nome Indicador Opera'#231#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ExplicitLeft = 141
                  end
                  object Label7: TLabel
                    Left = 10
                    Top = 3
                    Width = 95
                    Height = 13
                    Caption = 'Indicador Opera'#231#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object btnIncluirIndOp: TSpeedButton
                    Left = 84
                    Top = 19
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
                    OnClick = btnIncluirIndOpClick
                  end
                  object btnAlterarIndOp: TSpeedButton
                    Left = 110
                    Top = 19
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
                    OnClick = btnAlterarIndOpClick
                  end
                  object dbedtNST_IND_OPERACAO: TJvDBComboEdit
                    Left = 10
                    Top = 19
                    Width = 73
                    Height = 21
                    DataField = 'NST_IND_OPERACAO'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_TRIB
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
                    OnButtonClick = dbedtNST_IND_OPERACAOButtonClick
                    OnExit = dbedtNST_IND_OPERACAOExit
                  end
                  object edtIndOpDescricao: TcxTextEdit
                    Left = 131
                    Top = 19
                    Anchors = [akTop, akRight]
                    ParentFont = False
                    Properties.Alignment.Horz = taLeftJustify
                    Properties.ReadOnly = True
                    Style.Color = clWhite
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    StyleDisabled.Color = clWhite
                    StyleDisabled.TextColor = clBlack
                    StyleDisabled.TextStyle = [fsBold]
                    TabOrder = 1
                    ExplicitLeft = 141
                    Width = 812
                  end
                end
              end
            end
            object tsObra: TTabSheet
              Caption = 'Informa'#231#245'es Constru'#231#227'o Civil'
              ImageIndex = 2
              object Panel3: TPanel
                Left = 0
                Top = 0
                Width = 974
                Height = 370
                Align = alClient
                TabOrder = 0
                ExplicitWidth = 976
                ExplicitHeight = 339
                object Label50: TLabel
                  Left = 9
                  Top = 4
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
                object Label53: TLabel
                  Left = 9
                  Top = 38
                  Width = 20
                  Height = 13
                  Caption = 'ART'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label54: TLabel
                  Left = 9
                  Top = 76
                  Width = 17
                  Height = 13
                  Caption = 'CEI'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label55: TLabel
                  Left = 9
                  Top = 113
                  Width = 17
                  Height = 13
                  Caption = 'CIB'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label56: TLabel
                  Left = 9
                  Top = 150
                  Width = 89
                  Height = 13
                  Caption = 'Incri'#231#227'o Imobili'#225'ria'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label58: TLabel
                  Left = 10
                  Top = 186
                  Width = 43
                  Height = 13
                  Caption = 'Matr'#237'cula'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label59: TLabel
                  Left = 10
                  Top = 220
                  Width = 118
                  Height = 13
                  Caption = 'N'#250'mero Encapsulamento'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label60: TLabel
                  Left = 11
                  Top = 253
                  Width = 35
                  Height = 13
                  Caption = 'Projeto'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label61: TLabel
                  Left = 11
                  Top = 286
                  Width = 63
                  Height = 13
                  Caption = 'Reforma Civil'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label79: TLabel
                  Left = 10
                  Top = 321
                  Width = 51
                  Height = 13
                  Caption = 'Data In'#237'cio'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object cxDBTextEdit1: TcxDBTextEdit
                  Left = 8
                  Top = 17
                  DataBinding.DataField = 'NS_OBRA_CODIGO'
                  DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Color = clWhite
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 0
                  Width = 184
                end
                object cxDBTextEdit2: TcxDBTextEdit
                  Left = 8
                  Top = 53
                  DataBinding.DataField = 'NS_OBRA_ART'
                  DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Color = clWhite
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 1
                  Width = 184
                end
                object cxDBTextEdit3: TcxDBTextEdit
                  Left = 8
                  Top = 91
                  DataBinding.DataField = 'NS_OBRA_CEI'
                  DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Color = clWhite
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 2
                  Width = 184
                end
                object cxDBTextEdit4: TcxDBTextEdit
                  Left = 8
                  Top = 128
                  DataBinding.DataField = 'NS_OBRA_CIB'
                  DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Color = clWhite
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 3
                  Width = 184
                end
                object cxDBTextEdit5: TcxDBTextEdit
                  Left = 8
                  Top = 165
                  DataBinding.DataField = 'NS_OBRA_INSC_IMOB_FISC'
                  DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Color = clWhite
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 4
                  Width = 184
                end
                object cxDBTextEdit6: TcxDBTextEdit
                  Left = 9
                  Top = 199
                  DataBinding.DataField = 'NS_OBRA_MATRICULA'
                  DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Color = clWhite
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 5
                  Width = 184
                end
                object cxDBTextEdit7: TcxDBTextEdit
                  Left = 9
                  Top = 233
                  DataBinding.DataField = 'NS_OBRA_NUMERO_ENCAP'
                  DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Color = clWhite
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 6
                  Width = 184
                end
                object cxDBTextEdit8: TcxDBTextEdit
                  Left = 10
                  Top = 266
                  DataBinding.DataField = 'NS_OBRA_PROJETO'
                  DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  Style.Color = clWhite
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 7
                  Width = 184
                end
                object JvDBComboBox1: TJvDBComboBox
                  Left = 11
                  Top = 300
                  Width = 181
                  Height = 21
                  Style = csOwnerDrawFixed
                  DataField = 'NS_OBRA_REFORMA_CIVIL'
                  DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ItemHeight = 15
                  Items.Strings = (
                    'Sim'
                    'Nao'
                    '')
                  ParentFont = False
                  TabOrder = 8
                  UpdateFieldImmediatelly = True
                  Values.Strings = (
                    'S'
                    'N'
                    '')
                  ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                  ListSettings.OutfilteredValueFont.Color = clRed
                  ListSettings.OutfilteredValueFont.Height = -11
                  ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                  ListSettings.OutfilteredValueFont.Style = []
                end
                object gpObraEndereco: TGroupBox
                  AlignWithMargins = True
                  Left = 198
                  Top = 4
                  Width = 772
                  Height = 178
                  Margins.Top = 0
                  Margins.Bottom = 0
                  Caption = '| Endere'#231'o |'
                  Color = clBtnFace
                  DoubleBuffered = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentBackground = False
                  ParentColor = False
                  ParentDoubleBuffered = False
                  ParentFont = False
                  TabOrder = 9
                  object Label62: TLabel
                    Left = 12
                    Top = 16
                    Width = 98
                    Height = 13
                    Caption = 'Endere'#231'o Informado'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label63: TLabel
                    Left = 151
                    Top = 16
                    Width = 78
                    Height = 13
                    Caption = 'Tipo Logradouro'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label64: TLabel
                    Left = 266
                    Top = 16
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
                  object Label65: TLabel
                    Left = 668
                    Top = 18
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
                  object Label66: TLabel
                    Left = 15
                    Top = 54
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
                  object Label68: TLabel
                    Left = 266
                    Top = 54
                    Width = 51
                    Height = 13
                    Caption = 'Tipo Bairro'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label69: TLabel
                    Left = 432
                    Top = 54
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
                  object Label70: TLabel
                    Left = 12
                    Top = 90
                    Width = 43
                    Height = 13
                    Caption = 'Munic'#237'pio'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label73: TLabel
                    Left = 368
                    Top = 94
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
                  object Label74: TLabel
                    Left = 485
                    Top = 94
                    Width = 33
                    Height = 13
                    Caption = 'Estado'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label75: TLabel
                    Left = 545
                    Top = 95
                    Width = 52
                    Height = 13
                    Caption = 'Refer'#234'ncia'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label78: TLabel
                    Left = 12
                    Top = 133
                    Width = 97
                    Height = 13
                    Caption = 'Local da Constru'#231#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label80: TLabel
                    Left = 618
                    Top = 54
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
                  object JvDBComboBox2: TJvDBComboBox
                    Left = 11
                    Top = 31
                    Width = 133
                    Height = 21
                    Style = csOwnerDrawFixed
                    DataField = 'NS_OBRA_END_INF'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'Sim'
                      'Nao'
                      'Nenhum')
                    ParentFont = False
                    TabOrder = 0
                    UpdateFieldImmediatelly = True
                    Values.Strings = (
                      'S'
                      'N'
                      'E')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object JvDBComboBox3: TJvDBComboBox
                    Left = 150
                    Top = 31
                    Width = 110
                    Height = 21
                    Style = csOwnerDrawVariable
                    DataField = 'NS_OBRA_TIPO_LOGRADOURO'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'RUA'
                      'AV'
                      'TRAVESSA'
                      'OUTRO'
                      '')
                    ParentFont = False
                    TabOrder = 1
                    UpdateFieldImmediatelly = True
                    Values.Strings = (
                      'RUA'
                      'AV'
                      'TRAVESSA'
                      'OUTRO')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object cxDBTextEdit9: TcxDBTextEdit
                    Left = 264
                    Top = 31
                    DataBinding.DataField = 'NS_OBRA_END_ENDERECO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Color = clWhite
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 2
                    Width = 401
                  end
                  object cxDBTextEdit10: TcxDBTextEdit
                    Left = 667
                    Top = 31
                    DataBinding.DataField = 'NS_OBRA_END_NUMERO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Color = clWhite
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 3
                    Width = 99
                  end
                  object cxDBTextEdit11: TcxDBTextEdit
                    Left = 12
                    Top = 67
                    DataBinding.DataField = 'NS_OBRA_END_COMPLEMENTO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Color = clWhite
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 4
                    Width = 248
                  end
                  object cxDBTextEdit12: TcxDBTextEdit
                    Left = 264
                    Top = 67
                    DataBinding.DataField = 'NS_OBRA_END_TIPO_BAIRRO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Color = clWhite
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 5
                    Width = 162
                  end
                  object cxDBTextEdit13: TcxDBTextEdit
                    Left = 432
                    Top = 67
                    DataBinding.DataField = 'NS_OBRA_END_BAIRRO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Color = clWhite
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 6
                    Width = 185
                  end
                  object dbedtNS_CIDADE_OBRA: TJvDBComboEdit
                    Left = 12
                    Top = 106
                    Width = 96
                    Height = 21
                    DataField = 'NS_OBRA_MUNICIPIO'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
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
                    OnButtonClick = dbedtNS_CIDADE_OBRAButtonClick
                    OnExit = dbedtNS_CIDADE_INCIDENCIAExit
                  end
                  object cxDBTextEdit14: TcxDBTextEdit
                    Left = 114
                    Top = 107
                    DataBinding.DataField = 'NS_OBRA_END_MUNICIPIO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Color = clWhite
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 9
                    Width = 248
                  end
                  object cxDBTextEdit15: TcxDBTextEdit
                    Left = 368
                    Top = 107
                    DataBinding.DataField = 'NS_OBRA_END_COD_MUNICIPIO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Color = clWhite
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 10
                    Width = 111
                  end
                  object cxDBTextEdit16: TcxDBTextEdit
                    Left = 485
                    Top = 107
                    DataBinding.DataField = 'NS_OBRA_END_UF'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Color = clWhite
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 11
                    Width = 52
                  end
                  object cxDBTextEdit17: TcxDBTextEdit
                    Left = 543
                    Top = 107
                    DataBinding.DataField = 'NS_OBRA_END_REFERENCIA'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Color = clWhite
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 12
                    Width = 223
                  end
                  object cxDBTextEdit18: TcxDBTextEdit
                    Left = 12
                    Top = 149
                    DataBinding.DataField = 'NS_OBRA_LOCAL_CONST'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Color = clWhite
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 13
                    Width = 754
                  end
                  object cxDBTextEdit19: TcxDBTextEdit
                    Left = 618
                    Top = 67
                    DataBinding.DataField = 'NS_OBRA_END_CEP'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Color = clWhite
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 7
                    Width = 148
                  end
                end
                object dbedtREC_DT_EMISSAO: TJvDBDateEdit
                  Left = 10
                  Top = 335
                  Width = 182
                  Height = 21
                  DataField = 'NS_OBRA_DATA_INICIO'
                  DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
                  CheckOnExit = True
                  DefaultToday = True
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowNullDate = False
                  TabOrder = 10
                end
              end
            end
          end
        end
      end
    end
    object tsItens: TTabSheet
      Caption = 'Itens da Nota Fiscal'
      ImageIndex = 18
      ExplicitWidth = 0
      ExplicitHeight = 0
      object pnlItens: TPanel
        Left = 0
        Top = 0
        Width = 978
        Height = 546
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
        ExplicitWidth = 988
        ExplicitHeight = 519
        object cxgrdItensNotaFiscal: TcxGrid
          Left = 2
          Top = 33
          Width = 974
          Height = 477
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = '3'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          ExplicitWidth = 984
          ExplicitHeight = 450
          object cxgrdbtblvwItens: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = DMNotaFiscalServico.dsLISTA_NOTA_SERVICO_ITEM
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                FieldName = 'NFI_SEQUENCIA'
              end
              item
                Format = ',0.00'
                Kind = skSum
                FieldName = 'NFI_VALOR_TOTAL'
              end
              item
                Format = ',0.00'
                Kind = skSum
                FieldName = 'NFI_ICMS_ST_VALOR'
              end
              item
                Format = ',0.0000'
                Kind = skSum
                FieldName = 'NFI_VALOR_DESCONTO'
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
            object cxgrdbtblvwItensNSI_SEQUENCIA: TcxGridDBColumn
              DataBinding.FieldName = 'NSI_SEQUENCIA'
              Width = 46
            end
            object cxgrdbtblvwItensPRD_CODIGO: TcxGridDBColumn
              DataBinding.FieldName = 'PRD_CODIGO'
              Width = 89
            end
            object cxgrdbtblvwItensNSI_DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'NSI_DESCRICAO'
              Width = 371
            end
            object cxgrdbtblvwItensNSI_QUANTIDADE: TcxGridDBColumn
              DataBinding.FieldName = 'NSI_QUANTIDADE'
              Width = 89
            end
            object cxgrdbtblvwItensNSI_VALOR_UNITARIO: TcxGridDBColumn
              DataBinding.FieldName = 'NSI_VALOR_UNITARIO'
              Width = 89
            end
            object cxgrdbtblvwItensNSI_VALOR_TOTAL: TcxGridDBColumn
              DataBinding.FieldName = 'NSI_VALOR_TOTAL'
              Width = 91
            end
            object cxgrdbtblvwItensNSI_NCM: TcxGridDBColumn
              DataBinding.FieldName = 'NSI_NCM'
              Width = 89
            end
            object cxgrdbtblvwItensNSI_TIPO_PRODUTO: TcxGridDBColumn
              DataBinding.FieldName = 'NSI_TIPO_PRODUTO'
              Width = 145
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = cxgrdbtblvwItens
          end
        end
        object pnlControlesItens: TPanel
          Left = 2
          Top = 510
          Width = 974
          Height = 34
          Align = alBottom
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
          TabOrder = 1
          ExplicitTop = 483
          ExplicitWidth = 984
          object btnVisualizarItem: TcxButton
            Left = 2
            Top = 2
            Width = 124
            Height = 30
            Align = alLeft
            Caption = 'Visualizar [F4]'
            LookAndFeel.NativeStyle = True
            OptionsImage.Glyph.SourceDPI = 96
            OptionsImage.Glyph.Data = {
              424D361200000000000036000000280000003000000018000000010020000000
              000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00CCD2E2FFB9BDCFFFD8D1D7FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00E7E7E7FFDBDBDBFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00C8D0E1FF285A9FFF2B5899FF626F8DFFABA2AEFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00E5E5E5FF9B9B9BFF979797FF9D9D9DFFC8C8C8FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C8D1
              E3FF285EA5FF5BD3F9FF77DBF4FF26589FFF707B9BFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6
              E6FF9B9B9BFFADADADFFB0B0B0FF979797FFABABABFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C8D2E5FF2963
              ACFF5BD5FAFF7EE3FAFF45AFF1FF1879DEFF255099FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6E6FF9D9D
              9DFFAEAEAEFFB2B2B2FFA8A8A8FF9E9E9EFF9A9A9AFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9D4E7FF2967B4FF5CD5
              FAFF7FE3FAFF45AFF1FF177FE4FF1F5AADFFC9D4E5FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6E6E6FF9E9E9EFFAEAE
              AEFFB2B2B2FFA8A8A8FF9F9F9FFF9B9B9BFFE6E6E6FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9D5E9FF296CBAFF5CD5FCFF7FE3
              FAFF44AFF1FF177FE4FF1F5EB6FFC9D5E9FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FF9F9F9FFFAEAEAEFFB2B2
              B2FFA8A8A8FF9F9F9FFF9C9C9CFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00C9D6EAFF2971C1FF5CD5FCFF7EE3FAFF44AF
              F1FF177FE4FF1F63BDFFC9D6EAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FFA0A0A0FFAEAEAEFFB2B2B2FFA8A8
              A8FF9F9F9FFF9D9D9DFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00F7F6F7FFE7E5E6FFE6E5E6FFF4F3F3FFFFFF
              FF00FFFFFF00FFFFFF00FFFFFF00447DC5FF51C3F4FF7EE3FAFF44AFEFFF177F
              E4FF1F67C3FFC9D8ECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFF1F1F1FFF1F1F1FFF8F8F8FFFFFF
              FF00FFFFFF00FFFFFF00FFFFFF00ADADADFFABABABFFB2B2B2FFA8A8A8FF9F9F
              9FFF9E9E9EFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FDFCFCFFB6B2B6FF6A636CFF483F48FF564950FF534952FF453B45FF5C54
              5CFFA8A3A8FFF7F7F7FFEFEDF1FFB4C2D5FF2E79C8FF3DA2E9FF1780E4FF1F6C
              C8FFC9D9EDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FEFEFEFFD5D5D5FFA9A9A9FF929292FF939393FF939393FF909090FFA2A2
              A2FFCDCDCDFFFAFAFAFFF4F4F4FFCECECEFF9E9E9EFFA6A6A6FF9F9F9FFF9F9F
              9FFFE7E7E7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEE
              EFFF6C646EFF66574AFFAD9D6FFFFBDCACFFFFE6C4FFFFEECDFFFFF5CCFFC0C8
              A6FF606263FF483C48FF71647FFF9CA1B6FF91A9BCFF2372CBFF1F70D2FFC9DB
              F1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F5
              F5FFA8A8A8FF959595FFA4A4A4FFB5B5B5FFB8B8B8FFBABABAFFBABABAFFAEAE
              AEFF989898FF949494FFA0A0A0FFA9A9A9FFA9A9A9FF9D9D9DFFA0A0A0FFE8E8
              E8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEEEFFF5D56
              61FF8E7753FFF2C18FFFFFCFA9FFFFD6B3FFFFE6C9FFFFEDD0FFFFF2D3FFFFF8
              D8FFFFFCDFFF97ACA6FF453B45FF726374FFC8C1CBFFE0EEFAFFD4E3F5FFFFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F5F5FF9E9E
              9EFF9C9C9CFFB0B0B0FFB4B4B4FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBBBB
              BBFFBCBCBCFFA8A8A8FF909090FF9B9B9BFFD5D5D5FFF2F2F2FFEDEDEDFFFFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007A737EFF8D73
              4FFFEAB486FFF5BC91FFF6BD91FFFFD8B6FFFFE8CDFFFFEED2FFFFF3D7FFFFF9
              E0FFFFFDE9FFFFFEF0FF95AEADFF463C49FFCDC9CDFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00AEAEAEFF9B9B
              9BFFADADADFFB0B0B0FFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
              BCFFBDBDBDFFBEBEBEFFA9A9A9FF909090FFDFDFDFFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9C6CBFF6F5C51FFDAA5
              74FFEDB489FFE2A97EFFF8BF93FFFFDAB9FFFFE7CDFFFFEED5FFFFF4DAFFFFF9
              E3FFFFFDEFFFFFFEF7FFFFFEEEFF6B7175FFA5A1A7FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDEDEFF979797FFA9A9
              A9FFAEAEAEFFABABABFFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
              BCFFBEBEBEFFBFBFBFFFBEBEBEFF9C9C9CFFCBCBCBFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008F8792FFA07F52FFE1A8
              7DFFDBA277FFDDA479FFF6BD92FFFFD7B5FFFFE7CEFFFFEDD4FFFFF2DAFFFFF7
              E1FFFFFAE7FFFFFDEDFFFFFCE7FFCCD6C0FF5D555FFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B7B7B7FF9E9E9EFFABAB
              ABFFA9A9A9FFAAAAAAFFB0B0B0FFB6B6B6FFB9B9B9FFBABABAFFBBBBBBFFBCBC
              BCFFBDBDBDFFBEBEBEFFBDBDBDFFB2B2B2FF9F9F9FFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00706471FFC4905DFFDDA4
              79FFD39A6FFFF8BF94FFFFD0ACFFFFDABCFFFFEBD8FFFFEBD4FFFFEED7FFFFF4
              DDFFFFF7E1FFFFF8E1FFFFF9DEFFFFFAD7FF5D525FFFF0F0F1FFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFA4A4A4FFAAAA
              AAFFA7A7A7FFB0B0B0FFB4B4B4FFB7B7B7FFBABABAFFBABABAFFBBBBBBFFBCBC
              BCFFBCBCBCFFBCBCBCFFBCBCBCFFBCBCBCFF969696FFF7F7F7FFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007C6A78FFC0895BFFDAA1
              76FFEFB68BFFDAA176FFE5AC81FFFDC498FFFFDCBDFFFFEFE0FFFFECD5FFFFEE
              D6FFFFF2DAFFFFF4DAFFFFF3D8FFFFF2CFFF7D7179FFD6D5D8FFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFA3A3A3FFA9A9
              A9FFAEAEAEFFA9A9A9FFACACACFFB2B2B2FFB7B7B7FFBBBBBBFFBABABAFFBABA
              BAFFBBBBBBFFBBBBBBFFBBBBBBFFBABABAFF9D9D9DFFE7E7E7FFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007E7181FFBE8759FFD89F
              74FFE4AB80FFFFCCA5FFFFE1CBFFFFDBBFFFFFCCA4FFFFDFC3FFFFECDBFFFFE9
              D1FFFFECD3FFFFEDD3FFFFEDD1FFFFEFCEFF7F767BFFDAD8DBFFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFA2A2A2FFA8A8
              A8FFABABABFFB4B4B4FFB8B8B8FFB7B7B7FFB3B3B3FFB8B8B8FFBBBBBBFFBABA
              BAFFBABABAFFBABABAFFBABABAFFBABABAFF9E9E9EFFE9E9E9FFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00827788FFBF8857FFD097
              6CFFF3BA8FFFFFE1CBFFFFEEE2FFFFF9F5FFFFDABDFFFFCBA3FFFFE6D1FFFFE4
              CBFFFFE5CBFFFFE7CDFFFFE7CCFFFFECC2FF6A5E6BFFF1F1F2FFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A5A5A5FFA2A2A2FFA6A6
              A6FFAFAFAFFFB8B8B8FFBBBBBBFFBEBEBEFFB7B7B7FFB3B3B3FFB9B9B9FFB9B9
              B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FF999999FFF7F7F7FFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A8A0ACFFA68053FFCB92
              67FFEBB287FFFFD9BBFFFFEADAFFFFF1E7FFFFDEC5FFF1B88DFFFFDBBFFFFFCC
              A3FFFED3AEFFFFD8B6FFFFDDC0FFD3C594FF796F7CFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0C0FF9F9F9FFFA5A5
              A5FFADADADFFB6B6B6FFBABABAFFBCBCBCFFB8B8B8FFAFAFAFFFB7B7B7FFB3B3
              B3FFB5B5B5FFB6B6B6FFB7B7B7FFAEAEAEFFA9A9A9FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DFDCE0FF8B776FFFBF86
              56FFD9A075FFFCC398FFFFDCC2FFFFE5D2FFFFCCA5FFFBC297FFFCC398FFECB3
              88FFF3BA8EFFFFC99EFFFCD1A0FF8C8171FFBCB8BEFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E7FF9E9E9EFFA2A2
              A2FFA9A9A9FFB1B1B1FFB7B7B7FFB9B9B9FFB4B4B4FFB1B1B1FFB1B1B1FFADAD
              ADFFAFAFAFFFB3B3B3FFB3B3B3FF9F9F9FFFD4D4D4FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00ABA4AFFF9D7E
              5CFFC0885CFFDBA277FFEEB58AFFFBC297FFF6BD92FFEEB58AFFD1986DFFDDA4
              79FFF1B88DFFF4BE91FFB09F77FF847A89FFFCFDFDFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BFBFBFFF9F9F
              9FFFA3A3A3FFA9A9A9FFAEAEAEFFB1B1B1FFB0B0B0FFAEAEAEFFA7A7A7FFAAAA
              AAFFAFAFAFFFB0B0B0FFA5A5A5FFADADADFFFEFEFEFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFF9C92
              9FFFA0825FFFBF8857FFCD9469FFD69D72FFDDA479FFDBA277FFE3AA7FFFEAB1
              86FFDFAC7BFFAB976FFF857988FFE9E8EBFFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFFB0B0
              B0FFA0A0A0FFA2A2A2FFA6A6A6FFA8A8A8FFAAAAAAFFA9A9A9FFABABABFFADAD
              ADFFABABABFFA4A4A4FFA7A7A7FFF1F1F1FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFA
              FAFFB2ABB5FF98867DFFAD875AFFC38C5BFFBC8558FFC28B5DFFCF9967FFBA96
              68FF958475FF968F9BFFEDECEFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
              FBFFC1C1C1FFA2A2A2FFA1A1A1FFA3A3A3FFA2A2A2FFA3A3A3FFA6A6A6FFA4A4
              A4FFA1A1A1FFB3B3B3FFF3F3F3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00E4E0E4FFB7AFBAFF9D91A0FF9F919DFFA1939DFF968B9BFFA69F
              ABFFD7D3D8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00E8E8E8FFC4C4C4FFACACACFFA6A6A6FFA6A6A6FFA9A9A9FFBBBB
              BBFFE1E1E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
            OptionsImage.NumGlyphs = 2
            TabOrder = 0
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnVisualizarItemClick
          end
          object btnAlterarItem: TcxButton
            Left = 250
            Top = 2
            Width = 124
            Height = 30
            Align = alLeft
            Caption = 'Alterar [F3]'
            LookAndFeel.NativeStyle = True
            OptionsImage.Glyph.SourceDPI = 96
            OptionsImage.Glyph.Data = {
              424D361200000000000036000000280000003000000018000000010020000000
              000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F6FAFFE1DCEBFFD5CC
              E2FFDDD7E8FFF9F8FBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFEBEBEBFFE2E2
              E2FFE8E8E8FFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F5F4F7FFA799C3FF7359A0FF7458
              A1FF795EA3FF9A87BCFFE5E1EFFFFEFDFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F7FFC5C5C5FF9F9F9FFF9E9E
              9EFFA2A2A2FFBABABAFFEEEEEEFFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00F8F8F8FFAAA8B2FF7C6C9DFF866AB3FF977B
              BFFF8D6EB9FF8164B1FF836DB4FFE8E4F2FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00F4F4F4FFB3B3B3FFA0A0A0FFA2A2A2FFA6A6
              A6FFA4A4A4FFA1A1A1FFABABABFFF0F0F0FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FBFBFBFFDEDDDCFFC3C3C3FF939393FF929094FFBAB1
              CAFFAE99D8FF9277CCFF8067BEFF9B8CCBFFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00F7F7F7FFC0C0C0FFB0B0B0FFA4A4A4FFA4A4A4FFAFAF
              AFFFADADADFFA7A7A7FFA3A3A3FFBEBEBEFFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FAFDFFFFC8D6DEFFBAB9B9FF8C8C8CFF626262FF818182FFCACA
              CDFFEEECF6FF9A88DBFF836ED4FF7C6BC8FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FDFDFDFFCACACAFFAFAFAFFFA3A3A3FF989898FFA0A0A0FFB2B2
              B2FFBCBCBCFFAAAAAAFFA5A5A5FFAAAAAAFFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00F9FDFFFF83C8F4FF1697F0FF449EE3FF86ACCEFFB1B1B4FFABABAFFF9191
              94FFBABABEFFA8A6B1FF7D6FD9FF7064D3FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FDFDFDFFCECECEFFA2A2A2FFA9A9A9FFB3B3B3FFACACACFFABABABFFA4A4
              A4FFAEAEAEFFAAAAAAFFA5A5A5FFA4A4A4FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFD
              FFFF8CCDF4FF2099EEFF289AF5FF2C9CFCFF3BA3FEFF8EC9FDFFE4EAF4FFAEAE
              B1FF6C6C6EFF6F6F71FF5D5A8CFF675FDDFFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFD
              FDFFD1D1D1FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7A7FFBABABAFFBABABAFFABAB
              ABFF9B9B9BFF9B9B9BFF9A9A9AFFA3A3A3FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFDFFFF8BCC
              F4FF1F99F0FF289AF5FF309DFAFF39A0FEFF41A4FFFF50AFFFFF7DBEEEFFA6A9
              AEFF5F5F60FF39393AFF3D3D3CFF7472D9FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFDFDFFD1D1
              D1FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7A7FFA8A8A8FFACACACFFB2B2B2FFAAAA
              AAFF979797FF8E8E8EFF8F8F8FFFB0B0B0FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008CCDF5FF1F99
              EFFF289AF5FF319CFAFF399FFEFF42A4FFFF4FAEFEFF59B8FCFF6CC5F8FF6BA9
              C7FF4B4A4AFF2B2B2BFF5C5C5CFFF7F7FCFFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2D2FFA3A3
              A3FFA4A4A4FFA5A5A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFB2B2B2FFA9A9
              A9FF929292FF8A8A8AFF9E9E9EFFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008ECEF4FF1E99EEFF279B
              F5FF309CFAFF389FFEFF43A4FFFF4DADFFFF59B8FAFF64C2F7FF71CCF6FF8DD5
              F4FF5D7F87FF797978FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2D2FFA3A3A3FFA4A4
              A4FFA5A5A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFADADADFFAEAEAEFFB8B8
              B8FF9E9E9EFFB5B5B5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0090CEF4FF1E9AEFFF279BF5FF309D
              FAFF399FFDFF42A5FFFF4EADFFFF58B7FBFF64C0F7FF70CAF6FF84D6F8FF8CDB
              FFFFDFEFF7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D3D3D3FFA3A3A3FFA4A4A4FFA5A5
              A5FFA7A7A7FFA8A8A8FFAAAAAAFFABABABFFACACACFFAEAEAEFFB1B1B1FFB3B3
              B3FFECECECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF0097D1F6FF1E9AEDFF269BF4FF2F9DFAFF389F
              FDFF41A4FFFF4DACFFFF57B6FCFF63C0F7FF6FC9F5FF83D6F8FF8FDBFEFFB7E4
              FFFFFEFFFFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00D6D6D6FFA3A3A3FFA4A4A4FFA5A5A5FFA7A7
              A7FFA8A8A8FFAAAAAAFFABABABFFACACACFFAEAEAEFFB1B1B1FFB3B3B3FFD6D6
              D6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF009ED5F6FF1F9BEEFF259BF3FF2E9DF8FF369FFDFF3EA3
              FFFF49ABFFFF55B4FCFF61BEF9FF6BC8F6FF7CD3F7FF90DCFDFFB1E2FFFFFFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00D8D8D8FFA4A4A4FFA4A4A4FFA5A5A5FFA6A6A6FFA8A8
              A8FFA9A9A9FFABABABFFACACACFFAEAEAEFFB0B0B0FFB3B3B3FFD0D0D0FFFFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00A3D7F5FF1E99ECFF239AF2FF2C9CF7FF359EFCFF3DA1FFFF48A8
              FFFF54B2FCFF5FBDF9FF6BC5F6FF7AD0F7FF8DDBFCFFACE1FFFFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00DCDCDCFFA5A5A5FFA3A3A3FFA5A5A5FFA6A6A6FFA7A7A7FFA9A9
              A9FFAAAAAAFFACACACFFADADADFFB0B0B0FFB3B3B3FFCCCCCCFFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00C2E6FAFF46B2F1FF30A3F3FF2498F6FF319CFBFF3CA1FFFF46A8FFFF52B0
              FDFF5EBBF9FF69C5F6FF79D0F6FF8EDAFCFFA8E0FFFFFEFFFFFFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00E2E2E2FFAAAAAAFFA5A5A5FFA4A4A4FFA6A6A6FFA7A7A7FFA9A9A9FFAAAA
              AAFFACACACFFADADADFFAFAFAFFFB3B3B3FFC9C9C9FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D5F1
              FFFFB0E5FFFFAFE4FDFFA1DDFDFF79C8FDFF42A5FFFF44A5FFFF51B1FDFF5CBB
              F9FF68C4F6FF79CFF5FF8DDAFDFFA6E0FFFFF9FDFFFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E3E3
              E3FFB7B7B7FFB6B6B6FFB4B4B4FFAFAFAFFFA8A8A8FFA8A8A8FFAAAAAAFFACAC
              ACFFADADADFFAFAFAFFFB3B3B3FFC7C7C7FFFCFCFCFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B1E6
              FFFFC6F0FFFFDCF9FFFFDDFAFFFFC8F0FFFF97D7FFFF5EB8FCFF5BB9F9FF67C4
              F5FF79D1F7FF8DDAFCFFA4DFFFFFF4FBFFFFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C4C4
              C4FFB9B9B9FFBCBCBCFFBCBCBCFFB9B9B9FFB3B3B3FFACACACFFABABABFFADAD
              ADFFB0B0B0FFB2B2B2FFC5C5C5FFF9F9F9FFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B4E8
              FFFFBCEDFFFFD0F6FFFFD6F8FFFFD8F8FFFFC8F2FFFF98DAFEFF6EC8F7FF75CE
              F5FF8DDBFCFFA1DEFFFFEFF8FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9C9
              C9FFB8B8B8FFBBBBBBFFBBBBBBFFBBBBBBFFBABABAFFB4B4B4FFAEAEAEFFAFAF
              AFFFB3B3B3FFC4C4C4FFF7F7F7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFFFFFFA6DB
              F2FFC0F5FFFFC6F5FFFFC5F2FFFFCAF4FFFFCEF5FFFFBAEDFFFF90DAFBFF8CDB
              FDFF9DDCFFFFEDF9FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0
              C0FFB9B9B9FFBABABAFFB9B9B9FFBABABAFFBABABAFFB8B8B8FFB3B3B3FFB3B3
              B3FFC2C2C2FFF4F4F4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F9FAFBFF889B
              A2FFA2C4CFFFB9ECFAFFBCF2FFFFBBEFFFFFC1F1FFFFBEEFFFFFA1E3FFFF99DB
              FFFFE8F7FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFFA5A5
              A5FFAFAFAFFFB7B7B7FFB9B9B9FFB8B8B8FFB9B9B9FFB9B9B9FFB5B5B5FFC1C1
              C1FFF2F2F2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F6F7F8FF948B
              87FF787A7AFF95B9C3FFB6F1FFFFB3EEFFFFB3EEFFFFB5EFFFFFA7E2FFFFE4F5
              FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F9F9F9FFA3A3
              A3FF9E9E9EFFACACACFFB8B8B8FFB8B8B8FFB8B8B8FFB8B8B8FFC1C1C1FFEFEF
              EFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EEF0F0FF8988
              87FF4B4544FF607479FF95D1E4FFA4EBFFFF99E2FFFF97E1FFFFDBF3FFFFFEFF
              FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F4F4F4FFA2A2
              A2FF919191FF9B9B9BFFB0B0B0FFB6B6B6FFB4B4B4FFB4B4B4FFE8E8E8FFFFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D0CFCFFF3939
              39FF454133FF869297FFD0E9F3FFE4F8FFFFF4FCFFFFFBFEFFFFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E4E4E4FF8E8E
              8EFF9C9C9CFFBEBEBEFFE3E3E3FFEEEEEEFFF8F8F8FFFDFDFDFFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8F8FFFBFB
              FAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FCFCFCFFFDFD
              FDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
            OptionsImage.NumGlyphs = 2
            TabOrder = 1
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnAlterarItemClick
          end
          object btnExcluirItem: TcxButton
            Left = 374
            Top = 2
            Width = 124
            Height = 30
            Align = alLeft
            Caption = 'Excluir [F10]'
            LookAndFeel.NativeStyle = True
            OptionsImage.Glyph.SourceDPI = 96
            OptionsImage.Glyph.Data = {
              424D361200000000000036000000280000003000000018000000010020000000
              000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00E0E0E0FFABABABFFB8B8B8FFC6C6C6FFCECE
              CEFFCECECEFFCACACAFFC3C3C3FFBABABAFFB0B0B0FFAAAAAAFFE0E0E0FFFFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00EFEFEFFFC9C9C9FFBABABAFFB3B3B3FFB3B3
              B3FFB3B3B3FFB2B2B2FFB0B0B0FFB0B0B0FFB8B8B8FFC9C9C9FFEFEFEFFFFFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00919191FFEBEBEBFFFCFCFCFFF4F4F4FFECEC
              ECFFE2E2E2FFDADADAFFD1D1D1FFCACACAFFC5C5C5FFC6C6C6FF8B8B8BFFAEAE
              AEFFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00A5A5A5FFBBBBBBFFBFBFBFFFBDBDBDFFBBBB
              BBFFB8B8B8FFB7B7B7FFB5B5B5FFB3B3B3FFB1B1B1FFB2B2B2FFA4A4A4FFCBCB
              CBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FCFCFCFFC0C0C0FFB3B3B3FFA8CEB2FF3DB663FF3DBB69FF44C0
              74FF97CAACFF61C78BFF47C378FF42BE6FFF4DB770FFA2AEA6FFACACACFF9595
              95FFB3B3B3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FEFEFEFFDBDBDBFFACACACFFAEAEAEFF9C9C9CFF9D9D9DFF9F9F
              9FFFABABABFFA4A4A4FFA0A0A0FF9E9E9EFF9F9F9FFFA9A9A9FFABABABFFA6A6
              A6FFD0D0D0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00E6E6E6FFAEAEAEFFE0E0E0FF4FB468FF3AB45CFF39B661FF3FBC
              6AFF91C3A3FF5CC182FF41BE6EFF3DBA67FF40B363FF5CAE72FFD9D9D9FFA2A2
              A2FF9F9F9FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00F1F1F1FFB7B7B7FFB8B8B8FF9F9F9FFF9C9C9CFF9C9C9CFF9E9E
              9EFFA9A9A9FFA3A3A3FF9F9F9FFF9D9D9DFF9C9C9CFFA0A0A0FFB6B6B6FFA8A8
              A8FFB6B6B6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00BCBCBCFFCACACAFFC7D5CAFF44B15CFF69C280FFB0D9BCFFA6CF
              B3FFBACABFFFA6C3B0FF6FBD88FF83BE95FF4BB167FF2CA94AFFBCCBBFFFCACA
              CAFF838383FFF9F9F9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00D8D8D8FFB2B2B2FFB3B3B3FF9C9C9CFFA3A3A3FFB0B0B0FFAEAE
              AEFFB0B0B0FFACACACFFA4A4A4FFA7A7A7FF9D9D9DFF979797FFB0B0B0FFB2B2
              B2FFA1A1A1FFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00F9F9F9FFA0A0A0FFD4D4D4FF9CC6A3FF30A747FF36AC50FFC7E3CDFFE3E9
              E4FFE2E2E2FFDADADAFFC9CFCBFFADC4B2FF2DA94AFF27A542FF8ABE93FFD4D4
              D4FF858585FFBDBDBDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FCFCFCFFBEBEBEFFB5B5B5FFABABABFF989898FF9A9A9AFFB4B4B4FFBABA
              BAFFB8B8B8FFB7B7B7FFB3B3B3FFAEAEAEFF989898FF979797FFA8A8A8FFB5B5
              B5FFA1A1A1FFDCDCDCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00DFDFDFFFA8A8A8FFD5D5D5FF96C59DFF2FA441FF2FA645FF43AF59FFE2E8
              E4FFE2E2E2FFDADADAFFD0D1D0FF51AF65FF24A23DFF23A039FF8ABA91FFD5D5
              D5FF9B9B9BFFA9A9A9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00EEEEEEFFB6B6B6FFB5B5B5FFAAAAAAFF979797FF989898FF9B9B9BFFB9B9
              B9FFB8B8B8FFB7B7B7FFB4B4B4FF9E9E9EFF959595FF959595FFA7A7A7FFB5B5
              B5FFA6A6A6FFCECECEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00C9C9C9FFB9B9B9FFD5D5D5FFC1D6C4FF31A13FFF279F39FFA1D2A9FFEBEB
              EBFFE2E2E2FFD9D9D9FFD0D0D0FF9ABDA0FF38A248FF2F9F3EFFBBC3BCFFD5D5
              D5FFB3B3B3FF939393FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00E0E0E0FFB3B3B3FFB5B5B5FFB2B2B2FF969696FF959595FFADADADFFBABA
              BAFFB8B8B8FFB6B6B6FFB4B4B4FFA9A9A9FF989898FF969696FFAFAFAFFFB5B5
              B5FFACACACFFBDBDBDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00ABABABFFC8C8C8FFD8D8D8FFD1DDD2FFD0E3D2FFD5EBD8FFA5D2AAFF59B1
              64FFDDE0DEFFB5CEB9FF43A651FF3BA148FF8EB292FFA3BAA6FFC6C6C6FFD8D8
              D8FFC7C7C7FF7E7E7EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00CACACAFFB2B2B2FFB6B6B6FFB5B5B5FFB6B6B6FFB8B8B8FFADADADFF9F9F
              9FFFB7B7B7FFB0B0B0FF9A9A9AFF999999FFA6A6A6FFABABABFFB2B2B2FFB6B6
              B6FFB1B1B1FFADADADFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8
              F8FFA0A0A0FFD3D3D3FFDADADAFFE6E6E6FFF0F0F0FF64B569FF108F1AFF1191
              1DFF89BF8EFF8ABD8FFF12911EFF11901CFF309737FFBEC0BEFFC8C8C8FFD9D9
              D9FFD3D3D3FF888888FFF8F8F8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
              FBFFB9B9B9FFB4B4B4FFB6B6B6FFB9B9B9FFBCBCBCFFA0A0A0FF8F8F8FFF8F8F
              8FFFA7A7A7FFA7A7A7FF909090FF8F8F8FFF959595FFAFAFAFFFB2B2B2FFB6B6
              B6FFB4B4B4FFA7A7A7FFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00ECEC
              ECFFA5A5A5FFD6D6D6FFDCDCDCFFE6E6E6FFF2F2F2FFACD6AEFF08880DFF0B8A
              11FF1A9020FF28962EFF0B8B12FF0A8A10FF63A365FFACBDACFFCCCCCCFFDADA
              DAFFD6D6D6FF9D9D9DFFECECECFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00F0F0
              F0FFAFAFAFFFB5B5B5FFB7B7B7FFB9B9B9FFBDBDBDFFAFAFAFFF8D8D8DFF8E8E
              8EFF909090FF949494FF8E8E8EFF8E8E8EFF9E9E9EFFADADADFFB3B3B3FFB6B6
              B6FFB5B5B5FFA8A8A8FFF0F0F0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00DFDF
              DFFFB3B3B3FFD7D7D7FFDDDDDDFFE6E6E6FFF3F3F3FFFBFCFBFF4FA64FFF0383
              04FF038305FF188C19FF1A8C1BFF439A44FFBCBEBCFFC4C4C4FFCECECEFFDADA
              DAFFD7D7D7FFB3B3B3FFDFDFDFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00E1E1
              E1FFACACACFFB5B5B5FFB7B7B7FFB9B9B9FFBDBDBDFFBFBFBFFF9B9B9BFF8C8C
              8CFF8B8B8BFF909090FF909090FF989898FFAFAFAFFFB1B1B1FFB4B4B4FFB6B6
              B6FFB5B5B5FFACACACFFE1E1E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D3D3
              D3FFBCBCBCFFDADADAFFDDDDDDFFE5E5E5FFF4F4F4FFFCFCFCFFF0F2F0FFC9DC
              C9FFC6D6C6FFC3D1C3FFCACECAFFC8C8C8FFBFBFBFFFC5C5C5FFD1D1D1FFDBDB
              DBFFDADADAFFBCBCBCFFD3D3D3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D2D2
              D2FFAFAFAFFFB6B6B6FFB7B7B7FFB9B9B9FFBDBDBDFFBFBFBFFFBCBCBCFFB4B4
              B4FFB2B2B2FFB2B2B2FFB3B3B3FFB2B2B2FFAFAFAFFFB2B2B2FFB5B5B5FFB6B6
              B6FFB6B6B6FFAFAFAFFFD2D2D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C8C8
              C8FFC2C2C2FFDEDEDEFFDBDBDBFFE8E8E8FFE2EDE3FFABD5B1FF81C18DFF7BBC
              89FF59AC6DFF5AAB6FFF79B789FF7EB88CFF9BC2A4FFC8D3CAFFD8D8D8FFDBDB
              DBFFDEDEDEFFC2C2C2FFC8C8C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C5C5
              C5FFB0B0B0FFB7B7B7FFB6B6B6FFBABABAFFB9B9B9FFAEAEAEFFA6A6A6FFA5A5
              A5FF9E9E9EFF9F9F9FFFA4A4A4FFA5A5A5FFAAAAAAFFB3B3B3FFB6B6B6FFB6B6
              B6FFB7B7B7FFB0B0B0FFC5C5C5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C1C1
              C1FFC9C9C9FFE9ECE9FF8BBC90FF50A85AFF359D45FF5CAE69FF5EAE6DFF5DAC
              6EFF50A465FF4EA364FF59A46CFF5AA36BFF57A068FF459856FF569D63FF94BD
              99FFE6EAE7FFC9C9C9FFC1C1C1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B9B9
              B9FFB2B2B2FFBABABAFFA7A7A7FF9C9C9CFF979797FF9E9E9EFF9F9F9FFF9F9F
              9FFF9C9C9CFF9C9C9CFF9E9E9EFF9E9E9EFF9D9D9DFF999999FF9C9C9CFFA8A8
              A8FFB9B9B9FFB2B2B2FFB9B9B9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00C8C8
              C8FFC6D9C6FF2F9836FF4CA954FF5AAD64FF47A755FF6FB47AFF86B890FF89B3
              92FF9EB2A3FF95AA9BFF79A083FF6F9B7AFF569665FF368F49FF549B5FFF5097
              58FF2F8236FFBDCFBEFFC8C8C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B3B3
              B3FFB3B3B3FF959595FFA2A2A2FF9E9E9EFF9A9A9AFFA2A2A2FFA6A6A6FFA6A6
              A6FFA9A9A9FFA7A7A7FFA2A2A2FFA0A0A0FF9C9C9CFF969696FF9B9B9BFF9A9A
              9AFF939393FFB0B0B0FFB3B3B3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D0D9
              D0FF1C8F21FF51AA57FF69B66FFF9FC7A4FFD5DBD6FFDDDDDDFFD5D5D5FFCBCB
              CBFFC1C1C1FFB6B6B6FFACACACFFA1A1A1FF989898FF8F9390FF6B8D70FF5797
              5EFF4B9351FF17731DFFC8D2C8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00B4B4
              B4FF919191FF9C9C9CFFA6A6A6FFABABABFFB5B5B5FFB7B7B7FFB5B5B5FFB2B2
              B2FFB0B0B0FFADADADFFABABABFFA8A8A8FFA6A6A6FFA4A4A4FF9E9E9EFF9B9B
              9BFF999999FF8D8D8DFFB2B2B2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF0076B3
              79FF2B9831FF8FC392FFE7E9E7FFDFDFDFFFE2E2E2FFE4E4E4FFDCDCDCFFD4D4
              D4FFCACACAFFBFBFBFFFB5B5B5FFAAAAAAFFA1A1A1FF999999FF959595FF9393
              93FF82A785FF2F8234FF649A66FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00A2A2
              A2FF949494FFACACACFFD5D5D5FFB7B7B7FFB8B8B8FFB9B9B9FFB7B7B7FFB5B5
              B5FFB2B2B2FFAFAFAFFFADADADFFAAAAAAFFA8A8A8FFA6A6A6FFA5A5A5FFA4A4
              A4FFA3A3A3FF939393FF9D9D9DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00439C
              46FF38953CFF5A935EFFEAEAEAFFE2E2E2FFE5E5E5FFE8E8E8FFE3E3E3FFDBDB
              DBFFD2D2D2FFC8C8C8FFBEBEBEFFB3B3B3FFA9A9A9FFA1A1A1FF9B9B9BFF9797
              97FF5A835EFF3E8242FF307C32FFFFFFFF00FFFFFF00FFFFFF00FFFFFF009898
              98FF969696FFA0A0A0FFD6D6D6FFB8B8B8FFB9B9B9FFBABABAFFB8B8B8FFB6B6
              B6FFB4B4B4FFB2B2B2FFAFAFAFFFACACACFFAAAAAAFFA8A8A8FFA6A6A6FFA5A5
              A5FF9A9A9AFF959595FF929292FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00428D45FF0A640FFF2A7931FFC2D1C4FFE6E6E6FFE9E9E9FFE6E6E6FFE0E0
              E0FFD8D8D8FFCFCFCFFFC5C5C5FFBABABAFFB0B0B0FFA7A7A7FF8E9A90FF3071
              39FF125C19FF356F37FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF009C9C9CFF8A8A8AFF919191FFB1B1B1FFB9B9B9FFBABABAFFB9B9B9FFB8B8
              B8FFB6B6B6FFB3B3B3FFB1B1B1FFAEAEAEFFACACACFFA9A9A9FFA4A4A4FF9292
              92FF8B8B8BFF989898FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00F4F8F4FF2B772FFF0B6813FF0E6E19FF227D30FF559B61FF84B68EFF99C0
              A2FFCFD7D1FFCCD0CCFF8CB495FF76A782FF4C915DFF267C38FF166E26FF1465
              1FFF286A2EFFEFF3EFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FAFAFAFF9A9A9AFF8B8B8BFF8C8C8CFF919191FF9C9C9CFFA6A6A6FFAAAA
              AAFFB4B4B4FFB3B3B3FFA7A7A7FFA2A2A2FF9A9A9AFF929292FF8E8E8EFF8C8C
              8CFF969696FFF7F7F7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF0066A16BFF10701BFF10741FFF127A25FF15802BFF1785
              30FF198834FF1A8A37FF1B8A37FF1A8635FF197F31FF18772CFF176F27FF5F96
              67FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00B7B7B7FF8D8D8DFF8D8D8DFF8E8E8EFF909090FF9191
              91FF919191FF929292FF929292FF919191FF909090FF8F8F8FFF8F8F8FFFB1B1
              B1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00F4F9F5FF84B88CFF3F944FFF278A3BFF218A
              39FF198834FF1A8A37FF248F3FFF2A8F43FF439757FF84B78FFFEFF5F0FFFFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFC4C4C4FFA4A4A4FF999999FF9696
              96FF919191FF929292FF979797FF999999FFA5A5A5FFC4C4C4FFF8F8F8FFFFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FEFFFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFFFEFFFFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
            OptionsImage.NumGlyphs = 2
            TabOrder = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnExcluirItemClick
          end
          object btnIncluirItem: TcxButton
            Left = 126
            Top = 2
            Width = 124
            Height = 30
            Align = alLeft
            Caption = 'Incluir [F2]'
            LookAndFeel.NativeStyle = True
            OptionsImage.Glyph.SourceDPI = 96
            OptionsImage.Glyph.Data = {
              424D361200000000000036000000280000003000000018000000010020000000
              000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A471FF58A4
              71FF58A471FF58A471FF58A471FF58A471FF58A471FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFF9E9E9EFF9E9E
              9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A370FF85BD9DFF85BD
              9DFF85BD9DFF85BD9DFF85BD9DFF85BD9DFF56A26EFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFA7A7A7FFA7A7
              A7FFA7A7A7FFA7A7A7FFA7A7A7FFA7A7A7FF9D9D9DFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0056A26CFF84D5B1FF5ED0
              9DFF5ED09DFF5ED09DFF5ED09DFF70C79CFF53A06AFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFABABABFFA6A6
              A6FFA6A6A6FFA6A6A6FFA6A6A6FFA6A6A6FF9D9D9DFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0053A069FF8CD8B6FF62D1
              9FFF62D19FFF62D19FFF62D19FFF73C89EFF509E67FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFACACACFFA6A6
              A6FFA6A6A6FFA6A6A6FFA6A6A6FFA7A7A7FF9C9C9CFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00509D65FF92DBBAFF67D2
              A2FF67D2A2FF67D2A2FF67D2A2FF75C9A0FF4D9B63FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFADADADFFA7A7
              A7FFA7A7A7FFA7A7A7FFA7A7A7FFA7A7A7FF9B9B9BFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004D9A60FF97DDBEFF6CD3
              A5FF6CD3A5FF6CD3A5FF6CD3A5FF7ACBA2FF4A985EFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFAEAEAEFFA8A8
              A8FFA8A8A8FFA8A8A8FFA8A8A8FFA8A8A8FF9A9A9AFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0049975CFF99DEC0FF72D5
              A8FF72D5A8FF72D5A8FF72D5A8FF7FCBA5FF46955AFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009B9B9BFFAFAFAFFFA9A9
              A9FFA9A9A9FFA9A9A9FFA9A9A9FFA9A9A9FF999999FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00459357FF9ADFC0FF78D6
              ACFF78D6ACFF78D6ACFF78D6ACFF84CDA9FF429155FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009A9A9AFFAFAFAFFFAAAA
              AAFFAAAAAAFFAAAAAAFFAAAAAAFFAAAAAAFF989898FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A370FF56A2
              6CFF53A069FF509D65FF4D9A60FF49975CFF459357FF3E8E50FF98DEBFFF7ED8
              B0FF7ED8B0FF7ED8B0FF7ED8B0FF8ACFABFF3E8E50FF429155FF46955AFF4A98
              5EFF4D9B63FF509E67FF53A06AFF56A26EFF58A471FF9E9E9EFF9E9E9EFF9F9F
              9FFF9E9E9EFF9D9D9DFF9C9C9CFF9B9B9BFF9A9A9AFF979797FFAFAFAFFFABAB
              ABFFABABABFFABABABFFABABABFFABABABFF979797FF989898FF999999FF9A9A
              9AFF9B9B9BFF9C9C9CFF9D9D9DFF9D9D9DFF9E9E9EFF58A471FFA7E6CAFF74CA
              A0FF72C89DFF74C99FFF78CBA1FF7ECBA4FF82CCA8FF88CFAAFF8ED0ADFF85DA
              B4FF85DAB4FF85DAB4FF85DAB4FF77C9A0FF72C89DFF74C99FFF78CBA1FF7ECB
              A4FF82CCA8FF88CFAAFF8ED0ADFF85BD9DFF58A471FF9E9E9EFFB1B1B1FFA7A7
              A7FFA7A7A7FFA7A7A7FFA8A8A8FFA9A9A9FFA9A9A9FFAAAAAAFFABABABFFACAC
              ACFFACACACFFACACACFFACACACFFA8A8A8FFA7A7A7FFA7A7A7FFA8A8A8FFA9A9
              A9FFA9A9A9FFAAAAAAFFABABABFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF8CDC
              B8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDC
              B8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDCB8FF8CDC
              B8FF8CDCB8FF8CDCB8FF8CDCB8FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFADAD
              ADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADAD
              ADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADADADFFADAD
              ADFFADADADFFADADADFFADADADFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF93DD
              BCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DD
              BCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DDBCFF93DD
              BCFF93DDBCFF93DDBCFF93DDBCFF85BD9DFF58A471FF9E9E9EFFB1B1B1FFAEAE
              AEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAE
              AEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFAEAE
              AEFFAEAEAEFFAEAEAEFFAEAEAEFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF99DF
              C0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DF
              C0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DFC0FF99DF
              C0FF99DFC0FF99DFC0FF99DFC0FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFAFAF
              AFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAF
              AFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAF
              AFFFAFAFAFFFAFAFAFFFAFAFAFFFA7A7A7FF9E9E9EFF58A471FFA7E6CAFFA0E1
              C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1
              C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1C4FFA0E1
              C4FFA0E1C4FFA0E1C4FFA0E1C4FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFB0B0
              B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0
              B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0
              B0FFB0B0B0FFB0B0B0FFB0B0B0FFA7A7A7FF9E9E9EFF58A471FFA7E6CAFF94DD
              BDFF98DEBFFF9ADFC0FF99DEC0FF97DDBEFF92DBBAFF8CD8B6FF84D5B1FFA7E3
              C8FFA7E3C8FFA7E3C8FFA7E3C8FF7AD0A6FF9ADFC0FF9ADFC0FF99DEC0FF97DD
              BEFF92DBBAFF8CD8B6FF84D5B1FF85BD9DFF58A471FF9E9E9EFFB1B1B1FFAEAE
              AEFFAFAFAFFFAFAFAFFFAFAFAFFFAEAEAEFFADADADFFACACACFFABABABFFB1B1
              B1FFB1B1B1FFB1B1B1FFB1B1B1FFA9A9A9FFAFAFAFFFAFAFAFFFAFAFAFFFAEAE
              AEFFADADADFFACACACFFABABABFFA7A7A7FF9E9E9EFF58A471FF56A26EFF53A0
              6AFF509E67FF4D9B63FF4A985EFF46955AFF429155FF3E8E50FF8CD8B6FFADE5
              CCFFADE5CCFFADE5CCFFADE5CCFF80D1A9FF3E8E50FF459357FF49975CFF4D9A
              60FF509D65FF53A069FF56A26CFF58A370FF58A471FF9E9E9EFF9D9D9DFF9D9D
              9DFF9C9C9CFF9B9B9BFF9A9A9AFF999999FF989898FF979797FFACACACFFB2B2
              B2FFB2B2B2FFB2B2B2FFB2B2B2FFAAAAAAFF979797FF9A9A9AFF9B9B9BFF9C9C
              9CFF9D9D9DFF9E9E9EFF9F9F9FFF9E9E9EFF9E9E9EFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00459357FF92DBBAFFB3E6
              D0FFB3E6D0FFB3E6D0FFB3E6D0FF87D1ACFF429155FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009A9A9AFFADADADFFB3B3
              B3FFB3B3B3FFB3B3B3FFB3B3B3FFABABABFF989898FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0049975CFF97DDBEFFB9E8
              D3FFB9E8D3FFB9E8D3FFB9E8D3FF8CD2AEFF46955AFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009B9B9BFFAEAEAEFFB4B4
              B4FFB4B4B4FFB4B4B4FFB4B4B4FFABABABFF999999FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004D9A60FF99DEC0FFBEE9
              D6FFBEE9D6FFBEE9D6FFBEE9D6FF91D3B1FF4A985EFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFAFAFAFFFB5B5
              B5FFB5B5B5FFB5B5B5FFB5B5B5FFACACACFF9A9A9AFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00509D65FF9ADFC0FFC3EA
              D9FFC3EAD9FFC3EAD9FFC3EAD9FF96D3B2FF4D9B63FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFFAFAFAFFFB5B5
              B5FFB5B5B5FFB5B5B5FFB5B5B5FFACACACFF9B9B9BFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0053A069FF98DEBFFFC7EB
              DBFFC7EBDBFFC7EBDBFFC7EBDBFF9BD4B5FF509E67FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFAFAFAFFFB6B6
              B6FFB6B6B6FFB6B6B6FFB6B6B6FFADADADFF9C9C9CFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0056A26CFF94DDBDFFCAEC
              DDFFCAECDDFFCAECDDFFCAECDDFF9ED5B7FF53A06AFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9FFFAEAEAEFFB6B6
              B6FFB6B6B6FFB6B6B6FFB6B6B6FFAEAEAEFF9D9D9DFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A370FFA7E6CAFFA7E6
              CAFFA7E6CAFFA7E6CAFFA7E6CAFFA7E6CAFF56A26EFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFFB1B1B1FFB1B1
              B1FFB1B1B1FFB1B1B1FFB1B1B1FFB1B1B1FF9D9D9DFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0058A471FF58A471FF58A4
              71FF58A471FF58A471FF58A471FF58A471FF58A471FFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009E9E9EFF9E9E9EFF9E9E
              9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFFFFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
            OptionsImage.ImageIndex = 0
            OptionsImage.NumGlyphs = 2
            TabOrder = 3
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnIncluirItemClick
          end
          object dbchkNS_MONTAR_DESCRICAO: TcxDBCheckBox
            AlignWithMargins = True
            Left = 524
            Top = 6
            Caption = 'Montar descri'#231#227'o autom'#225'ticamente com itens'
            DataBinding.DataField = 'NS_MONTAR_DESCRICAO'
            DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
            ParentFont = False
            Properties.ImmediatePost = True
            Properties.MultiLine = True
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = 'S'
            Properties.ValueUnchecked = 'N'
            Properties.OnEditValueChanged = dbchkNS_MONTAR_DESCRICAOPropertiesEditValueChanged
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clNavy
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            StyleDisabled.BorderColor = clWindowText
            StyleDisabled.TextColor = clBtnText
            TabOrder = 4
            Transparent = True
            Width = 239
          end
        end
        object pnlTituloItens: TPanel
          Tag = 50
          Left = 2
          Top = 2
          Width = 974
          Height = 31
          Align = alTop
          Alignment = taLeftJustify
          BevelInner = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          Padding.Left = 15
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentFont = False
          TabOrder = 2
          ExplicitWidth = 984
          object lbl57: TLabel
            Left = 361
            Top = 5
            Width = 117
            Height = 16
            Align = alLeft
            Caption = '      Visualizando:  '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Layout = tlCenter
          end
          object lbl60: TLabel
            Left = 589
            Top = 5
            Width = 5
            Height = 19
            Align = alLeft
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label51: TLabel
            Left = 17
            Top = 5
            Width = 118
            Height = 16
            Align = alLeft
            Caption = 'Pesquisa R'#225'pida:  '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Layout = tlCenter
          end
          object dbedtPRD_CODIGO: TcxDBTextEdit
            Left = 478
            Top = 5
            Margins.Left = 1
            Margins.Top = 1
            Margins.Right = 1
            Margins.Bottom = 1
            Align = alLeft
            DataBinding.DataField = 'PRD_CODIGO'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsLISTA_NOTA_FISCAL_ITEM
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
            Width = 111
          end
          object dbedtNFI_DESCRICAO: TcxDBTextEdit
            Left = 594
            Top = 5
            Margins.Left = 0
            Margins.Top = 1
            Margins.Right = 0
            Margins.Bottom = 1
            Align = alClient
            DataBinding.DataField = 'NFI_DESCRICAO'
            DataBinding.DataSource = DMNotaFiscalEmitida.dsLISTA_NOTA_FISCAL_ITEM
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
            Width = 375
          end
          object edtPesquisa: TcxTextEdit
            Left = 135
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
            TextHint = 'Digite valor para pesquisar (Ctrl + P)'
            Width = 226
          end
        end
      end
    end
    object tsNFSe: TTabSheet
      Caption = 'NFS-e'
      ImageIndex = 11
      ExplicitWidth = 0
      ExplicitHeight = 0
      object pnlNFe: TPanel
        Left = 0
        Top = 0
        Width = 986
        Height = 574
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Caption = 'pnlNFe'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        ExplicitWidth = 988
        ExplicitHeight = 519
        object pnlDadosNFe: TPanel
          Tag = 50
          Left = 2
          Top = 34
          Width = 982
          Height = 53
          Align = alTop
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'NFe - Nota Fiscal Eletr'#244'nica'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          ExplicitWidth = 984
          object lbl1: TLabel
            Left = 7
            Top = 7
            Width = 82
            Height = 13
            Caption = 'Tipo Ambiente'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label57: TLabel
            Left = 125
            Top = 7
            Width = 65
            Height = 13
            Caption = 'Status NF-e'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label71: TLabel
            Left = 258
            Top = 7
            Width = 29
            Height = 13
            Caption = 'S'#233'rie'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label72: TLabel
            Left = 304
            Top = 7
            Width = 69
            Height = 13
            Caption = 'N'#250'mero RPS'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label43: TLabel
            Left = 428
            Top = 7
            Width = 79
            Height = 13
            Caption = 'N'#250'mero NFS-e'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object grpStatus: TGroupBox
            AlignWithMargins = True
            Left = 601
            Top = 5
            Width = 376
            Height = 43
            Align = alRight
            Caption = 'Servidor NFS-e Cidade '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            ExplicitLeft = 603
            object lblStatus: TLabel
              Left = 36
              Top = 18
              Width = 332
              Height = 13
              AutoSize = False
              Caption = 'Provedor N'#227'o Encontrado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object imgVerde: TImage
              Left = 12
              Top = 16
              Width = 18
              Height = 18
              Center = True
              Picture.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                72650041646F62652046697265776F726B732043533571B5E336000003FC4944
                4154384F6D920D50D3651CC79F99069C62D3111808C236C63B020201E345A001
                CE898A57888B324A848DF79C146F0113227543921709042C22E5802EBBCACA82
                65992198C22912D14905BAE55D3430DE846FCFC6DD0ECCFFDDE7FFFB3DBFE7F7
                FBDC73CFFF4F003C96CF418C4E8144568148AB29B5346FA7B5C7F5EAF85FA176
                7E154B31450A8FCF90BEAA39A2AD7FB80675F326A89E27DACA79D24763610318
                AC47E7962DCA344F088B354453336E83AE291906E75A3130FB11AECE1CC7C5A9
                24343FF042C58411941344A3D4AE102E9D3524F9BF1A097386093E508BA09EBD
                898585054C3CBC8BD1991EDCFEF73C7A27DFC337E33968B9BF0D8A7B6628195B
                81D2B1270D32FDEB8D1B6B2CD2AF31B42787423034D109F5F420B473F7F0F7EC
                08EE4EF7637852857E6D07BAEE1F45DBD80154DFE1A3F0172672078DB405C3C6
                160651A2CA589179D9125FFEA1C04F9AB3B83DDE8991C95E68A687A09E1AC4EF
                0FAE61E09FAFF19DBA066D77327172200205D7EDF07A8F29B27A572BF422713B
                8B29FE9839BCFF530B54F624E0C26F55F861F42CAEABBFC0E5D173F871B4157D
                7F7D854B7FBE8FD6C11C54DD1043DE1D844397B8907499E160E7DA6189EA2926
                D97DC63C667793F9F48E4626A29BD6A1F8E20B68FE598E77542FA3FCFBD770AE
                BF0CE707AAD0715389535733F0D6B7221CF8C41EFBDACCF162BB39C41DAC694A
                0C11BCBB212BAAD20AB10D6ED85EB31111954F23A68E83575BFC90F7D95E283A
                5351DE958E72551A0A2F8891DA118A3D4D3610D59B616783057635EAC922FC23
                1BA58125560B71B5C148688C8240C14540A9392295F688AF0F4672B308C91F6E
                87A4458457CE844254C9439872039E2BB784E08425222A2C1704159652E2956D
                1BEC916DA30D937B22FA58107CF3D8F0CEDD44B1817F011B5B8F3821B4C419E1
                6FBB2048CE855F21AD175BC3BFC81A01726BF0E5D65A4A30591DEECC7090B2BB
                DD321CE123DB0CC714369CD3387A9CD26CE19AC1864FB62BF8B99EE0E7792228
                7F0BFC725CE121E360B3CC9646BB6E9B582E43FFF979C9DC040A1C253CE8E222
                5424E5C1F7900FC2F242115514816D459188A431342F04BEB22D74DF9EF6B113
                0CFF91ABC489E120E15EA160295E591E08CBDF8A9DA53BB04FB91762451CE214
                B1741D8DC03703743D5788E35A8641A483162D28B71CA48B12277ABA6765DEF4
                0402FD70524D22D2EB5220AD4D464CD92EB8A7BBDC328B5FA7FFAB97897470F6
                DBADE71DE4B4E945295474D81B427914E2CBC548AB4F416643069E3FBA07EEA9
                2E6D2482AC5F3A6B484C4C4C087D56518CAD84CF44B35FDA749A97C8E9F14877
                1B093CEC3F12921DD8E391E47E9A196E1AADEBD1F532188B77BC4CA483C562E9
                642B0D9B8430098BD812230ACD97D4579A9A9AEAEF661190FF004C33D7C87DD5
                60A40000000049454E44AE426082}
              Proportional = True
            end
            object imgVermelho: TImage
              Left = 12
              Top = 16
              Width = 18
              Height = 18
              Picture.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                72650041646F62652046697265776F726B732043533571B5E336000003984944
                4154384F6D945B4C535914864F29855E24F5525BB1DC14A549A1201A8D26CE44
                128D89B74463A22F2624C6E88BF14163225E62944C7C1EE303524A0D6DB133A4
                838E9DC15405839DB68E514A48880A2935A288889072117A9C7FFE73024D893C
                FC3967EDB5D677D65E7BED2300585C0E473E8A8AAE202FAF133A5D9CEF9D2829
                B902A7337FB1F81F16A8CC69B3B9665A1062B3CB9621595A0A71E34688454510
                B55A24B3B262C9E2E21A292E3D2F1D208867CF1ABE6834E13102666EDCC0F7DE
                5E7C7FF30662672766BD5ECC5CBE8CA9CD9B91C8CCC4C4F2E5619C3E6D580CA4
                1AD46AC3437979487675D104FE9B9C84D8D78764248219BF1FD30E07262E5DC2
                D7EDDBF1392303232B56843139A992F253A05861E1F97E8D06132D2D10878721
                7EFA04716808C98101CCF6F4E05B2884299F0FE3B5B5F87CE810DE9BCD78C7F4
                8FEBD79F4F81BED6D599BA158A78FCC0014C85F9916010DFA25119928CC530CB
                ED4D1334EE7663E4DA357C387204FD6BD6E035AB7AABD5C613F5F52619D45D51
                71214CE68B952B3178FD3AC6DBDA9078FA14A3ECCBF0CD9B1875B93062B7E3FD
                B973E8DFBF1FBD361BBAD9C7570A05BA087BCD7C19F4BCACEC593B418FA90EA5
                12FD67CEE0EDC993E8AEAA42DFA95318A8A941FCE245F49D38819E1D3BF0AFD1
                882063FFA1425494F9322860300C06962E4568CB163C649FFEA233C067A8B212
                2FF7EC41D7C18388B22F2F77ED42C86AC593EC6C3C628CF4E127543037775006
                FDBD766DB49533123E7C18CF18EC63C93E063CD0EB1158B70E8F2D16598FD897
                076A35EED3F7A7E49F5387C5129541F7ADD65B2E26FBB9F77B1C3C179D9E3935
                73DDCB3EC8A22DE9B739FD4EB5D0FFB0B4F4960CEAA8AE2E7764678F39753A34
                B26C3B031AD2E464DF9AE873495AB2042E5675475AA7DC6AF55890F9324892CB
                6CB6D7D1713B4D92DD407093C9846656DACCAD497273869C3939B8CD6ADCAB57
                DBA5FC14A8FDD83173634ECE683ACCCEABD0C413F29694C0C7FBF607AF87A496
                B232B87273E1D4EB4703478F9A178024DDDBB6EDA7469D2E310F73F0003C8585
                F0F1F4FC3B77A26DEF5EB4EDDB8756C25849C2B761C3CFF3B90B4092BCBB7757
                388CC6483DAB71B0179EFC7CB44A63C13168E744FB395B1E8B2572B7B2D2969E
                B700A25028D4822068B2AAAA56D596971FFFD564BADB5050F0FC4E4141AF67D3
                A64883CDE6F9C56AAD168A8B0D8C532995CAD4AF64014892E46450D6BC2D5CBD
                AA576BB54661EB567D6A4D1032552A55C6BC0D40F81F9B66DA4F7A12A4D50000
                000049454E44AE426082}
              Proportional = True
            end
            object btnVerificarProvedor: TSpeedButton
              AlignWithMargins = True
              Left = 346
              Top = 15
              Width = 25
              Height = 23
              Hint = 'Verificar se a cidade '#233' atendida pelo sistema'
              Margins.Top = 0
              Align = alRight
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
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
              ParentShowHint = False
              ShowHint = True
              OnClick = btnVerificarProvedorClick
              ExplicitLeft = 297
              ExplicitTop = 19
              ExplicitHeight = 21
            end
          end
          object dbcbbNS_STATUS_NFSE2: TJvDBComboBox
            Left = 125
            Top = 23
            Width = 127
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'NS_STATUS_NFSE'
            DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ItemHeight = 15
            Items.Strings = (
              'N'#195'O TRANSMITIDA'
              'SEM CONFIMA'#199#195'O'
              'TRANSMITIDA'
              'CANCELADA'
              'DENEGADA'
              'INUTILIZADA')
            ParentFont = False
            TabOrder = 1
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'A'
              'S'
              'T'
              'C'
              'D'
              'I')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtNF_SERIE_NFE: TcxDBTextEdit
            Left = 258
            Top = 23
            DataBinding.DataField = 'NS_SERIE'
            DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
            Enabled = False
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 3
            Width = 40
          end
          object dbedtNS_NUMERO_NFSE_2: TcxDBTextEdit
            Left = 304
            Top = 23
            DataBinding.DataField = 'NS_NUMERO_RPS'
            DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
            Enabled = False
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 4
            Width = 118
          end
          object dbcbbNFSE_AMBIENTE: TJvDBComboBox
            Left = 7
            Top = 23
            Width = 112
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'NFSE_AMBIENTE'
            DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_NFSE
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ItemHeight = 15
            Items.Strings = (
              'PRODU'#199#195'O'
              'HOMOLOGA'#199#195'O')
            ParentFont = False
            TabOrder = 0
            UpdateFieldImmediatelly = True
            Values.Strings = (
              '1'
              '2')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtNS_NUMERO_2: TcxDBTextEdit
            Left = 428
            Top = 23
            DataBinding.DataField = 'NS_NUMERO'
            DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_FISCAL_SERVICO
            Enabled = False
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 5
            Width = 118
          end
        end
        object pgcNFe: TPageControl
          Left = 2
          Top = 87
          Width = 982
          Height = 485
          ActivePage = tsEmissaoNFe
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnChange = pgcNFeChange
          ExplicitWidth = 984
          ExplicitHeight = 430
          object tsEmissaoNFe: TTabSheet
            Caption = 'Emiss'#227'o NFS-e'
            object pnlEmissaoNFe: TPanel
              Left = 0
              Top = 0
              Width = 974
              Height = 457
              Align = alClient
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlEmissaoNFe'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentBackground = False
              ParentFont = False
              ShowCaption = False
              TabOrder = 0
              ExplicitWidth = 976
              ExplicitHeight = 402
              object pnlControlesEmissaoNFe: TPanel
                Left = 2
                Top = 2
                Width = 168
                Height = 453
                Align = alLeft
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlControlesCheque'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                ExplicitHeight = 398
                object btnTransmitir: TcxButton
                  Left = 2
                  Top = 2
                  Width = 164
                  Height = 30
                  Align = alTop
                  Caption = 'Transmitir [F5]'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    424D360900000000000036000000280000001800000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00555556FF555556FF5555
                    56FF555556FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF002D2D2DFF6A676AFFA5A4A6FF9C999DFF918E
                    92FF6A676AFF2F2E2EFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00484A4BFF484A4BFF484A4BFF484A4BFFFF00FF00FF00
                    FF00FF00FF00FF00FF00454142FFE1E0E2FFE1E0E2FFA5A4A6FF9C999DFF918E
                    92FFB0ACB1FFA0989EFF454142FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00484A4BFF555558FF7D797EFF4C4E4FFF818281FF484A4BFF484A
                    4BFF484A4BFFFF00FF00656565FFF6F4F7FFB0ACB1FF8E8B8EFF4B4B4BFF4B4B
                    4BFF4B484AFFA0989EFF615E60FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00484A4BFF6B696CFF575759FF838284FF4C4E4FFF928390FF8B788AFF8683
                    81FF797A75FF484A4BFF1C331FFF626263FF615E60FF6E6E6EFFA6A5A7FFB0AC
                    B1FF5A5659FF595658FF292828FFFF00FF00FF00FF00FF00FF00FF00FF00484A
                    4BFF8B888CFFA6A0A5FF4F5052FF8E898FFF4C4E4FFF58905AFF418946FF606B
                    76FF4B4B4BFF505051FFB8B5B8FFCCC7CBFFABA3A6FF817A77FF6F6769FF5753
                    55FF393839FF1E1E1EFFFF00FF00FF00FF00FF00FF00FF00FF00484A4BFF8F8B
                    90FFD1CAD1FF928F93FF505253FF938E95FF4C4E4FFF459649FF14961CFF4663
                    66FF4B4B4BFF6A676AFFBD8735FFFEAB39FFF9CA74FFFED9A4FFE6D7C2FFCCC7
                    CBFFB8B5B8FF9F999FFF5C5A5CFF1E1E1EFFFF00FF00484A4BFF8F8B90FFD1CA
                    D1FFBDB7BDFF928F93FF515354FF969297FF4C4D4EFF8C838BFF587372FF2651
                    79FF0B3E80FF184B8BFF1F4B77FF4A5954FF97732FFFFA9614FFFC9E1FFFFDA0
                    22FFF3A948FFDAAB6AFFBBA989FF8E8B8EFF393839FF484A4BFFD5CFD5FFBDB7
                    BDFFBDB7BDFF929193FF073A80FF204E86FF4C4D4EFF355880FF07418CFF0F5E
                    BBFF187EE5FF1E89F2FF1985F3FF1276E6FF0956B5FF3A5767FFE19F34FFFEA9
                    2AFFFEA729FFFDA022FFFE9814FFC5741CFF4C4B4CFF484A4BFFC9C2C9FFBDB7
                    BDFFBDB7BDFF939096FF073B82FF03419AFF093B7EFF0B4EA2FF1679E1FF2492
                    FAFF2691F2FF1974CEFF115EB5FF115EB5FF0C60C5FF0752B6FF28547AFFE5AD
                    49FFFFBA43FFFFB135FFFEA525FFBE791CFF484748FF484A4BFFCEC7CCFFC0B8
                    C0FFBDB7BDFF928F93FF073B82FF0A6CE7FF0962D1FF157DEDFF2492FAFF2893
                    EEFF0E509DFF15417BFF656349FFC49D4CFF888764FF275683FF054091FF4C69
                    74FFFFC454FFFFBD4AFFFFB135FFBE791CFF454142FF484A4BFFD1CAD1FFC2BC
                    C2FFC0B8C0FF928F93FF073B82FF0A6CE7FF0D74EDFF1881EFFF2691F2FF0C54
                    A8FF1E3E65FF757373FFBD8735FFFFC454FFFFCF67FFF9CA74FF73877DFF053A
                    82FFFFD06AFFFFC75AFFFFBA43FFBD862DFF413E40FF484A4BFFD5CFD5FFC5BF
                    C5FFC2BCC2FF939096FF073B82FF0A6CE7FF0D74EDFF1985F3FF1A78D4FF0639
                    7FFF484A4DFF757575FFBD9242FFFFCB60FFFFD775FFFFE186FFFEE691FF95A3
                    88FFFFDB7CFFFFCF67FFFFC251FFAD7E31FF3E3A3BFF484A4BFFD9D5D9FFCAC5
                    CBFFC7C0C6FF969298FF073B82FF0A6CE7FF0A72F2FF147EF2FF1E89F2FF1466
                    BBFF093B7EFF576778FFBD9242FFFFCF67FFFFDB7CFFFEE996FFFEF3A7FFFEEB
                    9AFFFFE186FFFFD36DFFFFC556FFA17F46FF3E3A3BFF484A4BFFE1DAE0FFCECB
                    CDFFC7C0C6FF979699FF073B82FF034BB6FF0752B6FF0C54A8FF0B4EA2FF0C4C
                    99FF093B7EFF2B517DFF817A77FFBBAF96FFA9A082FFBBA989FFA9A082FFBDAB
                    6EFFBDAB6EFFFFD06AFFFFC251FFA48148FF2F2E2EFF484A4BFFE6E2E6FFD4CF
                    D3FFE1DAE0FF989598FF0F3F7AFF184B8BFF1A3F6BFF48678AFF637282FF6C72
                    77FF797979FF4A3D2CFF282520FF1E1E1EFF272727FF484748FF505051FF6463
                    65FF615E60FF484748FF595658FF645A4EFF1E1E1EFF484A4BFFEEEBEEFFEBE9
                    EBFFC6C5C7FFA09EA1FF555758FFA5A4A6FF3B3D3EFF828383FF898989FF8E8E
                    8FFF898989FF939393FF828383FF484A4BFFFF00FF004B4B4BFF4B4B4BFF4B4B
                    4BFF4B4B4BFF262F27FF1E1E1EFF1E1E1EFFFF00FF00484A4BFFEEEDEFFFB2B1
                    B4FF9C999DFFA09EA1FF525455FFEBEBEDFF707373FF595B5AFF4B4C4CFF5758
                    59FF6E6E6EFF929193FF8E8E8FFF484A4BFFFF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFEEEBEEFF8181
                    82FFD5D1D4FFCFCFD0FF606364FF707373FF78797BFF8A8E8CFFACABACFFA0A0
                    A3FF757575FF575859FF4F4F51FF484A4BFFFF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFFBFBFCFFCECB
                    CDFFFEFEFEFFE3E3E6FFBAB8BCFF989598FF888689FF78797BFF707373FF6669
                    69FF666969FF969899FF969899FF484A4BFFFF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFFFFFFFFFFBFB
                    FCFFEEEEF1FFEEEEF1FFE7E6E9FFD9D5D9FFC4C0C4FFACABACFF969297FF8883
                    88FF968E92FF888183FF484A4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFFFFFFFFFFFFF
                    FFFFF6F6F8FFF8F7FBFFEEEDEFFFE3E3E6FFD1CFD4FFC2BFC4FFC1BBC1FFA6A0
                    A5FF484A4BFF484A4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFF484A
                    4BFFFFFFFFFFFFFFFFFFFFFFFFFFF0EFF3FFE6E2E6FFCAC5CBFF484A4BFF484A
                    4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF004C4E4FFF484A4BFF484A4BFF484A4BFF484A4BFF484A4BFFFF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
                  TabOrder = 0
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnTransmitirClick
                end
                object btnEnviarEmail: TcxButton
                  Left = 2
                  Top = 32
                  Width = 164
                  Height = 30
                  Align = alTop
                  Caption = 'Email [F6]'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    424D360900000000000036000000280000001800000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00A478
                    74FFA47874FFA47874FFA47874FFA47874FFA47874FFA47874FFA47874FFA478
                    74FFA47874FFA47874FFA47874FFA47874FFA47874FFA47874FFA47874FFA478
                    74FFA47874FFA47874FFA47874FFA47874FFFF00FF00FF00FF00A47874FFBE92
                    81FFF0C39BFFFFD1A2FFFFD1A1FFFED1A1FFFFD1A2FFFFD1A2FFFFD1A1FFFFD1
                    A1FFFFD1A2FFFFD1A1FFFFD1A1FFFFD1A1FFFFD1A1FFFFD1A2FFFFD1A2FFFFD1
                    A2FFFFD1A2FFFFD2A2FFF0C39AFFBE9281FFA47874FFFF00FF00A47874FFE2BA
                    9CFFB98E81FFF9D2ABFFFFD7ADFFFED7ADFFFFD7AEFFFFD7ADFFFFD7AEFFFED7
                    ADFFFFD6ADFFFED7AEFFFED7AEFFFFD7ADFFFFD7AEFFFFD7ADFFFED7ADFFFFD7
                    AEFFFFD7ADFFFAD2ABFFB98E81FFE2B99CFFA47874FFFF00FF00A47874FFFEDE
                    BCFFD0A996FFC9A191FFFFDEBBFFFFDEBCFFFFDEBCFFFFDEBCFFFEDEBCFFFEDE
                    BCFFFFDEBBFFFFDEBCFFFEDEBCFFFFDEBCFFFEDEBCFFFEDEBCFFFFDEBCFFFFDE
                    BCFFFFDEBCFFC8A191FFD0A996FFFEDEBCFFA47874FFFF00FF00A47874FFFEE6
                    CCFFFCE3CAFFBE988EFFDCBCAAFFFEE6CBFFFFE5CBFFFFE6CBFFFEE6CBFFFEE5
                    CCFFFFE5CCFFFFE5CCFFFFE6CBFFFEE5CCFFFEE6CCFFFEE6CBFFFFE5CBFFFFE5
                    CCFFDCBCAAFFBE988DFFFDE3C9FFFFE6CBFFA47874FFFF00FF00A47874FFFEED
                    DBFFFFEDDBFFF4DFD0FFB58E87FFEED7C7FFFFEDDBFFFFEDDBFFFEEDDBFFFFED
                    DBFFFEEDDBFFFFEDDBFFFEEDDBFFFEEDDBFFFEEDDBFFFEEDDBFFFEEDDBFFEDD7
                    C8FFB58E87FFF3DFCFFFFEEDDBFFFEEDDBFFA47874FFFF00FF00A47874FFFEF4
                    E9FFFEF4EAFFFEF4E9FFE5D2CAFFB6918CFFF8ECE3FFFFF4EAFFFEF4EAFFFEF4
                    EAFFFEF4E9FFFEF4EAFFFEF4E9FFFEF4EAFFFEF4E9FFFEF4E9FFF9ECE3FFB691
                    8CFFE6D2C9FFFEF4E9FFFEF4EAFFFEF4E9FFA47874FFFF00FF00A47874FFFEFA
                    F5FFFEFAF6FFFEFAF5FFFFF9F6FFD2BAB6FFC5A7A3FFFEFAF6FFFEFAF6FFFEFA
                    F5FFFEF9F5FFFEFAF6FFFEFAF5FFFEFAF6FFFEFAF5FFFFFAF6FFC5A7A3FFD2BB
                    B7FFFEF9F6FFFEFAF6FFFEFAF5FFFEFAF5FFA47874FFFF00FF00A47874FFFEFE
                    FEFFFEFEFEFFFEFEFEFFFEFEFEFFFDFCFCFFBFA09EFFD8C5C4FFFEFEFEFFFEFE
                    FEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFD6C3C1FFC0A29FFFFDFC
                    FCFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFA47874FFFF00FF00A47874FFFEFE
                    FEFFFEFEFEFFFEFEFEFFFDFCFCFFD4BFBEFFBE9F9CFFAD8582FFAD8582FFAD85
                    82FFAD8582FFAD8582FFAD8582FFAD8582FFAD8582FFAD8582FFD0B9B7FFFDFC
                    FCFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFA47874FFFF00FF00A47874FFFEFE
                    FEFFFEFEFEFFF4F0EFFFBFA09DFFC4A7A5FFF7F4F4FFFEFEFEFFFEFEFEFFFEFE
                    FEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFF7F4F4FFC4A7A5FFBFA0
                    9DFFF4F0EFFFFEFEFEFFFEFEFEFFFEFEFEFFA47874FFFF00FF00A47874FFFEFE
                    FEFFE4D8D6FFB48F8CFFD9C6C5FFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
                    FEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFD9C6
                    C5FFB48F8CFFE4D8D6FFFEFEFEFFFEFEFEFFA47874FFFF00FF00A47874FFD3BE
                    BCFFB89693FFBEBEBEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
                    FEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
                    FEFFEEE6E5FFB89693FFD3BEBCFFFEFEFEFFA47874FFFF00FF00A47874FFB59D
                    9EFFB8ECECFFBEBEBEFFFFFFFFFFFCFFFFFFFBFFFFFFF8FFFFFFF8FFFFFFF3FF
                    FFFFF3FFFFFFF3FFFFFFF5FFFFFFF5FFFFFFF7FFFFFFF8FFFFFFF7FFFFFFF3FF
                    FFFFEDF8F8FFDCE8E8FFC5C7C7FFC3B1B1FFA47874FFFF00FF00A47874FFB9AA
                    ADFFBAFEFFFFBEBEBEFFFEFFFFFFFCFFFFFFFCFFFFFFFCFFFFFFFFFFFFFFFFFF
                    FFFFFFFFFFFFFCFFFFFFF2F9F9FFDFE6E7FFCFD8D9FFC6CCCDFFBFC4C5FFBEBF
                    BFFFBCBFC0FFB5C0C4FFAFBEC3FFB6A6A8FFA47874FFFF00FF00FF00FF00A478
                    74FFC8ABABFFBEBEBEFFFFFFFFFFFFFFFFFFFFFFFFFFEEF0F0FFD9DFE0FFCCD2
                    D3FFC2C9C9FFBCC0C1FFBCBEBFFFB6BFC1FFACC0C5FFA0C0C9FF96C0CEFF8CC2
                    D8FF81C9E7FF92BCD4FFB99BA0FFA47874FFFF00FF00FF00FF00FF00FF00FF00
                    FF00A47874FFD3ABAAFFBFC4C5FFBDC9C9FFBEBEBEFFB8C6C8FFAFC9CBFFA5CD
                    D2FF99D5DAFF8FDCE3FF87E1EDFF88E1F0FF8ADEF0FF8BDCF1FF89E0F9FF87E0
                    FDFFA7BFD0FFA47874FFA47874FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00A47874FFAC8D8BFFAEC6CAFF8BF4FCFF85F8FFFF8AEFFBFF8BF0
                    FCFF8BF2FDFF8DF3FFFF8DF4FFFF8EF1FEFF8FEDFDFF89F0FFFF90E3F7FFAFBB
                    C6FFA47874FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00A47874FFC1AAABFF9DDCE2FF85FFFFFF8BF8
                    FFFF8DF3FFFF8DF3FFFF8DF3FFFF8AF7FFFF87FAFFFF9ED6E2FFC1A8ABFFA478
                    74FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00A47874FFA47874FFADC9CDFF90F0
                    F8FF87FCFFFF87FCFFFF88FAFFFF8EF2FCFFADC9CDFFA47874FFA47874FFFF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00A47874FFA478
                    74FFB1C0C3FFAACACFFFB2BFC1FFA47874FFA47874FFFF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00A47874FFA47874FFA47874FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
                  TabOrder = 1
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnEnviarEmailClick
                end
                object btnImprimir: TcxButton
                  Left = 2
                  Top = 62
                  Width = 164
                  Height = 30
                  Align = alTop
                  Caption = 'Imprimir [F7]'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    424D361200000000000036000000280000003000000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00817E7FFFABA9AAFF868282FF6F6C
                    6DFFFF00FF00FF00FF007F7D7EFFB6B6B6FFC2C1C1FF9A9797FF807D7EFFFF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00979797FFBCBCBCFF9B9B9BFF8787
                    87FFFF00FF00FF00FF00969696FFC6C6C6FFCFCFCFFFADADADFF969696FFFF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00817E7FFFA4A1A3FFEBEAEAFFF0EFEFFF959191FF8682
                    82FF2A292AFF2D2C2DFF535152FF817F7FFFAAA9A9FFCFCECEFFD7D7D7FFBAB7
                    B7FF8C898AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00979797FFB6B6B6FFEFEFEFFFF3F3F3FFA8A8A8FFA4A4
                    A4FF5E5E5EFF616161FF808080FFA2A2A2FFBDBDBDFFD9D9D9FFE0E0E0FFC8C8
                    C8FFA1A1A1FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00807E7FFF938F90FFDAD9D9FFFFFEFEFFFBFAFAFFEAE9E9FF918F8FFF8784
                    84FF1E1D1FFF070708FF0D0D0EFF171718FF2E2D2EFF524F51FF828080FFB5B4
                    B4FFD9D8D8FFC7C6C6FF7D7879FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00979797FFA7A7A7FFE2E2E2FFFEFEFEFFFBFBFBFFEEEEEEFFA6A6A6FFA5A5
                    A5FF515151FF303030FF3A3A3AFF494949FF626262FF7F7F7FFFA2A2A2FFC4C4
                    C4FFE1E1E1FFD3D3D3FF939393FFFF00FF00FF00FF00FF00FF00FF00FF008280
                    81FFCCC9C9FFFBFAFAFFFAF8F8FFF6F4F4FFFAF8F8FFE0DDDEFF8C8989FF8C89
                    89FF666566FF3A393AFF1E1D1FFF0F0F0FFF0A0A0AFF0C0C0DFF161618FF2D2C
                    2DFF585455FF787676FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF009999
                    99FFD6D6D6FFFBFBFBFFFAFAFAFFF7F7F7FFFAFAFAFFE6E6E6FFA1A1A1FFA9A9
                    A9FF8E8E8EFF6C6C6CFF515151FF3C3C3CFF343434FF393939FF484848FF6161
                    61FF838383FF9C9C9CFFFF00FF00FF00FF00FF00FF00757072FFB4B0B0FFF3F0
                    F0FFF8F6F6FFF0EFEFFFF0EFEFFFDAD9D9FFA5A4A4FF807E7FFF6F6C6DFF7370
                    70FF827F80FF8F8A8CFF888686FF6D6C6CFF454445FF262526FF111112FF0909
                    0AFF181718FF706D6EFFFF00FF00FF00FF00FF00FF008C8C8CFFC2C2C2FFF5F5
                    F5FFF9F9F9FFF3F3F3FFF3F3F3FFE2E2E2FFB7B7B7FF979797FF878787FF8B8B
                    8BFF989898FFAAAAAAFFA6A6A6FF949494FF757575FF5A5A5AFF404040FF3333
                    33FF494949FF959595FFFF00FF00FF00FF00FF00FF00757072FFE5E5E5FFEBEB
                    EBFFE7E5E5FFCECCCCFF9C9898FF7E797AFF908E8EFFB7B6B6FF8E8A8AFF7976
                    76FF726E6FFF6E6A6CFF726F6FFF7E797AFF8A8887FF8A8888FF787677FF4F4E
                    4FFF373738FF726F6FFFFF00FF00FF00FF00FF00FF008C8C8CFFEBEBEBFFF0F0
                    F0FFECECECFFD8D8D8FFAEAEAEFF949494FFA5A5A5FFC6C6C6FFA2A2A2FF9090
                    90FF898989FF868686FF8A8A8AFF949494FFA7A7A7FFA8A8A8FF9C9C9CFF7D7D
                    7DFF6B6B6BFF979797FFFF00FF00FF00FF00FF00FF00757072FFD4D3D3FFC2C1
                    C1FF918F8FFF7A7778FF918F8FFFBBBABBFFC9CBC9FFD1CFCFFFD8D7D7FFBDBB
                    BBFFA7A4A4FF918F8FFF827F80FF767273FF706D6EFF6F6C6DFF787575FF8681
                    81FF8C8989FF787676FFFF00FF00FF00FF00FF00FF008C8C8CFFDDDDDDFFCFCF
                    CFFFA6A6A6FF919191FFA6A6A6FFC9C9C9FFD6D6D6FFDBDBDBFFE0E0E0FFCBCB
                    CBFFB8B8B8FFA6A6A6FF989898FF8D8D8DFF888888FF878787FF8F8F8FFF9B9B
                    9BFFA1A1A1FF909090FFFF00FF00FF00FF00FF00FF00757072FF878486FF7A78
                    78FF939191FFB7B7B7FFC4C6C6FFC0C0C0FFBABABAFFDEDDDDFFF3F0F0FFEFEF
                    EFFFE7E5E5FFD7D4D4FFC1C0C0FFADABABFF9A9797FF8A8888FF7D7979FF7370
                    70FF706D6EFF6C6869FFFF00FF00FF00FF00FF00FF008C8C8CFF9D9D9DFF9292
                    92FFA8A8A8FFC7C7C7FFD2D2D2FFCECECEFFC9C9C9FFE5E5E5FFF5F5F5FFF3F3
                    F3FFECECECFFDFDFDFFFCECECEFFBEBEBEFFADADADFFA0A0A0FF939393FF8B8B
                    8BFF888888FF848484FFFF00FF00FF00FF00FF00FF00757072FF959193FFBAB7
                    B7FFC1C1C1FFBCBCBCFFBBBBBBFFB6B6B6FFCFCFCFFFF0EFEFFFA19EA0FFA395
                    A0FFB4B0B1FFCCCBCBFFD8D8D8FFD9D9D9FFCECECEFFC0C0C0FFB0AFAFFFA09E
                    9EFF959191FF797677FFFF00FF00FF00FF00FF00FF008C8C8CFFA8A8A8FFC8C8
                    C8FFCFCFCFFFCBCBCBFFCACACAFFC6C6C6FFDADADAFFF3F3F3FFB3B3B3FFB0B0
                    B0FFC2C2C2FFD7D7D7FFE1E1E1FFE2E2E2FFD9D9D9FFCECECEFFC0C0C0FFB3B3
                    B3FFA8A8A8FF909090FFFF00FF00FF00FF00FF00FF00757072FFBBBBBBFFBDBD
                    BDFFBBBBBBFFBBBBBBFFB7B7B7FFCBCBCBFFF0EFEFFF9A9597FF818780FF4B9C
                    4FFF878C86FF817D7FFF848282FF959393FFA9A7A7FFBDBCBCFFC4C4C4FFC4C4
                    C4FFC1C1C1FF828181FFFF00FF00FF00FF00FF00FF008C8C8CFFCACACAFFCCCC
                    CCFFCACACAFFCACACAFFC7C7C7FFD7D7D7FFF3F3F3FFACACACFF9B9B9BFF8B8B
                    8BFFA0A0A0FF979797FF9B9B9BFFA9A9A9FFBABABAFFCBCBCBFFD1D1D1FFD1D1
                    D1FFCFCFCFFF999999FFFF00FF00FF00FF00FF00FF00FF00FF00989697FFC2C2
                    C2FFBDC0C0FFC0C0C0FFD4D4D4FFDAD9D9FF8E8A8AFF969395FFE9E9E7FFB7E7
                    BAFFDDE2DDFFD7D3D4FFF69A82FF9C989AFF888686FF7D7879FF827F80FF9693
                    93FF969395FF8C8889FFFF00FF00FF00FF00FF00FF00FF00FF00ACACACFFD0D0
                    D0FFCDCDCDFFCDCDCDFFDDDDDDFFE1E1E1FFA1A1A1FFAAAAAAFFEDEDEDFFDADA
                    DAFFE7E7E7FFDEDEDEFFC9C9C9FFAEAEAEFF9E9E9EFF939393FF989898FFAAAA
                    AAFFAAAAAAFFA1A1A1FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF008A88
                    89FFA9A7A7FFBBBABAFFA3A0A0FF817F7FFFABA9A9FFF0EFEFFFF0EFEFFFF0E9
                    EFFFE3E0E0FFDDDADAFFD9D9D9FFD8D8D8FFCECECEFFC0C0C0FF000000FF0000
                    00FF000000FF000000FF000000FFFF00FF00FF00FF00FF00FF00FF00FF009F9F
                    9FFFB9B9B9FFC7C7C7FFB3B3B3FF969696FFBABABAFFF2F2F2FFF2F2F2FFF0F0
                    F0FFE7E7E7FFE3E3E3FFE1E1E1FFE1E1E1FFD9D9D9FFCECECEFF3E3E3EFF3E3E
                    3EFF3E3E3EFF3E3E3EFF3E3E3EFFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00706D6EFF939191FFC4C4C4FFADADADFF808181FFA7A7A7FFC6C4
                    C4FFD4D3D3FFD8D7D7FFD4D4D4FFD1D1D1FFD3D3D3FFCBCBCBFF000000FF7875
                    76FF0008E1FFFF00FF00000000FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00858585FFA4A4A4FFCDCDCDFFBBBBBBFF959595FFB7B7B7FFCFCF
                    CFFFDBDBDBFFDEDEDEFFDCDCDCFFDBDBDBFFDCDCDCFFD7D7D7FF484848FFA5A5
                    A5FF949494FFFF00FF00535353FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00868284FFEFF0F0FFF0EFEEFFCEC9C7FF959191FF919393FFA0A4
                    A5FFB7BCBDFFBABDBDFFBDC0C0FFBDBDBDFFA3A1A3FF807E7FFF000003FF0007
                    E1FFFF00FF000008E1FF000161FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00969696FFEDEDEDFFECECECFFCFCFCFFFA2A2A2FFA2A2A2FFB1B1
                    B1FFC4C4C4FFC6C6C6FFCACACAFFCACACAFFB4B4B4FF969696FF595959FF9494
                    94FFFF00FF00949494FF666666FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00E2C0BDFFFFDACEFFFFD3C1FFFEC9B7FFF6C6B6FFEFC4
                    B6FFE7C4BBFFDEC7C1FFD4CCC9FFC2C2C2FFA5A4A5FFFF00FF00000000FFFF00
                    FF00FF00FF00FF00FF000004D6FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00D1D1D1FFE2E2E2FFDCDCDCFFD7D7D7FFD5D5D5FFD2D2
                    D2FFD2D2D2FFD2D2D2FFD3D3D3FFCCCCCCFFB5B5B5FFFF00FF00575757FFFF00
                    FF00FF00FF00FF00FF00919191FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00D3A09CFFFFD7C6FFFFCCBAFFFFC1AFFFFFB7A1FFFFAF
                    95FFFFA78EFFFFA488FFFB9C81FFDDB5B0FFFF00FF00FF00FF00000000FF0000
                    00FF000000FF000000FF000251FF0004E0FFFF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00BBBBBBFFDBDBDBFFD5D5D5FFCFCFCFFFCBCBCBFFC5C5
                    C5FFC4C4C4FFC3C3C3FFC1C1C1FFCDCDCDFFFF00FF00FF00FF003E3E3EFF4444
                    44FF3E3E3EFF424242FF5D5D5DFF808080FFFF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00D4A19CFFFFDDCCFFFFCCBAFFFFC1AFFFFFBAA4FFFEB0
                    98FFFEA98FFFFFA084FFF49078FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF000000C0FF0002E1FFFF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00BABABAFFDBDBDBFFD2D2D2FFCCCCCCFFC8C8C8FFC3C3
                    C3FFC0C0C0FFBEBEBEFFB8B8B8FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00747474FF818181FFFF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00DEADA5FFFFDDCCFFFFCCBAFFFFC1AFFFFFBAA4FFFEB0
                    98FFFEA98FFFFFA186FFE58976FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00C1C1C1FFD9D9D9FFD0D0D0FFCACACAFFC6C6C6FFC0C0
                    C0FFBEBEBEFFBDBDBDFFB0B0B0FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00D8ABA5FFFFD9C9FFFFCCBAFFFFC1AFFFFFBAA4FFFEB0
                    98FFFEA98FFFFFA186FFF69A82FFFF00FF00FF00FF00FF00FF00000000FF0000
                    00FF000000FF000000FF000000FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00BDBDBDFFD7D7D7FFCFCFCFFFC9C9C9FFC4C4C4FFBFBF
                    BFFFBDBDBDFFBDBDBDFFBCBCBCFFFF00FF00FF00FF00FF00FF003D3D3DFF3E3E
                    3EFF3E3E3EFF3E3E3EFF3E3E3EFFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00D8ABA5FFFFD7C6FFFFCCBAFFFFC1AFFFFFBAA4FFFEB0
                    98FFFFA98FFFF69A82FFF69A82FFFF00FF00FF00FF00FF00FF00000000FFFF00
                    FF000008E1FFFF00FF00000000FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00BCBCBCFFD6D6D6FFCFCFCFFFC9C9C9FFC5C5C5FFC0C0
                    C0FFBFBFBFFFB9B9B9FFBDBDBDFFFF00FF00FF00FF00FF00FF00474747FFFF00
                    FF00939393FFFF00FF00535353FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00D7A7A1FFFFE7D9FFFFD7C6FFFFCCBAFFFFC1AFFFFEBAA4FFFEB1
                    98FFFFAB90FFF69A82FFFF00FF00FF00FF00FF00FF00FF00FF00000003FF0007
                    E1FFFF00FF000008E1FF000264FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00BEBEBEFFE0E0E0FFD7D7D7FFD0D0D0FFCACACAFFC5C5C5FFC1C1
                    C1FFC1C1C1FFBBBBBBFFFF00FF00FF00FF00FF00FF00FF00FF00595959FF9393
                    93FFFF00FF00939393FF656565FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00D8ABA5FFFFEBDDFFFFDDCCFFFFD4C0FFFFC9B5FFFFC0A9FFFFB7
                    9EFFE79684FFF69A82FFFF00FF00FF00FF00FF00FF00FF00FF00000000FFFF00
                    FF00FF00FF00FF00FF000004D6FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00C1C1C1FFE4E4E4FFDBDBDBFFD4D4D4FFD0D0D0FFCBCBCBFFC7C7
                    C7FFB5B5B5FFBEBEBEFFFF00FF00FF00FF00FF00FF00FF00FF00575757FFFF00
                    FF00FF00FF00FF00FF00909090FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00C08886FFD8ABA5FFD7A49EFFD7A198FFD79D93FFD7978FFFD79589FFD38C
                    82FFF69A82FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00000000FF0000
                    00FF000000FF000000FF000251FF0004E0FFFF00FF00FF00FF00FF00FF00FF00
                    FF00AFAFAFFFC3C3C3FFBDBDBDFFB9B9B9FFB6B6B6FFB4B4B4FFB2B2B2FFAEAE
                    AEFFBEBEBEFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF003F3F3FFF4444
                    44FF3E3E3EFF424242FF5D5D5DFF808080FFFF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF000000C0FF0002E1FFFF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00747474FF818181FF}
                  OptionsImage.NumGlyphs = 2
                  TabOrder = 2
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnImprimirClick
                end
                object btnPreVisualizar: TcxButton
                  Left = 2
                  Top = 92
                  Width = 164
                  Height = 30
                  Align = alTop
                  Caption = 'Pr'#233' Visualizar [F2]'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    424D360900000000000036000000280000001800000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF009366
                    45FF936645FF936745FF936745FF936744FF936744FF936645FF936745FF9367
                    45FF936644FF936744FF936644FF936745FF936644FF936644FF936745FF9367
                    44FF936744FF936744FF936744FFFFFFFF00FFFFFF00FFFFFF00FFFFFF009467
                    45FFE9D7C1FFE9D7C1FFE9D7C1FFE9D7C1FFE9D7C1FFE9D7C1FFE9D7C1FFE9D7
                    C1FFE9D7C1FFE8D7C1FFE8D7C1FFE8D7C1FFE8D7C1FFE8D7C1FFE8D7C1FFE8D7
                    C1FFE8D7C1FFE8D7C1FF936745FFFFFFFF00FFFFFF00FFFFFF00FFFFFF009569
                    45FFE8D8C3FFE8D8C3FFE8D8C3FFE8D8C3FFE8D8C3FFE8D8C3FFE8D8C3FFE8D8
                    C3FFE8D8C3FFE9D8C3FFE9D8C3FFE9D8C3FFE9D8C3FFE9D8C3FFE9D8C3FFE9D8
                    C3FFE9D8C3FFE9D7C3FF956846FFFFFFFF00FFFFFF00FFFFFF00FFFFFF009769
                    46FFE9D9C4FFE9D9C4FFE9D9C4FFE9D9C4FFE9D9C4FFE9D9C4FFE9D9C4FFE9D9
                    C4FFE9D9C4FFE9D8C5FFE9D8C5FFE9D8C5FFE9D8C5FFE9D8C5FFE9D8C5FFE9D8
                    C5FFE9D8C5FFE9D9C4FF976946FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00986A
                    46FFE9DAC6FFE9DAC6FFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA975
                    4EFFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA975
                    4EFFEADAC6FFE9D9C6FF986A46FFFFFFFF00FFFFFF00FFFFFF00FFFFFF009A6B
                    47FFEADCC8FFEADCC8FFEADCC8FFEADCC8FFEADCC8FFEADCC8FFEADCC8FFEADC
                    C8FFEADCC8FFEBDBC8FFEBDBC8FFEBDBC8FFEBDBC8FFEBDBC8FFEBDBC8FFEBDB
                    C8FFEBDBC8FFEBDBC8FF9A6B47FFFFFFFF00FFFFFF00FFFFFF00FFFFFF009A6C
                    48FFEADCCAFFEADCCAFFEADCCAFFEADCCAFFEADCCAFFEADCCAFFEADCCAFFEADC
                    CAFFEADCCAFFEADDCAFFEADDCAFFEADDCAFFEADDCAFFEADDCAFFEADDCAFFEADD
                    CAFFEADDCAFFEADCCAFF9B6C48FFFFFFFF00FFFFFF00FFFFFF00FFFFFF009C6E
                    48FFEBDECCFFEBDECCFFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA975
                    4EFFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA975
                    4EFFEBDECCFFECDECCFF9D6D49FFFFFFFF00FFFFFF00FFFFFF00FFFFFF009F6E
                    49FFECDFCFFFECDFCFFFECDFCFFFECDFCFFFECDFCFFFECDFCFFFECDFCFFFECDF
                    CFFFECDFCFFFECDFCFFFECDFCFFFECDFCFFFECDFCFFFECDFCFFFECDFCFFFECDF
                    CFFFECDFCFFFECE0CFFF9F6D49FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00A06F
                    4AFFECE1D1FFECE1D1FFECE1D1FFECE1D1FFECE1D1FFECE1D1FFECE1D1FFECE1
                    D1FFECE1D1FFEDE1D1FFEDE1D1FFEDE1D1FFEDE1D1FFEDE1D1FFEDE1D1FFEDE1
                    D1FFEDE1D1FFECE1D1FFA06F49FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00A271
                    4BFFEDE3D4FFEDE3D4FFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA975
                    4EFFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA975
                    4EFFEDE3D3FFEDE3D4FFA2714AFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00A372
                    4BFFEEE4D6FFEEE4D6FFEEE4D6FFEEE4D6FFEEE4D6FFEEE4D6FFEEE4D6FFEEE4
                    D6FFEEE4D6FFEEE4D6FFEEE4D6FFEEE4D6FFEEE4D6FFEEE4D6FFEEE4D6FFEEE4
                    D6FFEEE4D6FFEEE4D6FFA4724BFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00A574
                    4BFFEFE6D8FFEFE6D8FFEFE6D8FFEFE6D8FFEFE6D8FFEFE6D8FFEFE6D8FFEFE6
                    D8FFEFE6D8FFEEE6D8FFEEE6D8FFEEE6D8FFEEE6D8FFEEE6D8FFEEE6D8FFEEE6
                    D8FFEEE6D8FFEEE6D8FFA6724BFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00A874
                    4CFFEFE8DCFFEFE8DCFFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA975
                    4EFFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA975
                    4EFFEFE7DBFFF0E7DCFFA7744CFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00A975
                    4DFFEFE9DDFFEFE9DDFFEFE9DDFFEFE9DDFFEFE9DDFFEFE9DDFFEFE9DDFFEFE9
                    DDFFEFE9DDFFF0E9DEFFDDD1C2FFD1C1B0FFCDBBAAFFCCB9A8FFD0C0AFFFDACD
                    BEFFDFD3C5FFE6DBCDFFA8764DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00AA77
                    4EFFF0EBE0FFF0EBE0FFF0EBE0FFF0EBE0FFF0EBE0FFF0EBE0FFF0EBE0FFF0EB
                    E0FFF0EBE0FFF1EBE0FFC5B19EFFBCA691FFBCA691FFBCA691FFBCA691FFBCA6
                    91FFBCA691FFBBA591FF915F37FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00AD78
                    4FFFF1ECE2FFF1ECE2FFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA975
                    4EFFA9754EFFA9754EFFB9977BFFCD9162FFC98D5EFFC3875AFFBC8154FFB47A
                    4EFFAC7347FFA36A40FF9A6238FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00AF79
                    4FFFF1EDE4FFF1EDE4FFF1EDE4FFF1EDE4FFF1EDE4FFF1EDE4FFF1EDE4FFF1ED
                    E4FFF1EDE4FFF1EDE4FFCEBFAFFFC98D5FFFE9D7C1FFE9D7C1FFEBDBC8FFEDE1
                    D2FFF0E7DCFFF1ECE2FFFBF9F6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00AF7A
                    50FFF2EFE5FFF2EFE5FFF2EFE5FFF2EFE5FFF2EFE5FFF2EFE5FFF2EFE5FFF2EF
                    E5FFF2EFE5FFF2EEE6FFD4C6B8FFC4895BFFE9D7C1FFEADBC8FFEDE1D1FFEFE7
                    DBFFF1ECE2FFFAF8F4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B17B
                    51FFF2EFE7FFF2EFE7FFA9754EFFA9754EFFA9754EFFA9754EFFA9754EFFA975
                    4EFFA9754EFFAA764FFFC9B19CFFBF8456FFEBDBC8FFEDE2D2FFEFE8DBFFF1EC
                    E2FFF9F7F2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B27C
                    51FFF3F0E8FFF3F0E8FFF3F0E8FFF3F0E8FFF3F0E8FFF3F0E8FFF3F0E8FFF3F0
                    E8FFF3F0E8FFF3F0E9FFDED4C9FFB87E51FFEDE1D1FFEFE8DBFFF1ECE2FFF8F6
                    F0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B37D
                    52FFF3F1EAFFF3F1EAFFF3F1EAFFF3F1EAFFF3F1EAFFF3F1EAFFF3F1EAFFF3F1
                    EAFFF3F1EAFFF3F1EAFFE2DAD0FFB1774BFFEFE7DBFFF1ECE2FFF7F4EEFFFFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B57D
                    52FFF3F1EAFFF3F1EAFFF3F1EAFFF3F1EAFFF3F1EAFFF3F1EAFFF3F1EAFFF3F1
                    EAFFF3F1EAFFF3F1EAFFEBE6DDFFA97145FFF1ECE2FFF6F3ECFFFFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B57D
                    52FFB57D52FFB57D52FFB57D52FFB57D52FFB57D52FFB57E52FFB57D52FFB57D
                    52FFB57D52FFB57D52FFB57D52FFA2693FFFF8F6F0FFFFFFFF00FFFFFF00FFFF
                    FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
                  TabOrder = 3
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnPreVisualizarClick
                end
              end
              object pnlEMissaoNFSe: TPanel
                Left = 170
                Top = 2
                Width = 802
                Height = 453
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlEMissaoNFSe'
                ShowCaption = False
                TabOrder = 1
                ExplicitWidth = 804
                ExplicitHeight = 398
                object pnlInfCancelamento: TPanel
                  Left = 2
                  Top = 405
                  Width = 798
                  Height = 46
                  Align = alBottom
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  TabOrder = 0
                  ExplicitTop = 350
                  ExplicitWidth = 800
                  object Label28: TLabel
                    Left = 463
                    Top = 3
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
                  object Label29: TLabel
                    Left = 528
                    Top = 3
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
                  object Label47: TLabel
                    Left = 5
                    Top = 3
                    Width = 50
                    Height = 13
                    Caption = 'Link NFS-e'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtNFSE_USUARIO: TcxDBTextEdit
                    Left = 463
                    Top = 18
                    DataBinding.DataField = 'NFSE_USUARIO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_NFSE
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
                    TabOrder = 0
                    Width = 60
                  end
                  object edtNomeUsuario: TcxTextEdit
                    Left = 528
                    Top = 18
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
                    StyleDisabled.TextStyle = [fsBold]
                    TabOrder = 1
                    Height = 21
                    Width = 206
                  end
                  object dbedtNFSE_LINK: TJvDBComboEdit
                    Left = 5
                    Top = 18
                    Width = 453
                    Height = 21
                    DataField = 'NFSE_LINK'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_NFSE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Glyph.Data = {
                      36050000424D3605000000000000360400002800000010000000100000000100
                      08000000000000010000120B0000120B00000001000000000000FF00FF00FFFE
                      FE009C68650080504B0096574B009C5D4F00A3665400AD705900B87B5F00C287
                      6600D1926D00CC926D00FFFCFA00D59D7300FFF8F300FFFBF800DCA37600FEC4
                      8E00FFC69200FEC79500FFCB9D00FED0A500FED5AF00FEDABA00FFE1C600FFE6
                      CF00FFE7D100FFEFE100FFF4EA00FECB9A00FECC9C00FED3A900FED8B200FFD9
                      B500FEDAB700FEDEBF00FFE7D000FFEAD500FFF2E500FFF7EF00FEE1C200FEE5
                      CA00FFEDDA00FFEFDE00FEEFDE00FFF6EB00FFFAF400FEFBF600FFFEFC0000FF
                      FF0000F7FF0000FAFF0000F4FF0000EBFF0000EDFF0000EEFF0000DEFF0000DD
                      FF0000D0FF0000C7FF0000C2FF0000C5FF0000BDFF00004B8200FFFFFF000000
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
                      000000000000000000000000000000000000000000000000000000003F3F3F3F
                      003F3F3F3F0000000000003F3E3E3E3E3F3A3D3E3E3F000000003F3B3C3F3F3F
                      3F3F3F3F3E3E3F0404043F393F003F31393E3F223F3E3F1211033F34373F3F3F
                      3F3F3F3F3A3D3F1E1303003F313334363F313235383F0202140300043F3F3F3F
                      1D3F3F3F3F2923201F0300051A18171615082F0202020202210300062B020202
                      0209010F27262A19280300072D1B2529230B400202020202240300082F020202
                      020D4040400C0E1C2C030009010F27262A1040404040302E2D03000B40020202
                      02100A0A0A0A0A0A0A03000D4040400C0E1C2C03000000000000001040404040
                      302E2D0300000000000000100A0A0A0A0A0A0A03000000000000}
                    ParentFont = False
                    TabOrder = 2
                    OnButtonClick = dbedtNFSE_LINKButtonClick
                  end
                end
                object pnlTopEmissao: TPanel
                  Left = 2
                  Top = 2
                  Width = 798
                  Height = 49
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlTopEmissao'
                  ShowCaption = False
                  TabOrder = 1
                  ExplicitWidth = 800
                  object Label52: TLabel
                    Left = 479
                    Top = 4
                    Width = 125
                    Height = 13
                    Caption = 'Protocolo Autoriza'#231#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label44: TLabel
                    Left = 615
                    Top = 4
                    Width = 103
                    Height = 13
                    Caption = 'C'#243'digo Verifica'#231#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object Label27: TLabel
                    Left = 5
                    Top = 5
                    Width = 63
                    Height = 13
                    Caption = 'Caminho XML'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label49: TLabel
                    Left = 343
                    Top = 4
                    Width = 13
                    Height = 13
                    Caption = 'ID'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object dbedtNFSE_PROTOCOLO_AUT: TcxDBTextEdit
                    Left = 479
                    Top = 20
                    DataBinding.DataField = 'NFSE_PROTOCOLO_AUT'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_NFSE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    TabOrder = 1
                    Width = 130
                  end
                  object dbedtNFSE_COD_VERIFICACAO: TcxDBTextEdit
                    Left = 615
                    Top = 20
                    DataBinding.DataField = 'NFSE_COD_VERIFICACAO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_NFSE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    TabOrder = 2
                    Width = 126
                  end
                  object dbedtNFSE_CAMINHO_XML: TcxDBTextEdit
                    Left = 5
                    Top = 20
                    DataBinding.DataField = 'NFSE_CAMINHO_XML'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_NFSE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    TabOrder = 0
                    Width = 332
                  end
                  object dbedtNFSE_ID: TcxDBTextEdit
                    Left = 343
                    Top = 20
                    DataBinding.DataField = 'NFSE_ID'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_NFSE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = [fsBold]
                    Style.IsFontAssigned = True
                    TabOrder = 3
                    Width = 130
                  end
                end
                object grpMsgRetorno: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 51
                  Width = 792
                  Height = 351
                  Margins.Top = 0
                  Align = alClient
                  Caption = '| Mensagem Retorno |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 2
                  ExplicitWidth = 794
                  ExplicitHeight = 296
                  object dbmmoNFSE_MSG_RETORNO: TcxDBMemo
                    AlignWithMargins = True
                    Left = 5
                    Top = 15
                    Margins.Top = 0
                    Align = alClient
                    DataBinding.DataField = 'NFSE_MSG_RETORNO'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_NFSE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = True
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 0
                    ExplicitWidth = 774
                    ExplicitHeight = 303
                    Height = 331
                    Width = 782
                  end
                end
              end
            end
          end
          object tsConsultarNFe: TTabSheet
            Caption = 'Consultar NFS-e'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ImageIndex = 1
            ParentFont = False
            object pnlConsultarNFe: TPanel
              Left = 0
              Top = 0
              Width = 966
              Height = 429
              Align = alClient
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlEmissaoNFe'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentBackground = False
              ParentFont = False
              ShowCaption = False
              TabOrder = 0
              ExplicitWidth = 976
              ExplicitHeight = 402
              object grpDadosConsulta: TGroupBox
                Left = 170
                Top = 2
                Width = 794
                Height = 425
                Align = alClient
                Caption = '| Dados da Consulta na SEFAZ|'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                ExplicitWidth = 804
                ExplicitHeight = 398
                object mmoConsultaSituacaoSefaz: TcxMemo
                  AlignWithMargins = True
                  Left = 5
                  Top = 18
                  Align = alTop
                  ParentFont = False
                  Properties.ReadOnly = True
                  Properties.ScrollBars = ssVertical
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -13
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.LookAndFeel.NativeStyle = True
                  Style.LookAndFeel.SkinName = 'UserSkin'
                  Style.IsFontAssigned = True
                  StyleDisabled.LookAndFeel.NativeStyle = True
                  StyleDisabled.LookAndFeel.SkinName = 'UserSkin'
                  StyleFocused.LookAndFeel.NativeStyle = True
                  StyleFocused.LookAndFeel.SkinName = 'UserSkin'
                  StyleHot.LookAndFeel.NativeStyle = True
                  StyleHot.LookAndFeel.SkinName = 'UserSkin'
                  StyleReadOnly.LookAndFeel.NativeStyle = True
                  StyleReadOnly.LookAndFeel.SkinName = 'UserSkin'
                  TabOrder = 0
                  Height = 127
                  Width = 792
                end
                object wbConsulta: TWebBrowser
                  Left = 2
                  Top = 148
                  Width = 798
                  Height = 303
                  Margins.Left = 0
                  Margins.Top = 0
                  Margins.Right = 0
                  Margins.Bottom = 0
                  Align = alClient
                  TabOrder = 1
                  ExplicitWidth = 800
                  ExplicitHeight = 271
                  ControlData = {
                    4C000000A65100006C1C00000000000000000000000000000000000000000000
                    000000004C000000000000000000000001000000E0D057007335CF11AE690800
                    2B2E126208000000000000004C0000000114020000000000C000000000000046
                    8000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000100000000000000000000000000000000000000}
                end
              end
              object pnlControlesConsultarNFe: TPanel
                Left = 2
                Top = 2
                Width = 168
                Height = 453
                Align = alLeft
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlControlesConsultarNFe'
                ShowCaption = False
                TabOrder = 1
                ExplicitHeight = 398
                object btnAtualizaStatus: TcxButton
                  Left = 2
                  Top = 92
                  Width = 164
                  Height = 30
                  Align = alTop
                  Caption = 'Atualiza Status'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    424D361000000000000036000000280000002000000020000000010020000000
                    000000000000C40E0000C40E0000000000000000000000000000000000000000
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
                    00001D140C284F38216E795532A79A6D40D5B07C4AF4B07C4AF49A6D40D57955
                    32A74F38216E1D140C2800000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000130E081B5C41
                    27809E7042DBB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFF9E7042DB5C412780130E081B0000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    000000000000000000000000000000000000000000002D20133E815B36B3B882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFF815B36B3281C113700000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000002D20133E8D643BC4B8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFA47445E3140E081C00000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000130E081B815B36B3B8824DFFB8824DFFB882
                    4DFFB8824DFF92673DCB5C41267F2D20133F0D0905120D0905122D20133F5C41
                    267F92673DCBB8824DFFA47445E31A120B24000000003827174D000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000005C412780B8824DFFB8824DFFB8824DFFB882
                    4DFF6E4D2E981B130B2500000000000000000000000000000000000000000000
                    00001B130B25614529871A120B24000000003827174DB8824DFF3827174D0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    000000000000000000001D140C289E7042DBB8824DFFB8824DFFB8824DFF6E4D
                    2E980806030B0000000000000000000000000000000000000000000000000000
                    00000000000004030206000000003827174DB8824DFFB8824DFFB8824DFF3827
                    174D020302040000000000000000000000000000000000000000000000000000
                    000000000000000000004F38216EB8824DFFB8824DFFB8824DFF92673DCB1B13
                    0B25000000000000000000000000000000000000000000000000000000000000
                    000000000000000000003827174DB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFF3827174D0C0E0A1500000000000000000000000000000000000000000000
                    00000000000000000000795532A7B8824DFFB8824DFFB8824DFF5C41267F0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFF3827174D00000000000000000000000000000000000000000000
                    000000000000000000009A6D40D5B8824DFFB8824DFFB8824DFF2D20133F0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFF3827174D00000000000000003827174DB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFF3827174D0000000000000000000000003827
                    174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFF3827174D00000000000000003827174DB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFF3827174D0000000000000000000000003827174DB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174D00000000000000003827
                    174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFF3827174D00000000000000000000000000000000000000000000
                    00000000000000000000000000002D20133FB8824DFFB8824DFFB8824DFF9A6D
                    40D5000000000000000000000000000000000000000000000000000000000000
                    00003827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFF3827174D0000000000000000000000000000000000000000000000000000
                    00000000000000000000000000005C41267FB8824DFFB8824DFFB8824DFF7955
                    32A7000000000000000000000000000000000000000000000000000000000000
                    00000C0E0A153827174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF3827
                    174D000000000000000000000000000000000000000000000000000000000000
                    000000000000000000001B130B2592673DCBB8824DFFB8824DFFB8824DFF4F38
                    216E000000000000000000000000000000000000000000000000000000000000
                    000000000000020302043827174DB8824DFFB8824DFFB8824DFF3827174D0000
                    0000040302050000000000000000000000000000000000000000000000000000
                    0000000000000806030B6E4D2E98B8824DFFB8824DFFB8824DFF9E7042DB1D14
                    0C28000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000003827174DB8824DFF3827174D000000001710
                    0A20604428851B130B2500000000000000000000000000000000000000000000
                    00001B130B256E4D2E98B8824DFFB8824DFFB8824DFFB8824DFF5C4127800000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000003827174D0000000017100A20A172
                    43DFB8824DFF92673DCB5C41267F2D20133F0D0905120D0905122D20133F5C41
                    267F92673DCBB8824DFFB8824DFFB8824DFFB8824DFF815B36B3130E081B0000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000120D0819A17243DFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFF8D643BC42D20133E000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000000000000271C1036815B36B3B882
                    4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFFB8824DFFB8824DFF815B36B32D20133E00000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000130E081B5C41
                    27809E7042DBB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB882
                    4DFFB8824DFF9E7042DB5C412780130E081B0000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000000000000000000000000000000000
                    00001D140C284F38216E795532A79A6D40D5B07C4AF4B07C4AF49A6D40D57955
                    32A74F38216E1D140C2800000000000000000000000000000000000000000000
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
                    00000000000000000000000000000000000000000000}
                  TabOrder = 0
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnAtualizaStatusClick
                end
                object btnConsultarNFe: TcxButton
                  Left = 2
                  Top = 2
                  Width = 164
                  Height = 30
                  Align = alTop
                  Caption = 'Consultar por RPS'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    424D360900000000000036000000280000001800000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00706C7DFF455159FF75706DFFFF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00877078FF175EA5FF1A5DA7FF7F8489FFFF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00484A4BFF484A4BFF484A4BFF484A4BFFFF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00897278FF175A97FF1074F0FF35AAFFFF4490C7FFFF00FF00FF00FF00FF00
                    FF00FF00FF00484A4BFF555558FF7D797EFF4D4F4FFF818281FF484A4BFF484A
                    4BFF484A4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008A73
                    76FF185A99FF1073EBFF389FFFFF40ABFCFF3A8EE5FFFF00FF00FF00FF00FF00
                    FF00484A4BFF6B696CFF575759FF838284FF4D4F4FFF928390FF8B788AFF8683
                    81FF797A75FF484A4BFF484A4BFF484A4BFFFF00FF00FF00FF008F7376FF1F5D
                    97FF1073E9FF359EFFFF40ABFCFF358AE7FFFF00FF00FF00FF00FF00FF00484A
                    4BFF8B888CFFA4A0A4FF4F5052FF8E898FFF4C4E4EFF58905AFF418946FF606B
                    76FF6C6680FF898A8AFF828180FF484A4BFFFF00FF007D5F66FF3B6082FF0C67
                    D3FF2B93FEFF41AFFFFF3590EEFFFF00FF00FF00FF00FF00FF00484A4BFF8F8B
                    90FFD1CAD1FF928F93FF505253FF938E95FF4C4E4FFF459649FFAA7974FF9E6E
                    67FFA0746BFF9F7369FF976960FF804A44FFFF00FF00355675FF105DB6FF2F9C
                    FFFF3CA7FCFF2D8CF2FFFF00FF00FF00FF00FF00FF00484A4BFF8F8B90FFD1CA
                    D1FFBCB6BCFF928F93FF515354FF959396FF5B4E4EFF916662FFB18679FFD9C1
                    A7FFF2E7C2FFFBF4D0FFE3D3B6FFB5907DFF87534DFF87534DFF7593AFFF3798
                    E0FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFD5CED5FFBCB6
                    BCFFBDB7BDFF929093FF525455FF968C8EFF8A5F5CFFC9ACA4FFFFFFE6FFFFFF
                    D3FFFFFFD0FFFFFFD3FFFFFFD9FFFFFFD3FFE2C79CFFB28177FF87534DFFFF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFC9C2C9FFBDB7
                    BDFFBDB7BDFF929093FF525455FF8B6B68FFB18E84FFFEFEFEFFFFFFE6FFFFFF
                    C5FFFFFFCCFFFFFFCEFFFFFFCEFFFCEDB6FFFFEDABFFE3BD95FF87534DFFFF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFCEC7CCFFBFB8
                    C0FFBDB7BDFF928F93FF535556FF90635CFFDDCCB4FFFFFFEBFFFFFFD4FFFFFF
                    CCFFFFFFCEFFFFFFCEFFFFFFD0FFF7E3AFFFF4C789FFFEE2A4FFAA7A6DFF864A
                    43FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFD0CBD0FFC2BC
                    C2FFC0B8C0FF918F93FF545657FF96685EFFF2EDCEFFFFFFCEFFFFFFCCFFFFFF
                    CEFFFFFFCEFFFFFFD0FFFFFFD0FFF6DDA5FFEBAF74FFFFDD9DFFCEA58CFF844F
                    4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFD4CFD5FFC5BF
                    C5FFC2BCC2FF939096FF545657FF93665CFFFEFCDDFFFFFFCCFFFFFFCEFFFFFF
                    CEFFFFFFCEFFFFFFD4FFFCF3C1FFEFC086FFEAA365FFFFDE9AFFDCB898FF824E
                    49FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFD9D5D9FFC9C4
                    CAFFC6C0C6FF969298FF545758FF95675CFFF2EDCEFFFFFFD0FFFFFFD0FFFFFF
                    D0FFFFFFD4FFFEF7C5FFF4D199FFE9AB6BFFEDAF6DFFFFEBA7FFCBA48AFF834F
                    4AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFE1DAE0FFCFC9
                    CEFFC7C0C6FF979699FF555758FF8F635CFFDAC7A7FFFFFFD3FFFCFAC9FFFEFA
                    C9FFF8EBB6FFF3CF93FFF0BF80FFF0C997FFFCEDB6FFFEEEB2FFA9776AFF814C
                    47FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFE7E2E6FFD4CF
                    D3FFE0DAE0FF989598FF555758FF967877FFA77E6DFFFFFFC5FFFCE2A7FFF0C4
                    8BFFEBB076FFEAAB6CFFF4CE98FFFEF4E5FFFFFFFAFFD3B29AFF87534DFFFF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFEFEDEFFFEBE9
                    EBFFC6C5C7FFA09DA1FF555758FFA09EA0FF76504DFFBD957EFFFEF2B2FFFFE1
                    9CFFF8CB88FFFBD590FFFFFCC7FFFFFFFEFFD5BFBDFF8E5C58FF87534DFFFF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFEFEDEFFFB2B1
                    B4FF9C999CFF9F9EA1FF525455FFEDEBEDFF726D6DFF795653FFA57469FFD0A7
                    8CFFEACCA0FFEFD7A7FFCFAF90FFA0766CFF82504DFF87534DFFFF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFEDEBEDFF8181
                    82FFD5D1D4FFCFCFD0FF606364FF707272FF78797AFF8A8C8BFF9E8B8AFF8753
                    4DFF815752FF7D504BFF754D49FF87534DFFFF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFFBFBFCFFCCCC
                    CCFFFEFEFEFFE5E2E6FFBAB8BCFF989598FF888689FF78797BFF727373FF6669
                    68FF656869FF969899FF969898FF484A4BFFFF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFFFFFFFFFFBFB
                    FCFFEEEEF2FFEEEEF2FFE7E6E9FFD9D5D9FFC4C0C4FFACAAACFF979197FF8883
                    88FF968E92FF888183FF484A4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFFFFFFFFFFFFF
                    FFFFF6F6F8FFF8F7FBFFEDEDEFFFE2E2E5FFD1CFD4FFC2BFC4FFC1BBC1FFA79F
                    A5FF484A4BFF484A4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFF484A
                    4BFFFFFFFFFFFFFFFFFFFFFFFFFFF0EFF3FFE5E2E6FFCBC5CBFF484A4BFF484A
                    4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF004C4E4FFF484A4BFF484A4BFF484A4BFF484A4BFF484A4BFFFF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
                  TabOrder = 1
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnConsultarNFeClick
                end
                object btnConsultaLote: TcxButton
                  Left = 2
                  Top = 32
                  Width = 164
                  Height = 30
                  Align = alTop
                  Caption = 'Consultar por lote'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    424D360900000000000036000000280000001800000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00706C7DFF455159FF75706DFFFF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00877078FF175EA5FF1A5DA7FF7F8489FFFF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00484A4BFF484A4BFF484A4BFF484A4BFFFF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00897278FF175A97FF1074F0FF35AAFFFF4490C7FFFF00FF00FF00FF00FF00
                    FF00FF00FF00484A4BFF555558FF7D797EFF4D4F4FFF818281FF484A4BFF484A
                    4BFF484A4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008A73
                    76FF185A99FF1073EBFF389FFFFF40ABFCFF3A8EE5FFFF00FF00FF00FF00FF00
                    FF00484A4BFF6B696CFF575759FF838284FF4D4F4FFF928390FF8B788AFF8683
                    81FF797A75FF484A4BFF484A4BFF484A4BFFFF00FF00FF00FF008F7376FF1F5D
                    97FF1073E9FF359EFFFF40ABFCFF358AE7FFFF00FF00FF00FF00FF00FF00484A
                    4BFF8B888CFFA4A0A4FF4F5052FF8E898FFF4C4E4EFF58905AFF418946FF606B
                    76FF6C6680FF898A8AFF828180FF484A4BFFFF00FF007D5F66FF3B6082FF0C67
                    D3FF2B93FEFF41AFFFFF3590EEFFFF00FF00FF00FF00FF00FF00484A4BFF8F8B
                    90FFD1CAD1FF928F93FF505253FF938E95FF4C4E4FFF459649FFAA7974FF9E6E
                    67FFA0746BFF9F7369FF976960FF804A44FFFF00FF00355675FF105DB6FF2F9C
                    FFFF3CA7FCFF2D8CF2FFFF00FF00FF00FF00FF00FF00484A4BFF8F8B90FFD1CA
                    D1FFBCB6BCFF928F93FF515354FF959396FF5B4E4EFF916662FFB18679FFD9C1
                    A7FFF2E7C2FFFBF4D0FFE3D3B6FFB5907DFF87534DFF87534DFF7593AFFF3798
                    E0FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFD5CED5FFBCB6
                    BCFFBDB7BDFF929093FF525455FF968C8EFF8A5F5CFFC9ACA4FFFFFFE6FFFFFF
                    D3FFFFFFD0FFFFFFD3FFFFFFD9FFFFFFD3FFE2C79CFFB28177FF87534DFFFF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFC9C2C9FFBDB7
                    BDFFBDB7BDFF929093FF525455FF8B6B68FFB18E84FFFEFEFEFFFFFFE6FFFFFF
                    C5FFFFFFCCFFFFFFCEFFFFFFCEFFFCEDB6FFFFEDABFFE3BD95FF87534DFFFF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFCEC7CCFFBFB8
                    C0FFBDB7BDFF928F93FF535556FF90635CFFDDCCB4FFFFFFEBFFFFFFD4FFFFFF
                    CCFFFFFFCEFFFFFFCEFFFFFFD0FFF7E3AFFFF4C789FFFEE2A4FFAA7A6DFF864A
                    43FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFD0CBD0FFC2BC
                    C2FFC0B8C0FF918F93FF545657FF96685EFFF2EDCEFFFFFFCEFFFFFFCCFFFFFF
                    CEFFFFFFCEFFFFFFD0FFFFFFD0FFF6DDA5FFEBAF74FFFFDD9DFFCEA58CFF844F
                    4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFD4CFD5FFC5BF
                    C5FFC2BCC2FF939096FF545657FF93665CFFFEFCDDFFFFFFCCFFFFFFCEFFFFFF
                    CEFFFFFFCEFFFFFFD4FFFCF3C1FFEFC086FFEAA365FFFFDE9AFFDCB898FF824E
                    49FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFD9D5D9FFC9C4
                    CAFFC6C0C6FF969298FF545758FF95675CFFF2EDCEFFFFFFD0FFFFFFD0FFFFFF
                    D0FFFFFFD4FFFEF7C5FFF4D199FFE9AB6BFFEDAF6DFFFFEBA7FFCBA48AFF834F
                    4AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFE1DAE0FFCFC9
                    CEFFC7C0C6FF979699FF555758FF8F635CFFDAC7A7FFFFFFD3FFFCFAC9FFFEFA
                    C9FFF8EBB6FFF3CF93FFF0BF80FFF0C997FFFCEDB6FFFEEEB2FFA9776AFF814C
                    47FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFE7E2E6FFD4CF
                    D3FFE0DAE0FF989598FF555758FF967877FFA77E6DFFFFFFC5FFFCE2A7FFF0C4
                    8BFFEBB076FFEAAB6CFFF4CE98FFFEF4E5FFFFFFFAFFD3B29AFF87534DFFFF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFEFEDEFFFEBE9
                    EBFFC6C5C7FFA09DA1FF555758FFA09EA0FF76504DFFBD957EFFFEF2B2FFFFE1
                    9CFFF8CB88FFFBD590FFFFFCC7FFFFFFFEFFD5BFBDFF8E5C58FF87534DFFFF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFEFEDEFFFB2B1
                    B4FF9C999CFF9F9EA1FF525455FFEDEBEDFF726D6DFF795653FFA57469FFD0A7
                    8CFFEACCA0FFEFD7A7FFCFAF90FFA0766CFF82504DFF87534DFFFF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFEDEBEDFF8181
                    82FFD5D1D4FFCFCFD0FF606364FF707272FF78797AFF8A8C8BFF9E8B8AFF8753
                    4DFF815752FF7D504BFF754D49FF87534DFFFF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFFBFBFCFFCCCC
                    CCFFFEFEFEFFE5E2E6FFBAB8BCFF989598FF888689FF78797BFF727373FF6669
                    68FF656869FF969899FF969898FF484A4BFFFF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFFFFFFFFFFBFB
                    FCFFEEEEF2FFEEEEF2FFE7E6E9FFD9D5D9FFC4C0C4FFACAAACFF979197FF8883
                    88FF968E92FF888183FF484A4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFFFFFFFFFFFFF
                    FFFFF6F6F8FFF8F7FBFFEDEDEFFFE2E2E5FFD1CFD4FFC2BFC4FFC1BBC1FFA79F
                    A5FF484A4BFF484A4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFF484A
                    4BFFFFFFFFFFFFFFFFFFFFFFFFFFF0EFF3FFE5E2E6FFCBC5CBFF484A4BFF484A
                    4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF004C4E4FFF484A4BFF484A4BFF484A4BFF484A4BFF484A4BFFFF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
                  TabOrder = 2
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnConsultaLoteClick
                end
                object btnConsultarPorNumero: TcxButton
                  Left = 2
                  Top = 62
                  Width = 164
                  Height = 30
                  Align = alTop
                  Caption = 'Consultar por N'#250'mero'
                  LookAndFeel.NativeStyle = True
                  OptionsImage.Glyph.SourceDPI = 96
                  OptionsImage.Glyph.Data = {
                    424D360900000000000036000000280000001800000018000000010020000000
                    000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00706C7DFF455159FF75706DFFFF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00877078FF175EA5FF1A5DA7FF7F8489FFFF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00484A4BFF484A4BFF484A4BFF484A4BFFFF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00897278FF175A97FF1074F0FF35AAFFFF4490C7FFFF00FF00FF00FF00FF00
                    FF00FF00FF00484A4BFF555558FF7D797EFF4D4F4FFF818281FF484A4BFF484A
                    4BFF484A4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008A73
                    76FF185A99FF1073EBFF389FFFFF40ABFCFF3A8EE5FFFF00FF00FF00FF00FF00
                    FF00484A4BFF6B696CFF575759FF838284FF4D4F4FFF928390FF8B788AFF8683
                    81FF797A75FF484A4BFF484A4BFF484A4BFFFF00FF00FF00FF008F7376FF1F5D
                    97FF1073E9FF359EFFFF40ABFCFF358AE7FFFF00FF00FF00FF00FF00FF00484A
                    4BFF8B888CFFA4A0A4FF4F5052FF8E898FFF4C4E4EFF58905AFF418946FF606B
                    76FF6C6680FF898A8AFF828180FF484A4BFFFF00FF007D5F66FF3B6082FF0C67
                    D3FF2B93FEFF41AFFFFF3590EEFFFF00FF00FF00FF00FF00FF00484A4BFF8F8B
                    90FFD1CAD1FF928F93FF505253FF938E95FF4C4E4FFF459649FFAA7974FF9E6E
                    67FFA0746BFF9F7369FF976960FF804A44FFFF00FF00355675FF105DB6FF2F9C
                    FFFF3CA7FCFF2D8CF2FFFF00FF00FF00FF00FF00FF00484A4BFF8F8B90FFD1CA
                    D1FFBCB6BCFF928F93FF515354FF959396FF5B4E4EFF916662FFB18679FFD9C1
                    A7FFF2E7C2FFFBF4D0FFE3D3B6FFB5907DFF87534DFF87534DFF7593AFFF3798
                    E0FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFD5CED5FFBCB6
                    BCFFBDB7BDFF929093FF525455FF968C8EFF8A5F5CFFC9ACA4FFFFFFE6FFFFFF
                    D3FFFFFFD0FFFFFFD3FFFFFFD9FFFFFFD3FFE2C79CFFB28177FF87534DFFFF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFC9C2C9FFBDB7
                    BDFFBDB7BDFF929093FF525455FF8B6B68FFB18E84FFFEFEFEFFFFFFE6FFFFFF
                    C5FFFFFFCCFFFFFFCEFFFFFFCEFFFCEDB6FFFFEDABFFE3BD95FF87534DFFFF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFCEC7CCFFBFB8
                    C0FFBDB7BDFF928F93FF535556FF90635CFFDDCCB4FFFFFFEBFFFFFFD4FFFFFF
                    CCFFFFFFCEFFFFFFCEFFFFFFD0FFF7E3AFFFF4C789FFFEE2A4FFAA7A6DFF864A
                    43FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFD0CBD0FFC2BC
                    C2FFC0B8C0FF918F93FF545657FF96685EFFF2EDCEFFFFFFCEFFFFFFCCFFFFFF
                    CEFFFFFFCEFFFFFFD0FFFFFFD0FFF6DDA5FFEBAF74FFFFDD9DFFCEA58CFF844F
                    4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFD4CFD5FFC5BF
                    C5FFC2BCC2FF939096FF545657FF93665CFFFEFCDDFFFFFFCCFFFFFFCEFFFFFF
                    CEFFFFFFCEFFFFFFD4FFFCF3C1FFEFC086FFEAA365FFFFDE9AFFDCB898FF824E
                    49FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFD9D5D9FFC9C4
                    CAFFC6C0C6FF969298FF545758FF95675CFFF2EDCEFFFFFFD0FFFFFFD0FFFFFF
                    D0FFFFFFD4FFFEF7C5FFF4D199FFE9AB6BFFEDAF6DFFFFEBA7FFCBA48AFF834F
                    4AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFE1DAE0FFCFC9
                    CEFFC7C0C6FF979699FF555758FF8F635CFFDAC7A7FFFFFFD3FFFCFAC9FFFEFA
                    C9FFF8EBB6FFF3CF93FFF0BF80FFF0C997FFFCEDB6FFFEEEB2FFA9776AFF814C
                    47FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFE7E2E6FFD4CF
                    D3FFE0DAE0FF989598FF555758FF967877FFA77E6DFFFFFFC5FFFCE2A7FFF0C4
                    8BFFEBB076FFEAAB6CFFF4CE98FFFEF4E5FFFFFFFAFFD3B29AFF87534DFFFF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFEFEDEFFFEBE9
                    EBFFC6C5C7FFA09DA1FF555758FFA09EA0FF76504DFFBD957EFFFEF2B2FFFFE1
                    9CFFF8CB88FFFBD590FFFFFCC7FFFFFFFEFFD5BFBDFF8E5C58FF87534DFFFF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFEFEDEFFFB2B1
                    B4FF9C999CFF9F9EA1FF525455FFEDEBEDFF726D6DFF795653FFA57469FFD0A7
                    8CFFEACCA0FFEFD7A7FFCFAF90FFA0766CFF82504DFF87534DFFFF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFEDEBEDFF8181
                    82FFD5D1D4FFCFCFD0FF606364FF707272FF78797AFF8A8C8BFF9E8B8AFF8753
                    4DFF815752FF7D504BFF754D49FF87534DFFFF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFFBFBFCFFCCCC
                    CCFFFEFEFEFFE5E2E6FFBAB8BCFF989598FF888689FF78797BFF727373FF6669
                    68FF656869FF969899FF969898FF484A4BFFFF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFFFFFFFFFFBFB
                    FCFFEEEEF2FFEEEEF2FFE7E6E9FFD9D5D9FFC4C0C4FFACAAACFF979197FF8883
                    88FF968E92FF888183FF484A4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFFFFFFFFFFFFFF
                    FFFFF6F6F8FFF8F7FBFFEDEDEFFFE2E2E5FFD1CFD4FFC2BFC4FFC1BBC1FFA79F
                    A5FF484A4BFF484A4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00484A4BFF484A
                    4BFFFFFFFFFFFFFFFFFFFFFFFFFFF0EFF3FFE5E2E6FFCBC5CBFF484A4BFF484A
                    4BFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF004C4E4FFF484A4BFF484A4BFF484A4BFF484A4BFF484A4BFFFF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                    FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
                  TabOrder = 3
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnConsultarPorNumeroClick
                end
              end
            end
          end
          object tsCancelarNFe: TTabSheet
            Caption = 'Cancelar NFS-e'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ImageIndex = 2
            ParentFont = False
            object pnlCancelarNFe: TPanel
              Left = 0
              Top = 0
              Width = 974
              Height = 457
              Align = alClient
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlEmissaoNFe'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentBackground = False
              ParentFont = False
              ShowCaption = False
              TabOrder = 0
              ExplicitWidth = 976
              ExplicitHeight = 402
              object pnlControlesCancelarNFe: TPanel
                Left = 2
                Top = 2
                Width = 199
                Height = 453
                Align = alLeft
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlControlesConsultarNFe'
                ShowCaption = False
                TabOrder = 0
                ExplicitHeight = 398
                object btnCancelarNFe: TBitBtn
                  Left = 2
                  Top = 2
                  Width = 195
                  Height = 30
                  Align = alTop
                  Caption = 'Cancelar NFS-e '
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
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E
                    00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FF00006E0019EB0008C900006EFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FF00006E0001D90004E100006EFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A59696966B6B6BFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B9696969999996B6B6BFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0019EB0019EB0019EB00
                    07C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0001D60008EA
                    0008EA0006EA00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9
                    A9A9A9A9A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B
                    6B6B9696969999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FF00006E0014D90021EB0019EB0019EB0008C900006EFF00FFFF00FFFF00
                    FFFF00FF00006E0001D60008EA0006EA0008EA0007C900006EFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A99696966B6B6B
                    FF00FFFF00FFFF00FFFF00FF6B6B6B969696999999A5A5A59999999696966B6B
                    6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0014D60019EB00
                    19EB0019EB0008C900006EFF00FFFF00FF00006E0004E10008EA0008EA0008EA
                    0007C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                    6BA5A5A5A9A9A9A9A9A9A9A9A99999996B6B6BFF00FFFF00FF6B6B6B99999999
                    9999A5A5A59999999696966B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FF00006E0014D60021EB0019EB0019EB0014D600006E0000
                    6E0004E10006EA0006EA0008EA0007C900006EFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9
                    9999996B6B6B6B6B6B999999999999A5A5A59999999696966B6B6BFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00
                    14D60021EB0019EB0019EB0014D90006EA0008EA0006EA0008EA0001D900006E
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9A5A5A5999999A5A5A599999999
                    99999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FF00006E001AD60021EB0019EB0012EB0008
                    EA0008EA0008EA0001D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1
                    A9A9A9A5A5A5A5A5A5999999A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FF00006E0019DE0019EB0012EB0019EB0012EB000ED600006EFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A5A5A5A5A5A5A5A5A59999996B
                    6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0020E70021EB0019EB0019
                    EB0019EB0014D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9
                    A9A9A9A9A9A9A9A9A9A5A5A5A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00
                    006E032AE70129EB0021EB0021EB0021EB0019EB0021EB0014D600006EFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FF6B6B6BB1B1B1B1B1B1B1B1B1A9A9A9A9A9A9A9A9A9A9A9A9A5
                    A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FF00006E0428DC0931EB0129EB0129EB0019DE001A
                    D60129EB0021EB0021EB0014D600006EFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9B9B9B9B1B1B1
                    B1B1B1A9A9A9A9A9A9B1B1B1A9A9A9A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E092FE009
                    31EB0931EB0E39EB0121D700006E00006E001AD60129EB0021EB0021EB0014D6
                    00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A9A9A96B6B6B6B6B6BA5A5A5B1B1B1B1
                    B1B1A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FF00006E0E36E0123EEB123EEB0E39EB0220CC00006EFF00FFFF00
                    FF00006E0015CC0129EB0021EB0021EB001AD600006EFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A5A5A5
                    6B6B6BFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A9A9A9A5A5A56B6B6BFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E143FE61543EB123EEB12
                    3EEB0220CC00006EFF00FFFF00FFFF00FFFF00FF00006E0015CC0129EB0129EB
                    0021EB0019DE00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB9B9
                    B9C0C0C0B9B9B9C0C0C0A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FF6B6B6B99
                    9999B1B1B1B1B1B1A9A9A9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FF00006E1846EA1846EA1846EA0220CC00006EFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FF00006E0015CC0129EB0129EB0019DE00006EFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FF6B6B6BC0C0C0C0C0C0C0C0C0A5A5A56B6B6BFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A5A5A56B6B
                    6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E1842E20A28C900
                    006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0018CD
                    0121D700006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                    6BB9B9B9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FF6B6B6BA5A5A5A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00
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
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                  NumGlyphs = 2
                  ParentFont = False
                  TabOrder = 0
                  OnClick = btnCancelarNFeClick
                end
                object btnCancelarNFePadraoNacional: TBitBtn
                  Left = 2
                  Top = 32
                  Width = 195
                  Height = 30
                  Align = alTop
                  Caption = 'Cancelar NF-e - Nacional'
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
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E
                    00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FF00006E0019EB0008C900006EFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FF00006E0001D90004E100006EFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A59696966B6B6BFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B9696969999996B6B6BFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0019EB0019EB0019EB00
                    07C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0001D60008EA
                    0008EA0006EA00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9
                    A9A9A9A9A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B
                    6B6B9696969999999999999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FF00006E0014D90021EB0019EB0019EB0008C900006EFF00FFFF00FFFF00
                    FFFF00FF00006E0001D60008EA0006EA0008EA0007C900006EFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A99696966B6B6B
                    FF00FFFF00FFFF00FFFF00FF6B6B6B969696999999A5A5A59999999696966B6B
                    6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0014D60019EB00
                    19EB0019EB0008C900006EFF00FFFF00FF00006E0004E10008EA0008EA0008EA
                    0007C900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                    6BA5A5A5A9A9A9A9A9A9A9A9A99999996B6B6BFF00FFFF00FF6B6B6B99999999
                    9999A5A5A59999999696966B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FF00006E0014D60021EB0019EB0019EB0014D600006E0000
                    6E0004E10006EA0006EA0008EA0007C900006EFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9
                    9999996B6B6B6B6B6B999999999999A5A5A59999999696966B6B6BFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E00
                    14D60021EB0019EB0019EB0014D90006EA0008EA0006EA0008EA0001D900006E
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FF6B6B6BA5A5A5A9A9A9A9A9A9A9A9A9A5A5A5999999A5A5A599999999
                    99999999996B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FF00006E001AD60021EB0019EB0012EB0008
                    EA0008EA0008EA0001D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1
                    A9A9A9A5A5A5A5A5A5999999A5A5A59999996B6B6BFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FF00006E0019DE0019EB0012EB0019EB0012EB000ED600006EFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FF6B6B6BA5A5A5A9A9A9A5A5A5A5A5A5A5A5A59999996B
                    6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0020E70021EB0019EB0019
                    EB0019EB0014D900006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9
                    A9A9A9A9A9A9A9A9A9A5A5A5A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00
                    006E032AE70129EB0021EB0021EB0021EB0019EB0021EB0014D600006EFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FF6B6B6BB1B1B1B1B1B1B1B1B1A9A9A9A9A9A9A9A9A9A9A9A9A5
                    A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FF00006E0428DC0931EB0129EB0129EB0019DE001A
                    D60129EB0021EB0021EB0014D600006EFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA9A9A9B9B9B9B1B1B1
                    B1B1B1A9A9A9A9A9A9B1B1B1A9A9A9A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E092FE009
                    31EB0931EB0E39EB0121D700006E00006E001AD60129EB0021EB0021EB0014D6
                    00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A9A9A96B6B6B6B6B6BA5A5A5B1B1B1B1
                    B1B1A9A9A9A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FF00006E0E36E0123EEB123EEB0E39EB0220CC00006EFF00FFFF00
                    FF00006E0015CC0129EB0021EB0021EB001AD600006EFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB1B1B1B9B9B9B9B9B9B9B9B9A5A5A5
                    6B6B6BFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A9A9A9A5A5A56B6B6BFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E143FE61543EB123EEB12
                    3EEB0220CC00006EFF00FFFF00FFFF00FFFF00FF00006E0015CC0129EB0129EB
                    0021EB0019DE00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BB9B9
                    B9C0C0C0B9B9B9C0C0C0A5A5A56B6B6BFF00FFFF00FFFF00FFFF00FF6B6B6B99
                    9999B1B1B1B1B1B1A9A9A9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FF00006E1846EA1846EA1846EA0220CC00006EFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FF00006E0015CC0129EB0129EB0019DE00006EFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FF6B6B6BC0C0C0C0C0C0C0C0C0A5A5A56B6B6BFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FF6B6B6BA5A5A5B1B1B1B1B1B1A5A5A56B6B
                    6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E1842E20A28C900
                    006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0018CD
                    0121D700006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B
                    6BB9B9B9A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FF6B6B6BA5A5A5A9A9A96B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B6B6B6BFF00FFFF00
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
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                    FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                    FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                    00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                  NumGlyphs = 2
                  ParentFont = False
                  TabOrder = 1
                  OnClick = btnCancelarNFePadraoNacionalClick
                end
              end
              object pnlCancelamento: TPanel
                Left = 201
                Top = 2
                Width = 771
                Height = 453
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlCancelamento'
                ShowCaption = False
                TabOrder = 1
                ExplicitWidth = 773
                ExplicitHeight = 398
                object grpMoticoCancelamento: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 5
                  Width = 761
                  Height = 146
                  Align = alTop
                  Caption = '| Motivo do Cancelamento |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Padding.Left = 3
                  Padding.Right = 3
                  Padding.Bottom = 3
                  ParentFont = False
                  TabOrder = 0
                  ExplicitWidth = 763
                  object lblAvisoMotivo: TLabel
                    Left = 5
                    Top = 128
                    Width = 751
                    Height = 13
                    Align = alBottom
                    Alignment = taCenter
                    Caption = 'M'#237'nimo de 15 e max'#237'mo de 255 caracteres'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ExplicitWidth = 200
                  end
                  object Label46: TLabel
                    Left = 9
                    Top = 17
                    Width = 119
                    Height = 13
                    Caption = 'C'#243'digo do Cancelamento'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label48: TLabel
                    Left = 9
                    Top = 59
                    Width = 132
                    Height = 13
                    Caption = 'Descri'#231#227'o do Cancelamento'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object mmoMotivoCancelamento: TcxMemo
                    Left = 5
                    Top = 76
                    Align = alBottom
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
                    ExplicitWidth = 743
                    Height = 52
                    Width = 751
                  end
                  object dbcbbNFSE_COD_CANCELAMENTO: TJvDBComboBox
                    Left = 9
                    Top = 32
                    Width = 706
                    Height = 22
                    Style = csOwnerDrawFixed
                    DataField = 'NFSE_COD_CANCELAMENTO'
                    DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_NFSE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Items.Strings = (
                      ''
                      '1 - ERRO DE EMISS'#195'O'
                      '2 - SERVI'#199'O N'#195'O CONCLU'#205'DO'
                      '3 - RPS CANCELADO NA EMISS'#195'O'
                      '')
                    ParentFont = False
                    TabOrder = 1
                    UpdateFieldImmediatelly = True
                    Values.Strings = (
                      '0'
                      '1'
                      '2'
                      '3')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                end
                object pnlCanc: TPanel
                  AlignWithMargins = True
                  Left = 5
                  Top = 157
                  Width = 761
                  Height = 51
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlCanc'
                  ShowCaption = False
                  TabOrder = 1
                  ExplicitWidth = 763
                  object Label76: TLabel
                    Left = 11
                    Top = 5
                    Width = 129
                    Height = 13
                    Caption = 'Data e Hora Cancelamento'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label77: TLabel
                    Left = 188
                    Top = 5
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
                  object Label85: TLabel
                    Left = 253
                    Top = 5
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
                  object dbedtNFSE_DATA_HORA_CANC: TcxDBTextEdit
                    Left = 11
                    Top = 21
                    DataBinding.DataField = 'NFSE_DATA_HORA_CANC'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_NFSE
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
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 0
                    Width = 171
                  end
                  object dbedtNFSE_USUARIO_CANCEL: TcxDBTextEdit
                    Left = 188
                    Top = 21
                    DataBinding.DataField = 'NFSE_USUARIO_CANCEL'
                    DataBinding.DataSource = DMNotaFiscalServico.dsTB_NOTA_SERVICO_NFSE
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
                    StyleDisabled.TextColor = clBlack
                    TabOrder = 1
                    Width = 60
                  end
                  object edtNomeUsuarioCancel: TcxTextEdit
                    Left = 253
                    Top = 21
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
                    StyleDisabled.TextStyle = [fsBold]
                    TabOrder = 2
                    Height = 21
                    Width = 291
                  end
                end
              end
            end
          end
          object tsXMLNFe: TTabSheet
            Caption = 'XML NFS-e'
            ImageIndex = 4
            object wbXML: TWebBrowser
              Left = 0
              Top = 0
              Width = 966
              Height = 429
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 0
              Align = alClient
              TabOrder = 0
              ExplicitWidth = 976
              ExplicitHeight = 425
              ControlData = {
                4C000000D7630000572C00000000000000000000000000000000000000000000
                000000004C000000000000000000000001000000E0D057007335CF11AE690800
                2B2E126208000000000000004C0000000114020000000000C000000000000046
                8000000000000000000000000000000000000000000000000000000000000000
                00000000000000000100000000000000000000000000000000000000}
            end
          end
          object tsXMLRPS: TTabSheet
            Caption = 'XML RPS'
            ImageIndex = 5
            object wbRPS: TWebBrowser
              Left = 0
              Top = 0
              Width = 966
              Height = 429
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 0
              Align = alClient
              TabOrder = 0
              ExplicitWidth = 976
              ExplicitHeight = 425
              ControlData = {
                4C000000D7630000572C00000000000000000000000000000000000000000000
                000000004C000000000000000000000001000000E0D057007335CF11AE690800
                2B2E126208000000000000004C0000000114020000000000C000000000000046
                8000000000000000000000000000000000000000000000000000000000000000
                00000000000000000100000000000000000000000000000000000000}
            end
          end
          object tsLog: TTabSheet
            Caption = 'Log'
            ImageIndex = 5
            object memoLog: TMemo
              Left = 0
              Top = 0
              Width = 966
              Height = 429
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Lucida Console'
              Font.Style = []
              ParentFont = False
              ScrollBars = ssVertical
              TabOrder = 0
              ExplicitWidth = 976
              ExplicitHeight = 402
            end
          end
        end
        object pnlNFeCabecalho: TPanel
          Tag = 50
          Left = 2
          Top = 2
          Width = 982
          Height = 32
          Align = alTop
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'NFSe - Nota Fiscal de Servi'#231'o Eletr'#244'nica'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          ExplicitWidth = 984
          object btnConfNFe: TBitBtn
            Left = 942
            Top = 2
            Width = 30
            Height = 28
            Hint = 'Configura'#231#245'es NF-e'
            Align = alRight
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Glyph.Data = {
              56050000424D5605000000000000160300002800000018000000180000000100
              08000000000040020000120B0000120B0000B8000000B8000000FF00FF00E3C2
              C600B68E8A0092695900E9DCD400735E4C00958A7800726B4B00C6C0A4004D5C
              35002D461600234612003E6A3000124508004E87420096B79000094102004F8B
              49000546020007490300024300000084000000830000007D0000007500000074
              000000520000005100000049000000480000004400000040000000350000018E
              0100176B1600018B030001830400035404000F5F100003930900039009000B95
              1100086C0D0006990F00079812000C7413000A9F19000D97180001680D00028A
              12000CA01C000A6B1400117B1C000EA323000FA924000D911F00017513000167
              12000A741C000D8F230011B12C000AA1250011B12D0011B02D0011A92C000B6A
              1C0013B02F00159D2D0018A432001CAF3B0017B43A001CBB41000256170030E3
              5F00076520000B9630001EC14A002ED55B0037DC650047FE7B001ACC510020C7
              520024C9550026CE5A0028D15C0035E76B0034E0670037E56B003AEA6F003FF2
              760041F4750046FF7F0014B2460023D15B002BD763002DD5620030DE680030DD
              690035E76F003CF0760041FB7E0041F4790043F87E0045FB7E0047FE81001C9E
              4A0032DC6C0047FF86004DFF8A0051FF930002532200047E3500035323001FC0
              5F002BCF6A002ACB6E0032CA750027BB6C0036BA74000968370034CC7E000F6D
              430022AA6F0040D493000F8F6300179D720044C1990021A17F0054CCB500CAFB
              FF00D8FBFF0066B0BA00A7E5F00096EDFE0095EAFB00B7F0FB00CAF6FF0011D0
              FF002ED7FF0036D7FC004EDEFF004CBDD80070E2FF00A4EDFE00C5F4FF000FCE
              FF0013C9FC0019B1DA0065D7F70064CEEB0095DEF200C0F0FE000CC0FB0049C9
              F20048C6EF005BD3F7000AB2EB0036AAD1003CB7E3000BB7F8000FB4F4000FAC
              E9001C9ED30023A3D80030B0E6001195CF0016A1E0001DA1DA0026A9E200CFF0
              FF000FA1E9001598DA0018A0E60020A4E90032B4F60013A1ED00004B8200004A
              810000477B0000467A000045790000427300FFFFFF0000000000000000000000
              1C1C00000000000000000000000000000000000000001C1C1A1C1C1C00000000
              0000000000000000000000001C1C1815151C24181C1C1C000000000000000000
              000000001C242321211C23161719301CB000000000000000000000001C272827
              271C316F481B38B1AEB2200000000000000000001C2C2C2B2B1C7DB1B5706EB2
              ADB1391DB0B00000000000001C322E2E2E1C7FB08BB3B3A1A6A2B0B094B00000
              000000001C363536361C3DB29A8A919FAAACA89E9DB00000000000001C42403F
              3F1C4B79B28C93B2B1B0ABA8B0000000000000001C46463C6983B1B2869BB32A
              293BB0ACA3B0B000000000001C4C473E76B082888795B433372FB1AFA7A499B0
              000000001C514C4C4C1CB0B0878FB34A4177B2A0A5B0B000000000001C535253
              531C507AB08196B3B4B39298B0000000000000001C5E545E531C78B09797888F
              8E8C8A919CB00000000000001C605F61611C80B097B0B084858DB0B089B00000
              000000001C555662611C7BB0B07175B090B05C7CB0B00000000000001C635763
              631C6473724974B0A9B05D1C00000000000000001C66656B6B1C6D4F5A586A7E
              B078551C00000000000000001C665647341C454D5A6866586157591C00000000
              000000001C66260C0F0F11223A434D595B66671C0000000000000000101F0505
              0201B604080E222D444E6C1C000000000000000000001012100B090601040803
              0A251C1C00000000000000000000000000001E100D0907100000000000000000
              0000000000000000000000000010141300000000000000000000}
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnClick = btnConfNFeClick
            ExplicitLeft = 952
          end
        end
      end
    end
    object tsAuditoria: TTabSheet
      Caption = 'Auditoria'
      ImageIndex = 75
      ExplicitWidth = 0
      ExplicitHeight = 0
      object pnlAuditoria: TPanel
        Left = 0
        Top = 0
        Width = 986
        Height = 574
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
        ExplicitWidth = 988
        ExplicitHeight = 519
        object pnlLegenda: TPanel
          Left = 2
          Top = 516
          Width = 982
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
          ExplicitTop = 461
          ExplicitWidth = 984
          object grpLegenda: TGroupBox
            Left = 5
            Top = 2
            Width = 964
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
            ExplicitWidth = 974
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
        object pgcAuditoria: TPageControl
          Left = 2
          Top = 2
          Width = 982
          Height = 514
          ActivePage = tsAgrupada
          Align = alClient
          TabOrder = 1
          ExplicitWidth = 984
          ExplicitHeight = 459
          object tsAgrupada: TTabSheet
            Caption = 'Agrupada'
            ImageIndex = 1
            object Panel7: TPanel
              Left = 0
              Top = 0
              Width = 966
              Height = 458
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
              ExplicitWidth = 976
              ExplicitHeight = 431
              object cxGrid1: TcxGrid
                Left = 2
                Top = 2
                Width = 962
                Height = 454
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                ExplicitWidth = 972
                ExplicitHeight = 427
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
                  FindPanel.ShowClearButton = False
                  ScrollbarAnnotations.CustomAnnotations = <>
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
                    DataBinding.IsNullValueType = True
                    Width = 200
                  end
                  object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn
                    DataBinding.FieldName = 'AUDI_VALOR_ANTIGO'
                    DataBinding.IsNullValueType = True
                    Width = 235
                  end
                  object cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'AUDI_VALOR_NOVO'
                    DataBinding.IsNullValueType = True
                    Width = 235
                  end
                end
                object cxGridLevel3: TcxGridLevel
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
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 56
    Top = 680
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 32
    Top = 672
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 680
    PixelsPerInch = 96
  end
end
