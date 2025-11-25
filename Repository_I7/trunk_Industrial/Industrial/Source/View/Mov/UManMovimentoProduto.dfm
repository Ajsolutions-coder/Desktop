inherited FrmManMovimentoProduto: TFrmManMovimentoProduto
  Caption = 'Manuten'#231#227'o de Movimenta'#231#227'o de Produtos'
  ClientHeight = 549
  ClientWidth = 957
  ExplicitWidth = 963
  ExplicitHeight = 578
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 503
    Width = 957
    ExplicitTop = 503
    ExplicitWidth = 957
    inherited btnFechar: TBitBtn
      Left = 825
      ExplicitLeft = 825
    end
    inherited btnCancelar: TBitBtn
      Left = 696
      ExplicitLeft = 696
    end
    inherited btnConfirmar: TBitBtn
      Left = 824
      ExplicitLeft = 824
    end
  end
  inherited pnlDados: TPanel
    Width = 957
    Height = 503
    ExplicitWidth = 957
    ExplicitHeight = 503
    inherited pgcManutencao: TPageControl
      Width = 953
      Height = 499
      ExplicitWidth = 953
      ExplicitHeight = 499
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 945
        ExplicitHeight = 471
        inherited pnlDadosPrincipais: TPanel
          Width = 945
          Height = 471
          ExplicitWidth = 945
          ExplicitHeight = 471
          object grpCabecalho: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 935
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
            object lbl1: TLabel
              Left = 106
              Top = 21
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
            object lbl10: TLabel
              Left = 9
              Top = 21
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
            object Label1: TLabel
              Left = 494
              Top = 21
              Width = 58
              Height = 13
              Caption = 'Destinat'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl2: TLabel
              Left = 612
              Top = 21
              Width = 84
              Height = 13
              Caption = 'C'#243'd. Destinat'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl3: TLabel
              Left = 716
              Top = 21
              Width = 88
              Height = 13
              Caption = 'Nome Destinat'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 208
              Top = 21
              Width = 47
              Height = 13
              Caption = 'Tipo Mov.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 323
              Top = 21
              Width = 124
              Height = 13
              Caption = 'Descri'#231#227'o Tipo Movimento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnIncluirTipo: TSpeedButton
              Left = 271
              Top = 37
              Width = 25
              Height = 21
              Hint = 'Incluir Tabela de Pre'#231'o'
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
              OnClick = btnIncluirTipoClick
            end
            object btnAlterarTipo: TSpeedButton
              Left = 297
              Top = 37
              Width = 25
              Height = 21
              Hint = 'Editar Tabela de Pre'#231'o'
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
              OnClick = btnAlterarTipoClick
            end
            object dbedtMVP_DT_EMISSAO: TJvDBDateEdit
              Left = 106
              Top = 37
              Width = 96
              Height = 21
              DataField = 'MVP_DT_EMISSAO'
              DataSource = DMMovProduto.dsTB_MOV_PRODUTO
              CheckOnExit = True
              DefaultToday = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 1
              DisabledTextColor = clWindowText
            end
            object dbedtMVP_ID: TcxDBTextEdit
              Left = 9
              Top = 37
              DataBinding.DataField = 'MVP_ID'
              DataBinding.DataSource = DMMovProduto.dsTB_MOV_PRODUTO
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
              Width = 91
            end
            object dbcbbMVP_DESTINATARIO: TJvDBComboBox
              Left = 494
              Top = 37
              Width = 112
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'MVP_DESTINATARIO'
              DataSource = DMMovProduto.dsTB_MOV_PRODUTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'INDEFINIDO'
                'CLIENTE'
                'FORNECEDOR'
                'COMISSIONADO')
              ParentFont = False
              TabOrder = 4
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'I'
                'C'
                'F'
                'O')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnExit = dbcbbMVP_DESTINATARIOExit
            end
            object dbedtMVP_DEST_ID: TJvDBComboEdit
              Left = 612
              Top = 37
              Width = 98
              Height = 21
              DataField = 'MVP_DEST_ID'
              DataSource = DMMovProduto.dsTB_MOV_PRODUTO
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
              OnButtonClick = dbedtMVP_DEST_IDButtonClick
              OnExit = dbedtMVP_DEST_IDExit
              OnKeyDown = dbedtMVP_DEST_IDKeyDown
            end
            object dbedtMVP_TIPO: TJvDBComboEdit
              Left = 208
              Top = 37
              Width = 62
              Height = 21
              DataField = 'MVP_TIPO'
              DataSource = DMMovProduto.dsTB_MOV_PRODUTO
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
              OnButtonClick = dbedtMVP_TIPOButtonClick
              OnExit = dbedtMVP_TIPOExit
              OnKeyDown = dbedtMVP_TIPOKeyDown
            end
            object edtDescTipoMov: TcxTextEdit
              Left = 323
              Top = 37
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 3
              Width = 165
            end
            object dbedtMVP_DEST_NOME: TcxDBTextEdit
              Left = 716
              Top = 37
              DataBinding.DataField = 'MVP_DEST_NOME'
              DataBinding.DataSource = DMMovProduto.dsTB_MOV_PRODUTO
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
              TabOrder = 6
              Width = 209
            end
          end
          object grpProdutos: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 79
            Width = 935
            Height = 387
            Align = alClient
            BiDiMode = bdLeftToRight
            Caption = '| Movimenta'#231#245'es de Produtos  |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentBiDiMode = False
            ParentFont = False
            TabOrder = 1
            object pnlTituloItens: TPanel
              Tag = 50
              Left = 5
              Top = 15
              Width = 925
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
              TabOrder = 0
              object dbedtMVPI_PRODUTO: TcxDBTextEdit
                Left = 129
                Top = 7
                DataBinding.DataField = 'MVPI_PRODUTO'
                DataBinding.DataSource = DMMovProduto.dsLISTA_MOV_PRODUTO_ITEM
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
              object dbedtPRD_DESCRICAO: TcxDBTextEdit
                Left = 246
                Top = 6
                DataBinding.DataField = 'PRD_DESCRICAO'
                DataBinding.DataSource = DMMovProduto.dsLISTA_MOV_PRODUTO_ITEM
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
                Width = 673
              end
            end
            object cxgrdItens: TcxGrid
              Left = 5
              Top = 48
              Width = 925
              Height = 282
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              object cxgrdbtblvwItens: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = DMMovProduto.dsLISTA_MOV_PRODUTO_ITEM
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'PDCI_SEQUENCIA'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'PDCI_VALOR_TOTAL'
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
                Styles.Selection = cxstylCorSel
                object cxgrdbtblvwItensMVPI_SEQUENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'MVPI_SEQUENCIA'
                  Width = 58
                end
                object cxgrdbtblvwItensMVPI_TIPO_MOV: TcxGridDBColumn
                  DataBinding.FieldName = 'MVPI_TIPO_MOV'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.Items = <
                    item
                      Description = 'SA'#205'DA'
                      ImageIndex = 0
                      Value = 'S'
                    end
                    item
                      Description = 'ENTRADA'
                      Value = 'E'
                    end>
                  Width = 80
                end
                object cxgrdbtblvwItensMVPI_DT_EMISSAO: TcxGridDBColumn
                  DataBinding.FieldName = 'MVPI_DT_EMISSAO'
                  Width = 91
                end
                object cxgrdbtblvwItensMVPI_PRODUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'MVPI_PRODUTO'
                end
                object cxgrdbtblvwItensPRD_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_DESCRICAO'
                  Width = 293
                end
                object cxgrdbtblvwItensMVPI_UNIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'MVPI_UNIDADE'
                  Width = 31
                end
                object cxgrdbtblvwItensMVPI_QUANTIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'MVPI_QUANTIDADE'
                  Width = 77
                end
                object cxgrdbtblvwItensMVPI_VALOR_UNITARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'MVPI_VALOR_UNITARIO'
                  Styles.Content = cxstylCor3
                  Width = 87
                end
                object cxgrdbtblvwItensMVPI_VALOR_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'MVPI_VALOR_TOTAL'
                  Styles.Content = cxstylCor3
                  Width = 85
                end
              end
              object cxgrdlvl1: TcxGridLevel
                GridView = cxgrdbtblvwItens
              end
            end
            object pnlTotais: TPanel
              Left = 5
              Top = 330
              Width = 925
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
              TabOrder = 2
              DesignSize = (
                925
                52)
              object lbl4: TLabel
                Left = 798
                Top = 4
                Width = 54
                Height = 13
                Anchors = [akRight, akBottom]
                Caption = 'Diferen'#231'a'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ExplicitLeft = 1068
              end
              object lbl7: TLabel
                Left = 548
                Top = 4
                Width = 76
                Height = 13
                Anchors = [akRight, akBottom]
                Caption = 'Valor Entrada'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ExplicitLeft = 818
              end
              object lbl8: TLabel
                Left = 673
                Top = 4
                Width = 63
                Height = 13
                Anchors = [akRight, akBottom]
                Caption = 'Valor Sa'#237'da'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ExplicitLeft = 943
              end
              object dbedtMVP_VALOR_DIFERENCA: TcxDBCurrencyEdit
                Left = 798
                Top = 19
                Anchors = [akRight, akBottom]
                DataBinding.DataField = 'MVP_VALOR_DIFERENCA'
                DataBinding.DataSource = DMMovProduto.dsTB_MOV_PRODUTO
                Enabled = False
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
                StyleDisabled.BorderColor = clWindowFrame
                StyleDisabled.Color = clCream
                StyleDisabled.TextColor = clBlue
                TabOrder = 0
                Width = 116
              end
              object btnIncluirItem: TBitBtn
                Left = 119
                Top = 10
                Width = 112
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
              object btnAlterarItem: TBitBtn
                Left = 232
                Top = 10
                Width = 112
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
                OnClick = btnAlterarItemClick
              end
              object btnExcluirItem: TBitBtn
                Left = 345
                Top = 10
                Width = 112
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
                OnClick = btnExcluirItemClick
              end
              object btnVisualizarItem: TBitBtn
                Left = 6
                Top = 10
                Width = 112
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
                TabOrder = 4
                OnClick = btnVisualizarItemClick
              end
              object dbedtMVP_VALOR_ENTRADA: TJvDBCalcEdit
                Left = 548
                Top = 19
                Width = 119
                Height = 27
                Flat = False
                ParentFlat = False
                DecimalPlaceRound = True
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Anchors = [akRight, akBottom]
                ParentFont = False
                ShowButton = False
                TabOrder = 5
                DisabledTextColor = clDefault
                DecimalPlacesAlwaysShown = True
                DataField = 'MVP_VALOR_ENTRADA'
                DataSource = DMMovProduto.dsTB_MOV_PRODUTO
              end
              object dbedtMVP_VALOR_SAIDA: TJvDBCalcEdit
                Left = 673
                Top = 19
                Width = 119
                Height = 27
                Flat = False
                ParentFlat = False
                DecimalPlaceRound = True
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Anchors = [akRight, akBottom]
                ParentFont = False
                ShowButton = False
                TabOrder = 6
                DisabledTextColor = clDefault
                DecimalPlacesAlwaysShown = True
                DataField = 'MVP_VALOR_SAIDA'
                DataSource = DMMovProduto.dsTB_MOV_PRODUTO
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 32
    Top = 512
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 128
    Top = 504
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 224
    Top = 504
    PixelsPerInch = 96
  end
end
