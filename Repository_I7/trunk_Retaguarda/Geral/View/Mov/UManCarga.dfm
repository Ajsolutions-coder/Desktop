inherited frmManCarga: TfrmManCarga
  Align = alClient
  AutoSize = True
  Caption = 'Manuten'#231#227'o de Carga'
  ClientHeight = 650
  ClientWidth = 1237
  OnClose = FormClose
  ExplicitWidth = 1253
  ExplicitHeight = 689
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 610
    Width = 1237
    Height = 40
    ExplicitTop = 611
    ExplicitWidth = 1241
    ExplicitHeight = 40
    inherited btnCancelar: TcxButton
      AlignWithMargins = True
      Left = 986
      Top = 5
      LookAndFeel.SkinName = ''
      ExplicitLeft = 986
      ExplicitTop = 5
    end
    inherited btnConfirmar: TcxButton
      AlignWithMargins = True
      Left = 1114
      Top = 5
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1114
      ExplicitTop = 5
    end
    inherited btnFechar: TcxButton
      AlignWithMargins = True
      Left = 858
      Top = 5
      LookAndFeel.SkinName = ''
      ExplicitLeft = 858
      ExplicitTop = 5
    end
  end
  inherited pnlDados: TPanel
    Width = 1237
    Height = 610
    ExplicitWidth = 1241
    ExplicitHeight = 611
    inherited pgcManutencao: TPageControl
      Width = 1237
      Height = 607
      ParentFont = False
      OnChange = pgcManutencaoChange
      ExplicitWidth = 1237
      ExplicitHeight = 607
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1229
        ExplicitHeight = 579
        inherited pnlDadosPrincipais: TPanel
          Width = 1229
          Height = 579
          ParentFont = False
          ExplicitWidth = 1229
          ExplicitHeight = 579
          object grpCabecalho: TGroupBox
            Left = 2
            Top = 2
            Width = 1225
            Height = 110
            Align = alTop
            Caption = '| Cabe'#231'alho |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            DesignSize = (
              1221
              110)
            object lbl1: TLabel
              Left = 239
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
            object lbl2: TLabel
              Left = 110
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
            object lbl10: TLabel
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
            object lbl5: TLabel
              Left = 350
              Top = 20
              Width = 88
              Height = 13
              Caption = 'Data Faturamento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 461
              Top = 20
              Width = 52
              Height = 13
              Caption = 'Data Sa'#237'da'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 149
              Top = 62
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
            object btnIncluirTransportador: TSpeedButton
              Left = 92
              Top = 78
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
              OnClick = btnIncluirTransportadorClick
            end
            object btnAlterarTrasnsportador: TSpeedButton
              Left = 118
              Top = 78
              Width = 25
              Height = 21
              Hint = 'Editar Cliente'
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
              OnClick = btnAlterarTrasnsportadorClick
            end
            object lbl17: TLabel
              Left = 10
              Top = 62
              Width = 69
              Height = 13
              Caption = 'Transportador'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label20: TLabel
              Left = 572
              Top = 20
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
            object Label1: TLabel
              Left = 443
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
            object lbl7: TLabel
              Left = 1082
              Top = 62
              Width = 25
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Placa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 1089
            end
            object lbl8: TLabel
              Left = 1171
              Top = 62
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
              ExplicitLeft = 1178
            end
            object lbl11: TLabel
              Left = 927
              Top = 20
              Width = 44
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Ajudante'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 925
            end
            object Label5: TLabel
              Left = 710
              Top = 63
              Width = 97
              Height = 13
              Caption = 'Descri'#231#227'o do Ve'#237'culo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnIncluirVeiculo: TSpeedButton
              Left = 654
              Top = 78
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
              OnClick = btnIncluirVeiculoClick
            end
            object btnAlterarVeiculo: TSpeedButton
              Left = 680
              Top = 78
              Width = 25
              Height = 21
              Hint = 'Editar Cliente'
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
              OnClick = btnAlterarVeiculoClick
            end
            object Label6: TLabel
              Left = 572
              Top = 63
              Width = 33
              Height = 13
              Caption = 'Ve'#237'culo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 683
              Top = 20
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
            object Label8: TLabel
              Left = 994
              Top = 62
              Width = 34
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'RNTRC'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 992
            end
            object Label9: TLabel
              Left = 1082
              Top = 20
              Width = 52
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Tipo Carga'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 1090
            end
            object dbedtCARG_DT_EMISSAO: TJvDBDateEdit
              Left = 239
              Top = 36
              Width = 105
              Height = 21
              DataField = 'CARG_DT_EMISSAO'
              DataSource = DMCarga.dsTB_CARGA
              CheckOnExit = True
              DefaultToday = True
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 2
              DisabledTextColor = clWindowText
            end
            object dbcbbPDC_STATUS: TJvDBComboBox
              Left = 110
              Top = 36
              Width = 123
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CARG_STATUS'
              DataSource = DMCarga.dsTB_CARGA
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
                'PARC.FATURADA'
                'CANCELADO'
                'ENTREGUE'
                'CONFERIDA')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'P'
                'F'
                'E'
                'C'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPDC_ID: TcxDBTextEdit
              Left = 10
              Top = 36
              DataBinding.DataField = 'CARG_ID'
              DataBinding.DataSource = DMCarga.dsTB_CARGA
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
              Width = 94
            end
            object dbedtCARG_DT_FATURAMENTO: TJvDBDateEdit
              Left = 350
              Top = 35
              Width = 105
              Height = 21
              DataField = 'CARG_DT_FATURAMENTO'
              DataSource = DMCarga.dsTB_CARGA
              CheckOnExit = True
              Enabled = False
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
            object dbedtCARG_DT_SAIDA: TJvDBDateEdit
              Left = 461
              Top = 36
              Width = 105
              Height = 21
              DataField = 'CARG_DT_SAIDA'
              DataSource = DMCarga.dsTB_CARGA
              CheckOnExit = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 4
              DisabledTextColor = clWindowText
            end
            object dbedtCARG_TRANSPORTADOR: TJvDBComboEdit
              Left = 10
              Top = 78
              Width = 81
              Height = 21
              DataField = 'CARG_TRANSPORTADOR'
              DataSource = DMCarga.dsTB_CARGA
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
              TabOrder = 9
              OnButtonClick = dbedtCARG_TRANSPORTADORButtonClick
              OnExit = dbedtCARG_TRANSPORTADORExit
              OnKeyDown = dbedtCARG_TRANSPORTADORKeyDown
            end
            object edtFor_Nome_RazaoSocial: TcxTextEdit
              Left = 149
              Top = 78
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 10
              Width = 288
            end
            object dbtmdtCARG_HORA_SAIDA: TcxDBTimeEdit
              Left = 572
              Top = 36
              DataBinding.DataField = 'CARG_HORA_SAIDA'
              DataBinding.DataSource = DMCarga.dsTB_CARGA
              ParentFont = False
              Properties.TimeFormat = tfHourMin
              Properties.ValidateOnEnter = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 105
            end
            object dbedtCARG_AJUDANTE: TcxDBTextEdit
              Left = 927
              Top = 36
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'CARG_AJUDANTE'
              DataBinding.DataSource = DMCarga.dsTB_CARGA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 7
              ExplicitLeft = 935
              Width = 149
            end
            object dbcbbCARG_TIPO_FRETE: TJvDBComboBox
              Left = 443
              Top = 78
              Width = 123
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CARG_TIPO_FRETE'
              DataSource = DMCarga.dsTB_CARGA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'EMITENTE'
                'DESTINAT'#193'RIO'
                'TERCEIROS'
                'SEM FRETE')
              ParentFont = False
              TabOrder = 11
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '0'
                '1'
                '2'
                '9')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtCARG_PLACA: TcxDBTextEdit
              Left = 1082
              Top = 78
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'CARG_PLACA'
              DataBinding.DataSource = DMCarga.dsTB_CARGA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 15
              ExplicitLeft = 1090
              Width = 82
            end
            object dbedtCARG_UF: TcxDBTextEdit
              Left = 1171
              Top = 78
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'CARG_UF'
              DataBinding.DataSource = DMCarga.dsTB_CARGA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 16
              ExplicitLeft = 1179
              Width = 34
            end
            object dbedtCARG_VEICULO: TJvDBComboEdit
              Left = 572
              Top = 78
              Width = 81
              Height = 21
              DataField = 'CARG_VEICULO'
              DataSource = DMCarga.dsTB_CARGA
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
              TabOrder = 12
              OnButtonClick = dbedtCARG_VEICULOButtonClick
              OnExit = dbedtCARG_VEICULOExit
              OnKeyDown = dbedtCARG_VEICULOKeyDown
            end
            object edtDescricaoVeiculo: TcxTextEdit
              Left = 710
              Top = 78
              Anchors = [akLeft, akTop, akRight]
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 13
              ExplicitWidth = 286
              Width = 278
            end
            object dbedtCARG_DESCRICAO: TcxDBTextEdit
              Left = 683
              Top = 36
              Anchors = [akLeft, akTop, akRight]
              DataBinding.DataField = 'CARG_DESCRICAO'
              DataBinding.DataSource = DMCarga.dsTB_CARGA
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
              ExplicitWidth = 246
              Width = 238
            end
            object dbedtCARG_RNTRC: TcxDBTextEdit
              Left = 994
              Top = 78
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'CARG_RNTRC'
              DataBinding.DataSource = DMCarga.dsTB_CARGA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 14
              ExplicitLeft = 1002
              Width = 82
            end
            object dbcbbCARG_TIPO: TJvDBComboBox
              Left = 1082
              Top = 36
              Width = 123
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'CARG_TIPO'
              DataSource = DMCarga.dsTB_CARGA
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Anchors = [akTop, akRight]
              ItemHeight = 15
              Items.Strings = (
                'PEDIDOS'
                'PRODUTOS')
              ParentFont = False
              TabOrder = 8
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'PEDIDOS'
                'PRODUTOS')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object pgcCarga: TPageControl
            Left = 2
            Top = 112
            Width = 1221
            Height = 464
            ActivePage = tsPedidos
            Align = alClient
            TabOrder = 1
            OnChange = pgcCargaChange
            ExplicitWidth = 1225
            ExplicitHeight = 465
            object tsProdutos: TTabSheet
              Caption = 'Produtos da Carga'
              ImageIndex = 1
              object pnlProdutosCarga: TPanel
                Left = 0
                Top = 0
                Width = 1217
                Height = 437
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Padding.Left = 3
                Padding.Right = 3
                Padding.Bottom = 3
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object Panel1: TPanel
                  Left = 5
                  Top = 380
                  Width = 1207
                  Height = 52
                  Align = alBottom
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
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
                  TabOrder = 0
                  DesignSize = (
                    1203
                    52)
                  object Label10: TLabel
                    Left = 1093
                    Top = 4
                    Width = 82
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Total da Carga'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 864
                  end
                  object Label11: TLabel
                    Left = 683
                    Top = 4
                    Width = 48
                    Height = 13
                    Alignment = taCenter
                    Anchors = [akTop, akRight]
                    Caption = 'Volumes'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 687
                  end
                  object Label12: TLabel
                    Left = 885
                    Top = 4
                    Width = 61
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Peso Bruto'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 656
                  end
                  object Label13: TLabel
                    Left = 989
                    Top = 6
                    Width = 70
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Peso L'#237'quido'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 760
                  end
                  object Label14: TLabel
                    Left = 778
                    Top = 4
                    Width = 99
                    Height = 13
                    Alignment = taCenter
                    Anchors = [akTop, akRight]
                    Caption = 'Metragem C'#250'bica'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 782
                  end
                  object cxDBCurrencyEdit1: TcxDBCurrencyEdit
                    Left = 1093
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_VALOR_TOTAL'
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
                    TabOrder = 7
                    ExplicitLeft = 1097
                    Width = 107
                  end
                  object btnIncluirProduto: TBitBtn
                    Left = 126
                    Top = 11
                    Width = 116
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Incluir [F2]'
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
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0977110977110977
                      11097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770CFFFFFF0EA41B0EA5
                      1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                      FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770DFFFFFF0EA41B0EA5
                      1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                      FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF08780EFFFFFF10A61F0EA51B0EA51B097711FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF686868FFFFFF838383818181818181686868FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF08780EFFFFFF17AB2911A8
                      2111A821097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                      FFFFFF898989848484848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09771109771109771109771109
                      771109771108780EFFFFFF1DB13218AD2A18AD2A08780E097711097711097711
                      097711097711097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6868686868
                      68686868686868686868686868686868FFFFFF8F8F8F8A8A8A8A8A8A68686868
                      6868686868686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FF
                      097711FFFFFF52DD7E4CD87546D46D41CF663CCC5F36C65529BA4324B53B1FB1
                      3319AC2B1BB02F17AC2812A8210EA51C0EA51B0EA51B0EA51B097711FF00FFFF
                      00FFFF00FFFF00FF686868FFFFFFBFBFBFBABABAB5B5B5B0B0B0ACACACA6A6A6
                      9999999494949090908A8A8A8D8D8D8989898585858181818181818181818181
                      81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFF52DD7E4CD87546D46D41
                      CF663CCC5F36C65530BE4C2BBA4426B63D20B2361BB02F17AC2812A8210EA51C
                      0EA51B0EA51C0EA51C097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFBFBF
                      BFBABABAB5B5B5B0B0B0ACACACA6A6A69F9F9F9A9A9A9696969191918D8D8D89
                      8989858585818181818181818181818181686868FF00FFFF00FFFF00FFFF00FF
                      097711FFFFFF56E08551DA7C4CD67546D26D42CE663CC95E37C55631C04F2CBC
                      4827B74022B4381EB03219AC2B13A8230FA41D0EA31B0EA41B097711FF00FFFF
                      00FFFF00FFFF00FF686868FFFFFFC3C3C3BDBDBDB9B9B9B4B4B4B0B0B0AAAAAA
                      A6A6A6A0A0A09C9C9C9797979393938F8F8F8A8A8A8585858181818080808181
                      81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFF38C55833C1512EBE4AFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFF097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA6A6A6A2A2A29E9E9EFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FF
                      FF00FF09771109771109771109771109771109771108780EFFFFFF3FCC633BC9
                      5C3BC95C08780E097711097711097711097711097711097711FF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF686868686868686868686868686868686868686868
                      FFFFFFADADADAAAAAAAAAAAA6868686868686868686868686868686868686868
                      68FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF097711FFFFFF46D36E42D06842D068097711FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFB4B4B4B1B1B1B1B1B1686868FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF4DD87749D5
                      7149D571097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                      FFFFFFBABABAB7B7B7B7B7B7686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF097711FFFFFF54DD8150DB7B50DB7B097711FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC0C0C0BDBDBDBDBDBD686868FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF59E28957E1
                      855EE890097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                      FFFFFFC5C5C5C4C4C4CBCBCB686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF097711FFFFFF5AE38A5CE58C5EE890097711FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC6C6C6C8C8C8CBCBCB686868FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFF
                      FFFFFFFF097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                      FFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF097711097711097711097711FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF686868686868686868686868FF00FFFF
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
                    OnClick = btnIncluirProdutoClick
                  end
                  object btnExcluirProduto: TBitBtn
                    Left = 370
                    Top = 11
                    Width = 116
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Excluir [F10]'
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
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAA6BF0
                      B477F0BA7FF0B77BEFB276F0AD6EEEAC6DEFAF6FEEAC6DFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FF9292929999999C9C9C9B9B9B989898959595939393959595939393FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFF6CE97FAE2B1FAE2B1F8D7A3F4CA92F0BC81EFB073EFAF
                      6FF2B77AF3C086F4C58BF2BF84EFAF72EEAC6DFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9CBCBCBCBCBCBC5C5C5BCBCBC
                      B2B2B2AAAAAA9595959B9B9BA0A0A0A3A3A39F9F9F969696939393FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFAE2B1FFFCD4FEF7CEFB
                      E5B6F8D7A3F3C991F7BF86F4B175F0AD6EFFBF8BFFCC9FFFD9ADFFE2B4FBE5B6
                      F3C187EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5
                      B5DBDBDBD8D8D8CECECEC5C5C5BBBBBBB8B8B8ADADAD959595A7A7A7B0B0B0B6
                      B6B6B8B8B8B8B8B8A1A1A1939393FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFCF2C6FFFFD8FEF3C9FBE5B5F8D7A3F8CB95D0C284E2C18AF4C0
                      8F7EAD5558A54182B763E9E1B4FFF7CFFFF6CAF2BC82EEAC6DFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFBFBFBFDDDDDDD6D6D6CDCDCDC5C5C5BFBFBF
                      A5A5A5B1B1B1B0B0B09595958F8F8F9B9B9BB5B5B5C3C3C3C1C1C19E9E9E9393
                      93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFF6D09AFFFFD9FEF7CEFA
                      E5B6F7D7A4FFCE9CA4BB6F3199283C9C2D007B000079000078001F931BD3E5B4
                      FFFFE0F8DAA9EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAAAA
                      AADDDDDDD8D8D8CDCDCDC5C5C5C4C4C4B3B3B39797978888886060605F5F5F5E
                      5E5E818181B4B4B4CACACAB1B1B1939393FF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFEEAB6CEEA969F4CA92FEF2C6FCEFC2F7DAA6FFCB97BAC07B018002007B
                      00017F010481030D890B00760033A02EFBFCE0FAD4A0EEAC6DFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF939393919191A6A6A6D5D5D5D3D3D3C6C6C6C2C2C2
                      B8B8B86E6E6E6060606363636767677272725D5D5D898989C9C9C9AEAEAE9393
                      93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAB6CEEAA6BEDA667EFB476F6
                      D39EFAE2B1FFDEB0C9CE91068305007B000A8609B1DAABEBF6E9EEAC6D028103
                      99C174FEB781EEAC6DEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9393939292
                      92909090989898ACACACCBCBCBCDCDCDC0C0C07676766060606E6E6EB1B1B1CA
                      CACAA8A8A8666666858585A2A2A2939393939393FF00FFFF00FFFF00FFFF00FF
                      FF00FFEEAD6FEFAF72EEAD6FEEAA6BEEA969EFAF6FF8BD86D3CC930281030078
                      000079006DBD6AFBFEFAFFFFFF7DC5794A9A2FFAB57EEEAA6BEEAC6DFF00FFFF
                      00FFFF00FFFF00FFFF00FF949494969696949494929292919191959595A2A2A2
                      C1C1C17272725E5E5E5F5F5F9E9E9ED3D3D3D6D6D68989895252529F9F9F9292
                      92939393FF00FFFF00FFFF00FFFF00FFFF00FFF2B57AF3B780F2B67EF2B57BF2
                      B278F0B176F4AD72E3BC8745A74145A9424FAF4C67B760E7F3E2FFFFFFFFFFFF
                      B1CC95E5B174EEAA6BEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9B9B9B9E9E
                      9E9C9C9C9B9B9B9A9A9A989898989898C2C2C2A2A2A29090909393939A9A9AC6
                      C6C6D6D6D6D6D6D6989898939393929292939393FF00FFFF00FFFF00FFFF00FF
                      EEAC6DF6C08CF7C190F7C08EF6BF8BF6BD89F4BC87F7BB84E2C693FAF6EDFFFF
                      FFFFFFFFEEF4E9CAE6C5C0E2BCB1DCADC7D3A3F3B67DEEAB6CEEAC6DFF00FFFF
                      00FFFF00FFFF00FF939393A4A4A4A6A6A6A5A5A5A4A4A4A3A3A3A1A1A1A1A1A1
                      A0A0A0CDCDCDD6D6D6D6D6D6CECECEC3C3C3C1C1C1BBBBBBB7B7B79C9C9C9393
                      93939393FF00FFFF00FFFF00FFFF00FFF2B278FBCBA1FBCBA1FBC99EFAC99CFA
                      C699F8C598FFC698CBC48B62B65BFFFFFFFFFFFFA3D59E0D880C038003007B00
                      429D30FEC295F0B073F0B073FF00FFFF00FFFF00FFFF00FF9A9A9AAFAFAFAFAF
                      AFAEAEAEACACACABABABAAAAAAADADADB4B4B4A8A8A8D6D6D6D6D6D6B6B6B672
                      72726666666060608B8B8BABABAB979797979797FF00FFFF00FFFF00FFFF00FF
                      F4C08BFED8B2FCD4ADFCD3ABFCD0A9FCD0A9FCD0A9FFCEA6F7D5B221921A66BA
                      63FFFFFFFFFFFF83C67E007B00007B00379C2CFECCA4F4B57DF4B57DFF00FFFF
                      00FFFF00FFFF00FFA3A3A3B7B7B7B5B5B5B4B4B4B3B3B3B3B3B3B3B3B3B3B3B3
                      C2C2C2818181ABABABD6D6D6D6D6D6ABABAB606060606060898989B1B1B19D9D
                      9D9D9D9DFF00FFFF00FFFF00FFFF00FFFAD1A3FFE2BCFEDEB7FEDDB6FEDCB5FE
                      DAB4FED9B2FED7AFFFDEC28BBF7200790038A13462B75E1F951E017E01007B00
                      2F9927FCD5B4F8BD8AF8BD8AEEAC6DFF00FFFF00FFFF00FFAFAFAFBCBCBCB9B9
                      B9B9B9B9B8B8B8B8B8B8B7B7B7B6B6B6C6C6C6AEAEAE5F5F5F8D8D8D9F9F9F82
                      8282636363606060878787B7B7B7A4A4A4A4A4A4939393FF00FFFF00FFEFB274
                      FEE7BFFEEDC5FEEAC2FEE9C0FEE7BFFEE5BDFEE5BDFEE3BBFFE2BCFBE9CB39A0
                      31007300007600007B00007B000A8709269721F8DDBCFCC99AFCC99AEEAC6DFF
                      00FFFF00FF979797BCBCBCBFBFBFBEBEBEBDBDBDBCBCBCBCBCBCBCBCBCBBBBBB
                      BCBCBCC0C0C08C8C8C5C5C5C5D5D5D6060606060606F6F6F848484B9B9B9ADAD
                      ADADADAD939393FF00FFFF00FFF3BF84FFF7CFFFF7CFFFF6CCFFF2CAFFF2C9FF
                      F0C7FFEFC7FFEEC6FEEDC4FFEDCAE9E9C252AD48138B110986083FA436CADEB1
                      7EBF6CEEE2BAFFD7ABFFD7ABEEAC6DFF00FFFF00FFA0A0A0C3C3C3C3C3C3C2C2
                      C2C1C1C1C1C1C1C0C0C0C0C0C0C0C0C0BEBEBEC1C1C1C3C3C39696967777776E
                      6E6E8E8E8EBEBEBEA4A4A4B4B4B4B5B5B5B5B5B5939393FF00FFFF00FFF6D09A
                      FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFF8D1FFF8D0FFF8D0FFF7CFFFF6CCFFF8
                      D1FFF8DAF0F0CCEAEEC6FFF3D4FFF2D0FFF2D0FCEDC7FCE6BBFCE6BBEEAC6DFF
                      00FFFF00FFAAAAAAC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C4C4C4C4C4C4C4C4C4
                      C3C3C3C2C2C2C4C4C4CECECEC8C8C8C6C6C6CCCCCCC4C4C4C4C4C4BFBFBFBABA
                      BABABABA939393FF00FFFF00FFFAE2B1FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FF
                      FBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFED5FFFFD9FFFFDCFFFFD9FFFFD9FFFCD4
                      FFF8D0FFF7CFFEF3C9FEF3C9F2B77AFF00FFFF00FFB5B5B5C7C7C7C5C5C5C5C5
                      C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6C7C7C7C8C8C8C7
                      C7C7C7C7C7C5C5C5C4C4C4C3C3C3C0C0C0C0C0C09B9B9BFF00FFFF00FFFBEABD
                      FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFCD4FFFED5FFFFD9FFFFD9FCF2
                      C6F7D499F4C481F4C481F6D095FBE6B6FFF6CCFFFFD8FFFED5FFFED5F3C086FF
                      00FFFF00FFBBBBBBC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6
                      C7C7C7C7C7C7BFBFBFAAAAAA9F9F9F9F9F9FA8A8A8B8B8B8C2C2C2C7C7C7C6C6
                      C6C6C6C6A0A0A0FF00FFFF00FFF4CA92FEFBD3FFFFD9FFFFD8FFFED5FFFCD4FF
                      FBD3FEF7CEFBEBBBF8D9A1F3C07EEEA75CEB9D4EEB9D4EEB9D4EEBA159EFAF6F
                      F8C188FCD9A7FFF2C9FFF2C9F3C991FF00FFFF00FFA6A6A6C4C4C4C7C7C7C7C7
                      C7C6C6C6C5C5C5C5C5C5C2C2C2BABABAAEAEAE9D9D9D8B8B8B83838383838383
                      8383898989959595A3A3A3B2B2B2C1C1C1C1C1C1A5A5A5FF00FFFF00FFFF00FF
                      F0BA7FF6CE97F4CB95F4C68FF3C28AF2BD83EFB274EEA965EDA45CEDA058EDA1
                      55EDA154EDA154EDA359EEAA69F3B579F8BD86FABC84FBC48CF7BF86F8BD86FF
                      00FFFF00FFFF00FF9C9C9CA9A9A9A7A7A7A5A5A5A2A2A29F9F9F9797978F8F8F
                      8B8B8B8989898787878787878787878989899191919B9B9BA2A2A2A2A2A2A6A6
                      A6A2A2A2A2A2A2FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEDA355EEA762F0B073F8BC83
                      FAC089FAC088FABF87FABF87F8BD86FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8787878E
                      8E8E979797A1A1A1A4A4A4A4A4A4A3A3A3A3A3A3A2A2A2FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFF4B67AFAC088FAC088FAC088FAC088FAC088FAC089FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9C9C9CA4A4A4A4A4A4A4A4A4A4A4
                      A4A4A4A4A4A4A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FAC088FAC088FAC088FAC088FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFA4A4A4A4A4A4A4A4A4A4A4A4FF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 3
                    OnClick = btnExcluirProdutoClick
                  end
                  object btnVisualizarProduto: TBitBtn
                    Left = 4
                    Top = 11
                    Width = 116
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Visualizar [F4]'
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
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A41876
                      A01880AD0670A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF7373737A7A7A808080737373FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF1388BB2D8DB00D0D0E0707071C4D610D7EB1FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858C8C8C2B2B2B2525255C5C5C7D
                      7D7DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A427ACDF39CCFE56939FF2C4
                      93806A5400000029627AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF737373A1A1A1
                      B9B9B9979797D6D6D68888881E1E1E6F6F6FFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09
                      76A9158CC039CCFE39CCFE56939FFFCD99FFCD994D4134161B1E2A84B1FF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF777777888888B6B6B6B6B6B67A7A7ACCCCCCCCCCCC5E5E5E35
                      35358B8B8BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00669A1D99CC39CCFE1D99CC3BCCFE49CFFE54A4BFF2C4
                      93FFCD99AD8D6D0707075C96B4FF00FFFF00FF0052862B86B300669AFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B929292B9B9B9929292B7B7B7
                      A3A3A3898989C2C2C2CCCCCC8D8D8D1D1D1DA5A5A5FF00FFFF00FF6161618888
                      886B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0D7EB12EB9EB39CCFE3D
                      CDFE2595C673D9FF93E1FFAEE7FFAC9C86FFCD99CDA781070707518EAD00669A
                      4499C2659EB7181C1E1C35410E72A2FF00FFFF00FFFF00FFFF00FFFF00FF7D7D
                      7DAAAAAAB9B9B9BBBBBB939393D0D0D0C9C9C9D6D6D6999999E0E0E0C0C0C01D
                      1D1D9D9D9D6B6B6BA1A1A1ACACAC3939394C4C4C767676FF00FFFF00FFFF00FF
                      FF00FF158CC039CCFE42CEFE5CD4FE7EDBFF439CC6ABE2F9D0F1FFE4F7FFE8EF
                      F3A69786836A51324D5A368FBA82D2F27BDBFF5E8D999D8164030303112D3B00
                      669AFF00FFFF00FFFF00FF848484B9B9B9BEBEBECBCBCBDCDCDCA2A2A2E5E5E5
                      E7E7E7F1F1F1EDEDEDB1B1B1888888646464969696D8D8D8DBDBDB9999999797
                      971F1F1F4444446B6B6BFF00FF0670A41486B94AD0FE68D6FE89DEFFA6E5FFC0
                      EDFFBDE1F2589DC0F5FCFFF0FAFFDDF5FFBBE6F95EA8CD0D96C357C2EC51D1FE
                      3ECDFE56939FFFCD996D5A470303030C5B83FF00FF7373737F7F7FC2C2C2D1D1
                      D1E0E0E0EAEAEAF9F9F9F0F0F0AAAAAAFCFCFCFBFBFBF6F6F6ECECECB1B1B186
                      8686BFBFBFC5C5C5BCBCBC949494E8E8E86A6A6A1717176565650D78AB34A9D9
                      4EAFD993E1FFAFE8FFC8EFFFDEF5FFEFFAFFF5FCFF2F9DC42D9CC466B8D8459C
                      C40C89B70173A504ADD730B9EB39CCFE39CCFE319CBEF2C493CDA7810000001C
                      739A7A7A7AA0A0A0B1B1B1E4E4E4EEEEEEF6F6F6EEEEEEF7F7F7FCFCFC979797
                      969696B9B9B9A2A2A27F7F7F7171718B8B8BABABABB9B9B9B9B9B9909090E0E0
                      E0C5C5C514141479797900669A94DCF93A8FBAD0F1FFE5F7FFF3FBFFF3FBFFE4
                      F7FFCDF0FF90D0EC1C9CC803A0CC0392C004ADD70285B504A9D325B8E839CCFE
                      39CCFE39CCFE879386CDA781000000186D946B6B6BD7D7D77A7A7AE7E7E7F2F2
                      F2F9F9F9F9F9F9F1F1F1F3F3F3D4D4D49090908585857F7F7F8B8B8B79797989
                      8989A4A4A4B9B9B9B9B9B9B9B9B9AAAAAAC5C5C514141474747400669AD7F3FF
                      84B8D37BB1CDF0FAFFDCF4FFC4EDFFAAE6FF8EDFFF70D8FF50D1FE1DA2D40475
                      A80397C4017CAD04A4CF0A9FCD39CCFE39CCFE39CCFE39C3F255808607364A06
                      70A46B6B6BF3F3F3ABABABA4A4A4F7F7F7EDEDEDE1E1E1D4D4D4C6C6C6CECECE
                      C0C0C0969696747474818181757575878787898989B9B9B9B9B9B9B9B9B9B3B3
                      B383838343434373737300669A8BBBD3D0E7F22A81AD247FAD64B5D961B9DF64
                      D5FE48CFFE3BCCFE39CCFE39CCFE35C6F81D9DD00690BF03A0CC04A4CF17A7D6
                      35C6F81EABDE1092C50076AA005286FF00FF6B6B6BCBCBCBF1F1F18989898686
                      86B8B8B8BABABAC9C9C9BDBDBDB6B6B6B6B6B6B6B6B6B1B1B194949480808085
                      8585878787949494B4B4B49C9C9C7F7F7F646464616161FF00FFFF00FF00669A
                      00669AFF00FFFF00FF0B71A427A1D224A6D924A6D935C6F839CCFE39CCFE39CC
                      FE39CCFE35C6F824A6D9006C9E0076A5005286FF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FF7575759A9A9A9C9C9C9C9C9CB1B1B1
                      B6B6B6B6B6B6B6B6B6B6B6B6B1B1B19C9C9C6D6D6D707070616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C
                      7CAF27ACDF158CC01D99CC179FD11092C5057FB2006C9F005286FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF7B7B7BA1A1A18888889292929292928888887979796D6D6D61
                      6161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0074A7037BAE006598FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171767676
                      6A6A6AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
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
                    TabOrder = 0
                    OnClick = btnVisualizarProdutoClick
                  end
                  object dbedtCARG_VOLUMES: TcxDBCurrencyEdit
                    Left = 683
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_VOLUMES'
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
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
                    TabOrder = 4
                    ExplicitLeft = 687
                    Width = 89
                  end
                  object dbedtCARG_PESO_BRUTO: TcxDBCurrencyEdit
                    Left = 885
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_PESO_BRUTO'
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
                    TabOrder = 5
                    ExplicitLeft = 889
                    Width = 98
                  end
                  object dbedtCARG_PESO_LIQUIDO: TcxDBCurrencyEdit
                    Left = 989
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_PESO_LIQUIDO'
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
                    TabOrder = 6
                    ExplicitLeft = 993
                    Width = 98
                  end
                  object btnAlterarProduto: TBitBtn
                    Left = 248
                    Top = 11
                    Width = 116
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Alterar [F3]'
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
                      FFFF00FFFF00FFFF00FF93655FA46769A46769A46769A46769A46769A46769A4
                      6769A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769
                      A46769FF00FFFF00FFFF00FFFF00FFFF00FF9191919C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFFF00FFFF00FF93655FEED4B8
                      F2DABCF2D5B1EDCEA7E6C79DE1C093DEBB8CE1BB88E5BC84E7BC81E7BC7EE9BD
                      7FE9BD7FE9BD7FE9BD7FEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191DDDDDDE0E0E0DBDBDBD5D5D5CECECEC8C8C8C4C4C4C3C3C3C3C3C3
                      C3C3C3C1C1C1C2C2C2C2C2C2C2C2C2C2C2C2C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF93655FECD5C2F4DEC0F0D8B7E9CCABD9BD99C9AD89C1
                      A57FC6A67ED1AF7FDAB47FE1B77DE3BA7DE7BC7EE9BD7FE9BD7FEABF7FE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF919191E0E0E0E2E2E2DDDDDDD6D6
                      D6CECECEC5C5C5C0C0C0B4B4B4B9B9B9BDBDBDBEBEBEBFBFBFC1C1C1C2C2C2C2
                      C2C2C3C3C3C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF93655FEFDAC5
                      F6E1C6F2DABCE6CEAF2221233E39358C79609D8767AA8F6BB89A6FC7A474D1AB
                      75DEB579E5BB7DE7BC7EEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191E2E2E2E5E5E5DFDFDFD7D7D76565658080808F8F8F999999A0A0A0
                      A8A8A8B0B0B0B5B5B5BCBCBCC0C0C0C1C1C1C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF936560F0DECBF7E5CEF4DEC5EAD4B63C38351F1F2118
                      2A33344344836F568E77599E835FB29268C7A36FD9B176E3BA7DE7BC7EE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF929292E6E6E6E9E9E9E4E4E4DADA
                      DA7F7F7F6363636969698383838686868C8C8C969696A2A2A2AEAEAEB8B8B8BF
                      BFBFC1C1C1C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF956660F2E2D3
                      FAEAD7F6E3CEF0DAC2AC9D8A113B4E04689A064F750C3C523A494877644C8972
                      53A4865FBC9969D1AB73E1B779E3BA7B9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF929292E9E9E9EDEDEDE8E8E8E2E2E2BEBEBE7272728888887C7C7C707070
                      8888887B7B7B878787989898A7A7A7B4B4B4BDBDBDBFBFBF979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF986963F2E6DAFAEEDEF7E7D4F4E1CAEBD8BD1A3E4D03
                      6A9D0567981B506E2A34404135386A55427E694C987D58B29163CCA66EDAB177
                      9D6D5FFF00FFFF00FFFF00FFFF00FFFF00FF959595ECECECF0F0F0EBEBEBE6E6
                      E6DEDEDE7878788888888888888787877B7B7B6363637070707E7E7E909090A0
                      A0A0B0B0B0B9B9B9959595FF00FFFF00FFFF00FFFF00FFFF00FF9E6E64F4EAE1
                      FBF2E6F8EBDCF7E6D3F3E0CA748686045983315065956060AA6E6E965D5D643B
                      3A6552407663478E7451A9895DC09C6996695AFF00FFFF00FFFF00FFFF00FFFF
                      00FF989898EFEFEFF4F4F4EFEFEFEBEBEBE6E6E6ADADAD808080646464929292
                      A2A2A29191916969696C6C6C787878888888999999A8A8A8909090FF00FFFF00
                      FFFF00FFFF00FFFF00FFA37266F6EEE9FCF6EDF8EEE3F7EADAF7E6D3F0DECB0B
                      41598C5B5BCC8E8EBB7E7EAA6E6E965D5D643B3A64513E6F5D43826C4B9A7E55
                      865D51FF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BF3F3F3F7F7F7F2F2F2EEEE
                      EEEBEBEBE4E4E45555558C8C8CBEBEBEB0B0B0A2A2A29191916969696B6B6B73
                      73738080808F8F8F848484FF00FFFF00FFFF00FFFF00FFFF00FFA77568F8F3F0
                      FEFBF6FBF3EAF8EEE3F8EBDCF6E6D14E6C769C6969DC9D9DCB8C8CBA7D7DA96D
                      6D9159595A353562503D6A58417B6648735046FF00FFFF00FFFF00FFFF00FFFF
                      00FF9E9E9EF7F7F7FBFBFBF6F6F6F2F2F2EFEFEFEAEAEA8B8B8B999999CBCBCB
                      BDBDBDAFAFAFA1A1A18D8D8D6161616969696F6F6F7B7B7B767676FF00FFFF00
                      FFFF00FFFF00FFFF00FFAC7969FAF6F4FFFFFEFDF8F3FBF2E9F8EEE3F8EBDAF4
                      E3D07B504FE2A4A4DC9D9DCB8C8CBA7D7DA96D6D8C57575A3535604F3D6C5941
                      62443CFF00FFFF00FFFF00FFFF00FFFF00FFA0A0A0F9F9F9FEFEFEFAFAFAF5F5
                      F5F2F2F2EEEEEEE9E9E97F7F7FD0D0D0CACACABCBCBCAFAFAFA1A1A18A8A8A61
                      6161696969717171696969FF00FFFF00FFFF00FFFF00FFFF00FFB17E6BFAF6F4
                      FFFFFFFFFEFBFEF7F0FBF3EAFAEEE3F8EAD9E1CCBB7B504FE2A3A3DC9D9DCA8B
                      8BB87B7BA76C6C8B56565A353566523F583F37FF00FFFF00FFFF00FFFF00FFFF
                      00FFA3A3A3F9F9F9FFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEED9D9D97F7F7F
                      CFCFCFCACACABCBCBCAEAEAEA0A0A08A8A8A6161616C6C6C626262FF00FFFF00
                      FFFF00FFFF00FFFF00FFB6816CFAF6F4FFFFFFFFFFFFFFFCFBFEF7F2FBF3EAF8
                      EEE3F8EBDCE1CCBB734847E1A3A3DA9C9CC98B8BB87B7BA76C6C8B56565D3836
                      533C35FF00FFFF00FFFF00FFFF00FFFF00FFA6A6A6F9F9F9FFFFFFFFFFFFFDFD
                      FDF9F9F9F6F6F6F2F2F2EFEFEFD9D9D9777777CFCFCFC9C9C9BBBBBBAEAEAEA0
                      A0A08989896464645E5E5EFF00FFFF00FFFF00FFFF00FFFF00FFBB846EFAF6F4
                      FFFFFFFFFFFFFFFFFFFFFEFBFEF7F2FBF3EAFAEEE3F8EAD9BBA196734847E1A1
                      A1DA9A9AC98B8BB77A7AA66B6B8B55555A3535FF00FFFF00FFFF00FFFF00FFFF
                      00FFA9A9A9F9F9F9FFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEE
                      BABABA777777CECECEC9C9C9BBBBBBADADAD9F9F9F898989616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFC0896FFAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFE
                      F7F2FBF2E9FAEEE3F8EBDABBA196734847E1A1A1D99A9AC78A8AB77A7AA66B6B
                      8B55555A3535FF00FFFF00FFFF00FFFF00FFABABABF9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEEBABABA777777CECECEC8C8C8BA
                      BABAADADAD9F9F9F888888717171FF00FFFF00FFFF00FFFF00FFC58C70FAF6F4
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFDF8F3FBF3EAF8EEE3F8EAD9BCA1
                      96916060EBAAAAD99999C78A8AB67979804E4E414855354756FF00FFFF00FFFF
                      00FFAEAEAEF9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5
                      F1F1F1EEEEEEBBBBBB919191D6D6D6C8C8C8BABABAACACAC8F8F8F7575756F6F
                      6FFF00FFFF00FFFF00FFCB9173FAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFEFBFCF7F0FBF2E9FBF2E6ECD5C284544C916060EBAAAAD99999534E57
                      028AC400AAEA00A6E60087C4FF00FFFF00FFB1B1B1F9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFDFDFDF8F8F8F5F5F5F3F3F3DFDFDF818181919191D5
                      D5D5C7C7C77C7C7C7B7B7B868686858585777777FF00FFFF00FFCF9674FBF7F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFCF7F0FFFAEFDAC0
                      B69F675BAA7856916060C28989097BAB00BDFF00BDFF00A6E6001C9D000082FF
                      00FFB3B3B3FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFD
                      F8F8F8F9F9F9D4D4D4949494969696909090B8B8B87878788E8E8E8E8E8E8585
                      856767675A5A5AFF00FFD49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFCFBFFFEF7DDC4BC9F675BEAB474B77D46734747009FDE
                      00BDFF008CD1001C9D010D9D010A97000082B6B6B6FAFAFAFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFCFCFCD8D8D8949494BEBEBE94
                      94948686868282828E8E8E7D7D7D6767676868686565655A5A5AD49875FCF8F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDC7
                      C29F675BEAB273EFA7517A494A0093D100B1F2012BA70725DC0420B8021DB101
                      0A97B6B6B6FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFDADADA949494BDBDBDAFAFAF7B7B7B7D7D7D8989896E6E6E8989
                      89797979737373656565D49875FFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFE2D0CE9F675BEDB572A5686BFF00FFFF00FF
                      0084C10C21BF2D4FF60F2ECC031EB100058FB6B6B6FEFEFEFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1949494BEBEBE9D
                      9D9DFF00FFFF00FF777777828282ADADAD8A8A8A747474616161CF8E68CF8E68
                      CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                      689F675BA5686BFF00FFFF00FFFF00FFFF00FF1624BF5270FC1839E3010997FF
                      00FFAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                      AEAEAEAEAEAEAEAEAE9494949D9D9DFF00FFFF00FFFF00FFFF00FF8A8A8AC2C2
                      C2999999666666FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF1322BD050DA5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF878787727272FF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 2
                    OnClick = btnAlterarProdutoClick
                  end
                  object dbedtCARG_METRAGEM: TcxDBCurrencyEdit
                    Left = 778
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_METRAGEM'
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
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
                    TabOrder = 8
                    ExplicitLeft = 782
                    Width = 101
                  end
                end
                object cxgrdProdutos: TcxGrid
                  Left = 5
                  Top = 2
                  Width = 1203
                  Height = 377
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  ExplicitWidth = 1207
                  ExplicitHeight = 378
                  object cxgrdProdutosDBTableView1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    FilterBox.Visible = fvNever
                    ScrollbarAnnotations.CustomAnnotations = <>
                    DataController.DataModeController.GridModeBufferCount = 50
                    DataController.DataSource = DMCarga.dsLISTA_CARGA_PRODUTO
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'CARGP_SEQUENCIA'
                        Column = cxgrdProdutosDBTableView1CARGP_SEQUENCIA
                        Sorted = True
                      end
                      item
                        Format = ',0.0000'
                        Kind = skSum
                        FieldName = 'CARGP_QUANTIDADE'
                        Column = cxgrdProdutosDBTableView1CARGP_QUANTIDADE
                      end
                      item
                        Format = ',0.0000'
                        Kind = skSum
                        FieldName = 'QTDE_PEDIDO'
                        Column = cxgrdProdutosDBTableView1QTDE_PEDIDO
                      end
                      item
                        Format = ',0.0000'
                        Kind = skSum
                        FieldName = 'FC_QTDE_RESTANTE'
                        Column = cxgrdProdutosDBTableView1FC_QTDE_RESTANTE
                      end
                      item
                        Format = ',0.0000'
                        Kind = skSum
                        FieldName = 'CARGP_VALOR_TOTAL'
                        Column = cxgrdProdutosDBTableView1CARGP_VALOR_TOTAL
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.InfoText = 'Clique aqui para definir filtro'
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracDelayed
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
                    object cxgrdProdutosDBTableView1CARGP_SEQUENCIA: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_SEQUENCIA'
                      Width = 41
                    end
                    object cxgrdProdutosDBTableView1CARGP_PRODUTO: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_PRODUTO'
                      Width = 75
                    end
                    object cxgrdProdutosDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PRD_DESCRICAO'
                      Width = 354
                    end
                    object cxgrdProdutosDBTableView1CARGP_UNIDADE: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_UNIDADE'
                      Width = 61
                    end
                    object cxgrdProdutosDBTableView1CARGP_QUANTIDADE: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_QUANTIDADE'
                      Styles.Content = cxstylCor3
                      Width = 89
                    end
                    object cxgrdProdutosDBTableView1QTDE_PEDIDO: TcxGridDBColumn
                      DataBinding.FieldName = 'QTDE_PEDIDO'
                      Styles.Content = cxstylCor3
                      Width = 87
                    end
                    object cxgrdProdutosDBTableView1FC_QTDE_RESTANTE: TcxGridDBColumn
                      DataBinding.FieldName = 'FC_QTDE_RESTANTE'
                      OnCustomDrawCell = cxgrdProdutosDBTableView1FC_QTDE_RESTANTECustomDrawCell
                      Width = 89
                    end
                    object cxgrdProdutosDBTableView1CARGP_VALOR_UNITARIO: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_VALOR_UNITARIO'
                      Styles.Content = cxstylCor3
                      Width = 89
                    end
                    object cxgrdProdutosDBTableView1CARGP_VALOR_TOTAL: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_VALOR_TOTAL'
                      Styles.Content = cxstylCor3
                      Width = 93
                    end
                    object cxgrdProdutosDBTableView1CARGP_VOLUMES: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_VOLUMES'
                      Width = 56
                    end
                    object cxgrdProdutosDBTableView1CARGP_METRAGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_METRAGEM'
                      Width = 73
                    end
                    object cxgrdProdutosDBTableView1CARGP_PESO_BRUTO: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_PESO_BRUTO'
                      Width = 80
                    end
                    object cxgrdProdutosDBTableView1CARGP_PESO_LIQUIDO: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGP_PESO_LIQUIDO'
                      Width = 77
                    end
                  end
                  object cxgrdProdutosLevel1: TcxGridLevel
                    GridView = cxgrdProdutosDBTableView1
                  end
                end
              end
            end
            object tsPedidos: TTabSheet
              Caption = 'Pedidos da Carga'
              object pnlPedidosCarga: TPanel
                Left = 0
                Top = 0
                Width = 1217
                Height = 437
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Padding.Left = 3
                Padding.Right = 3
                Padding.Bottom = 3
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                object pnlTotais: TPanel
                  Left = 5
                  Top = 380
                  Width = 1207
                  Height = 52
                  Align = alBottom
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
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
                  TabOrder = 0
                  DesignSize = (
                    1203
                    52)
                  object lbl15: TLabel
                    Left = 1093
                    Top = 4
                    Width = 82
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Total da Carga'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 864
                  end
                  object lbl12: TLabel
                    Left = 695
                    Top = 4
                    Width = 48
                    Height = 13
                    Alignment = taCenter
                    Anchors = [akTop, akRight]
                    Caption = 'Volumes'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 699
                  end
                  object Label2: TLabel
                    Left = 885
                    Top = 4
                    Width = 61
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Peso Bruto'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 656
                  end
                  object Label3: TLabel
                    Left = 989
                    Top = 6
                    Width = 70
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Peso L'#237'quido'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 760
                  end
                  object Label4: TLabel
                    Left = 778
                    Top = 4
                    Width = 99
                    Height = 13
                    Alignment = taCenter
                    Anchors = [akTop, akRight]
                    Caption = 'Metragem C'#250'bica'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 782
                  end
                  object dbedtFC_VALOR_VENDA: TcxDBCurrencyEdit
                    Left = 1093
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_VALOR_TOTAL'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    TabOrder = 7
                    ExplicitLeft = 1097
                    Width = 107
                  end
                  object btnIncluirItem: TBitBtn
                    Left = 232
                    Top = 11
                    Width = 113
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Incluir [F2]'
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
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0977110977110977
                      11097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770CFFFFFF0EA41B0EA5
                      1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                      FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF06770CFFFFFF0EA41B0EA51C0EA51C097711FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF666666FFFFFF818181818181818181686868FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF06770DFFFFFF0EA41B0EA5
                      1C0EA51C097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF666666
                      FFFFFF818181818181818181686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF08780EFFFFFF10A61F0EA51B0EA51B097711FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF686868FFFFFF838383818181818181686868FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF08780EFFFFFF17AB2911A8
                      2111A821097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                      FFFFFF898989848484848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09771109771109771109771109
                      771109771108780EFFFFFF1DB13218AD2A18AD2A08780E097711097711097711
                      097711097711097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF6868686868
                      68686868686868686868686868686868FFFFFF8F8F8F8A8A8A8A8A8A68686868
                      6868686868686868686868686868686868FF00FFFF00FFFF00FFFF00FFFF00FF
                      097711FFFFFF52DD7E4CD87546D46D41CF663CCC5F36C65529BA4324B53B1FB1
                      3319AC2B1BB02F17AC2812A8210EA51C0EA51B0EA51B0EA51B097711FF00FFFF
                      00FFFF00FFFF00FF686868FFFFFFBFBFBFBABABAB5B5B5B0B0B0ACACACA6A6A6
                      9999999494949090908A8A8A8D8D8D8989898585858181818181818181818181
                      81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFF52DD7E4CD87546D46D41
                      CF663CCC5F36C65530BE4C2BBA4426B63D20B2361BB02F17AC2812A8210EA51C
                      0EA51B0EA51C0EA51C097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFBFBF
                      BFBABABAB5B5B5B0B0B0ACACACA6A6A69F9F9F9A9A9A9696969191918D8D8D89
                      8989858585818181818181818181818181686868FF00FFFF00FFFF00FFFF00FF
                      097711FFFFFF56E08551DA7C4CD67546D26D42CE663CC95E37C55631C04F2CBC
                      4827B74022B4381EB03219AC2B13A8230FA41D0EA31B0EA41B097711FF00FFFF
                      00FFFF00FFFF00FF686868FFFFFFC3C3C3BDBDBDB9B9B9B4B4B4B0B0B0AAAAAA
                      A6A6A6A0A0A09C9C9C9797979393938F8F8F8A8A8A8585858181818080808181
                      81686868FF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFF38C55833C1512EBE4AFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFF097711FF00FFFF00FFFF00FFFF00FF686868FFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA6A6A6A2A2A29E9E9EFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FF
                      FF00FF09771109771109771109771109771109771108780EFFFFFF3FCC633BC9
                      5C3BC95C08780E097711097711097711097711097711097711FF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF686868686868686868686868686868686868686868
                      FFFFFFADADADAAAAAAAAAAAA6868686868686868686868686868686868686868
                      68FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF097711FFFFFF46D36E42D06842D068097711FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFB4B4B4B1B1B1B1B1B1686868FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF4DD87749D5
                      7149D571097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                      FFFFFFBABABAB7B7B7B7B7B7686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF097711FFFFFF54DD8150DB7B50DB7B097711FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC0C0C0BDBDBDBDBDBD686868FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFF59E28957E1
                      855EE890097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                      FFFFFFC5C5C5C4C4C4CBCBCB686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF097711FFFFFF5AE38A5CE58C5EE890097711FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF686868FFFFFFC6C6C6C8C8C8CBCBCB686868FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF097711FFFFFFFFFFFFFFFF
                      FFFFFFFF097711FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868
                      FFFFFFFFFFFFFFFFFFFFFFFF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF097711097711097711097711FF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF686868686868686868686868FF00FFFF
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
                    OnClick = btnIncluirItemClick
                  end
                  object btnExcluirItem: TBitBtn
                    Left = 346
                    Top = 11
                    Width = 113
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Excluir [F10]'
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
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAA6BF0
                      B477F0BA7FF0B77BEFB276F0AD6EEEAC6DEFAF6FEEAC6DFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FF9292929999999C9C9C9B9B9B989898959595939393959595939393FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFF6CE97FAE2B1FAE2B1F8D7A3F4CA92F0BC81EFB073EFAF
                      6FF2B77AF3C086F4C58BF2BF84EFAF72EEAC6DFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9CBCBCBCBCBCBC5C5C5BCBCBC
                      B2B2B2AAAAAA9595959B9B9BA0A0A0A3A3A39F9F9F969696939393FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFAE2B1FFFCD4FEF7CEFB
                      E5B6F8D7A3F3C991F7BF86F4B175F0AD6EFFBF8BFFCC9FFFD9ADFFE2B4FBE5B6
                      F3C187EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5
                      B5DBDBDBD8D8D8CECECEC5C5C5BBBBBBB8B8B8ADADAD959595A7A7A7B0B0B0B6
                      B6B6B8B8B8B8B8B8A1A1A1939393FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFCF2C6FFFFD8FEF3C9FBE5B5F8D7A3F8CB95D0C284E2C18AF4C0
                      8F7EAD5558A54182B763E9E1B4FFF7CFFFF6CAF2BC82EEAC6DFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFBFBFBFDDDDDDD6D6D6CDCDCDC5C5C5BFBFBF
                      A5A5A5B1B1B1B0B0B09595958F8F8F9B9B9BB5B5B5C3C3C3C1C1C19E9E9E9393
                      93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFF6D09AFFFFD9FEF7CEFA
                      E5B6F7D7A4FFCE9CA4BB6F3199283C9C2D007B000079000078001F931BD3E5B4
                      FFFFE0F8DAA9EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAAAA
                      AADDDDDDD8D8D8CDCDCDC5C5C5C4C4C4B3B3B39797978888886060605F5F5F5E
                      5E5E818181B4B4B4CACACAB1B1B1939393FF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFEEAB6CEEA969F4CA92FEF2C6FCEFC2F7DAA6FFCB97BAC07B018002007B
                      00017F010481030D890B00760033A02EFBFCE0FAD4A0EEAC6DFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FF939393919191A6A6A6D5D5D5D3D3D3C6C6C6C2C2C2
                      B8B8B86E6E6E6060606363636767677272725D5D5D898989C9C9C9AEAEAE9393
                      93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAB6CEEAA6BEDA667EFB476F6
                      D39EFAE2B1FFDEB0C9CE91068305007B000A8609B1DAABEBF6E9EEAC6D028103
                      99C174FEB781EEAC6DEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9393939292
                      92909090989898ACACACCBCBCBCDCDCDC0C0C07676766060606E6E6EB1B1B1CA
                      CACAA8A8A8666666858585A2A2A2939393939393FF00FFFF00FFFF00FFFF00FF
                      FF00FFEEAD6FEFAF72EEAD6FEEAA6BEEA969EFAF6FF8BD86D3CC930281030078
                      000079006DBD6AFBFEFAFFFFFF7DC5794A9A2FFAB57EEEAA6BEEAC6DFF00FFFF
                      00FFFF00FFFF00FFFF00FF949494969696949494929292919191959595A2A2A2
                      C1C1C17272725E5E5E5F5F5F9E9E9ED3D3D3D6D6D68989895252529F9F9F9292
                      92939393FF00FFFF00FFFF00FFFF00FFFF00FFF2B57AF3B780F2B67EF2B57BF2
                      B278F0B176F4AD72E3BC8745A74145A9424FAF4C67B760E7F3E2FFFFFFFFFFFF
                      B1CC95E5B174EEAA6BEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9B9B9B9E9E
                      9E9C9C9C9B9B9B9A9A9A989898989898C2C2C2A2A2A29090909393939A9A9AC6
                      C6C6D6D6D6D6D6D6989898939393929292939393FF00FFFF00FFFF00FFFF00FF
                      EEAC6DF6C08CF7C190F7C08EF6BF8BF6BD89F4BC87F7BB84E2C693FAF6EDFFFF
                      FFFFFFFFEEF4E9CAE6C5C0E2BCB1DCADC7D3A3F3B67DEEAB6CEEAC6DFF00FFFF
                      00FFFF00FFFF00FF939393A4A4A4A6A6A6A5A5A5A4A4A4A3A3A3A1A1A1A1A1A1
                      A0A0A0CDCDCDD6D6D6D6D6D6CECECEC3C3C3C1C1C1BBBBBBB7B7B79C9C9C9393
                      93939393FF00FFFF00FFFF00FFFF00FFF2B278FBCBA1FBCBA1FBC99EFAC99CFA
                      C699F8C598FFC698CBC48B62B65BFFFFFFFFFFFFA3D59E0D880C038003007B00
                      429D30FEC295F0B073F0B073FF00FFFF00FFFF00FFFF00FF9A9A9AAFAFAFAFAF
                      AFAEAEAEACACACABABABAAAAAAADADADB4B4B4A8A8A8D6D6D6D6D6D6B6B6B672
                      72726666666060608B8B8BABABAB979797979797FF00FFFF00FFFF00FFFF00FF
                      F4C08BFED8B2FCD4ADFCD3ABFCD0A9FCD0A9FCD0A9FFCEA6F7D5B221921A66BA
                      63FFFFFFFFFFFF83C67E007B00007B00379C2CFECCA4F4B57DF4B57DFF00FFFF
                      00FFFF00FFFF00FFA3A3A3B7B7B7B5B5B5B4B4B4B3B3B3B3B3B3B3B3B3B3B3B3
                      C2C2C2818181ABABABD6D6D6D6D6D6ABABAB606060606060898989B1B1B19D9D
                      9D9D9D9DFF00FFFF00FFFF00FFFF00FFFAD1A3FFE2BCFEDEB7FEDDB6FEDCB5FE
                      DAB4FED9B2FED7AFFFDEC28BBF7200790038A13462B75E1F951E017E01007B00
                      2F9927FCD5B4F8BD8AF8BD8AEEAC6DFF00FFFF00FFFF00FFAFAFAFBCBCBCB9B9
                      B9B9B9B9B8B8B8B8B8B8B7B7B7B6B6B6C6C6C6AEAEAE5F5F5F8D8D8D9F9F9F82
                      8282636363606060878787B7B7B7A4A4A4A4A4A4939393FF00FFFF00FFEFB274
                      FEE7BFFEEDC5FEEAC2FEE9C0FEE7BFFEE5BDFEE5BDFEE3BBFFE2BCFBE9CB39A0
                      31007300007600007B00007B000A8709269721F8DDBCFCC99AFCC99AEEAC6DFF
                      00FFFF00FF979797BCBCBCBFBFBFBEBEBEBDBDBDBCBCBCBCBCBCBCBCBCBBBBBB
                      BCBCBCC0C0C08C8C8C5C5C5C5D5D5D6060606060606F6F6F848484B9B9B9ADAD
                      ADADADAD939393FF00FFFF00FFF3BF84FFF7CFFFF7CFFFF6CCFFF2CAFFF2C9FF
                      F0C7FFEFC7FFEEC6FEEDC4FFEDCAE9E9C252AD48138B110986083FA436CADEB1
                      7EBF6CEEE2BAFFD7ABFFD7ABEEAC6DFF00FFFF00FFA0A0A0C3C3C3C3C3C3C2C2
                      C2C1C1C1C1C1C1C0C0C0C0C0C0C0C0C0BEBEBEC1C1C1C3C3C39696967777776E
                      6E6E8E8E8EBEBEBEA4A4A4B4B4B4B5B5B5B5B5B5939393FF00FFFF00FFF6D09A
                      FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFF8D1FFF8D0FFF8D0FFF7CFFFF6CCFFF8
                      D1FFF8DAF0F0CCEAEEC6FFF3D4FFF2D0FFF2D0FCEDC7FCE6BBFCE6BBEEAC6DFF
                      00FFFF00FFAAAAAAC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C4C4C4C4C4C4C4C4C4
                      C3C3C3C2C2C2C4C4C4CECECEC8C8C8C6C6C6CCCCCCC4C4C4C4C4C4BFBFBFBABA
                      BABABABA939393FF00FFFF00FFFAE2B1FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FF
                      FBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFED5FFFFD9FFFFDCFFFFD9FFFFD9FFFCD4
                      FFF8D0FFF7CFFEF3C9FEF3C9F2B77AFF00FFFF00FFB5B5B5C7C7C7C5C5C5C5C5
                      C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6C7C7C7C8C8C8C7
                      C7C7C7C7C7C5C5C5C4C4C4C3C3C3C0C0C0C0C0C09B9B9BFF00FFFF00FFFBEABD
                      FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFCD4FFFED5FFFFD9FFFFD9FCF2
                      C6F7D499F4C481F4C481F6D095FBE6B6FFF6CCFFFFD8FFFED5FFFED5F3C086FF
                      00FFFF00FFBBBBBBC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6
                      C7C7C7C7C7C7BFBFBFAAAAAA9F9F9F9F9F9FA8A8A8B8B8B8C2C2C2C7C7C7C6C6
                      C6C6C6C6A0A0A0FF00FFFF00FFF4CA92FEFBD3FFFFD9FFFFD8FFFED5FFFCD4FF
                      FBD3FEF7CEFBEBBBF8D9A1F3C07EEEA75CEB9D4EEB9D4EEB9D4EEBA159EFAF6F
                      F8C188FCD9A7FFF2C9FFF2C9F3C991FF00FFFF00FFA6A6A6C4C4C4C7C7C7C7C7
                      C7C6C6C6C5C5C5C5C5C5C2C2C2BABABAAEAEAE9D9D9D8B8B8B83838383838383
                      8383898989959595A3A3A3B2B2B2C1C1C1C1C1C1A5A5A5FF00FFFF00FFFF00FF
                      F0BA7FF6CE97F4CB95F4C68FF3C28AF2BD83EFB274EEA965EDA45CEDA058EDA1
                      55EDA154EDA154EDA359EEAA69F3B579F8BD86FABC84FBC48CF7BF86F8BD86FF
                      00FFFF00FFFF00FF9C9C9CA9A9A9A7A7A7A5A5A5A2A2A29F9F9F9797978F8F8F
                      8B8B8B8989898787878787878787878989899191919B9B9BA2A2A2A2A2A2A6A6
                      A6A2A2A2A2A2A2FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEDA355EEA762F0B073F8BC83
                      FAC089FAC088FABF87FABF87F8BD86FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8787878E
                      8E8E979797A1A1A1A4A4A4A4A4A4A3A3A3A3A3A3A2A2A2FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFF4B67AFAC088FAC088FAC088FAC088FAC088FAC089FF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9C9C9CA4A4A4A4A4A4A4A4A4A4A4
                      A4A4A4A4A4A4A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FAC088FAC088FAC088FAC088FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFA4A4A4A4A4A4A4A4A4A4A4A4FF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 2
                    OnClick = btnExcluirItemClick
                  end
                  object btnVisualizarItem: TBitBtn
                    Left = 4
                    Top = 11
                    Width = 113
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Visualizar [F4]'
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
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A41876
                      A01880AD0670A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FF7373737A7A7A808080737373FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FF1388BB2D8DB00D0D0E0707071C4D610D7EB1FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FF8585858C8C8C2B2B2B2525255C5C5C7D
                      7D7DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0670A427ACDF39CCFE56939FF2C4
                      93806A5400000029627AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF737373A1A1A1
                      B9B9B9979797D6D6D68888881E1E1E6F6F6FFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF09
                      76A9158CC039CCFE39CCFE56939FFFCD99FFCD994D4134161B1E2A84B1FF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF777777888888B6B6B6B6B6B67A7A7ACCCCCCCCCCCC5E5E5E35
                      35358B8B8BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FF00669A1D99CC39CCFE1D99CC3BCCFE49CFFE54A4BFF2C4
                      93FFCD99AD8D6D0707075C96B4FF00FFFF00FF0052862B86B300669AFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FF6B6B6B929292B9B9B9929292B7B7B7
                      A3A3A3898989C2C2C2CCCCCC8D8D8D1D1D1DA5A5A5FF00FFFF00FF6161618888
                      886B6B6BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0D7EB12EB9EB39CCFE3D
                      CDFE2595C673D9FF93E1FFAEE7FFAC9C86FFCD99CDA781070707518EAD00669A
                      4499C2659EB7181C1E1C35410E72A2FF00FFFF00FFFF00FFFF00FFFF00FF7D7D
                      7DAAAAAAB9B9B9BBBBBB939393D0D0D0C9C9C9D6D6D6999999E0E0E0C0C0C01D
                      1D1D9D9D9D6B6B6BA1A1A1ACACAC3939394C4C4C767676FF00FFFF00FFFF00FF
                      FF00FF158CC039CCFE42CEFE5CD4FE7EDBFF439CC6ABE2F9D0F1FFE4F7FFE8EF
                      F3A69786836A51324D5A368FBA82D2F27BDBFF5E8D999D8164030303112D3B00
                      669AFF00FFFF00FFFF00FF848484B9B9B9BEBEBECBCBCBDCDCDCA2A2A2E5E5E5
                      E7E7E7F1F1F1EDEDEDB1B1B1888888646464969696D8D8D8DBDBDB9999999797
                      971F1F1F4444446B6B6BFF00FF0670A41486B94AD0FE68D6FE89DEFFA6E5FFC0
                      EDFFBDE1F2589DC0F5FCFFF0FAFFDDF5FFBBE6F95EA8CD0D96C357C2EC51D1FE
                      3ECDFE56939FFFCD996D5A470303030C5B83FF00FF7373737F7F7FC2C2C2D1D1
                      D1E0E0E0EAEAEAF9F9F9F0F0F0AAAAAAFCFCFCFBFBFBF6F6F6ECECECB1B1B186
                      8686BFBFBFC5C5C5BCBCBC949494E8E8E86A6A6A1717176565650D78AB34A9D9
                      4EAFD993E1FFAFE8FFC8EFFFDEF5FFEFFAFFF5FCFF2F9DC42D9CC466B8D8459C
                      C40C89B70173A504ADD730B9EB39CCFE39CCFE319CBEF2C493CDA7810000001C
                      739A7A7A7AA0A0A0B1B1B1E4E4E4EEEEEEF6F6F6EEEEEEF7F7F7FCFCFC979797
                      969696B9B9B9A2A2A27F7F7F7171718B8B8BABABABB9B9B9B9B9B9909090E0E0
                      E0C5C5C514141479797900669A94DCF93A8FBAD0F1FFE5F7FFF3FBFFF3FBFFE4
                      F7FFCDF0FF90D0EC1C9CC803A0CC0392C004ADD70285B504A9D325B8E839CCFE
                      39CCFE39CCFE879386CDA781000000186D946B6B6BD7D7D77A7A7AE7E7E7F2F2
                      F2F9F9F9F9F9F9F1F1F1F3F3F3D4D4D49090908585857F7F7F8B8B8B79797989
                      8989A4A4A4B9B9B9B9B9B9B9B9B9AAAAAAC5C5C514141474747400669AD7F3FF
                      84B8D37BB1CDF0FAFFDCF4FFC4EDFFAAE6FF8EDFFF70D8FF50D1FE1DA2D40475
                      A80397C4017CAD04A4CF0A9FCD39CCFE39CCFE39CCFE39C3F255808607364A06
                      70A46B6B6BF3F3F3ABABABA4A4A4F7F7F7EDEDEDE1E1E1D4D4D4C6C6C6CECECE
                      C0C0C0969696747474818181757575878787898989B9B9B9B9B9B9B9B9B9B3B3
                      B383838343434373737300669A8BBBD3D0E7F22A81AD247FAD64B5D961B9DF64
                      D5FE48CFFE3BCCFE39CCFE39CCFE35C6F81D9DD00690BF03A0CC04A4CF17A7D6
                      35C6F81EABDE1092C50076AA005286FF00FF6B6B6BCBCBCBF1F1F18989898686
                      86B8B8B8BABABAC9C9C9BDBDBDB6B6B6B6B6B6B6B6B6B1B1B194949480808085
                      8585878787949494B4B4B49C9C9C7F7F7F646464616161FF00FFFF00FF00669A
                      00669AFF00FFFF00FF0B71A427A1D224A6D924A6D935C6F839CCFE39CCFE39CC
                      FE39CCFE35C6F824A6D9006C9E0076A5005286FF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FF6B6B6B6B6B6BFF00FFFF00FF7575759A9A9A9C9C9C9C9C9CB1B1B1
                      B6B6B6B6B6B6B6B6B6B6B6B6B1B1B19C9C9C6D6D6D707070616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0C
                      7CAF27ACDF158CC01D99CC179FD11092C5057FB2006C9F005286FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FF7B7B7BA1A1A18888889292929292928888887979796D6D6D61
                      6161FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0074A7037BAE006598FF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF717171767676
                      6A6A6AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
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
                    TabOrder = 0
                    OnClick = btnVisualizarItemClick
                  end
                  object dbedtFC_VOLUMES: TcxDBCurrencyEdit
                    Left = 695
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_VOLUMES'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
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
                    TabOrder = 4
                    ExplicitLeft = 699
                    Width = 77
                  end
                  object dbedtFC_PESO_BRUTO: TcxDBCurrencyEdit
                    Left = 885
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_PESO_BRUTO'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    TabOrder = 5
                    ExplicitLeft = 889
                    Width = 98
                  end
                  object dbedtFC_PESO_LIQUIDO: TcxDBCurrencyEdit
                    Left = 989
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_PESO_LIQUIDO'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                    TabOrder = 6
                    ExplicitLeft = 993
                    Width = 98
                  end
                  object btnAlterarPedido: TBitBtn
                    Left = 460
                    Top = 11
                    Width = 113
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Alterar [F3]'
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
                      FFFF00FFFF00FFFF00FF93655FA46769A46769A46769A46769A46769A46769A4
                      6769A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769
                      A46769FF00FFFF00FFFF00FFFF00FFFF00FF9191919C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                      9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFFF00FFFF00FF93655FEED4B8
                      F2DABCF2D5B1EDCEA7E6C79DE1C093DEBB8CE1BB88E5BC84E7BC81E7BC7EE9BD
                      7FE9BD7FE9BD7FE9BD7FEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191DDDDDDE0E0E0DBDBDBD5D5D5CECECEC8C8C8C4C4C4C3C3C3C3C3C3
                      C3C3C3C1C1C1C2C2C2C2C2C2C2C2C2C2C2C2C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF93655FECD5C2F4DEC0F0D8B7E9CCABD9BD99C9AD89C1
                      A57FC6A67ED1AF7FDAB47FE1B77DE3BA7DE7BC7EE9BD7FE9BD7FEABF7FE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF919191E0E0E0E2E2E2DDDDDDD6D6
                      D6CECECEC5C5C5C0C0C0B4B4B4B9B9B9BDBDBDBEBEBEBFBFBFC1C1C1C2C2C2C2
                      C2C2C3C3C3C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF93655FEFDAC5
                      F6E1C6F2DABCE6CEAF2221233E39358C79609D8767AA8F6BB89A6FC7A474D1AB
                      75DEB579E5BB7DE7BC7EEABF7FE7BC7E9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF919191E2E2E2E5E5E5DFDFDFD7D7D76565658080808F8F8F999999A0A0A0
                      A8A8A8B0B0B0B5B5B5BCBCBCC0C0C0C1C1C1C3C3C3C1C1C1979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF936560F0DECBF7E5CEF4DEC5EAD4B63C38351F1F2118
                      2A33344344836F568E77599E835FB29268C7A36FD9B176E3BA7DE7BC7EE7BC7E
                      9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF929292E6E6E6E9E9E9E4E4E4DADA
                      DA7F7F7F6363636969698383838686868C8C8C969696A2A2A2AEAEAEB8B8B8BF
                      BFBFC1C1C1C1C1C1979797FF00FFFF00FFFF00FFFF00FFFF00FF956660F2E2D3
                      FAEAD7F6E3CEF0DAC2AC9D8A113B4E04689A064F750C3C523A494877644C8972
                      53A4865FBC9969D1AB73E1B779E3BA7B9F6F60FF00FFFF00FFFF00FFFF00FFFF
                      00FF929292E9E9E9EDEDEDE8E8E8E2E2E2BEBEBE7272728888887C7C7C707070
                      8888887B7B7B878787989898A7A7A7B4B4B4BDBDBDBFBFBF979797FF00FFFF00
                      FFFF00FFFF00FFFF00FF986963F2E6DAFAEEDEF7E7D4F4E1CAEBD8BD1A3E4D03
                      6A9D0567981B506E2A34404135386A55427E694C987D58B29163CCA66EDAB177
                      9D6D5FFF00FFFF00FFFF00FFFF00FFFF00FF959595ECECECF0F0F0EBEBEBE6E6
                      E6DEDEDE7878788888888888888787877B7B7B6363637070707E7E7E909090A0
                      A0A0B0B0B0B9B9B9959595FF00FFFF00FFFF00FFFF00FFFF00FF9E6E64F4EAE1
                      FBF2E6F8EBDCF7E6D3F3E0CA748686045983315065956060AA6E6E965D5D643B
                      3A6552407663478E7451A9895DC09C6996695AFF00FFFF00FFFF00FFFF00FFFF
                      00FF989898EFEFEFF4F4F4EFEFEFEBEBEBE6E6E6ADADAD808080646464929292
                      A2A2A29191916969696C6C6C787878888888999999A8A8A8909090FF00FFFF00
                      FFFF00FFFF00FFFF00FFA37266F6EEE9FCF6EDF8EEE3F7EADAF7E6D3F0DECB0B
                      41598C5B5BCC8E8EBB7E7EAA6E6E965D5D643B3A64513E6F5D43826C4B9A7E55
                      865D51FF00FFFF00FFFF00FFFF00FFFF00FF9B9B9BF3F3F3F7F7F7F2F2F2EEEE
                      EEEBEBEBE4E4E45555558C8C8CBEBEBEB0B0B0A2A2A29191916969696B6B6B73
                      73738080808F8F8F848484FF00FFFF00FFFF00FFFF00FFFF00FFA77568F8F3F0
                      FEFBF6FBF3EAF8EEE3F8EBDCF6E6D14E6C769C6969DC9D9DCB8C8CBA7D7DA96D
                      6D9159595A353562503D6A58417B6648735046FF00FFFF00FFFF00FFFF00FFFF
                      00FF9E9E9EF7F7F7FBFBFBF6F6F6F2F2F2EFEFEFEAEAEA8B8B8B999999CBCBCB
                      BDBDBDAFAFAFA1A1A18D8D8D6161616969696F6F6F7B7B7B767676FF00FFFF00
                      FFFF00FFFF00FFFF00FFAC7969FAF6F4FFFFFEFDF8F3FBF2E9F8EEE3F8EBDAF4
                      E3D07B504FE2A4A4DC9D9DCB8C8CBA7D7DA96D6D8C57575A3535604F3D6C5941
                      62443CFF00FFFF00FFFF00FFFF00FFFF00FFA0A0A0F9F9F9FEFEFEFAFAFAF5F5
                      F5F2F2F2EEEEEEE9E9E97F7F7FD0D0D0CACACABCBCBCAFAFAFA1A1A18A8A8A61
                      6161696969717171696969FF00FFFF00FFFF00FFFF00FFFF00FFB17E6BFAF6F4
                      FFFFFFFFFEFBFEF7F0FBF3EAFAEEE3F8EAD9E1CCBB7B504FE2A3A3DC9D9DCA8B
                      8BB87B7BA76C6C8B56565A353566523F583F37FF00FFFF00FFFF00FFFF00FFFF
                      00FFA3A3A3F9F9F9FFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEED9D9D97F7F7F
                      CFCFCFCACACABCBCBCAEAEAEA0A0A08A8A8A6161616C6C6C626262FF00FFFF00
                      FFFF00FFFF00FFFF00FFB6816CFAF6F4FFFFFFFFFFFFFFFCFBFEF7F2FBF3EAF8
                      EEE3F8EBDCE1CCBB734847E1A3A3DA9C9CC98B8BB87B7BA76C6C8B56565D3836
                      533C35FF00FFFF00FFFF00FFFF00FFFF00FFA6A6A6F9F9F9FFFFFFFFFFFFFDFD
                      FDF9F9F9F6F6F6F2F2F2EFEFEFD9D9D9777777CFCFCFC9C9C9BBBBBBAEAEAEA0
                      A0A08989896464645E5E5EFF00FFFF00FFFF00FFFF00FFFF00FFBB846EFAF6F4
                      FFFFFFFFFFFFFFFFFFFFFEFBFEF7F2FBF3EAFAEEE3F8EAD9BBA196734847E1A1
                      A1DA9A9AC98B8BB77A7AA66B6B8B55555A3535FF00FFFF00FFFF00FFFF00FFFF
                      00FFA9A9A9F9F9F9FFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEE
                      BABABA777777CECECEC9C9C9BBBBBBADADAD9F9F9F898989616161FF00FFFF00
                      FFFF00FFFF00FFFF00FFC0896FFAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFE
                      F7F2FBF2E9FAEEE3F8EBDABBA196734847E1A1A1D99A9AC78A8AB77A7AA66B6B
                      8B55555A3535FF00FFFF00FFFF00FFFF00FFABABABF9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFDFDFDF9F9F9F5F5F5F2F2F2EEEEEEBABABA777777CECECEC8C8C8BA
                      BABAADADAD9F9F9F888888717171FF00FFFF00FFFF00FFFF00FFC58C70FAF6F4
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFDF8F3FBF3EAF8EEE3F8EAD9BCA1
                      96916060EBAAAAD99999C78A8AB67979804E4E414855354756FF00FFFF00FFFF
                      00FFAEAEAEF9F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDF9F9F9F5F5F5
                      F1F1F1EEEEEEBBBBBB919191D6D6D6C8C8C8BABABAACACAC8F8F8F7575756F6F
                      6FFF00FFFF00FFFF00FFCB9173FAF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFEFBFCF7F0FBF2E9FBF2E6ECD5C284544C916060EBAAAAD99999534E57
                      028AC400AAEA00A6E60087C4FF00FFFF00FFB1B1B1F9F9F9FFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFDFDFDF8F8F8F5F5F5F3F3F3DFDFDF818181919191D5
                      D5D5C7C7C77C7C7C7B7B7B868686858585777777FF00FFFF00FFCF9674FBF7F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFCF7F0FFFAEFDAC0
                      B69F675BAA7856916060C28989097BAB00BDFF00BDFF00A6E6001C9D000082FF
                      00FFB3B3B3FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFD
                      F8F8F8F9F9F9D4D4D4949494969696909090B8B8B87878788E8E8E8E8E8E8585
                      856767675A5A5AFF00FFD49875FCF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFCFBFFFEF7DDC4BC9F675BEAB474B77D46734747009FDE
                      00BDFF008CD1001C9D010D9D010A97000082B6B6B6FAFAFAFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFCFCFCD8D8D8949494BEBEBE94
                      94948686868282828E8E8E7D7D7D6767676868686565655A5A5AD49875FCF8F6
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDDC7
                      C29F675BEAB273EFA7517A494A0093D100B1F2012BA70725DC0420B8021DB101
                      0A97B6B6B6FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFDADADA949494BDBDBDAFAFAF7B7B7B7D7D7D8989896E6E6E8989
                      89797979737373656565D49875FFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFE2D0CE9F675BEDB572A5686BFF00FFFF00FF
                      0084C10C21BF2D4FF60F2ECC031EB100058FB6B6B6FEFEFEFFFFFFFFFFFFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1949494BEBEBE9D
                      9D9DFF00FFFF00FF777777828282ADADAD8A8A8A747474616161CF8E68CF8E68
                      CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                      689F675BA5686BFF00FFFF00FFFF00FFFF00FF1624BF5270FC1839E3010997FF
                      00FFAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                      AEAEAEAEAEAEAEAEAE9494949D9D9DFF00FFFF00FFFF00FFFF00FF8A8A8AC2C2
                      C2999999666666FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF1322BD050DA5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FF878787727272FF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 3
                    OnClick = btnAlterarPedidoClick
                  end
                  object dbedtFC_METRAGEM: TcxDBCurrencyEdit
                    Left = 778
                    Top = 19
                    Anchors = [akTop, akRight]
                    DataBinding.DataField = 'CARG_METRAGEM'
                    DataBinding.DataSource = DMCarga.dsTB_CARGA
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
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
                    TabOrder = 8
                    ExplicitLeft = 782
                    Width = 101
                  end
                  object btnMontar: TBitBtn
                    Left = 118
                    Top = 11
                    Width = 113
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Montar [F5]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      B60D0000424DB60D000000000000360000002800000030000000180000000100
                      180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                      FF00FF92635DA46769A46769A46769A46769A46769A46769A46769A46769A467
                      69A46769A46769A46769A46769A46769A46769A46769A46769A46769FF00FFFF
                      00FFFF00FFFF00FFFF00FF8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C
                      8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C
                      8C8C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF92635DFEDCB6FEDCB6FEDCB6FE
                      D7ADFED7ADFED4A6FED4A6FED4A6FED09EFED09EFED09EFED09EFECB96FECB96
                      FECB96FECB96FECB969F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
                      E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E1D5D5D5D5D5D5D5D5D5D5
                      D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF92635DFEE0BDFEDCB6FEDCB6FEDCB6FED7ADFED7ADFED7ADFED4A6FED4
                      A6FED09EFED09EFED09EFED09EFED09EFECB96FECB96FECB969F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF939393E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5
                      D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF936560FEE1C1FEE0BDFEE0BDFE
                      DCB6FEDCB6FED7ADFED7ADFED4A6FED4A6FED4A6FED4A6008100FED09EFED09E
                      FECB96FED09EFECB969F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
                      E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E18C
                      8C8CD5D5D5D5D5D5D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF92635DFEE1C1FEE1C1FEE0BDFEE0BDFEDCB6FEDCB6FED8AEFED8AEFED7
                      ADFED4A6008100008100008100FED09EFED09EFECB96FECB969F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF939393E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5D5D5
                      E1E1E1D5D5D5D5D5D5D5D5D58C8C8C8C8C8C8C8C8CD5D5D5D5D5D5D5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF936560FEE6CDFEE1C1D58127D5
                      8127D58127D58127D58127D58127FED7AD008100327725648E43008100548437
                      FED09EFED09EFED09E9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
                      E1E1E1E19A9A9A9393939A9A9A9A9A9A9A9A9A9A9A9AE1E1E18C8C8CA2A2A2B9
                      B9B98C8C8CB0B0B0D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF936560FEE9CFFEE6CDFEE1C1FEE1C1FEE0BDFEE0BDFEE0BDFEDCB6FEDC
                      B6008100F6D3A7FED7ADAFB174008100008100FED09EFED09E9F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF939393E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1
                      E1E1E1E1E1E1E1E1E18C8C8CD5D5D5E1E1E1AEAEAE8C8C8C8C8C8CD5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF9F6F60FEEAD4FEEAD4FEE6CDFE
                      E6CDFEE1C1FEE1C1FEE0BDFEE0BDFEDCB6FEDCB6FED8AEFED7ADFED7ADEECE9E
                      008100008100FED09E9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF9A9A9AE9E9
                      E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5
                      D5D5E1E1E1D5D5D58C8C8C8C8C8CD5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FF9F6F60FFEBD8FEEAD4FEE9CFFEE6CDFEE6CDFEE1C1FEE1C1FEE0BDFEDE
                      BCFEDCB6FED8AEFEDCB6FED7ADFED7ADFED7ADFED4A6FED09E9F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF9A9A9AE9E9E9E9E9E9E1E1E1E9E9E9E1E1E1E1E1E1
                      E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E1D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFA17265FFEBD8FFEBD8FEEAD4FE
                      EAD4FEE6CDFEE6CDFEE1C1FEE6CDFEDEBCFEDEBCFEDEBC008100FEDCB6FED7AD
                      FED7ADFED7ADFED4A69F6F60FF00FFFF00FFFF00FFFF00FFFF00FF9A9A9AE9E9
                      E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E18C
                      8C8CD5D5D5E1E1E1D5D5D5D5D5D5E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFA17265FEF2E5FFEBD8FFEBD8FEEAD4FEEAD4FEE6CDFEE6CDFEE1C1FEE1
                      C1FEE1C1008100008100008100FEDCB6FED7ADFED7ADFED7AD9F6F60FF00FFFF
                      00FFFF00FFFF00FFFF00FF9A9A9AE9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E9E9E9
                      E1E1E1E1E1E1E1E1E1E1E1E18C8C8C8C8C8C8C8C8CE1E1E1E1E1E1D5D5D5D5D5
                      D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFAC7969FEF2E5FEF2E5D58127D5
                      8127D58127D58127D58127D58127FEE6CD008100327A2964934C00810054893E
                      FED8AEFEDCB6FED7AD9F6F60FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
                      F1E9E9E99A9A9A9A9A9A9A9A9A9A9A9AA2A2A29A9A9AE1E1E18C8C8CA2A2A2B9
                      B9B9939393B0B0B0E1E1E1E1E1E1D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFB17E6BFEF4EAFEF2E5FEF2E5FEEFE0FFEBD8FFEBD8FEEAD4FEEAD4FEE6
                      CD008100F6E0C0FEE1C1AFBA84008100008100FED8AEFEDCB6A07063FF00FFFF
                      00FFFF00FFFF00FFFF00FFA2A2A2E9E9E9F1F1F1F1F1F1E9E9E9E9E9E9E9E9E9
                      E9E9E9E9E9E9E1E1E1939393E1E1E1E1E1E1E1E1E18C8C8C8C8C8CD5D5D5E1E1
                      E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFB6816CFEF4EAFEF4EAFEF2E5FE
                      F2E5FEF2E5FFEBD8FFEBD8FEEAD4FEEAD4FEE6CDFEE6CDFEE1C1FEE1C1EED9B5
                      008100008100FEDCB69F6F60FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
                      F1F1F1F1E9E9E9F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E9
                      E9E9E1E1E1E1E1E18C8C8C8C8C8CE1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFBB846EFFF8EFFFF8EFFEF4EAFEF2E5FEF2E5FEF2E5FFEBD8FEEFE0FEEA
                      D4FEEAD4FEE9CFFEE6CDFEE6CDFEE1C1FEE1C1FEE0BDFEE0BD896A63FF00FFFF
                      00FFFF00FFFF00FFFF00FFAEAEAEE9E9E9F1F1F1F1F1F1E9E9E9F1F1F1E9E9E9
                      E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1
                      E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFC0896FFFF8EFFFF8EFFFF8EFFF
                      F8EFFEF2E5FEF2E5FEF2E5FEEFE0FFEBD8FEEAD4FEEAD4008100FEE6CDFEE6CD
                      FEE1C1FEE1C1FEE1C1806762FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
                      F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9E993
                      9393E1E1E1E1E1E1E1E1E1E1E1E1E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFC58C70FEFDFAFFF8EFFFF8EFFFF8EFFFF8EFFEF2E5FEF2E5FEF2E5FEEF
                      E0FEEFE0008100008100008100FEE6CDFEE6CDFEE6CDFEE1C1846964FF00FFFF
                      00FFFF00FFFF00FFFF00FFAEAEAEF1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9
                      F1F1F1F1F1F1E9E9E9E9E9E98C8C8C8C8C8C939393E9E9E9E1E1E1E1E1E1E1E1
                      E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFCB9173FEFDFAFEFDFAD58127D5
                      8127D58127D58127D58127D58127FEF2E5008100327A29649956008100548F47
                      FEE6CDFEE6CDFEE1C19F6F60FF00FFFF00FFFF00FFFF00FFFF00FFAEAEAEF1F1
                      F1F1F1F19A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9AF1F1F1939393AEAEAEC4
                      C4C48C8C8CB9B9B9E9E9E9E9E9E9E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFCB9173FEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8EFFFF8EFFEF4EAFEF2
                      E5008100F7EEDAFFEBD8AFC497008100008100FEE6CDFEE6CDA46769FF00FFFF
                      00FFFF00FFFF00FFFF00FFB0B0B0F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1
                      F1F1F1F1F1F1E9E9E98C8C8CE1E1E1E9E9E9E9E9E99393938C8C8CE1E1E1E1E1
                      E1939393FF00FFFF00FFFF00FFFF00FFFF00FFD49875FEFDFAFEFDFAFEFDFAFE
                      FDFAFEFDFAFFF8EFFFF8EFFFF8EFFEF4EAFEF4EAFEF2E5FEF2E5FEF2E5EFE6CF
                      008100008100FEE9CF846964FF00FFFF00FFFF00FFFF00FFFF00FFB0B0B0F1F1
                      F1F1F1F1F4F4F4F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9F1F1F1F1
                      F1F1E9E9E9E1E1E18C8C8C939393E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFD49875FEFDFAFEFDFAFEFDFAFEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8
                      EFFEF4EAFEF4EAFEF2E5FEF2E5FEEFE0FFEBD8FFEBD8FEEAD4846964FF00FFFF
                      00FFFF00FFFF00FFFF00FFB0B0B0F1F1F1F4F4F4F4F4F4F4F4F4F1F1F1F1F1F1
                      F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9
                      E98C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFD49875FEFDFAFEFDFAFEFDFAFE
                      FDFAFEFDFAFEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8EFFEF4EAFEF2E5FEF2E5
                      FEF2E5FEEFE0FFEBD8846964FF00FFFF00FFFF00FFFF00FFFF00FFB0B0B0F1F1
                      F1F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1
                      F1F1F1F1F1F1F1F1E9E9E9E9E9E9E9E9E98C8C8CFF00FFFF00FFFF00FFFF00FF
                      FF00FFCF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
                      68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68846964FF00FFFF
                      00FFFF00FFFF00FFFF00FFAEAEAEB0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0
                      B0B0B0AEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
                      AE9A9A9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                    NumGlyphs = 2
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 9
                    OnClick = btnMontarClick
                  end
                  object btnJuntar: TBitBtn
                    Left = 575
                    Top = 11
                    Width = 116
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Juntar [F6]'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      76060000424D7606000000000000360400002800000018000000180000000100
                      08000000000040020000120B0000120B0000000100000000000000000000FFFF
                      FF00FF00FF0005710A000EA31B000FA31C0011A6200012A6220014A8240018AA
                      280018AC2B001BAD2E001CAF30001FB1330021B3360022B4390024B63C0027B7
                      3F0029B943002BBB45002FBF4C0032C14F0034C3530039C659003BC85D003DCA
                      5F0044CF690046D16C0048D26F004BD575004ED777004FD87A0050D97C005FC4
                      FE0061C6FE00AFE2FF00B0E2FF00B0E3FF00BAE6FF0059BEFE005ABFFE005BC0
                      FE005CC1FE005DC2FE005EC3FE00ACDFFF00ADDFFF00ADE0FF00AFE1FF0052B7
                      FE0054B9FE0056BBFE0058BDFE00A8DBFF00A9DCFF00AADDFF00ABDEFF00ACDE
                      FF004CB1FE004EB3FE0050B5FE00A7DAFF00E7F3FC003488CF003589CF00368A
                      CF0044A9FF00378BCF00388CCF0046ABFF00398DCF0048ADFF004AAFFF00629D
                      CF001C78D5001C5996003499FF00E4F0FC000000000000000000000000000000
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
                      0000000000000000000000000000000000000000000000000000020202020202
                      0202020202020203020202020202020202020202020202020202020202020303
                      0202020202020202020202020202020202020202020308030202020202020202
                      02020202020202020202020203100C0303030303030303020202020202020202
                      020202031714110D090604040404030202020202020202020202031D1A181512
                      0E0A0704040403020202020202020202020202031E1B1916130F0B0805040302
                      0202024A4A4A4A4A4A4A4B02031F1C03030303030303034A4A024A3D3B3A4847
                      45424B020203200302024D4C4C4C4C4C4C4A4A353C3B3A4847454B0202020303
                      02024D4C4C4C4C4C4C4A4A36313C3B3A48474B020202020302024D4C4C4C4C4C
                      4C4A4A3732313C3B3A484B020202020202024D4C4C4C4C4C4C4A4A383332313C
                      3B3A4B020202020202024D4C4C4C4C4C4C4A4A2D343332313C3B4B0202020202
                      02024D4C4C4C4C4C4C4A4A2F28343332313C4B020202020202024D4D4D4D4D4D
                      4D4D4A4946444341403F4B4B4B4B4B4B4B4B4B020202020202024A232C2A2834
                      33323F3C3B3A484745424A020202020202024A24212C2A28343340313C3B3A48
                      47454A020202020202024A2522212B2A28344132313C3B3A48474A0202020202
                      02024A252222212B2927433332313C3B3A484A020202020202024A2522222221
                      2B2944343332313C3B3A4A020202020202024A2622222222212B462734333231
                      3C3B4A020202020202024A3E262525252430492E39383736353D4A0202020202
                      0202024A4A4A4A4A4A4A4A4A4A4A4A4A4A4A0202020202020202}
                    ParentFont = False
                    Spacing = 2
                    TabOrder = 10
                    OnClick = btnJuntarClick
                  end
                end
                object cxgrdItens: TcxGrid
                  Left = 5
                  Top = 2
                  Width = 1203
                  Height = 377
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = '3'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  ExplicitWidth = 1207
                  ExplicitHeight = 378
                  object cxgrdbtblvwItens: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    ScrollbarAnnotations.CustomAnnotations = <>
                    OnCustomDrawCell = cxgrdbtblvwItensCustomDrawCell
                    DataController.DataSource = DMCarga.dsLISTA_CARGA_ITEM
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
                        Column = cxgrdbclmnItensPEV_VOLUME
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'PEV_PESO_BRUTO'
                        Column = cxgrdbclmnItensPEV_PESO_BRUTO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'PEV_PESO_LIQUIDO'
                        Column = cxgrdbclmnItensPEV_PESO_LIQUIDO
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'PEV_VALOR_TOTAL'
                        Column = cxgrdbclmnItensPEV_VALOR_TOTAL
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'PEV_TOTAL_GERAL'
                        Column = cxgrdbtblvwItensPEV_TOTAL_GERAL
                      end>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.Visible = True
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
                    object cxgrdbtblvwItensCARGI_ORDEM_ENTREGA: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGI_ORDEM_ENTREGA'
                      PropertiesClassName = 'TcxTextEditProperties'
                      Properties.OnChange = cxgrdbtblvwItensCARGI_ORDEM_ENTREGAPropertiesChange
                      Properties.OnEditValueChanged = cxgrdbtblvwItensCARGI_ORDEM_ENTREGAPropertiesEditValueChanged
                      Styles.Content = cxstylCor4
                      Width = 48
                    end
                    object cxgrdbclmnItensPEV_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'ABERTO'
                          ImageIndex = 0
                          Value = 'A'
                        end
                        item
                          Description = 'FATURADO'
                          ImageIndex = 1
                          Value = 'F'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 2
                          Value = 'C'
                        end
                        item
                          Description = 'EM CARGA'
                          ImageIndex = 3
                          Value = 'G'
                        end>
                      Properties.ShowDescriptions = False
                      Options.Editing = False
                      Width = 41
                    end
                    object cxgrdbclmnItensCARGI_PEDIDO: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGI_PEDIDO'
                      Options.Editing = False
                      Width = 76
                    end
                    object cxgrdbclmnItensPEV_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_DT_EMISSAO'
                      Options.Editing = False
                      Width = 78
                    end
                    object cxgrdbtblvwItensPEV_DT_ENTREGA: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_DT_ENTREGA'
                      Options.Editing = False
                      Width = 78
                    end
                    object cxgrdbclmnItensPEV_VALOR_TOTAL: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VALOR_TOTAL'
                      Options.Editing = False
                      Styles.Content = cxstylCor3
                      Width = 85
                    end
                    object cxgrdbtblvwItensPEV_TOTAL_GERAL: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_TOTAL_GERAL'
                      Options.Editing = False
                      Styles.Content = cxstylCor3
                      Width = 96
                    end
                    object cxgrdbclmnItensPEV_CLIENTE: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_CLIENTE'
                      Options.Editing = False
                      Width = 58
                    end
                    object cxgrdbclmnItensCLI_RSOCIAL_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                      Options.Editing = False
                      Width = 297
                    end
                    object cxgrdbclmnItensCID_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'CID_NOME'
                      Options.Editing = False
                      Width = 162
                    end
                    object cxgrdbclmnItensEST_SIGLA: TcxGridDBColumn
                      DataBinding.FieldName = 'EST_SIGLA'
                      Options.Editing = False
                      Width = 31
                    end
                    object cxgrdbtblvwItensREG_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'REG_DESCRICAO'
                      Options.Editing = False
                      Width = 142
                    end
                    object cxgrdbclmnItensPEV_VENDEDOR: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VENDEDOR'
                      Options.Editing = False
                    end
                    object cxgrdbclmnItensVDR_FANTASIA_APELIDO: TcxGridDBColumn
                      DataBinding.FieldName = 'VDR_FANTASIA_APELIDO'
                      Options.Editing = False
                      Width = 155
                    end
                    object cxgrdbclmnItensPEV_VOLUME: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_VOLUME'
                      Options.Editing = False
                      Width = 60
                    end
                    object cxgrdbclmnItensPEV_PESO_BRUTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_PESO_BRUTO'
                      Options.Editing = False
                      Width = 84
                    end
                    object cxgrdbclmnItensPEV_PESO_LIQUIDO: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_PESO_LIQUIDO'
                      Options.Editing = False
                      Width = 74
                    end
                    object cxgrdbtblvwItensPEV_METRAGEM_CUBICA: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_METRAGEM_CUBICA'
                      Options.Editing = False
                      Width = 75
                    end
                    object cxgrdbtblvwItensPRODUTO_NEGATIVO: TcxGridDBColumn
                      DataBinding.FieldName = 'PRODUTO_NEGATIVO'
                      Visible = False
                      Options.Editing = False
                    end
                    object cxgrdbtblvwItensCARGI_SEQUENCIA: TcxGridDBColumn
                      DataBinding.FieldName = 'CARGI_SEQUENCIA'
                      Options.Editing = False
                    end
                    object cxgrdbtblvwItensPEV_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'PEV_ID'
                      Options.Editing = False
                    end
                  end
                  object cxgrdlvl1: TcxGridLevel
                    GridView = cxgrdbtblvwItens
                  end
                end
              end
            end
          end
        end
      end
      object tsObservacao: TTabSheet
        Caption = 'Observa'#231#227'o'
        ImageIndex = 1
        object pnlObservacao: TPanel
          Left = 0
          Top = 0
          Width = 1229
          Height = 579
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 1225
            Height = 575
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
            TabOrder = 0
            object grpObservacao: TGroupBox
              Left = 2
              Top = 2
              Width = 1221
              Height = 571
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
              TabOrder = 0
              object cxdbmCARG_OBSERVACAO: TcxDBMemo
                AlignWithMargins = True
                Left = 8
                Top = 21
                Align = alClient
                DataBinding.DataField = 'CARG_OBSERVACAO'
                DataBinding.DataSource = DMCarga.dsTB_CARGA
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
                Height = 541
                Width = 1201
              end
            end
          end
        end
      end
      object tsAuditoria: TTabSheet
        Caption = 'Auditoria'
        ImageIndex = 2
        object pnlAuditoria: TPanel
          Left = 0
          Top = 0
          Width = 1229
          Height = 579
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
            Top = 518
            Width = 1219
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
              Width = 1209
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
                Left = 731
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
                Left = 638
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
                Left = 455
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
                Left = 546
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
              object lbl13: TLabel
                Left = 438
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
              object lbl14: TLabel
                Left = 524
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
              object lbl16: TLabel
                Left = 620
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
              object lbl18: TLabel
                Left = 699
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
            Width = 1219
            Height = 513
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
        end
      end
      object tsMapaCarga: TTabSheet
        Caption = 'Mapa da Carga'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 3
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        object pnlMapa: TPanel
          Left = 0
          Top = 0
          Width = 1229
          Height = 579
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
          TabOrder = 0
          object wbMAPA: TWebBrowser
            Left = 173
            Top = 2
            Width = 1054
            Height = 575
            Align = alClient
            TabOrder = 0
            ExplicitLeft = 172
            ExplicitTop = 4
            ControlData = {
              4C000000EF6C00006E3B00000000000000000000000000000000000000000000
              000000004C000000000000000000000001000000E0D057007335CF11AE690800
              2B2E126208000000000000004C0000000114020000000000C000000000000046
              8000000000000000000000000000000000000000000000000000000000000000
              00000000000000000100000000000000000000000000000000000000}
          end
          object Panel2: TPanel
            Left = 2
            Top = 2
            Width = 171
            Height = 575
            Align = alLeft
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 1
            DesignSize = (
              171
              574)
            object BitBtn2: TBitBtn
              Left = 14
              Top = 24
              Width = 122
              Height = 30
              Anchors = [akRight, akBottom]
              Caption = 'Exibir Rota [F1]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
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
              TabOrder = 0
              OnClick = BitBtn2Click
              ExplicitTop = 25
            end
            object lbResults: TListBox
              Left = 6
              Top = 104
              Width = 158
              Height = 459
              ItemHeight = 13
              TabOrder = 1
            end
          end
        end
      end
      object TabSheet1: TTabSheet
        Caption = 'TabSheet1'
        ImageIndex = 4
        object dxMapControl1: TdxMapControl
          Left = 0
          Top = 0
          Width = 1229
          Height = 579
          Align = alClient
          NavigationPanel.Style.CoordinateFont.Charset = DEFAULT_CHARSET
          NavigationPanel.Style.CoordinateFont.Color = clWindowText
          NavigationPanel.Style.CoordinateFont.Height = -21
          NavigationPanel.Style.CoordinateFont.Name = 'Segoe UI'
          NavigationPanel.Style.CoordinateFont.Style = []
          NavigationPanel.Style.ScaleFont.Charset = DEFAULT_CHARSET
          NavigationPanel.Style.ScaleFont.Color = clWindowText
          NavigationPanel.Style.ScaleFont.Height = -16
          NavigationPanel.Style.ScaleFont.Name = 'Segoe UI'
          NavigationPanel.Style.ScaleFont.Style = []
          TabOrder = 0
          ZoomLevel = 3.000000000000000000
          object dxMapControl1ImageTileLayer1: TdxMapImageTileLayer
            ProviderClassName = 'TdxMapControlOpenStreetMapImageryDataProvider'
            Provider.Subdomains.Strings = (
              'a'
              'b'
              'c')
            Provider.UrlTemplate = 'http://[subdomain].tile.openstreetmap.org/[z]/[x]/[y].png'
          end
          object dxMapControl1ItemLayer1: TdxMapItemLayer
            ProjectionClassName = 'TdxMapControlSphericalMercatorProjection'
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 1040
    Top = 240
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 1040
    Top = 296
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 1040
    Top = 352
    PixelsPerInch = 96
    object cxstylCor4: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    AlwaysFireOnPopup = True
    Left = 1040
    Top = 416
  end
end
