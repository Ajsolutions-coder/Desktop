inherited FrmManPedidoCompraNovo: TFrmManPedidoCompraNovo
  Caption = 'Manuten'#231#227'o de Pedido de Compra'
  ClientWidth = 1237
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1253
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1237
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1237
    inherited pgcManutencao: TPageControl
      Width = 1233
      ActivePage = tsControleQualidade
      ExplicitWidth = 1233
      inherited tsDadosPrincipais: TTabSheet
        ExplicitTop = 25
        ExplicitWidth = 1225
        ExplicitHeight = 481
        inherited pnlDadosPrincipais: TPanel
          Width = 1225
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 1225
          object grpCabecalho: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 2
            Width = 1215
            Height = 59
            Margins.Top = 0
            Margins.Bottom = 0
            Align = alTop
            Caption = '| Cabe'#231'alho |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object lbl48: TLabel
              Left = 757
              Top = 15
              Width = 131
              Height = 13
              Caption = 'Descri'#231#227'o Nat de Opera'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl1: TLabel
              Left = 210
              Top = 15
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
              Left = 88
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
            object lbl10: TLabel
              Left = 10
              Top = 15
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
              Left = 321
              Top = 15
              Width = 52
              Height = 13
              Caption = 'Data Envio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl6: TLabel
              Left = 432
              Top = 15
              Width = 88
              Height = 13
              Caption = 'Data Recebimento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl12: TLabel
              Left = 543
              Top = 16
              Width = 61
              Height = 13
              Caption = 'Pedido Forn.'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnAlterarNatOp: TSpeedButton
              Left = 731
              Top = 31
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
              OnClick = btnAlterarNatOpClick
            end
            object btnIncluirNatOp: TSpeedButton
              Left = 705
              Top = 31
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
              OnClick = btnIncluirNatOpClick
            end
            object lbl41: TLabel
              Left = 645
              Top = 15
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
            object Label7: TLabel
              Left = 1022
              Top = 15
              Width = 88
              Height = 13
              Caption = 'C'#243'digo Nota Fiscal'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPDC_DT_EMISSAO: TJvDBDateEdit
              Left = 210
              Top = 31
              Width = 105
              Height = 21
              DataField = 'PDC_DT_EMISSAO'
              DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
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
              Left = 88
              Top = 31
              Width = 116
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PDC_STATUS'
              DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'ABERTO'
                'ENVIADO'
                'PARC. RECEBIDO'
                'RECEBIDO'
                'CANCELADO')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'E'
                'P'
                'R'
                'C')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPDC_ID: TcxDBTextEdit
              Left = 10
              Top = 31
              DataBinding.DataField = 'PDC_ID'
              DataBinding.DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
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
              Width = 72
            end
            object dbedtPDC_DT_ENVIO: TJvDBDateEdit
              Left = 321
              Top = 31
              Width = 105
              Height = 21
              DataField = 'PDC_DT_ENVIO'
              DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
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
            object dbedtPDC_DT_RECEBIMENTO: TJvDBDateEdit
              Left = 432
              Top = 31
              Width = 105
              Height = 21
              DataField = 'PDC_DT_RECEBIMENTO'
              DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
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
            object dbedtPDC_PEDIDO_FORN: TcxDBTextEdit
              Left = 543
              Top = 31
              DataBinding.DataField = 'PDC_PEDIDO_FORN'
              DataBinding.DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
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
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 96
            end
            object dbedtPDC_NATUREZA_OPERACAO: TJvDBComboEdit
              Left = 645
              Top = 31
              Width = 59
              Height = 21
              DataField = 'PDC_NATUREZA_OPERACAO'
              DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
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
              OnButtonClick = dbedtPDC_NATUREZA_OPERACAOButtonClick
              OnExit = dbedtPDC_NATUREZA_OPERACAOExit
            end
            object dbcbbPDC_NATUREZA_OPERACAO: TcxDBLookupComboBox
              Left = 757
              Top = 31
              DataBinding.DataField = 'PDC_NATUREZA_OPERACAO'
              DataBinding.DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.DropDownSizeable = True
              Properties.GridMode = True
              Properties.KeyFieldNames = 'NOP_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'NOP_DESCRICAO'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMNaturezaOperacao.dsPESQUISA_NAT_OP
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.HotTrack = False
              Style.IsFontAssigned = True
              TabOrder = 7
              OnExit = dbedtPDC_NATUREZA_OPERACAOExit
              Width = 259
            end
            object dbedtPDC_NUMERO_NOTA: TcxDBTextEdit
              Left = 1022
              Top = 31
              DataBinding.DataField = 'PDC_NOTA_FISCAL'
              DataBinding.DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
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
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              Width = 96
            end
          end
          object grpFornecedor: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 61
            Width = 1215
            Height = 59
            Margins.Top = 0
            Align = alTop
            Caption = '| Dados do Fornecedor |'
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
            object lbl17: TLabel
              Left = 10
              Top = 15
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
            object lbl23: TLabel
              Left = 854
              Top = 15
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
              Left = 989
              Top = 15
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
              Left = 521
              Top = 15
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
            object btnAlterarCliente: TSpeedButton
              Left = 137
              Top = 30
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
              OnClick = btnAlterarClienteClick
            end
            object btnIncluirCliente: TSpeedButton
              Left = 111
              Top = 30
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
              OnClick = btnIncluirClienteClick
            end
            object Label5: TLabel
              Left = 163
              Top = 15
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
            object edtIERG: TcxTextEdit
              Left = 989
              Top = 30
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBlack
              TabOrder = 4
              Width = 129
            end
            object edtNomeFantasiaApelido: TcxTextEdit
              Left = 521
              Top = 30
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBlack
              TabOrder = 2
              Width = 327
            end
            object dbedtPDC_FORNECEDOR: TJvDBComboEdit
              Left = 10
              Top = 30
              Width = 100
              Height = 21
              DataField = 'PDC_FORNECEDOR'
              DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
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
              OnButtonClick = dbedtPDC_FORNECEDORButtonClick
              OnExit = dbedtPDC_FORNECEDORExit
            end
            object dbcbbPDC_FORNECEDOR: TcxDBLookupComboBox
              Left = 163
              Top = 30
              DataBinding.DataField = 'PDC_FORNECEDOR'
              DataBinding.DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.DropDownSizeable = True
              Properties.GridMode = True
              Properties.ImmediatePost = True
              Properties.KeyFieldNames = 'FOR_PESSOA'
              Properties.ListColumns = <
                item
                  FieldName = 'PES_RSOCIAL_NOME'
                end
                item
                  FieldName = 'PES_FANTASIA_APELIDO'
                end
                item
                  FieldName = 'CID_NOME'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMFornecedor.dsPESQUISA_FORNECEDOR
              TabOrder = 1
              OnExit = dbcbbPDC_FORNECEDORExit
              Width = 352
            end
            object maskCNPJCPF: TcxMaskEdit
              Left = 854
              Top = 30
              Enabled = False
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.EditMask = '00\.000\.000/0000-00;0;_'
              StyleDisabled.TextColor = clBlack
              TabOrder = 3
              Text = '              '
              Width = 129
            end
          end
          object pnlTituloItens: TPanel
            Tag = 50
            Left = 2
            Top = 123
            Width = 1221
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
            object lbl57: TLabel
              Left = 361
              Top = 5
              Width = 117
              Height = 21
              Align = alLeft
              Caption = '      Visualizando:  '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              ExplicitHeight = 16
            end
            object lbl60: TLabel
              Left = 767
              Top = 5
              Width = 5
              Height = 21
              Align = alLeft
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ExplicitHeight = 19
            end
            object Label15: TLabel
              Left = 17
              Top = 5
              Width = 118
              Height = 21
              Align = alLeft
              Caption = 'Pesquisa R'#225'dida:  '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              ExplicitHeight = 16
            end
            object btnIncluirLocal: TSpeedButton
              Left = 918
              Top = 5
              Width = 25
              Height = 21
              Hint = 'Incluir Cliente'
              Margins.Left = 0
              Margins.Right = 0
              Align = alLeft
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
              OnClick = btnIncluirLocalClick
              ExplicitLeft = 943
              ExplicitTop = 4
            end
            object btnAlterarLocal: TSpeedButton
              Left = 943
              Top = 5
              Width = 25
              Height = 21
              Hint = 'Editar Cliente'
              Margins.Left = 0
              Margins.Right = 0
              Align = alLeft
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
              OnClick = btnAlterarLocalClick
              ExplicitLeft = 375
              ExplicitTop = 2
              ExplicitHeight = 27
            end
            object Label23: TLabel
              Left = 772
              Top = 5
              Width = 86
              Height = 21
              Align = alLeft
              Caption = ' Local Estoque: '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              ExplicitHeight = 13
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
              DataBinding.DataSource = DMPedidoCompra.dsLISTA_PEDIDO_COMPRA_ITEM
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
            object dbedtPDCI_DESCRICAO: TcxDBTextEdit
              Left = 589
              Top = 5
              Margins.Left = 0
              Margins.Top = 1
              Margins.Right = 0
              Margins.Bottom = 1
              Align = alLeft
              DataBinding.DataField = 'PDCI_DESCRICAO'
              DataBinding.DataSource = DMPedidoCompra.dsLISTA_PEDIDO_COMPRA_ITEM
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
              Width = 178
            end
            object edtPesquisa: TcxTextEdit
              Left = 135
              Top = 5
              Align = alLeft
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.LookupItemsSorted = True
              Properties.OnChange = edtPesquisaPropertiesChange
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
            object dbedtNF_LOCAL_ESTOQUE: TJvDBComboEdit
              Left = 858
              Top = 5
              Width = 60
              Height = 21
              Margins.Left = 0
              Margins.Right = 0
              Align = alLeft
              DataField = 'PDC_LOCAL_ESTOQUE'
              DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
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
              OnButtonClick = dbedtNF_LOCAL_ESTOQUEButtonClick
              OnExit = dbedtNF_LOCAL_ESTOQUEExit
            end
            object dbcbbNF_LOCAL_ESTOQUE: TcxDBLookupComboBox
              Left = 968
              Top = 5
              Margins.Left = 0
              Margins.Right = 0
              Align = alLeft
              DataBinding.DataField = 'PDC_LOCAL_ESTOQUE'
              DataBinding.DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'LOC_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'LOC_DESCRICAO'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMLocalEstoque.dsPESQUISA_LOCAL_ESTOQUE
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.HotTrack = False
              Style.IsFontAssigned = True
              TabOrder = 4
              Width = 164
            end
          end
          object cxgrdItens: TcxGrid
            Left = 2
            Top = 154
            Width = 1221
            Height = 262
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '3'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            object cxgrdbtblvwItens: TcxGridDBTableView
              PopupMenu = pmOpcoes
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMPedidoCompra.dsLISTA_PEDIDO_COMPRA_ITEM
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'PDCI_SEQUENCIA'
                  Column = cxgrdbclmncxgrdbtblvw1PDCI_SEQUENCIA
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PDCI_VALOR_TOTAL'
                end
                item
                  Format = ',0.0000'
                  Kind = skSum
                  FieldName = 'METRAGEM_CUBICA'
                  Column = cxgrdbtblvwItensMETRAGEM_CUBICA
                end
                item
                  Format = ',0.0000'
                  Kind = skSum
                  FieldName = 'PESO_BRUTO'
                  Column = cxgrdbtblvwItensPESO_BRUTO
                end
                item
                  Format = ',0.0000'
                  Kind = skSum
                  FieldName = 'PESO_LIQUIDO'
                  Column = cxgrdbtblvwItensPESO_LIQUIDO
                end
                item
                  Format = ',0'
                  Kind = skSum
                  FieldName = 'PDCI_VOLUME_ITEM'
                  Column = cxgrdbtblvwItensPDCI_VOLUME_ITEM
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.CellAutoHeight = True
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbclmncxgrdbtblvw1PDCI_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Alignment.Horz = taCenter
                Properties.Images = DMBase.ilCirculosStatus
                Properties.Items = <
                  item
                    Description = 'ABERTO'
                    ImageIndex = 0
                    Value = 'A'
                  end
                  item
                    Description = 'PARCIALMENTE RECEBIDO'
                    ImageIndex = 3
                    Value = 'P'
                  end
                  item
                    Description = 'RECEBIDO'
                    ImageIndex = 1
                    Value = 'R'
                  end>
                Properties.ShowDescriptions = False
                Options.Editing = False
                Options.Focusing = False
                Width = 41
              end
              object cxgrdbclmncxgrdbtblvw1PDCI_SEQUENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_SEQUENCIA'
                Options.Editing = False
                Options.Focusing = False
                Width = 37
              end
              object cxgrdbtblvwItensPRD_CODIGO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_CODIGO'
                Options.Editing = False
                Options.Focusing = False
                Width = 78
              end
              object cxgrdbtblvwItensPRD_REFERENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_REFERENCIA'
                Options.Editing = False
                Options.Focusing = False
                Width = 93
              end
              object cxgrdbclmncxgrdbtblvw1PDCI_PRODUTO: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_PRODUTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
                Width = 73
              end
              object cxgrdbtblvwItensPDCI_VARIACAO: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_VARIACAO'
              end
              object cxgrdbclmncxgrdbtblvw1PDCI_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_DESCRICAO'
                Options.Editing = False
                Options.Focusing = False
                Width = 247
              end
              object cxgrdbclmncxgrdbtblvw1ItensPRD_TIPO_PRODUTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_TIPO_PRODUTO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'REVENDA'
                    ImageIndex = 0
                    Value = 'N'
                  end
                  item
                    Description = 'GRADE'
                    Value = 'G'
                  end
                  item
                    Description = 'MAT.PRIMA'
                    Value = 'M'
                  end
                  item
                    Description = 'USO CONSUMO'
                    Value = 'U'
                  end
                  item
                    Description = 'BALANCA'
                    Value = 'B'
                  end
                  item
                    Description = 'PRODUTO ACABADO'
                  end
                  item
                    Description = 'G'#193'S / COMBUST'#205'VEL'
                    Value = 'C'
                  end
                  item
                    Description = 'PRODUTO EM PROCESSO'
                    Value = 'R'
                  end
                  item
                    Description = 'EMBALAGEM'
                    Value = 'E'
                  end
                  item
                    Description = 'RESTAURANTE'
                    Value = 'R'
                  end
                  item
                    Description = 'KIT'
                    Value = 'K'
                  end
                  item
                    Description = 'ATIVO IMOBILIZADO'
                    Value = 'A'
                  end
                  item
                    Description = 'DESMEMBR'#193'VEL'
                    Value = 'D'
                  end>
                HeaderGlyphAlignmentHorz = taCenter
                Options.Editing = False
                Options.Focusing = False
                Width = 106
              end
              object cxgrdbclmncxgrdbtblvw1PDCI_UNIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_UNIDADE'
                Options.Editing = False
                Options.Focusing = False
                Width = 31
              end
              object cxgrdbclmncxgrdbtblvw1PDCI_QUANTIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_QUANTIDADE'
                PropertiesClassName = 'TcxCalcEditProperties'
                Properties.OnEditValueChanged = cxgrdbclmncxgrdbtblvw1PDCI_QUANTIDADEPropertiesEditValueChanged
                Styles.Content = cxstylCor4
                Width = 89
              end
              object cxgrdbclmncxgrdbtblvw1PDCI_QTDE_RECEBIDA: TcxGridDBColumn
                Caption = 'Qtd Recebida'
                DataBinding.FieldName = 'PDCI_QTDE_RECEBIDA'
                Options.Editing = False
                Options.Focusing = False
                Width = 90
              end
              object cxgrdbclmncxgrdbtblvw1ItensPDCI_VALOR_UNITARIO: TcxGridDBColumn
                Caption = 'Vlr Unit'#225'rio'
                DataBinding.FieldName = 'PDCI_VALOR_UNITARIO'
                Options.Editing = False
                Options.Focusing = False
                Styles.Content = cxstylCor3
                Width = 75
              end
              object cxgrdbtblvwItensPDCI_VALOR_UN_RECEBIDO: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_VALOR_UN_RECEBIDO'
                Options.Editing = False
                Options.Focusing = False
                Width = 92
              end
              object cxgrdbtblvwItensPDCI_VALOR_PEDIDO: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_VALOR_PEDIDO'
                Options.Editing = False
                Options.Focusing = False
                Width = 80
              end
              object cxgrdbtblvwItensPDCI_VALOR_RECEBIDO: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_VALOR_RECEBIDO'
                Options.Editing = False
                Options.Focusing = False
                Width = 87
              end
              object cxgrdbtblvwItensPDCI_DESCONTO: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_DESCONTO'
              end
              object cxgrdbclmnItensPDCI_VALOR_IPI: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_VALOR_IPI'
                Options.Editing = False
                Options.Focusing = False
                Width = 77
              end
              object cxgrdbtblvwItensPDCI_VALOR_ST: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_VALOR_ST'
                Options.Editing = False
                Options.Focusing = False
                Width = 70
              end
              object cxgrdbclmncxgrdbtblvw1ItensPDCI_QTDE_ESTOQUE: TcxGridDBColumn
                Caption = 'Qtd Estoque'
                DataBinding.FieldName = 'PDCI_QTDE_ESTOQUE'
                Options.Editing = False
                Options.Focusing = False
                Width = 73
              end
              object cxgrdbclmncxgrdbtblvw1ESTOQUE_PRODUTO: TcxGridDBColumn
                Caption = 'Estoque Dep'#243'sito'
                DataBinding.FieldName = 'ESTOQUE_PRODUTO'
                Options.Editing = False
                Options.Focusing = False
                Width = 95
              end
              object cxgrdbclmnItensESTOQUE_RESERVADO: TcxGridDBColumn
                DataBinding.FieldName = 'ESTOQUE_RESERVADO'
                Options.Editing = False
                Options.Focusing = False
                Width = 110
              end
              object cxgrdbclmnItensFC_ESTOQUE_DIPONIVEL: TcxGridDBColumn
                DataBinding.FieldName = 'FC_ESTOQUE_DIPONIVEL'
                Options.Editing = False
                Options.Focusing = False
                Width = 104
              end
              object cxgrdbclmncxgrdbtblvw1PRD_ESTOQUE_MINIMO: TcxGridDBColumn
                Caption = 'Estoque M'#237'nimo'
                DataBinding.FieldName = 'PRD_ESTOQUE_MINIMO'
                Options.Editing = False
                Options.Focusing = False
                Width = 87
              end
              object cxgrdbtblvwItensPMAR_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'PMAR_DESCRICAO'
                Options.Editing = False
                Options.Focusing = False
                Width = 159
              end
              object cxgrdbtblvwItensPDCI_FATOR_CONVERSAO: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_FATOR_CONVERSAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'MULTIPLICAR'
                    ImageIndex = 0
                    Value = 'M'
                  end
                  item
                    Description = 'DIVIDIR'
                    Value = 'D'
                  end>
                Visible = False
                Options.Editing = False
                Options.Focusing = False
                Width = 95
              end
              object cxgrdbtblvwItensPDCI_QTDE_CONVERSAO: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_QTDE_CONVERSAO'
                Options.Editing = False
                Options.Focusing = False
                Width = 110
              end
              object cxgrdbtblvwItensPDCI_TIPO_PRODUTO: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_TIPO_PRODUTO'
                Options.Editing = False
                Options.Focusing = False
                Width = 99
              end
              object cxgrdbtblvwItensPDCI_FATOR_VOLUME: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_FATOR_VOLUME'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
                Width = 86
              end
              object cxgrdbtblvwItensPDCI_VOLUME: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_VOLUME'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwItensPDCI_VOLUME_ITEM: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_VOLUME_ITEM'
                Options.Editing = False
                Options.Focusing = False
                Width = 102
              end
              object cxgrdbtblvwItensPDCI_PESO_BRUTO: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_PESO_BRUTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwItensPDCI_PESO_LIQUIDO: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_PESO_LIQUIDO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwItensPRD_LUCRO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_LUCRO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwItensPESO_BRUTO: TcxGridDBColumn
                DataBinding.FieldName = 'PESO_BRUTO'
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwItensPESO_LIQUIDO: TcxGridDBColumn
                DataBinding.FieldName = 'PESO_LIQUIDO'
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwItensMETRAGEM_CUBICA: TcxGridDBColumn
                DataBinding.FieldName = 'METRAGEM_CUBICA'
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwItensPRV_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'PRV_DESCRICAO'
              end
            end
            object cxgrdlvl1: TcxGridLevel
              GridView = cxgrdbtblvwItens
            end
          end
          object Panel2: TPanel
            Left = 2
            Top = 443
            Width = 1221
            Height = 36
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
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
            TabOrder = 5
            object lbl13: TLabel
              AlignWithMargins = True
              Left = 769
              Top = 3
              Width = 84
              Height = 30
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alRight
              Caption = 'Total Pedido:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              ExplicitHeight = 16
            end
            object Label6: TLabel
              AlignWithMargins = True
              Left = 987
              Top = 3
              Width = 100
              Height = 30
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alRight
              Caption = 'Total Recebido:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              ExplicitHeight = 16
            end
            object btnExcluirItem: TcxButton
              Left = 623
              Top = 3
              Width = 126
              Height = 30
              Align = alLeft
              Caption = 'Excluir [F10]'
              DropDownMenu = pmExcluir
              Kind = cxbkDropDownButton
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
              TabOrder = 5
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnExcluirItemClick
            end
            object btnNotaFiscal: TcxButton
              Left = 127
              Top = 3
              Width = 124
              Height = 30
              Align = alLeft
              Caption = 'N. Fiscal [F6]'
              DropDownMenu = pmNfe
              Kind = cxbkDropDownButton
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                424D460E00000000000036000000280000001E0000001E000000010020000000
                000000000000C40E0000C40E0000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000005
                000A0014002C0005001000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000005001B014C26731C8153A40A60
                37860015042F0000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000400260B55228553B774D1A8E8B9EDD9F68EE0BDEF369E6CCA003C
                1A6E000000110000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000001110639084B26912CA4
                66DD83EDB6FFD0FFE4FFE8FDEDFFDCFFE9FF94F2C1FF3EB979EB126237A6061E
                114D010000080000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000013002A0D6B007734CA1CC26BFF5EEF9EFF9FFFC0FFA8F2
                BBFF91E9AFFF9FEDB6FFA1FBBDFF6CF5A4FF2FD079FF0F8C49DB023D1C860006
                0322000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000C00240039
                0F8C02953DF20ACF63FF28F280FF53F68EFE5CE689FF4CDF83FF4AE287FF46DE
                81FF4FE382FF47F284FE24F47AFF09D763FF00AA49FF00521DAA001204360000
                0007000000000000000000000000000000000000000000000000000000000000
                000000000000000000000005001700180444035514B20DA642FF23D76DFF38F2
                81FF38EB78FD33DE72FD3BDD7BFF4BE486FF51E788FF4BE587FF36E179FF1DDA
                67FD12DE61FC12E965FE0EDA5FFF08B144FF036B20CA0123065D000F02310000
                0000000000000000000000000000000000000000000000000000000000000000
                00000020026304741CDB1AAD45FF44D675FF65E68DFF6DE38EFF5FDB86FC53DC
                84FD54E187FF59E48BFF59E58BFF59E58CFF53E389FF4DDB83FD50D77EFC55DE
                7FFF4DE07BFF37D66AFF1BB549FF078426EE014B0CB700000000000000000000
                00000000000000000000000000000000000000000000000000000127045F127A
                27C33DB355EE52B265DF4EAE61E054C16EF26BD288FA76DD95FE71DF93FF6DDF
                91FF6DE092FF6DE090FF71DF94FF79DF98FE75D98FFB62C979F752B265E74DAC
                5FDE3DB056E61A8F32DA035610AD000000000000000000000000000000000000
                000000000000000000000000000000000000000B01170D260F381B3A1C4F172C
                1741103514571C712DA65EBF76EE84DE9DFF88DFA1FF81DC98FF81DD99FF80DB
                97FF88DE9EFF8CE09FFF72CD84F6368E48C617401D6816281840233F30602E4E
                3D71061E0A320000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000000000000001000B0B45
                15735CB16CE689D89BFF94DBA5FF8DD79CFF8DD89CFF8CD69AFF93DBA1FF90DC
                9FFF6EBF7CF1266B32A4000A00180305121343426777080B1414000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000020C0417356A47AC83C794FBB3E4
                BBFFBDE8C5FFB2E3BBFFB2E4BAFFB0E2B9FFB8E9C2FFB9E9C1FF96CE9CF7457F
                4AB70B180E2A83737496EDC9AAF7A38871A9574B405B01010101000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000000060506064B7461B976B77EFF98D4A1FFCEEDD0FFD8F0D9FFCBE9
                CEFFCCEACFFFCAE9CCFFD1EFD6FED4F0D6FFADD6ACF9538956C8434C3FB4C7A5
                8BFFFFD8B4FFFBD2B0FFFAD1AEFFA48A74A90000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000101
                0101436D4A9D78B577FF7BBB89FF93C49AFFADCFADFFA8CBA8FFA7CCA8FFA7CC
                A6FF9FC3A5F98CB48DE8729E72DE5A9367E94B7B4EFFA8826FFFF2CBADFFFFD9
                B9FFFED5B3FFF8D0AFFF564B4359000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000253226416AA7
                72FF6BA37AFF348A5AFF7EA67EFF84AA83FF7FA77FFF6C8C5FFF517350DE2754
                2EBD628256F0A9B689FF60AD71FF8BA274FFE7B69FFFF7CFAFFFFFD8B7FFFAD2
                AEFFC9AA90D10303030300000000000000000000000000000000000000000000
                0000000000000000000000000000000000000A0A0A0A68A175E1CAE0CEFF55CC
                C8FFAEE3DFFFFFFFFFFFC7C2BDFF98785DFFD6B7ACE5D8BBB4F8FFD6AFFFFFD9
                B8FFEBD8B6FF51A769FFAEA985FFE7BAA1FFFDD5B4FFFDD5B1FFF5CDADFD1815
                1419000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000384E3C678FC096FFB5EAEBFF47C3BAFFFDFF
                FFFFC4BBB6FF7D6754FFAB927AFFAD9279FFA78C77FFA78C78FFAF8C7BFF899E
                7BFF4F9E5FFFD1AF93FFEBC2A4FFFED5B3FFF6CFADFB14100D15000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000000060606066AA579E4B4CCB4FF85A28AFFECEEE5FFFAF9F9FFEEEE
                EDFFECEDEEFFE7E9EAFFE6E9EAFFE6E9E9FFE8E7E8FFC2B0ABFF5C9260FF79A2
                6DFFE4B49BFFF8CFAFFFF8D3B3FB1A17151C0000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                00002E40344F68A36EFFD1A383FFF4E0D4FFFDFFFFFFA09389FFC9B4A2FFFFEC
                D3FFFFE7CFFFFFE0C5FFFFFFFBFFD5CFCEFF8D7D67FF5BAC70FFB2A986FFEABE
                A4FFFED6B5FFA18975A600000000000000000000000000000000000000000000
                00000000000000000000110F0E137B6A5D7FB49B86BA2D25202F5E564F5E96C5
                98FF83A675FFE3B8A2FFFCFDFDFFC4B9AFFF755B44FFC4A185FFF6CDAAFFF5C7
                A0FFFFFDF6FFCECDCDFFA7826DFFB6CA9EFF619D66FFE0B39BFFF6CEAFFFFBD3
                B1FF5A4C415F0000000000000000000000000000000000000000000000001616
                1517D1B198D6FAD2B0FFFDD5B3FFF7D0AFFBEEC6A8EFF0D6B4FF67B37EFFABA6
                7EFFE8C7B8FFFFFFFFFFCDC5BEFF8A796DFF957F6FFFCCBDB0FFFEFFFFFFBFB5
                ABFFDCB291FFFFDFBFFF62AB73FFA9A47EFFEABEA2FFFCD2AFFFF5CEACFB6353
                48690000000000000000000000000000000000000000C5AB96C9FED6B5FFFED5
                B4FFFFD5B4FFFFD7B6FFFFD6B5FFFFD5B5FFCCD0ABFF5DAB74FFC4A886FFE8C6
                B4FFFFFEFAFFFFFFFFFFF5F7FAFFFEFFFFFFF5EAE1FFECC4A4FFFFD5B1FFFFD7
                B7FFAEC89DFF6A9C67FFE2B298FFF7CDAAFFFAD2AEFFF4CAA8FF000000000000
                000000000000000000000000000065584D67F2CEAEF2FFD6B4FFFFD6B5FFFFD8
                B6FFFFDAB8FFFFD6B5FFFFDCBCFFAECCA2FF67A773FFD4AE8FFFE9BEA1FFFEDD
                C1FFFFE3C9FFFDDCC1FFFCD1AEFFFDD3B0FFFFD7B7FFFFD4B3FFEDD5B3FF5EA6
                6DFFC1A989FFF5C5A4FFFDD3B0FFDAB79CE60000000000000000000000000000
                000000000000242526389D8D80EAE4C1A7ECD8B89EE3AC927EFDC6A68CFFD0AE
                93D3AA8F79F7DBB69BFF9CC799FF70A976FFD9B297FFE8BEA0FFFDD2B0FFFFD6
                B4FFFED5B3FFFBD1AFFFFFD6B6FFFFD6B5FFFFD6B6FF7EB581FF98A076FFDDB1
                93FF8271618C1B17151D00000000000000000000000000000000000000000A09
                090D676767CE6D686591040404043937366899826EFF20201E2039363480AE90
                78FFFFE6C5FF90C696FF72AB79FFD7B297FFE5BBA0FFF9D1B0FFFFD9B7FFFDD4
                B2FFFDD2AFFFFDD3B0FFFFDDC2FFABC9A3FF8DB188FFA5C6BDFF0E3634490000
                00000000000000000000000000000000000000000000000000005F5E5CB1605E
                5DA3000000000E0D0D1997806FFF52463D581B191837927C69FFCDAC92FFCFAD
                94FF86BA8CFF70AB77FFD1B194FFE3B69DFFFBCCADFFFFD9B8FFFCDBBFFFFBED
                E1FFFFFFFFFFDEEDE3FF8FC099FFA4E4E5FF1B5E5B7C00000000000000000000
                0000000000000000000000000000000000004C494883413F3E6B5E544C8C1817
                171A816E5FE9837161A6000000013C39375C3B3836628D7565DAF1C7A9FFA8CA
                9DFF63AA74FFB8AF89FFA0A38BFFC5DED9FFFFFFFFFFFFFFFFFFFFFFFFFFDBEB
                E0FF8BBB92FFA3E2E3FF145D597C000000000000000000000000000000000000
                000000000000000000001818172123222135A19487FB0E0E0E0E655E59C48973
                62CE000000005248409868625F99C3B1A2EAE7C1A3FFEDC8ABEDC5CFA9FF71B1
                7BFF50A67AFF2FAA9CFF81CCCAFFDBF1F3FFFFFFFFFF99C59EFF97C4A5FF68D2
                D0FF1949455F0000000000000000000000000000000000000000000000000000
                0000000000003432315168656597000000004543427AA99381EB020202023832
                2D634E4947845A5A5B9D89837ED40F0D0C0F5D52485D9486749E3F64498A61A0
                72E745A579FF4BAA87FF70B58AFF45A576FF4DBDB8F52E7B789E030403040000
                0000000000000000000000000000000000000000000000000000000000001111
                101400000000000000001313121323211E250000000000000000000000000000
                00001314151600000000000000000000000000000000262623294D674D898AB9
                8CF8376D49A62C6A678928494A56000000000000000000000000000000000000
                000000000000}
              TabOrder = 1
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnNotaFiscalClick
            end
            object btnImportar: TcxButton
              Left = 375
              Top = 3
              Width = 124
              Height = 30
              Align = alLeft
              Caption = 'Importar [F8]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                424D361200000000000036000000280000003000000018000000010020000000
                000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00B37035FFAF6B30FFAE6A2EFFAE6A2FFFAF6A2FFFAE6A
                2FFFAF6A2FFFAE6A2FFFAF6A2FFFAE6A2FFFAE6A2EFFAE6A2FFFAE6A2FFFAF6C
                31FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF009C9C9CFF9B9B9BFF9B9B9BFF9B9B9BFF9B9B9BFF9B9B
                9BFF9B9B9BFF9B9B9BFF9B9B9BFF9B9B9BFF9B9B9BFF9B9B9BFF9B9B9BFF9B9B
                9BFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00DAB893FFF1E6DBFFF8EFEBFFEADFD2FFF2E8E1FFEDE3D8FFEFE7
                DEFFF0E4DAFFF0E5DBFFF0E6DDFFEEE4D8FFF2EBE0FFF5EEE8FFECE0D2FFECDD
                CDFFD8BA9AFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00B0B0B0FFB9B9B9FFBCBCBCFFB7B7B7FFBABABAFFB8B8B8FFB9B9
                B9FFB9B9B9FFB9B9B9FFB9B9B9FFB8B8B8FFBABABAFFBBBBBBFFB7B7B7FFB7B7
                B7FFC2C2C2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFEFEFFFFFF
                FF00FFFFFF00F1E1CFFFFAF4EEFFFDFBFBFFEFE5DAFFFAF7F4FFF2EAE0FFF8F2
                ECFFF3EFE7FFF4EDE6FFF7F1EDFFF1E9E1FFF9F4F1FFF8F2EDFFF3ECE3FFF9F6
                F1FFE1C8ADFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFEFEFFFFFF
                FF00FFFFFF00B8B8B8FFBDBDBDFFBEBEBEFFB9B9B9FFBDBDBDFFBABABAFFBCBC
                BCFFBBBBBBFFBBBBBBFFBCBCBCFFBABABAFFBDBDBDFFBCBCBCFFBABABAFFBDBD
                BDFFB1B1B1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00DFC19EFFFDFBF5FFDBC1A2FFFFFFFF00CEAE86FFFEFDFDFFD7BC9EFFF1E8
                DDFFE5D4C1FFE2D1B9FFF2EAE3FFD6BA9BFFF9F9F7FFD9BEA1FFFAFBF9FFD4B7
                96FFF3EAE0FFE2C8A9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00C0C0C0FFBEBEBEFFAFAFAFFFBFBFBFFFAAAAAAFFBFBFBFFFAEAEAEFFB9B9
                B9FFB4B4B4FFB3B3B3FFBABABAFFAEAEAEFFBEBEBEFFAFAFAFFFBEBEBEFFAEAE
                AEFFBABABAFFD2D2D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFEFFFFFFFF00FEFD
                FBFFE5CEB1FFFFFFFF00F8F7F3FFFFFFFF00EFE6D9FFFFFFFF00F2E8DFFFFEFD
                FDFFF8F4F0FFF5F0E8FFFFFFFF00F1E8DDFFFFFFFF00F3EBE3FFFFFFFF00F5EF
                E6FFFFFFFF00DCC09DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFD
                FDFFB3B3B3FFBFBFBFFFBDBDBDFFC0C0C0FFB9B9B9FFBFBFBFFFBABABAFFBFBF
                BFFFBDBDBDFFBBBBBBFFBFBFBFFFB9B9B9FFBFBFBFFFBABABAFFC0C0C0FFBDBD
                BDFFBFBFBFFFB1B1B1FFFFFFFF00FFFFFF00FFFFFF00FFFFFEFFFFFFFF00E0C7
                A7FFFBF4EBFFDEC6A8FFECE0D1FFEBE1D2FFC8AD86FFFFFFFF00C8A272FFF8F5
                EFFFE0CCB1FFD9BE9FFFFDFDFCFFC79E6CFFFFFFFF00D5B994FFF5EEE5FFE0CC
                B3FFDFC9AFFFEFE3D3FFD4B288FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00D1D1
                D1FFBCBCBCFFB1B1B1FFB7B7B7FFB7B7B7FFAAAAAAFFBFBFBFFFA7A7A7FFBDBD
                BDFFB2B2B2FFAFAFAFFFBFBFBFFFA6A6A6FFBFBFBFFFADADADFFBBBBBBFFB3B3
                B3FFB2B2B2FFB8B8B8FFC2C2C2FFFFFFFF00FFFFFF00FFFFFF00F8FEFFFFDABB
                92FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFE
                FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00D9BA94FFFFFFFF00FFFFFF00FFFFFF00FDFDFDFFADAD
                ADFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBF
                BFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBF
                BFFFC1C1C1FFBFBFBFFFB9B9B9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00EFDD
                C9FFEFE2D3FFCCA97EFFFFFFFF00C59C67FFE6D5BEFFF5EFE7FFBD9056FFFDFE
                FFFFD8BC9AFFCEAC82FFFFFFFF00BF945DFFEDE0D1FFEDE0D3FFCDA87BFFFFFF
                FF00C49A66FFECE0D0FFE1CEB4FFFFFEFEFFFFFFFF00FFFFFF00FFFFFF00B7B7
                B7FFB8B8B8FFA9A9A9FFC0C0C0FFA6A6A6FFB4B4B4FFBBBBBBFFA2A2A2FFBFBF
                BFFFAEAEAEFFAAAAAAFFBFBFBFFFA4A4A4FFB7B7B7FFB8B8B8FFA9A9A9FFC0C0
                C0FFA6A6A6FFB7B7B7FFB2B2B2FFFFFFFF00FFFFFF00FFFFFF00E2C8A8FFFFFF
                FF00FFFFFF00FDFDFDFFFFFFFF00F7F1EBFFFFFFFF00FFFFFF00F2EDE3FFFFFF
                FF00FDFFFFFFF7F6F4FFFFFFFF00F6F1EBFFFFFFFF00FFFFFF00F9F3EDFFFFFF
                FF00FAF7F3FFFFFFFF00FFFFFF00DDC6AAFFFFFFFF00FFFFFF00C3C3C3FFBFBF
                BFFFBFBFBFFFBFBFBFFFC0C0C0FFBDBDBDFFBFBFBFFFC0C0C0FFBABABAFFBFBF
                BFFFBFBFBFFFBDBDBDFFBFBFBFFFBCBCBCFFC0C0C0FFBFBFBFFFBDBDBDFFC0C0
                C0FFBDBDBDFFC1C1C1FFBFBFBFFFCACACAFFFFFFFF00F3E9D7FFE6D5B4FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFDFFFFFFFF00F9F5EFFFFCF9F6FFFFFFFF00FFFF
                F9FFFFFFFF00FFFFFF00F7F7F6FFFBFEFEFFFCF9F4FFF9F8F3FFFFFFFCFFFDFF
                FAFFFFFFFF00FFFFFF00FFFFFF00DFCCA8FFFFFFFF00E3E3E3FFB3B3B3FFBFBF
                BFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBDBDBDFFBEBEBEFFBFBFBFFFBFBF
                BFFFBFBFBFFFBFBFBFFFBDBDBDFFBFBFBFFFBEBEBEFFBDBDBDFFBFBFBFFFBFBF
                BFFFBFBFBFFFC0C0C0FFBFBFBFFFB2B2B2FFFFFFFF00BD793FFFB9763BFFB774
                3AFFB27036FFB16E34FF9F7732FFA17632FFE2B88EFFE0B88DFFB06D34FFB176
                42FFB16E35FFB16E35FFB16E35FFB06E34FFE2B88EFFE2B88EFFB06D33FFB06E
                34FFB16E35FFB16E34FFB27037FFB37137FFB4723AFF9F9F9FFF9E9E9EFF9D9D
                9DFF9C9C9CFF9C9C9CFF9B9B9BFF9B9B9BFFAEAEAEFFADADADFF9C9C9CFF9E9E
                9EFF9C9C9CFF9C9C9CFF9C9C9CFF9C9C9CFFAEAEAEFFAEAEAEFF9C9C9CFF9C9C
                9CFF9C9C9CFF9C9C9CFF9C9C9CFF9C9C9CFF9D9D9DFFFEFFFFFF6D7A5AFF0FC8
                E6FF6EE9FCFF8DEFFDFF49E0FAFF20D5FAFFE2B88EFFCEB984FF51A89DFF50B0
                B7FF09C1E3FF1BB1CBFF87B4BAFFB98654FFE2B88EFFE2B88EFFB1B7BEFFB2B8
                BEFFB4BABFFFBAC0C6FFA3AAB1FFA16C46FFFFFFFF00FFFFFF009A9A9AFFA5A5
                A5FFB1B1B1FFB4B4B4FFADADADFFA9A9A9FFAEAEAEFFABABABFFA1A1A1FFA4A4
                A4FFA3A3A3FFA1A1A1FFA9A9A9FFA1A1A1FFAEAEAEFFAEAEAEFFADADADFFAEAE
                AEFFAEAEAEFFB0B0B0FFAAAAAAFF9C9C9CFFFFFFFF00FFFFFF0082E0F7FF01B6
                E0FF3DDAFAFF62E7FFFF51E2FFFF4AE4FFFFE4B88DFFE2B88EFF22C2DDFF0BC4
                E6FF09BFDFFF21AEC7FF96B8BEFFA87838FFDCB88BFFE2B88EFFB3B9BFFFB5BA
                BEFFB7BBBFFFBCC0C4FFAEB2B6FFBCC0C2FFFFFFFF00FFFFFF00D2D2D2FFA1A1
                A1FFACACACFFB0B0B0FFAEAEAEFFAEAEAEFFAEAEAEFFAEAEAEFFA5A5A5FFA4A4
                A4FFA3A3A3FFA1A1A1FFABABABFF9C9C9CFFADADADFFAEAEAEFFAEAEAEFFAEAE
                AEFFAEAEAEFFB0B0B0FFACACACFFC4C4C4FFFFFFFF00FFFFFF00A6D5EEFF008F
                D5FF008CD7FF0098DEFF00A9E5FF00A9E9FF01B9F5FFE6B081FFDDA97CFFDFAE
                82FFE3B98FFFE2B58AFFE3B88EFFE3B88EFFD7B888FF9EB6ACFFB6BBBEFFB6B8
                BBFFB9BBBEFFBEC0C1FFB8BABCFFACAFB1FFFFFFFF00FFFFFF00DDDDDDFF9D9D
                9DFF9D9D9DFF9F9F9FFFA1A1A1FFA1A1A1FFA3A3A3FFACACACFFAAAAAAFFABAB
                ABFFAEAEAEFFADADADFFAEAEAEFFAEAEAEFFACACACFFAAAAAAFFAEAEAEFFAEAE
                AEFFAEAEAEFFAFAFAFFFAEAEAEFFB2B2B2FFFFFFFF00FFFFFF00FFFFFF00DAED
                F8FF3F9FDAFF0077CAFF006BBEFF0074C0FF0068BCFF006BB8FF0185C9FFD289
                52FFD68E58FFDB9A68FFCCA57BFFE7BB90FFC5C7CDFFCCCED3FFC7C8CBFFC5C6
                C8FFC9CACBFFCACACBFFC4C4C5FFA9AAABFFEEEEEEFFFFFFFF00FFFFFF00F1F1
                F1FFB4B4B4FF9A9A9AFF989898FF999999FF989898FF989898FF9B9B9BFFA3A3
                A3FFA5A5A5FFA7A7A7FFA9A9A9FFAEAEAEFFB2B2B2FFB3B3B3FFB2B2B2FFB1B1
                B1FFB2B2B2FFB2B2B2FFB1B1B1FFAFAFAFFFF3F3F3FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF0084BCB3FF0C7179FF055CA1FF146587FF00539EFF015294FF055A
                A2FF00529FFF006D05FFD7D1DFFFF5F0F9FFE7E5EBFFDCDEE0FFD7DADAFFD1D1
                D2FFBBBBBCFF9D9D9DFF787878FF565757FFDBDBDBFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00CACACAFF989898FF979797FF9A9A9AFF949494FF949494FF9797
                97FF949494FF898989FFB5B5B5FFBDBDBDFFB9B9B9FFB7B7B7FFB6B6B6FFB4B4
                B4FFAEAEAEFFA7A7A7FF9E9E9EFF959595FFE9E9E9FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF0061B861FF13A700FF2CB300FF149C01FF018206FF006C27FF0063
                4AFF005860FF00791AFFB3C1D7FFECE1EDFFD1CBD2FFABA9ADFF888888FF6B6A
                6BFF5D5D5DFF616161FF9C9C9CFFE0E0E0FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00B8B8B8FF8F8F8FFF929292FF8E8E8EFF8B8B8BFF8C8C8CFF8E8E
                8EFF8F8F8FFF8C8C8CFFB0B0B0FFBABABAFFB3B3B3FFAAAAAAFFA2A2A2FF9A9A
                9AFF979797FF9D9D9DFFC2C2C2FFECECECFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00EEF6EEFF007E00FF11A800FF31CD00FF2DCB00FF1FBE00FF0DAC00FF008F
                00FF007C04FF009000FF94849CFF91808FFF736872FF686368FF646263FF8181
                81FFC6C5C6FFFBFBFBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00F8F8F8FF8A8A8AFF8F8F8FFF959595FF949494FF929292FF8F8F8FFF8B8B
                8BFF8A8A8AFF8C8C8CFFA4A4A4FFA2A2A2FF9B9B9BFF999999FF989898FFB1B1
                B1FFDCDCDCFFFDFDFDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00CEE8CEFF017400FF007D00FF068E00FF0D9A01FF15AC03FF1CB100FF0DB4
                00FF0AA900FF00AB00FF00D20BFF836A80FF8C7D89FFB8B3B7FFEEEDEEFFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00E9E9E9FF898989FF8A8A8AFF8C8C8CFF8E8E8EFF909090FF919191FF9090
                90FF8E8E8EFF8E8E8EFF929292FF9E9E9EFFA9A9A9FFCFCFCFFFF4F4F4FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00D3EFD4FF5DBD61FF099C0FFF009008FF01970AFF009C05FF0DAC
                11FF08C10AFF03BC06FF00CC16FF42C063FFF4F7F5FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00ECECECFFB7B7B7FF929292FF8C8C8CFF8D8D8DFF8D8D8DFF9090
                90FF919191FF909090FF929292FFACACACFFF9F9F9FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00F4FAF4FF95CB99FF33973DFF037511FF017A
                0FFF00810DFF009006FF008803FFCBE7D1FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFFCFCFCFFFA2A2A2FF8B8B8BFF8B8B
                8BFF8B8B8BFF8C8C8CFF8B8B8BFFE8E8E8FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E2EFE4FF82B7
                8BFF137622FF037111FF157D1FFFFBFDFCFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F2F2F2FFC5C5
                C5FF929292FF8B8B8BFF949494FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FDFEFDFFC1DDC3FFA9D0ADFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FEFEFEFFE2E2E2FFD8D8D8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
              OptionsImage.NumGlyphs = 2
              TabOrder = 3
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnImportarClick
            end
            object btnAlterarItem: TcxButton
              Left = 499
              Top = 3
              Width = 124
              Height = 30
              Align = alLeft
              Caption = 'Alterar [F3]'
              DropDownMenu = pmAlterar
              Kind = cxbkDropDownButton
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
              TabOrder = 4
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnAlterarItemClick
            end
            object btnIncluirItem: TcxButton
              Left = 251
              Top = 3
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
              TabOrder = 2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnIncluirItemClick
            end
            object btnVisualizarItem: TcxButton
              Left = 3
              Top = 3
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
            object dbedtPDC_VALOR_PEDIDO: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 859
              Top = 3
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alRight
              DataBinding.DataField = 'PDC_VALOR_PEDIDO'
              DataBinding.DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.ReadOnly = True
              Style.BorderColor = clWindowFrame
              Style.BorderStyle = ebsFlat
              Style.Color = clCream
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.HotTrack = True
              Style.Shadow = False
              Style.IsFontAssigned = True
              TabOrder = 7
              Width = 122
            end
            object dbedtPDC_VALOR_RECEBIDO: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 1093
              Top = 3
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alRight
              DataBinding.DataField = 'PDC_VALOR_RECEBIDO'
              DataBinding.DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.ReadOnly = True
              Style.BorderColor = clWindowFrame
              Style.BorderStyle = ebsFlat
              Style.Color = clCream
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.HotTrack = True
              Style.Shadow = False
              Style.IsFontAssigned = True
              TabOrder = 8
              Width = 122
            end
            object btnReceberTudo: TcxButton
              Left = 749
              Top = 3
              Width = 124
              Height = 30
              Align = alLeft
              Caption = 'Rec. Tudo [F5]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                424D361200000000000036000000280000003000000018000000010020000000
                000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
                FF000391C9FF0391C9FF0391C9FF0391C9FFFF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF009B9B9BFF9B9B9BFF9B9B9BFF9B9B9BFFFF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000391C9FF0391C9FF0391
                C9FF00BCEEFF00ADE1FF0391C9FF00BFF2FF0391C9FF0391C9FF0391C9FFFF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF009B9B9BFF9B9B9BFF9B9B
                9BFFA9A9A9FFA3A3A3FF9B9B9BFFABABABFF9B9B9BFF9B9B9BFF9B9B9BFFFF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000391C9FF58E8FBFF58E8
                FBFF21DBFFFF06B7E7FF0391C9FF00D1FFFF00D1FFFF00CBFCFF0391C9FF00A0
                DBFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF009B9B9BFFD1D1D1FFD1D1
                D1FFBDBDBDFFA8A8A8FF9B9B9BFFAFAFAFFFAFAFAFFFAFAFAFFF9B9B9BFFA1A1
                A1FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000391C9FF8BF9FDFF8BF9
                FDFF58E8FBFF19BBE6FF0391C9FF00D1FFFF00CEFFFF00CEFFFF0391C9FFFF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF009B9B9BFFE7E7E7FFE7E7
                E7FFD1D1D1FFAFAFAFFF9B9B9BFFAFAFAFFFAFAFAFFFAFAFAFFF9B9B9BFFFF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000391C9FF8BF9FDFF97FB
                FDFF73E9F3FF18B0DAFF0391C9FF00BFF2FF00CAFAFF00D1FFFF0391C9FF7E3A
                20FFAD2F00FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF009B9B9BFFE7E7E7FFEBEB
                EBFFD9D9D9FFABABABFF9B9B9BFFABABABFFAEAEAEFFAFAFAFFF9B9B9BFF8989
                89FF8F8F8FFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000391C9FF32C0E2FF21B3
                DCFF21B3DCFF42C4E0FF2BC0E5FF05A6D7FF009FD5FF00B0E6FF05A6D7FF8854
                39FF89281EFF67213AFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00B43D00FFB43D00FFFF00FF00FF00FF009B9B9BFFB8B8B8FFAFAF
                AFFFAFAFAFFFBEBEBEFFB7B7B7FFA2A2A2FF9F9F9FFFA6A6A6FFA2A2A2FF9797
                97FF8C8C8CFF808080FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00929292FF929292FFFF00FF00FF00FF00FF00FF000094CCFF0B86
                AFFF179FC7FF2BC0E5FF19BBE6FF00A9E1FF0391C9FF0391C9FF3B7D9BFFB89F
                99FF2E239CFF0000A5FF0002B3FF0005A9FF0006A6FF0003A1FF00009FFF0000
                9FFF36166EFF561B43FF561B43FF2B096EFFFF00FF00FF00FF009B9B9BFF9494
                94FFA3A3A3FFB7B7B7FFAFAFAFFFA3A3A3FF9B9B9BFF9B9B9BFF9F9F9FFFD0D0
                D0FF969696FF8B8B8BFF919191FF8D8D8DFF8C8C8CFF8A8A8AFF898989FF8989
                89FF7F7F7FFF777777FF777777FF797979FFFF00FF00FF00FF00FF00FF009465
                52FF885439FF5F4E45FFFF00FF00FF00FF00FF00FF00FF00FF00562F5AFFB76D
                53FF201EACFF002CEEFF0161ECFF0157EBFF0026E7FF0021DCFF001ED7FF011A
                D0FF0015CDFF0012C4FF052ACAFF0038BEFF000CA2FFFF00FF00FF00FF00A6A6
                A6FF979797FF8B8B8BFFFF00FF00FF00FF00FF00FF00FF00FF00808080FFB4B4
                B4FF9B9B9BFFA9A9A9FFA8A8A8FFA8A8A8FFA6A6A6FFA2A2A2FF9F9F9FFF9D9D
                9DFF9B9B9BFF989898FF9C9C9CFF969696FF8B8B8BFFFF00FF00A41900FFCB8F
                78FFB76D53FFA42600FFA42600FFA42600FFCE5300FFCE5300FF561B43FF8A2A
                08FF1A0A94FF0037F2FF0289F5FF0289F5FF002CEEFF0026E7FF0021DCFF0021
                DCFF011AD0FF0219C8FF0289F5FF0289DBFF011CABFFFF00FF008B8B8BFFCBCB
                CBFFB4B4B4FF8B8B8BFF8B8B8BFF8B8B8BFF9C9C9CFF9C9C9CFF777777FF8484
                84FF898989FFABABABFFACACACFFACACACFFA9A9A9FFA6A6A6FFA2A2A2FFA2A2
                A2FF9D9D9DFF9B9B9BFFACACACFFA2A2A2FF8F8F8FFFFF00FF00952A00FFB76D
                53FFAF5427FF952A00FF9D3101FF9D3101FFB14B0EFFB14B0EFF3C165EFF3616
                6EFF0C0DA2FF0006B0FF0002B3FF0002AFFF0009ACFF0003A3FF0000A3FF0000
                9FFF00009CFF01029EFF01029EFF01029EFFFF00FF00FF00FF00858585FFB4B4
                B4FF9F9F9FFF858585FF898989FF898989FF969696FF969696FF787878FF7F7F
                7FFF8F8F8FFF909090FF919191FF8F8F8FFF8F8F8FFF8B8B8BFF8B8B8BFF8989
                89FF888888FF898989FF898989FF898989FFFF00FF00FF00FF00FF00FF009547
                14FF893000FF803B01FF803B01FF803B01FF6A4C06FF6A4C06FF282179FF000B
                D7FF020DB6FF0917BBFF0012C4FF020DB6FF000DBBFF1A29CAFF4A54CAFF5355
                C4FF4A54CAFF0917BBFF00009BFF010099FFFF00FF00FF00FF00FF00FF008D8D
                8DFF808080FF7D7D7DFF7D7D7DFF7D7D7DFF777777FF777777FF878787FF9F9F
                9FFF939393FF989898FF989898FF939393FF949494FFA5A5A5FFB8B8B8FFB9B9
                B9FFB8B8B8FF989898FF878787FF878787FFFF00FF00FF00FF000F8F26FF0F8F
                26FF109028FF109028FF109028FF139229FF139229FF118C1EFF28937EFF0C0B
                B5FF604D9CFF2D32BAFF010CC3FF0219C8FF4363F5FF8FA0EEFF9396D5FF6474
                E0FFA399CBFF7D7FD8FF222DC0FF00009BFFFF00FF00FF00FF00898989FF8989
                89FF8A8A8AFF8A8A8AFF8A8A8AFF8B8B8BFF8B8B8BFF888888FF949494FF9797
                97FFA7A7A7FFA6A6A6FF989898FF9B9B9BFFC7C7C7FFE2E2E2FFDADADAFFCBCB
                CBFFD8D8D8FFD2D2D2FFA4A4A4FF878787FFFF00FF00FF00FF001D9933FF44E7
                83FF3DDD79FF3CDB77FF37D772FF3CDB77FF40DB78FF159022FF2E9E69FF896B
                9FFFF0C196FF2D32BAFF010CC3FF0219C8FF3546D0FF3546D0FF222DC0FF0219
                C8FF2D32BAFF3F38A8FF191DACFF00009CFFFF00FF00FF00FF00939393FFC1C1
                C1FFBBBBBBFFB9B9B9FFB6B6B6FFB9B9B9FFBBBBBBFF8B8B8BFF9B9B9BFFB4B4
                B4FFD7D7D7FFA6A6A6FF989898FF9B9B9BFFB2B2B2FFB2B2B2FFA4A4A4FF9B9B
                9BFFA6A6A6FFA3A3A3FF989898FF888888FFFF00FF00FF00FF001D9831FF4AE5
                82FF41D975FF3DD570FF3CD26EFF38CF6CFF33C663FF138D1FFF2B9C6BFFA78E
                AFFFFFCE99FF222DC0FF010CC3FF020DB6FF0002B3FF0000ABFF0001A8FF0200
                A0FF00009FFF00009CFF010099FF03029AFFFF00FF00FF00FF00929292FFC3C3
                C3FFBBBBBBFFB7B7B7FFB6B6B6FFB3B3B3FFADADADFF8A8A8AFF999999FFBEBE
                BEFFDCDCDCFFA4A4A4FF989898FF939393FF919191FF8E8E8EFF8D8D8DFF8A8A
                8AFF898989FF888888FF878787FF888888FFFF00FF00FF00FF001D9831FF4FE9
                85FF45DC79FF41D975FF3DD570FF3DD570FF33C663FF138D1FFF2B9C6BFFA78E
                AFFFF1CAA8FF1722BBFFA78EAFFFBFAAB4FFB799A1FFB89899FFB89899FFB898
                99FFB89899FFBA9A9AFFBA9A9AFF000D93FFFF00FF00FF00FF00929292FFC7C7
                C7FFBDBDBDFFBBBBBBFFB7B7B7FFB7B7B7FFADADADFF8A8A8AFF999999FFBEBE
                BEFFDCDCDCFF9E9E9EFFBEBEBEFFCDCDCDFFC5C5C5FFC5C5C5FFC5C5C5FFC5C5
                C5FFC5C5C5FFC6C6C6FFC6C6C6FF848484FFFF00FF00FF00FF001D9933FF53EE
                8AFF49E07DFF43DC79FF41D975FF41D975FF35CC68FF138D1FFF2B9C6BFFA399
                CBFFE7D4CCFF1722BBFFFBF1DDFFFFF3C7FFFFEBB8FFFFE0A3FFFFDB99FFFFDB
                99FFFFDB99FFFFE09AFFFFDB99FF000D93FFFF00FF00FF00FF00939393FFCACA
                CAFFC0C0C0FFBCBCBCFFBBBBBBFFBBBBBBFFB0B0B0FF8A8A8AFF999999FFCBCB
                CBFFE4E4E4FF9E9E9EFFEBEBEBFFEBEBEBFFE6E6E6FFDFDFDFFFDCDCDCFFDCDC
                DCFFDCDCDCFFDCDCDCFFDCDCDCFF848484FFFF00FF00FF00FF00209A34FF58F1
                8DFF4CE480FF49E07DFF45DC79FF43DC79FF38CF6CFF138D1FFF29996BFFA399
                CBFFE7D4CCFF1722BBFFFBF1DDFFFBF1DDFFFDE8C7FFFDDFB8FFFED6A5FFFFCE
                99FFFFCE99FFFED79CFFE0BB9DFF000D93FFFF00FF00FF00FF00949494FFCDCD
                CDFFC3C3C3FFC0C0C0FFBDBDBDFFBCBCBCFFB3B3B3FF8A8A8AFF979797FFCBCB
                CBFFE4E4E4FF9E9E9EFFEBEBEBFFEBEBEBFFEBEBEBFFE5E5E5FFDFDFDFFFDCDC
                DCFFDCDCDCFFDDDDDDFFD3D3D3FF848484FFFF00FF00FF00FF00209A34FF5BF5
                92FF4FE985FF4CE480FF49E07DFF47E07CFF3CD26EFF158E1FFF24956CFF7D7F
                D8FFC9C7E3FF1722BBFFF9F8F4FFF9F8F4FFFBF1DDFFFDE8C7FFFDDFB8FFFED6
                A5FFFED79CFFFFE09AFFC39D97FF000D93FFFF00FF00FF00FF00949494FFD0D0
                D0FFC7C7C7FFC3C3C3FFC0C0C0FFBFBFBFFFB6B6B6FF8B8B8BFF939393FFC6C6
                C6FFE2E2E2FF9E9E9EFFEBEBEBFFEBEBEBFFEBEBEBFFEBEBEBFFE5E5E5FFDFDF
                DFFFDDDDDDFFDCDCDCFFC8C8C8FF848484FFFF00FF00FF00FF00229C35FF5FFA
                96FF55ED89FF51E985FF4EE581FF4CE582FF42D673FF168E1FFF2CA670FF052A
                CAFF1A29CAFF1722BBFF5355C4FF5355C4FF5551B5FF544DB1FF5A4CA9FF5A4C
                A9FF5A4CA9FF604D9CFF000D93FFFF00FF00FF00FF00FF00FF00969696FFD3D3
                D3FFCBCBCBFFC7C7C7FFC4C4C4FFC3C3C3FFBABABAFF8B8B8BFF9E9E9EFF9C9C
                9CFFA5A5A5FF9E9E9EFFB9B9B9FFB9B9B9FFB3B3B3FFAFAFAFFFABABABFFABAB
                ABFFABABABFFA7A7A7FF848484FFFF00FF00FF00FF00FF00FF00239D37FF64FD
                9DFF58F18DFF55ED89FF51E985FF4FE985FF44D875FF148B21FF3CCE5CFF1754
                A0FF000BD7FF0012C4FF0000B4FF0000ABFF0000A5FF0000A0FF00009FFF0005
                94FF000D93FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00979797FFD7D7
                D7FFCDCDCDFFCBCBCBFFC7C7C7FFC7C7C7FFBBBBBBFF898989FFB4B4B4FF9393
                93FF9F9F9FFF989898FF929292FF8E8E8EFF8B8B8BFF8A8A8AFF898989FF8585
                85FF848484FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00219B35FF64FD
                9DFF5FFA96FF5BF592FF55ED89FF55ED89FF4BDD79FF158C20FF36BC61FF1142
                C1FF001CF1FF001ED7FF0012C4FF020DB6FF0009ACFF0003A3FF0000A3FF0513
                94FF0F8018FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00959595FFD7D7
                D7FFD3D3D3FFD0D0D0FFCBCBCBFFCBCBCBFFC0C0C0FF8A8A8AFFABABABFF9E9E
                9EFFAAAAAAFF9F9F9FFF989898FF939393FF8F8F8FFF8B8B8BFF8B8B8BFF8787
                87FF838383FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001A90
                29FF29A640FF58F18DFF58F18DFF5FFC98FF4DE07BFF158922FF41D168FF2271
                9FFF000BD7FF000BD7FF0005C3FF0000B8FF0002AFFF0000A5FF0001A8FF0A33
                80FF0F8018FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008E8E
                8EFF9C9C9CFFCDCDCDFFCDCDCDFFD4D4D4FFC2C2C2FF898989FFB7B7B7FF9797
                97FF9F9F9FFF9F9F9FFF979797FF939393FF8F8F8FFF8B8B8BFF8D8D8DFF8181
                81FF838383FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00219B35FF1A9029FF24A33AFF56ED8AFF168B24FF48DD73FF4DDE
                8BFF2B948AFF277E9AFF257797FF257797FF247C92FF2B948AFF28937EFF2FAC
                6EFF0F8018FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00959595FF8E8E8EFF999999FFCBCBCBFF8A8A8AFFBFBFBFFFC1C1
                C1FF969696FF979797FF959595FF959595FF939393FF969696FF949494FFA1A1
                A1FF838383FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00158922FF13871DFF219B35FF24A3
                3AFF22A134FF1E9C2EFF1C982CFF1A9629FF189225FF159022FF158E1FFF1387
                1DFF0F8018FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                FF00FF00FF00FF00FF00FF00FF00FF00FF00898989FF878787FF959595FF9999
                99FF979797FF949494FF929292FF909090FF8E8E8EFF8B8B8BFF8B8B8BFF8787
                87FF838383FFFF00FF00FF00FF00FF00FF00FF00FF00}
              OptionsImage.NumGlyphs = 2
              TabOrder = 6
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnReceberTudoClick
            end
          end
          object pnlButoon: TPanel
            Left = 2
            Top = 416
            Width = 1221
            Height = 27
            Align = alBottom
            BevelOuter = bvNone
            Caption = 'pnlButoon'
            ShowCaption = False
            TabOrder = 4
            object lblLayout: TLabel
              AlignWithMargins = True
              Left = 879
              Top = 3
              Width = 65
              Height = 21
              Align = alRight
              Caption = 'Layout Grid'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              ExplicitHeight = 13
            end
            object ActionToolBar1: TActionToolBar
              Left = 0
              Top = 0
              Width = 876
              Height = 27
              ActionManager = actmgrLegenda
              Align = alClient
              Caption = 'ActionToolBar1'
              Color = clMenuBar
              ColorMap.DisabledFontColor = 10461087
              ColorMap.HighlightColor = clWhite
              ColorMap.BtnSelectedFont = clBlack
              ColorMap.UnusedColor = clWhite
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              Spacing = 0
            end
            object btnLayouts: TcxButton
              AlignWithMargins = True
              Left = 1195
              Top = 3
              Width = 23
              Height = 21
              Hint = 'Configurar Grid'
              Margins.Left = 0
              Align = alRight
              Caption = 'Configurar Grid'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                424D360400000000000036000000280000001000000010000000010020000000
                000000000000C40E0000C40E0000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000010000
                000A0D0A0865251A17EC5A4238EC1A13105C0000000700000000000000000000
                000000000000000000000000000000000000000000000000000100000009130E
                0C6968554CFEC9AA97FFC8AA97FF584037EA0000000E00000000000000000000
                00000000000000000001000000060000000B0000000D00000010181210697763
                58FED8BBAAFFD8BBA8FFDCC9BCFF5C433AEC0000000D00000002000000060000
                000A0000000D01010119271C1788422D25D84B332BFF3D2921E6836E63FEDCC1
                B2FFDCC2B0FFEAD7CCFF917B71FE1F16145F0000000500000006806054BDC3A3
                96FFCCB5ADFF7A6057FF937A6FFFBFA99CFFDEC8BAFFC7B0A2FFE0C8B8FFDFC7
                B7FFE9DACFFF9B857BFF95827AEC000000100000000100000008B78A79FFF6F0
                ECFFAB9991FFA08A80FFEEE1D9FFF5EDE7FFF0E4DBFFE9D6C8FFE2CCBDFFE2CE
                BFFFA08A80FFBDAFA7FFCDB7AEFF0000000D0000000000000008B98F7EFFF5EF
                EBFF8D7368FFC8B6ADFFB4A098FF8F766AFFB09C93FFD8C8BFFFE5CEBFFFD1B9
                ABFF82675DFFEDE6E0FFB89182FF0000000C0000000000000007BE9381FFD3B6
                A9FF8B6F63FFB7A299FFAE9286FFCDAFA2FFAA8E82FFAF9B92FFE6D1C3FFE6D2
                C7FF7E6459FFF1E9E4FFAE806FFF0000000B0000000000000007C19786FFF7F3
                F0FF9D857AFFC7B8B0FFD5B8ABFFF8F1EDFFEAE2DDFF71574DFFE7D4C6FFD2C0
                B8FF8C746AFFF4ECE8FFB18473FF0000000B0000000000000006C59C8BFFFBF7
                F5FFF8F2EEFFF9F2EEFFD9BCAFFFF6F0ECFFA99891FF937C72FFEEE0D8FFB09C
                92FFB9A9A2FFF7F0ECFFB58877FF0000000A0000000000000006C9A08FFFDCC1
                B5FFDCC0B3FFDCC0B3FFDABEB2FF9D8175FF8F7A72FFCABAB2FFB6A297FF9C80
                73FFD6B8AEFFDABCB1FFB88D7BFF0000000A0000000000000005CCA493FFFDF9
                F8FFFBF6F4FFFBF7F4FFDBC0B5FFAC958AFF987D6FFFA58E85FFB79C90FFF6F0
                EDFFFAF5F2FFFBF6F3FFBC907FFF000000090000000000000005CFA897FFFDFA
                F9FFFBF7F5FFFCF7F5FFDFC5B8FFFAF6F3FFFAF5F3FFF9F5F3FFDDC3B6FFFCF7
                F5FFFBF7F4FFFBF7F4FFC09584FF000000080000000000000004C38A5BFFE6C7
                9EFFD6A771FFD6A56FFFB67948FFD5A26AFFD49F69FFD49E65FFB47443FFD399
                61FFD2985FFFD1965EFFB37240FF000000080000000000000004C58E5EFFF2DB
                B5FFF2DAB3FFF0D7B0FFC6966BFFEFD4AAFFEFD2A7FFEECFA4FFBE895BFFEBCB
                9CFFEAC99AFFEAC696FFB67744FF000000070000000000000002936A48BFC68E
                60FFC58D5FFFC48C5CFFC38A5BFFC28958FFC08756FFC08554FFBE8352FFBD81
                50FFBB7F4DFFBA7E4CFF895C36C10000000400000000}
              PaintStyle = bpsGlyph
              ParentShowHint = False
              ShowHint = True
              TabOrder = 3
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnLayoutsClick
            end
            object cbbLayout: TcxLookupComboBox
              AlignWithMargins = True
              Left = 950
              Top = 3
              Align = alRight
              ParentFont = False
              Properties.KeyFieldNames = 'LAY_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'LAY_DESCRICAO'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListOptions.SyncMode = True
              Properties.ListSource = DMLayoutGrid.dsLISTA_LAYOUT
              Properties.OnEditValueChanged = cbbLayoutPropertiesEditValueChanged
              TabOrder = 1
              Width = 216
            end
            object btnSalvarLayout: TcxButton
              AlignWithMargins = True
              Left = 1169
              Top = 3
              Width = 23
              Height = 21
              Hint = 'Configurar Grid'
              Margins.Left = 0
              Align = alRight
              Caption = 'Configurar Grid'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                424D360400000000000036000000280000001000000010000000010020000000
                000000000000C40E0000C40E0000000000000000000000000004000000130000
                001E000000200000002000000020000000210000002100000021000000220000
                0022000000220000002300000021000000160000000500000012281E16CB3729
                1EFF463A31FFBD8150FFBC7E4DFFB97949FFB67646FFB37141FFB06D3DFFAD68
                39FFAB6535FF42362EFF3D3026FF241A13CE00000015000000193B2C21FF685C
                54FF483C34FFE8C28BFFE7C088FFE6BD85FFE5BB81FFE4B87CFFE3B579FFE2B2
                76FFE2B273FF443931FF51433AFF34261DFF0000001E000000183E2F24FF6C60
                57FF4A3F37FFD9B27DFFD8B07BFFD7AE77FFD7AB74FFD6A970FFD5A66DFFD4A5
                6AFFD4A268FF473B33FF5B4F47FF37291EFF0000001D00000016403126FF6F64
                5CFF4C4038FFFFFFFFFFF7F1EBFFF7F0EBFFF7F0EBFFF7EFEBFFF6EFEAFFF6EF
                EAFFF6EFE9FF463B34FF5D5249FF3A2C21FF0000001B00000014443429FF7367
                5FFF4F443CFFFFFFFFFFF8F2EDFFF8F1EDFFF7F1EDFFF7F0EDFFF8F1EBFFF7F0
                EBFFF7F0ECFF4A4037FF5F534BFF3D2E23FF000000190000001246372CFF776B
                63FF50453DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFF4E433BFF61544CFF403126FF0000001700000010493A2FFF796E
                66FF50453DFF61564EFF60564EFF60554DFF5F544CFF5E544CFF5E534BFF5D52
                4AFF5C5249FF5B5149FF61554DFF433429FF000000150000000E4C3D32FF7C70
                6AFF674E44FF654B42FF634A41FF61473FFF5F473EFF5C443CFF5B433AFF5941
                39FF584038FF573F37FF63574FFF46362DFF000000130000000D4E3F35FF8074
                6DFF6B5248FFF4ECE6FFE9DACEFFE9D8CDFFE9D8CCFFE9D8CBFFE8D7CAFFF3EA
                E2FFF3E9E2FF5A4139FF645850FF483A2FFF000000110000000B514236FF8277
                70FF70564DFFF9F5F2FFF4EAE4FFF1E6DEFFEBDCD2FFE9D9CCFF4E413DFF6053
                4CFFF3EAE3FF5D453CFF655951FF4C3D32FF0000000F00000009534439FF857A
                73FF755A50FFFAF6F3FFF5EDE7FFF4EDE6FFF4ECE6FFEFE2DAFF493D38FF5A4D
                46FFF4EBE4FF60483FFF655A52FF4F3F34FF0000000D0000000755453AFF887D
                76FF795E54FFFAF6F4FFF5EEE9FFF5EDE7FFF4EDE7FFF4ECE6FF473A36FF483D
                36FFE9D9CDFF644C43FF675A52FF514137FF0000000B0000000657483DFF8980
                79FF7C6157FFFAF7F4FFFAF6F4FFFAF6F4FFFAF6F3FFFAF6F3FFFAF5F2FFF5EE
                E9FFF4ECE6FF695046FF82776FFF534439FF000000090000000342352EC05849
                3DFF7F645AFF998178FF967F75FF937A72FF8E786DFF8B7269FF866E64FF8269
                5FFF7D645BFF6E544AFF56453BFF3F332BC20000000500000000000000020000
                0003000000040000000400000004000000040000000500000005000000050000
                00050000000500000006000000060000000400000001}
              OptionsImage.ImageIndex = 4
              PaintStyle = bpsGlyph
              ParentShowHint = False
              ShowHint = True
              TabOrder = 2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnSalvarLayoutClick
            end
          end
        end
      end
      inherited tsCamposPersonalizados: TTabSheet
        ExplicitTop = 25
        ExplicitWidth = 1225
        ExplicitHeight = 481
        inherited pnlCamposPers: TPanel
          Width = 1225
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 1225
          inherited dxlytcntrlPersonalizado: TdxLayoutControl
            Width = 1221
            ExplicitWidth = 1221
          end
          inherited pnlControleCamposPersLayout: TPanel
            Width = 1215
            StyleElements = [seFont, seClient, seBorder]
            ExplicitWidth = 1215
            inherited btnDesfazerCamposPersLayout: TcxButton
              Left = 1190
              TabOrder = 5
              ExplicitLeft = 1190
            end
            inherited btnResetarCamposPersLayout: TcxButton
              Left = 1165
              TabOrder = 4
              ExplicitLeft = 1165
            end
            inherited btnCamposPersLayout: TcxButton
              Left = 1065
              TabOrder = 0
              ExplicitLeft = 1065
            end
            inherited btnSalvarCamposPersLayout: TcxButton
              Left = 1090
              TabOrder = 1
              ExplicitLeft = 1090
            end
            inherited btnExportarCamposPersLayout: TcxButton
              Left = 1140
              TabOrder = 3
              ExplicitLeft = 1140
            end
            inherited btnImportarCamposPersLayout: TcxButton
              Left = 1115
              TabOrder = 2
              ExplicitLeft = 1115
            end
          end
        end
      end
      object tsObservacao: TTabSheet [2]
        Caption = 'Observa'#231#227'o'
        ImageIndex = 76
        object pnlObservacoes: TPanel
          Left = 0
          Top = 0
          Width = 1225
          Height = 481
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlObservacoes'
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object dbmmoPDC_OBSERVACAO: TcxDBMemo
            Left = 2
            Top = 2
            Align = alClient
            DataBinding.DataField = 'PDC_OBSERVACAO'
            DataBinding.DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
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
            Height = 477
            Width = 1221
          end
        end
      end
      inherited tsFotosPadrao: TTabSheet
        ExplicitTop = 25
        ExplicitWidth = 1225
        ExplicitHeight = 481
        inherited pnlFotosPadrao: TPanel
          Width = 1225
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 1225
          inherited pnlControleFotoPadrao: TPanel
            Width = 1221
            StyleElements = [seFont, seClient, seBorder]
            ExplicitWidth = 1221
          end
          inherited pnlFotosPadrao1: TPanel
            Width = 1221
            StyleElements = [seFont, seClient, seBorder]
            ExplicitWidth = 1221
            inherited edtPesquisaFotoPadrao: TcxTextEdit
              ExplicitWidth = 1217
              Width = 1217
            end
            inherited cxgrdFotosPadrao: TcxGrid
              Width = 1211
              ExplicitWidth = 1211
            end
          end
        end
      end
      object tsLote: TTabSheet
        Caption = 'Lotes'
        ImageIndex = 69
        object Panel6: TPanel
          Left = 0
          Top = 0
          Width = 1225
          Height = 481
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
          object grpItens: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 2
            Width = 732
            Height = 474
            Margins.Top = 0
            Align = alLeft
            Caption = '| Produtos Nota Fiscal |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 0
            object cxgrdProdLote: TcxGrid
              Left = 2
              Top = 15
              Width = 728
              Height = 457
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwProdLote: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                OnFocusedRecordChanged = cxgrdbtblvwProdLoteFocusedRecordChanged
                DataController.DataSource = DMPedidoCompra.dsLISTA_PRODUTOS
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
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
                object cxgrdbtblvwProdLoteNFI_PRODUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PDCI_PRODUTO'
                  Visible = False
                end
                object cxgrdbtblvwProdLotePRD_CODIGO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_CODIGO'
                  Width = 71
                end
                object cxgrdbtblvwProdLotePRD_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_DESCRICAO'
                  Width = 420
                end
                object cxgrdbtblvwProdLoteNFI_UNIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'PDCI_UNIDADE'
                end
                object cxgrdbtblvwProdLoteNFI_QUANTIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'PDCI_QUANTIDADE'
                  Styles.Content = cxstylCor3
                  Width = 83
                end
                object cxgrdbtblvwProdLoteFC_QTDE_FALTANTE: TcxGridDBColumn
                  DataBinding.FieldName = 'FC_QTDE_FALTANTE'
                  OnCustomDrawCell = cxgrdbtblvwProdLoteFC_QTDE_FALTANTECustomDrawCell
                  Width = 79
                end
                object cxgrdbtblvwProdLoteNFI_QTDE_ESTOQUE: TcxGridDBColumn
                  DataBinding.FieldName = 'PDCI_QTDE_ESTOQUE'
                end
                object cxgrdbtblvwProdLoteNFI_FATOR_CONVERSAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PDCI_FATOR_CONVERSAO'
                  Visible = False
                  Width = 99
                end
                object cxgrdbtblvwProdLoteNFI_QTDE_CONVERSAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PDCI_QTDE_CONVERSAO'
                  Visible = False
                end
                object cxgrdbtblvwProdLoteQTDE_LOTE: TcxGridDBColumn
                  DataBinding.FieldName = 'QTDE_LOTE'
                end
              end
              object cxGridLevel4: TcxGridLevel
                GridView = cxgrdbtblvwProdLote
              end
            end
          end
          object grpLotes: TGroupBox
            AlignWithMargins = True
            Left = 743
            Top = 2
            Width = 477
            Height = 474
            Margins.Top = 0
            Align = alClient
            Caption = '| Lotes |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 1
            object cxgrdLotes: TcxGrid
              Left = 2
              Top = 15
              Width = 473
              Height = 423
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwLotes: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = DMPedidoCompra.dsLISTA_LOTES
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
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
                object cxgrdbtblvwLotesLOT_LOTE: TcxGridDBColumn
                  DataBinding.FieldName = 'LOT_LOTE'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  GroupSummaryAlignment = taCenter
                  Width = 187
                end
                object cxgrdbtblvwLotesLOT_VALIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'LOT_VALIDADE'
                  PropertiesClassName = 'TcxDateEditProperties'
                  Properties.UseNullString = True
                  Width = 84
                end
                object cxgrdbtblvwLotesLMOV_QUANTIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'LMOV_QUANTIDADE'
                  Styles.Content = cxstylCor3
                  Width = 77
                end
                object cxgrdbtblvwLotesLOT_QUARENTENA_ATE: TcxGridDBColumn
                  DataBinding.FieldName = 'LOT_QUARENTENA_ATE'
                  Width = 92
                end
              end
              object cxGridLevel5: TcxGridLevel
                GridView = cxgrdbtblvwLotes
              end
            end
            object pnlControleLote: TPanel
              Left = 2
              Top = 438
              Width = 473
              Height = 34
              Align = alBottom
              Caption = 'pnlControlesConvUn'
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
              object btnExcluirLote: TcxButton
                Left = 123
                Top = 2
                Width = 121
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
                TabOrder = 1
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                OnClick = btnExcluirLoteClick
              end
              object btnIncluirLote: TcxButton
                Left = 2
                Top = 2
                Width = 121
                Height = 30
                Align = alLeft
                Caption = 'Incluir [F2]'
                DropDownMenu = pmLote
                Kind = cxbkDropDownButton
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
                TabOrder = 0
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                OnClick = btnIncluirLoteClick
              end
              object btnLimparLote: TcxButton
                Left = 244
                Top = 2
                Width = 121
                Height = 30
                Align = alLeft
                Caption = 'Limpar [F7]'
                LookAndFeel.NativeStyle = True
                OptionsImage.Glyph.SourceDPI = 96
                OptionsImage.Glyph.Data = {
                  424D361200000000000036000000280000003000000018000000010020000000
                  000000000000C40E0000C40E00000000000000000000FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001878
                  EBFF1877E9FF1674E1FF1372DAFFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00ACAC
                  ACFFAAAAAAFFA6A6A6FFA2A2A2FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001877E3FF1878
                  EBFF1776E6FF1573DEFF1370D8FF116ED1FF0F6BCBFFFF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00A8A8A8FFACAC
                  ACFFA9A9A9FFA4A4A4FFA1A1A1FF9D9D9DFF999999FFFF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001574C9FF1C7DE2FF1877
                  EAFF1675E3FF1473DDFF136FD5FF116DCFFF0F6AC9FF0D68C2FF0C65BCFF0A63
                  B6FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF009C9C9CFFAAAAAAFFABAB
                  ABFFA7A7A7FFA3A3A3FF9F9F9FFF9B9B9BFF979797FF949494FF909090FF8C8C
                  8CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00116EC5FF1F82D3FF2E97E2FF3AA6
                  EEFF37A3F2FF37A3F2FF2286E1FF106CCCFF0E69C6FF0D67C0FF0B64BAFF0A62
                  B4FF085EADFF065CA7FF0559A0FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00989898FFA6A6A6FFB6B6B6FFC1C1
                  C1FFC1C1C1FFC1C1C1FFAEAEAEFF9A9A9AFF969696FF929292FF8E8E8EFF8B8B
                  8BFF878787FF838383FF7F7F7FFFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00197ACEFF2991DEFF37A3EBFF41B0
                  F4FF45B4F8FF4CBDFEFF4DBFFFFF3AA6F2FF2184D9FF0F6AC1FF0A63B7FF0960
                  B1FF075DABFF065BA5FF05599EFF035698FF035493FFFF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00A1A1A1FFB1B1B1FFBEBEBEFFC7C7
                  C7FFCBCBCBFFD0D0D0FFD1D1D1FFC2C2C2FFAAAAAAFF949494FF8D8D8DFF8989
                  89FF858585FF818181FF7D7D7DFF797979FF767676FFFF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF001473C7FF248AD9FF339EE7FF3EACF2FF3BA6
                  EFFF2C8EDEFF41ACF2FF4CBDFFFF48B7FEFF3EA9F4FF43B1FFFF2990E2FF0B64
                  B4FF075DA9FF055AA3FF04589CFF035596FF035493FFFF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF009B9B9BFFACACACFFBABABAFFC4C4C4FFC2C2
                  C2FFB3B3B3FFC6C6C6FFD1D1D1FFCECECEFFC5C5C5FFCCCCCCFFB3B3B3FF8C8C
                  8CFF848484FF808080FF7C7C7CFF787878FF767676FFFF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF000B6478FF01500AFF1370CAFF36A0FAFF2F96E6FF2483
                  DAFF1B6DC4FF4DBFFFFF43B1F8FF2E95E5FF3AA4F2FF41AFFFFF3EAAFEFF38A1
                  F6FF39A3FFFF3097F3FF116CB8FF035495FF035493FFFF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00727272FF555555FF9B9B9BFFC3C3C3FFB8B8B8FFADAD
                  ADFF9E9E9EFFD1D1D1FFCACACAFFB7B7B7FFC2C2C2FFCBCBCBFFC9C9C9FFC3C3
                  C3FFC7C7C7FFBDBDBDFF929292FF777777FF767676FFFF00FF00FF00FF00FF00
                  FF00FF00FF0001500AFF0F6C65FF2D659DFF01500AFF0A4BAAFF1978E1FF166A
                  D4FF3DAAFCFF43B1F8FF2687DDFF2582D7FF42B0FFFF3EAAFCFF3097E9FF38A3
                  FCFF37A0FFFF37A0FFFF37A0FFFF2386D9FFFF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF007D7D7DFF707070FF999999FF555555FF878787FFA8A8A8FFA1A1
                  A1FFC8C8C8FFCACACAFFAFAFAFFFACACACFFCCCCCCFFC8C8C8FFB9B9B9FFC5C5
                  C5FFC6C6C6FFC6C6C6FFC6C6C6FFABABABFFFF00FF00FF00FF00FF00FF00FF00
                  FF00004D00FF096C10FF188940FF339EEBFF2784DDFF2482E6FF01500AFF0150
                  0AFF1357B5FF1B79E1FF1160C0FF379FF2FF349AF6FF2486DDFF3096EDFF38A1
                  FFFF37A0FFFF37A0FFFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF007B7B7BFF939393FF838383FFBCBCBCFFAFAFAFFFC2C2C2FF7D7D7DFF7D7D
                  7DFF929292FFBCBCBCFF969696FFC1C1C1FFC0C0C0FFAEAEAEFFBBBBBBFFC6C6
                  C6FFC6C6C6FFC6C6C6FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF0008680DFF20A438FF3CDE67FF45F678FF21AA41FF198366FF288BC2FF1C6D
                  C9FF3092F2FF01500AFF01500AFF165CAFFF176DC4FF1C77D3FF349AF4FF37A0
                  FEFF37A0FFFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00909090FF949494FFBCBCBCFFCACACAFF979797FF9F9F9FFFBABABAFFA1A1
                  A1FFBDBDBDFF7D7D7DFF7D7D7DFF929292FF9B9B9BFFA4A4A4FFC0C0C0FFC5C5
                  C5FFC6C6C6FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000664
                  0CFF1F9F35FF3ADA65FF46F679FF39E563FF2ACF48FF1BB82EFF0D9C16FF067B
                  15FF167D73FF3397DEFF267FDAFF2F95F4FF2886E3FF01500AFF2C8FEEFFFF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008D8D
                  8DFF919191FFB9B9B9FFCACACAFFBDBDBDFFACACACFF999999FF8F8F8FFF9292
                  92FFA0A0A0FFC7C7C7FFC0C0C0FFBDBDBDFFB2B2B2FF7D7D7DFFB9B9B9FFFF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001C9A
                  31FF36D45EFF46F679FF3AE765FF2BD14AFF1CBA31FF0FA41AFF048E07FF0082
                  00FF008200FF017803FF0C8129FF219599FF60A7D3FF1E7AD9FFFF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008E8E
                  8EFFB5B5B5FFCACACAFFBEBEBEFFADADADFF9B9B9BFF8F8F8FFF919191FF9393
                  93FF939393FF8F8F8FFF777777FF909090FFCACACAFFA8A8A8FFFF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF001890
                  29FF0C7213FF21AA39FF2DD34DFF1EBC33FF10A61CFF059008FF008200FF0082
                  00FF018704FF099715FF18B43FFF1BB445FF0F8B26FFFF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008686
                  86FF919191FFAFAFAFFFC1C1C1FF9D9D9DFF8F8F8FFF919191FF939393FF9393
                  93FF929292FF919191FF969696FF979797FF7E7E7EFFFF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00004B00FF1AA62DFF11A71EFF06910AFF008200FF008100FF0187
                  03FF079513FF13AB32FF18AB3EFF0F8B26FFFF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00797979FF919191FF8C8C8CFF919191FF939393FF939393FF9292
                  92FF919191FF8F8F8FFF929292FF7E7E7EFFFF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00004B00FF23AB3DFF32DA56FF0FA41AFF008001FF005E00FF005C00FF026B
                  04FF067611FF015503FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00797979FFBCBCBCFFB5B5B5FF888888FF939393FF828282FF6F6F6FFF8282
                  82FF6D6D6DFF585858FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00004B
                  00FF1A962DFF35DE5AFF13AA20FF018101FF005500FFFF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF007979
                  79FF8A8A8AFFB8B8B8FF8E8E8EFF6C6C6CFF7E7E7EFFFF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00004B00FF1384
                  20FF36E15EFF15AD23FF018202FF005500FFFF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00797979FF7E7E
                  7EFFBABABAFF919191FF6D6D6DFF7E7E7EFFFF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0008680DFF38E3
                  62FF17B128FF028803FF005500FFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF008D8D8DFFBCBC
                  BCFF949494FF707070FF7E7E7EFFFF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00025503FF35DA5BFF19B5
                  2BFF028904FF005F00FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF007F7F7FFFB7B7B7FF9797
                  97FF717171FF838383FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00035C06FF1BB82FFF038B
                  05FF005E00FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00868686FF999999FF9B9B
                  9BFF828282FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000F8B19FF037F06FF0051
                  00FFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF007E7E7EFF959595FF7C7C
                  7CFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
                  FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
                OptionsImage.NumGlyphs = 2
                TabOrder = 2
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                OnClick = btnLimparLoteClick
              end
            end
          end
        end
      end
      object tsFinanceiro: TTabSheet
        Caption = 'Financeiro'
        ImageIndex = 73
        object pnlFinanceiro: TPanel
          Left = 0
          Top = 0
          Width = 1225
          Height = 481
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlFinanceiro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object pnlControleRecebimentos: TPanel
            Left = 2
            Top = 443
            Width = 1221
            Height = 36
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlControleRecebimentos'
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
            object lbl8: TLabel
              Left = 949
              Top = 3
              Width = 123
              Height = 30
              Align = alRight
              Caption = '     Total '#224' Pagar :  '
              FocusControl = dbedtFC_TOTAL_FINANCEIRO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              ExplicitHeight = 16
            end
            object Label12: TLabel
              Left = 713
              Top = 3
              Width = 108
              Height = 30
              Align = alRight
              Caption = 'Total Recebido:  '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              ExplicitHeight = 16
            end
            object dbedtFC_TOTAL_FINANCEIRO: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 1075
              Top = 4
              Margins.Top = 1
              Margins.Bottom = 1
              Align = alRight
              DataBinding.DataField = 'FC_TOTAL_FINANCEIRO'
              DataBinding.DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Color = clCream
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 140
            end
            object btnVisualizarPag: TcxButton
              Left = 3
              Top = 3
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
              OnClick = btnVisualizarPagClick
            end
            object btnAlterarPag: TcxButton
              Left = 251
              Top = 3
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
              TabOrder = 2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnAlterarPagClick
            end
            object btnExcluirPag: TcxButton
              Left = 375
              Top = 3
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
              TabOrder = 3
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnExcluirPagClick
            end
            object btnIncluirPag: TcxButton
              Left = 127
              Top = 3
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
              TabOrder = 1
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnIncluirPagClick
            end
            object dbedtPDC_VALOR_RECEBIDO2: TcxDBCurrencyEdit
              AlignWithMargins = True
              Left = 824
              Top = 4
              Margins.Top = 1
              Margins.Bottom = 1
              Align = alRight
              DataBinding.DataField = 'PDC_VALOR_RECEBIDO'
              DataBinding.DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.ReadOnly = True
              Style.BorderColor = clWindowFrame
              Style.BorderStyle = ebsFlat
              Style.Color = clCream
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlack
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.HotTrack = True
              Style.Shadow = False
              Style.IsFontAssigned = True
              TabOrder = 4
              Width = 122
            end
          end
          object cxgrdPagamentos: TcxGrid
            Left = 2
            Top = 2
            Width = 1221
            Height = 441
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdbtblvwPagamentosDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMPedidoCompra.dsLISTA_PAGAMENTO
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
                    ImageIndex = 3
                    Value = 'PB'
                  end
                  item
                    Description = 'NEGOCIAO'
                    ImageIndex = 4
                    Value = 'NG'
                  end>
                Properties.PopupAlignment = taCenter
                Properties.ShowDescriptions = False
                Options.Editing = False
                Width = 44
              end
              object cxgrdbtblvwPagamentosDBTableView1ESP_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'ESP_DESCRICAO'
                Width = 129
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
                DataBinding.FieldName = 'PAG_DT_EMISSAO'
                Width = 75
              end
              object cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PAG_DT_VENCIMENTO'
                Width = 81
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
        end
      end
      object tsCustos: TTabSheet
        Caption = 'Custos'
        ImageIndex = 79
        object pnl1: TPanel
          Left = 0
          Top = 0
          Width = 1225
          Height = 481
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlFinanceiro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object pnl3: TPanel
            Left = 2
            Top = 443
            Width = 1221
            Height = 36
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlControleRecebimentos'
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
            TabOrder = 3
            DesignSize = (
              1221
              36)
            object Label8: TLabel
              Left = 1022
              Top = 10
              Width = 78
              Height = 16
              Anchors = [akTop, akRight]
              Caption = 'Custo Total:'
              FocusControl = dbedtPDC_CUSTO_TOTAL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ExplicitLeft = 910
            end
            object lbl7: TLabel
              Left = 817
              Top = 10
              Width = 78
              Height = 16
              Anchors = [akTop, akRight]
              Caption = 'Custo Adic.:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ExplicitLeft = 733
            end
            object dbedtPDC_CUSTO_TOTAL: TcxDBCurrencyEdit
              Left = 1104
              Top = 7
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'PDC_CUSTO_TOTAL'
              DataBinding.DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
              Enabled = False
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.EditFormat = ',0.00'
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -13
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 109
            end
            object dbedtPDC_CUSTO_ADICIONAL: TJvDBCalcEdit
              Left = 900
              Top = 7
              Width = 113
              Height = 24
              CheckOnExit = True
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              Anchors = [akTop, akRight]
              MaxValue = 999999999.000000000000000000
              ParentFont = False
              TabOrder = 5
              Value = 1.000000000000000000
              DecimalPlacesAlwaysShown = True
              OnEnter = dbedtPDC_CUSTO_ADICIONALEnter
              OnExit = dbedtPDC_CUSTO_ADICIONALExit
              DataField = 'PDC_CUSTO_ADICIONAL'
              DataSource = DMPedidoCompra.dsTB_PEDIDO_COMPRA
            end
            object btnCalcularCustos: TcxButton
              Left = 3
              Top = 3
              Width = 126
              Height = 30
              Align = alLeft
              Caption = 'Calc. Custos [F2]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                424D361200000000000036000000280000003000000018000000010020000000
                000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                FF00B0B0B0FF7A7A7AFF7A7A7AFF7A7A7AFF7A7A7AFF7A7A7AFF7A7A7AFF7A7A
                7AFF7A7A7AFF7A7A7AFF7A7A7AFF7A7A7AFF7A7A7AFF7A7A7AFF7A7A7AFF7A7A
                7AFF7A7A7AFF7A7A7AFFB0B0B0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00C6C6C6FF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E
                9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E9EFF9E9E
                9EFF9E9E9EFF9E9E9EFFC6C6C6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF007C7C7CFFD0D0D1FFD0D0D0FFD0D0D0FFD0D0D0FFD0D0D0FFD0D0D0FFD1D1
                D1FFD1D0D0FFD1D1D1FFD0D0D0FFD0D0D0FFD0D0D0FFD0D0D0FFD1D0D0FFD0D1
                D0FFD1D0D0FFD1D0D0FF7C7C7CFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF009F9F9FFFB4B4B4FFB4B4B4FFB4B4B4FFB4B4B4FFB4B4B4FFB4B4B4FFB4B4
                B4FFB4B4B4FFB4B4B4FFB4B4B4FFB4B4B4FFB4B4B4FFB4B4B4FFB4B4B4FFB4B4
                B4FFB4B4B4FFB4B4B4FF9F9F9FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF007E7E7EFFD2D1D2FF929292FF929292FF929292FFD2D1D2FF929292FF9292
                92FF929292FFD1D2D2FF929292FF929292FF929292FFD2D2D2FF5AB370FF5AB2
                70FF5AB271FFD2D1D1FF7E7E7EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF009F9F9FFFB4B4B4FFA4A4A4FFA4A4A4FFA4A4A4FFB4B4B4FFA4A4A4FFA4A4
                A4FFA4A4A4FFB4B4B4FFA4A4A4FFA4A4A4FFA4A4A4FFB4B4B4FF9F9F9FFF9F9F
                9FFF9F9F9FFFB4B4B4FF9F9F9FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00818181FFD4D4D3FFA4A3A4FFECECECFFA4A4A3FFD3D4D3FFA4A3A4FFECEC
                ECFFA4A4A3FFD4D4D3FFA4A3A4FFECECECFFA4A4A3FFD4D3D4FF5FB575FF6FD2
                89FF5FB575FFD3D3D4FF818181FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00A0A0A0FFB4B4B4FFA8A8A8FFBBBBBBFFA8A8A8FFB4B4B4FFA8A8A8FFBBBB
                BBFFA8A8A8FFB4B4B4FFA8A8A8FFBBBBBBFFA8A8A8FFB4B4B4FFA0A0A0FFA6A6
                A6FFA0A0A0FFB4B4B4FFA0A0A0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00848484FFD5D5D5FFBBBBBBFFBBBCBCFFBCBCBBFFD5D6D5FFBBBBBBFFBBBC
                BCFFBCBCBBFFD5D5D6FFBBBBBBFFBBBCBCFFBCBCBBFFD5D6D5FF66B87BFF6FD2
                89FF65B87BFFD6D5D5FF848484FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00A1A1A1FFB5B5B5FFAEAEAEFFAEAEAEFFAEAEAEFFB5B5B5FFAEAEAEFFAEAE
                AEFFAEAEAEFFB5B5B5FFAEAEAEFFAEAEAEFFAEAEAEFFB5B5B5FFA2A2A2FFA6A6
                A6FFA2A2A2FFB5B5B5FFA1A1A1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00878787FFD7D7D7FFD7D7D7FFD7D8D7FFD7D7D7FFD7D7D7FFD7D7D7FFD7D7
                D8FFD7D7D7FFD7D7D7FFD8D7D7FFD7D8D7FFD7D7D7FFD8D7D7FF6DBB81FF6FD2
                89FF6DBC81FFD7D7D7FF878787FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00A1A1A1FFB5B5B5FFB5B5B5FFB5B5B5FFB5B5B5FFB5B5B5FFB5B5B5FFB5B5
                B5FFB5B5B5FFB5B5B5FFB5B5B5FFB5B5B5FFB5B5B5FFB5B5B5FFA3A3A3FFA6A6
                A6FFA3A3A3FFB5B5B5FFA1A1A1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF008B8B8BFFDAD9D9FFD9D9D9FFD9D9DAFFD9D9D9FFD9D9D9FFDAD9D9FFD9D9
                D9FFD9D9DAFFDAD9D9FFD9D9D9FFDADAD9FFDAD9DAFFD9D9D9FF74BF88FF6FD2
                89FF74BE87FFD9D9D9FF8B8B8BFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00A2A2A2FFB6B6B6FFB6B6B6FFB6B6B6FFB6B6B6FFB6B6B6FFB6B6B6FFB6B6
                B6FFB6B6B6FFB6B6B6FFB6B6B6FFB6B6B6FFB6B6B6FFB6B6B6FFA4A4A4FFA6A6
                A6FFA4A4A4FFB6B6B6FFA2A2A2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF008E8E8EFFDBDCDBFF929292FF929292FF929292FFDBDBDBFF929292FF9292
                92FF929292FFDCDBDCFF929292FF929292FF929292FFDBDCDBFF7BC18CFF6FD2
                89FF7BC28DFFDBDCDBFF8E8E8EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00A3A3A3FFB6B6B6FFA4A4A4FFA4A4A4FFA4A4A4FFB6B6B6FFA4A4A4FFA4A4
                A4FFA4A4A4FFB6B6B6FFA4A4A4FFA4A4A4FFA4A4A4FFB6B6B6FFA6A6A6FFA6A6
                A6FFA6A6A6FFB6B6B6FFA3A3A3FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00929292FFDEDEDEFFA4A3A4FFECECECFFA4A4A3FFDEDDDEFFA4A3A4FFECEC
                ECFFA4A4A3FFDDDEDDFFA4A3A4FFECECECFFA4A4A3FFDDDEDEFF80C491FF6FD2
                89FF80C591FFDDDDDDFF929292FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00A4A4A4FFB7B7B7FFA8A8A8FFBBBBBBFFA8A8A8FFB7B7B7FFA8A8A8FFBBBB
                BBFFA8A8A8FFB7B7B7FFA8A8A8FFBBBBBBFFA8A8A8FFB7B7B7FFA7A7A7FFA6A6
                A6FFA7A7A7FFB7B7B7FFA4A4A4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00969696FFDFE0E0FFBBBBBBFFBBBCBCFFBCBCBBFFDFE0E0FFBBBBBBFFBBBC
                BCFFBCBCBBFFE0E0E0FFBBBBBBFFBBBCBCFFBCBCBBFFE0E0E0FF84C795FF84C7
                95FF84C795FFE0E0E0FF969696FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00A5A5A5FFB7B7B7FFAEAEAEFFAEAEAEFFAEAEAEFFB7B7B7FFAEAEAEFFAEAE
                AEFFAEAEAEFFB8B8B8FFAEAEAEFFAEAEAEFFAEAEAEFFB8B8B8FFA8A8A8FFA8A8
                A8FFA8A8A8FFB8B8B8FFA5A5A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF009A9A9AFFE3E2E2FFE2E2E2FFE2E2E3FFE2E2E2FFE3E2E3FFE2E3E2FFE2E3
                E2FFE2E2E3FFE2E2E2FFE2E3E2FFE3E3E2FFE2E2E2FFE2E2E2FFE2E2E2FFE3E2
                E2FFE2E3E2FFE2E3E2FF9A9A9AFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00A6A6A6FFB8B8B8FFB8B8B8FFB8B8B8FFB8B8B8FFB8B8B8FFB8B8B8FFB8B8
                B8FFB8B8B8FFB8B8B8FFB8B8B8FFB8B8B8FFB8B8B8FFB8B8B8FFB8B8B8FFB8B8
                B8FFB8B8B8FFB8B8B8FFA6A6A6FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF009E9E9EFFE5E4E5FFE5E4E5FFE4E5E5FFE4E4E5FFE4E4E4FFE4E5E5FFE5E5
                E4FFE5E5E4FFE4E4E4FFE5E4E4FFE5E4E5FFE4E5E5FFE5E5E5FFE5E5E5FFE5E5
                E4FFE5E5E5FFE5E5E5FF9E9E9EFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00A7A7A7FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9
                B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9
                B9FFB9B9B9FFB9B9B9FFA7A7A7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00A1A1A1FFE7E7E7FF929292FF929292FF929292FFE6E7E7FF929292FF9292
                92FF929292FFE7E7E7FF929292FF929292FF929292FFE6E7E7FF4D4CE7FF4D4C
                E7FF4C4CE8FFE7E7E7FFA1A1A1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00A8A8A8FFB9B9B9FFA4A4A4FFA4A4A4FFA4A4A4FFB9B9B9FFA4A4A4FFA4A4
                A4FFA4A4A4FFB9B9B9FFA4A4A4FFA4A4A4FFA4A4A4FFB9B9B9FFA0A0A0FFA0A0
                A0FFA0A0A0FFB9B9B9FFA8A8A8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00A5A5A5FFE9E9E9FFA4A3A4FFECECECFFA4A4A3FFE9E9E9FFA4A3A4FFECEC
                ECFFA4A4A3FFE9E9E9FFA4A3A4FFECECECFFA4A4A3FFE9E9E9FF6767DFFF0000
                FFFF6767DFFFEAE9E9FFA5A5A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00A9A9A9FFBABABAFFA8A8A8FFBBBBBBFFA8A8A8FFBABABAFFA8A8A8FFBBBB
                BBFFA8A8A8FFBABABAFFA8A8A8FFBBBBBBFFA8A8A8FFBABABAFFA3A3A3FF9595
                95FFA3A3A3FFBABABAFFA9A9A9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00A9A9A9FFECECECFFBBBBBBFFBBBCBCFFBCBCBBFFEBECEBFFBBBBBBFFBBBC
                BCFFBCBCBBFFECECEBFFBBBBBBFFBBBCBCFFBCBCBBFFECEBECFF7B7AD8FF7B7B
                D8FF7A7AD8FFEBEBECFFA9A9A9FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00AAAAAAFFBBBBBBFFAEAEAEFFAEAEAEFFAEAEAEFFBABABAFFAEAEAEFFAEAE
                AEFFAEAEAEFFBABABAFFAEAEAEFFAEAEAEFFAEAEAEFFBABABAFFA6A6A6FFA6A6
                A6FFA6A6A6FFBABABAFFAAAAAAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00ADADADFFEEEEEDFFEEEEEEFFEDEEEEFFEDEEEDFFEEEEEEFFEEEEEEFFEEED
                EEFFEEEEEEFFEDEDEEFFEEEDEEFFEDEDEDFFEEEEEEFFEDEEEEFFEDEDEDFFEEED
                EEFFEEEEEEFFEEEEEEFFADADADFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00ABABABFFBBBBBBFFBBBBBBFFBBBBBBFFBBBBBBFFBBBBBBFFBBBBBBFFBBBB
                BBFFBBBBBBFFBBBBBBFFBBBBBBFFBBBBBBFFBBBBBBFFBBBBBBFFBBBBBBFFBBBB
                BBFFBBBBBBFFBBBBBBFFABABABFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00B0B0B0FFEFEFF0FFEFF0F0FFF0F0F0FFEFEFEFFFF0EFF0FFEFF0F0FFF0F0
                F0FFF0F0F0FFF0EFF0FFF0EFF0FFF0F0F0FFF0EFF0FFF0F0F0FFF0F0EFFFF0EF
                EFFFF0F0F0FFF0F0F0FFB0B0B0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00ACACACFFBBBBBBFFBBBBBBFFBCBCBCFFBBBBBBFFBBBBBBFFBBBBBBFFBCBC
                BCFFBCBCBCFFBBBBBBFFBBBBBBFFBCBCBCFFBBBBBBFFBCBCBCFFBBBBBBFFBBBB
                BBFFBCBCBCFFBCBCBCFFACACACFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00B4B4B4FFF2F1F1FF326637FF326637FF326637FF326637FF326637FF3266
                37FF326637FF326637FF326637FF326637FF326637FF326637FF326637FF3266
                37FF326637FFF2F2F1FFB4B4B4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00ADADADFFBCBCBCFF919191FF919191FF919191FF919191FF919191FF9191
                91FF919191FF919191FF919191FF919191FF919191FF919191FF919191FF9191
                91FF919191FFBCBCBCFFADADADFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00B7B7B7FFF4F4F4FF326637FFE5F6E9FFE5F6E9FFDEF2E3FFD1ECD8FFC1E4
                CBFFAFDCBBFF9ED3ACFF8CC99CFF7BC18EFF6DB982FF61B479FF60B578FF5EB2
                76FF326637FFF4F4F4FFB7B7B7FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00ADADADFFBDBDBDFF919191FFBBBBBBFFBBBBBBFFB9B9B9FFB7B7B7FFB4B4
                B4FFB0B0B0FFADADADFFA9A9A9FFA6A6A6FFA3A3A3FFA1A1A1FFA1A1A1FFA0A0
                A0FF919191FFBDBDBDFFADADADFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00BABABAFFF6F6F5FF326637FFEBFBEFFFEBFBEFFFE8F9ECFFDDF4E3FFCEEC
                D6FFBBE4C7FFA9DAB6FF96D1A6FF84C897FF74BF89FF67B87EFF60B578FF60B5
                78FF326637FFF5F5F6FFBABABAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00AEAEAEFFBDBDBDFF919191FFBCBCBCFFBCBCBCFFBBBBBBFFB9B9B9FFB6B6
                B6FFB3B3B3FFAFAFAFFFABABABFFA8A8A8FFA5A5A5FFA2A2A2FFA1A1A1FFA1A1
                A1FF919191FFBDBDBDFFAEAEAEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00BDBDBDFFF7F7F7FF326637FFEBFBEFFFEBFBEFFFEBFBEFFFE1F6E7FFD4EF
                DBFFC2E7CDFFB0DEBCFF9DD4ACFF8ACB9CFF7AC28EFF6BBB82FF61B579FF60B5
                78FF326637FFF7F7F7FFBDBDBDFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00AFAFAFFFBDBDBDFF919191FFBCBCBCFFBCBCBCFFBCBCBCFFBABABAFFB7B7
                B7FFB4B4B4FFB0B0B0FFADADADFFA9A9A9FFA6A6A6FFA3A3A3FFA1A1A1FFA1A1
                A1FF919191FFBDBDBDFFAFAFAFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00BFBFBFFFF9F8F9FF326637FF326637FF326637FF326637FF326637FF3266
                37FF326637FF326637FF326637FF326637FF326637FF326637FF326637FF3266
                37FF326637FFF9F9F9FFBFBFBFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00AFAFAFFFBEBEBEFF919191FF919191FF919191FF919191FF919191FF9191
                91FF919191FF919191FF919191FF919191FF919191FF919191FF919191FF9191
                91FF919191FFBEBEBEFFAFAFAFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00C1C1C1FFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFA
                FAFFFAFAFAFFFAF9FAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFAFAFFFAFA
                FAFFFAFAFAFFFAFAFAFFC1C1C1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00B0B0B0FFBEBEBEFFBEBEBEFFBEBEBEFFBEBEBEFFBEBEBEFFBEBEBEFFBEBE
                BEFFBEBEBEFFBEBEBEFFBEBEBEFFBEBEBEFFBEBEBEFFBEBEBEFFBEBEBEFFBEBE
                BEFFBEBEBEFFBEBEBEFFB0B0B0FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00DCDCDCFFC3C3C3FFC3C3C3FFC3C3C3FFC3C3C3FFC3C3C3FFC3C3C3FFC3C3
                C3FFC3C3C3FFC3C3C3FFC3C3C3FFC3C3C3FFC3C3C3FFC3C3C3FFC3C3C3FFC3C3
                C3FFC3C3C3FFC3C3C3FFDCDCDCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00D0D0D0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0
                B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0B0FFB0B0
                B0FFB0B0B0FFB0B0B0FFD0D0D0FFFFFFFF00FFFFFF00}
              OptionsImage.NumGlyphs = 2
              OptionsImage.Spacing = 2
              TabOrder = 0
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnCalcularCustosClick
            end
            object btnAtualizarCustos: TcxButton
              Left = 129
              Top = 3
              Width = 124
              Height = 30
              Align = alLeft
              Caption = 'Atualizar [F6]'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                424D360900000000000036000000280000001800000018000000010020000000
                000000000000C40E0000C40E0000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000000130D0919B9895CE6CA9B65F3CCA362EFD0AD63F0D3B563F0D6BB
                63F0D8BF63F0D9C263F0D9C363F0D9C063F0D7BC63F0D5B863F0D1B063F0CEA8
                63F0D09F64FA9A7046C205010009000000000000000000000000000000000000
                00000000000017120D1DD1A985F6E3BB91FFE9C68FFFEDD28FFFF1DA8FFFF3E1
                8FFFF6E78FFFF8EB8FFFF9EC8FFFF7E88FFFF4E38FFFF2DD8FFFEFD58EFFEACA
                90FFE3B98CFFB78D69DD1209011C000000000000000000000000000000000000
                000000000000150C051EAA5428F7BB602AFFCD7B2AFFD8942AFFE0AA2AFFE9BC
                2AFFEDC92AFFF2D52AFFF3D62AFFEECD2AFFEAC12AFFE4B129FFDA9929FFD388
                2FFFDCAB76FFB58963DE1209021D000000000000000000000000000000000000
                000000000000110300149D3200EAB04700FFC56600FFCF8100FFD89900FFDFAC
                00FFE5BA00FFE9C500FFEAC700FFE6BE00FFDFB000FDDBA100FED28300FFC664
                00FFD79D62FFB3845BDE1209011D000000000000000000000000000000000000
                00000000000007200F36202E14551D0E02201E1505281E1605281F1705281F18
                05281F1805281F1805281F1805281F1805281B150523221C072C9D6C04BDCC73
                02FFD49759FFB07C50DE1209011D000000000000000000000000000000000000
                00000000000014813FD80B763BB4000000000000000000000000000000000000
                00000000000000000000000000000000000000000000000000008E6302ABCC73
                02FFD1904DFFAD7646DE1209011D000000000000000000000000000000000000
                00000B3318641E9149FF089A49FA0836204E0000000000000000000000000000
                0000000000000000000000000000000000000000000002030103916502AFCB73
                02FFCF8841FFA96E3BDD1108011B00000000000000000000000000000000000A
                03181E7038DD21904AFF009542FF0B8F54CF030C091000000000000000000000
                0000000000000000000000000000040300060303000405050107916402B0CC73
                01FFCC8238FFA66732DE1309001F030201050804010D00000000000000000E3A
                1B88257D42FF21924CFF00903BFF04AF64FF0B51386F00000000000000000000
                000000000000000000000000000029210532C09C06DABE8E00DDC88400F2C96D
                02FFCB7E2FFFB96D34F9955029DD864225D93C1C0964000000000210062C2160
                31EE2A7F45FF22934DFF02903CFF00A85BFF0AB279ED05120D19000000000000
                000000000000000000000000000000000000997D0DADE1A802FFD38600FFC96D
                01FFC97928FFBA6A30FFA55430FF67311BAC02010004000100041B3F22AC306C
                40FF30864CFF289752FF01903DFF00A558FF02C081FF0D8865AD000000000000
                00000000000000000000000000000000000014110519CEA00AEDD58900FFC86B
                02FFC77422FFB6632AFF994A21EE1B0C022C0000000009240F64255430D92965
                3ADD348850F92F9A59FF02923FFF009F55F200A067DD06AA7CDA05231A320000
                000000000000000000000000000000000000000000005E4B0B6FD79304FFC86A
                00FFC77221FFB56125FF592B0E8800000000000000000105020D01020105000C
                031F327C4CDE389D5FFF019644FF027640B00105030700030204000402060000
                000000000000000000000000000000000000000000000D0C0310AD7B0BCFCB72
                00FFC56F21FF9F571EDD0F07001800000000000000000000000000000000010A
                031B3B8254DD41A367FF029643FF027741AF0103020300000000000000000000
                0000000000000000000000000000000000000000000000000000402F084EC979
                07FAC6701EFF47280B640000000000000000000000000000000000000000010B
                041D46885DDE4DA872FF029644FF027440AB0000000000000000000000000000
                000000000000000000000000000000000000000000000000000000000000985D
                0EB4AA6615D8000000000000000000000000000000000000000000000000010B
                041D508E66DE59AE7BFF029643FF047F47BD071D142C05161023051A1228051B
                1328051A1328051A1228051A11280519102805190F2805180D2800130B202A2C
                1055271B0536000000000000000000000000000000000000000000000000010C
                041D5B936FDE62B284FF008A32FF00A353FF00B776FE00C38AFD00CF9DFF00D6
                AAFF00D3A7FF00CC98FF00C185FF00B26AFF00A04EFF008C33FF006D1BFF0055
                14EA00080314000000000000000000000000000000000000000000000000020C
                041D639776DE76BC95FF2FA663FF29B373FF29C68FFF2AD2A3FF2ADCB3FF2AE3
                BFFF2AE2BCFF2ADAAFFF2ACF9EFF2AC086FF2AAF6DFF2A9B54FF2A7F3FFF286F
                38F7050F081E000000000000000000000000000000000000000000000000010B
                041C699B7BDD8CCAA5FF90D7B8FF8EDFC3FF8FE5CEFF8FEAD6FF8FEEDDFF8FF1
                E2FF8FF0E1FF8FEDDBFF8FE9D4FF8FE3CAFF8FDDBFFF8FD4B3FF91CAAAFF85B6
                96F60D130F1D0000000000000000000000000000000000000000000000000002
                0009467E58C264B180FA63B689F063BB95F063C19EF063C5A6F063C8ABF063CA
                B0F063C9AEF063C8AAF063C4A3F063C09BF063BA91F062B286EF65AD80F35C99
                6FE6090F0B190000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000}
              TabOrder = 1
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnAtualizarCustosClick
            end
            object btnComposicaoPreco: TcxButton
              Left = 253
              Top = 3
              Width = 126
              Height = 30
              Hint = 'Composi'#231#227'o Pre'#231'os de Custo e Venda'
              Align = alLeft
              Caption = 'Comp. Pre'#231'o [F3]'
              LookAndFeel.NativeStyle = True
              OptionsImage.ImageIndex = 12
              OptionsImage.Images = DMBase.ilControles
              ParentShowHint = False
              ShowHint = True
              TabOrder = 2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnComposicaoPrecoClick
            end
            object btnVendaSugerido: TcxButton
              Left = 379
              Top = 3
              Width = 126
              Height = 30
              Hint = 'Aplicar pre'#231'o de venda sugeridos aos selecionados'
              Align = alLeft
              Caption = 'Sugerido [F5]'
              LookAndFeel.NativeStyle = True
              OptionsImage.ImageIndex = 10
              OptionsImage.Images = DMBase.ilControles
              ParentShowHint = False
              ShowHint = True
              TabOrder = 3
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnVendaSugeridoClick
            end
            object btnGondola: TcxButton
              Left = 505
              Top = 3
              Width = 126
              Height = 30
              Hint = 'Enviar selecionadas para G'#244'ndola'
              Align = alLeft
              Caption = 'G'#244'ndola [F4]'
              LookAndFeel.NativeStyle = True
              OptionsImage.ImageIndex = 11
              OptionsImage.Images = DMBase.ilControles
              ParentShowHint = False
              ShowHint = True
              TabOrder = 4
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnGondolaClick
            end
            object btnLigacao: TcxButton
              Left = 631
              Top = 3
              Width = 115
              Height = 30
              Align = alLeft
              Caption = 'Liga'#231#227'o [F9]'
              LookAndFeel.NativeStyle = True
              LookAndFeel.SkinName = ''
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                424D360900000000000036000000280000001800000018000000010020000000
                000000000000C40E0000C40E00000000000000000000FFFFFF00F3F9FDFF138A
                D2FF138AD2FF138AD2FF138AD2FF138AD2FF138AD2FF138AD2FF138AD2FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00138AD2FFC8FE
                FFFFCCFFFFFFCCFFFFFFCCFFFFFFCCFFFFFFCCFFFFFFCCFFFFFFC9FEFEFF138A
                D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF001072A8FF138AD2FFCCFF
                FFFF34DAFFFF2ED8FFFF29D7FFFF1BD3FFFF16D2FFFF09CDFFFFCCFFFFFF138A
                D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF001072A8FF138AD2FFCCFF
                FFFF4BDFFFFF46DFFFFF41DEFFFF33DAFFFF2ED7FFFF21D4FFFFCCFFFFFF138A
                D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF001072A8FF138AD2FFCCFF
                FFFF75EAFFFF70E9FFFF6BE9FFFF5CE5FFFF56E4FFFF4DE0FFFFCCFFFFFF138A
                D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF001072A8FF138AD2FFCCFF
                FFFFBAFFFFFFB4FEFFFFB0FDFFFFA0F9FFFF9BF6FFFF92F4FFFFB6FFFFFF138A
                D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF001072A8FF00B5F1FF138A
                D2FF138AD2FF138AD2FF138AD2FF138AD2FF138AD2FF138AD2FF138AD2FFFDFE
                FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF001072A8FF43DBFFFF43DB
                FFFF43DBFFFF43DBFFFF1072A8FF1072A8FF1072A8FF1072A8FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00F3F9FDFF138AD2FF138AD2FF138AD2FF138A
                D2FF138AD2FF138AD2FF138AD2FF138AD2FFFFFFFF00FFFFFF001072A8FF1072
                A8FF1072A8FF1072A8FFFFFFFF00488757FF488757FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00138AD2FFC8FEFFFFCCFFFFFFCCFFFFFFCCFF
                FFFFCCFFFFFFCCFFFFFFCCFFFFFFC9FEFEFF138AD2FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF004B8E5BFF4B8E5BFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF001072A8FF138AD2FFCCFFFFFF34DAFFFF2ED8FFFF29D7
                FFFF1BD3FFFF16D2FFFF09CDFFFFCCFFFFFF138AD2FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF004E955FFF4E955FFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF001072A8FF138AD2FFCCFFFFFF4BDFFFFF46DFFFFF41DE
                FFFF33DAFFFF2ED7FFFF21D4FFFFCCFFFFFF138AD2FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00519D64FF519D64FF519D64FF519D64FF519D
                64FF519D64FF519D64FF1072A8FF138AD2FFCCFFFFFF75EAFFFF70E9FFFF6BE9
                FFFF5CE5FFFF56E4FFFF4DE0FFFFCCFFFFFF138AD2FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF0054A468FF54A468FF54A468FF54A468FF54A4
                68FF54A468FF54A468FF1072A8FF138AD2FFCCFFFFFFBAFFFFFFB4FEFFFFB0FD
                FFFFA0F9FFFF9BF6FFFF92F4FFFFB6FFFFFF138AD2FFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF0056AA6CFF56AA6CFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF001072A8FF00B5F1FF138AD2FF138AD2FF138AD2FF138A
                D2FF138AD2FF138AD2FF138AD2FF138AD2FFFDFEFFFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF0059B06FFF59B06FFFFFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF001072A8FF43DBFFFF43DBFFFF43DBFFFF43DBFFFF1072
                A8FF1072A8FF1072A8FF1072A8FFFFFFFF00FFFFFF00FFFFFF00F3F9FDFF138A
                D2FF138AD2FF138AD2FF138AD2FF138AD2FF138AD2FF138AD2FF138AD2FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF001072A8FF1072A8FF1072A8FF1072A8FFFFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00138AD2FFC8FE
                FFFFCCFFFFFFCCFFFFFFCCFFFFFFCCFFFFFFCCFFFFFFCCFFFFFFC9FEFEFF138A
                D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF001072A8FF138AD2FFCCFF
                FFFF34DAFFFF2ED8FFFF29D7FFFF1BD3FFFF16D2FFFF09CDFFFFCCFFFFFF138A
                D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF001072A8FF138AD2FFCCFF
                FFFF4BDFFFFF46DFFFFF41DEFFFF33DAFFFF2ED7FFFF21D4FFFFCCFFFFFF138A
                D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF001072A8FF138AD2FFCCFF
                FFFF75EAFFFF70E9FFFF6BE9FFFF5CE5FFFF56E4FFFF4DE0FFFFCCFFFFFF138A
                D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF001072A8FF138AD2FFCCFF
                FFFFBAFFFFFFB4FEFFFFB0FDFFFFA0F9FFFF9BF6FFFF92F4FFFFB6FFFFFF138A
                D2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF001072A8FF00B5F1FF138A
                D2FF138AD2FF138AD2FF138AD2FF138AD2FF138AD2FF138AD2FF138AD2FFFDFE
                FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF001072A8FF43DBFFFF43DB
                FFFF43DBFFFF43DBFFFF1072A8FF1072A8FF1072A8FF1072A8FFFFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF001072A8FF1072
                A8FF1072A8FF1072A8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
              TabOrder = 7
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnLigacaoClick
            end
          end
          object Panel1: TPanel
            Tag = 50
            Left = 2
            Top = 2
            Width = 1221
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
            TabOrder = 0
            object Label9: TLabel
              Left = 361
              Top = 5
              Width = 117
              Height = 21
              Align = alLeft
              Caption = '      Visualizando:  '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              ExplicitHeight = 16
            end
            object Label10: TLabel
              Left = 580
              Top = 5
              Width = 5
              Height = 21
              Align = alLeft
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ExplicitHeight = 19
            end
            object Label11: TLabel
              Left = 17
              Top = 5
              Width = 118
              Height = 21
              Align = alLeft
              Caption = 'Pesquisa R'#225'pida:  '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              ExplicitHeight = 16
            end
            object cxDBTextEdit1: TcxDBTextEdit
              Left = 478
              Top = 5
              Margins.Left = 1
              Margins.Top = 1
              Margins.Right = 1
              Margins.Bottom = 1
              Align = alLeft
              DataBinding.DataField = 'PRD_CODIGO'
              DataBinding.DataSource = DMPedidoCompra.dsLISTA_PRODUTO_CUSTO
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
              Width = 102
            end
            object dbedtPRD_DESCRICAO: TcxDBTextEdit
              Left = 585
              Top = 5
              Margins.Left = 0
              Margins.Top = 1
              Margins.Right = 0
              Margins.Bottom = 1
              Align = alClient
              DataBinding.DataField = 'PRD_DESCRICAO'
              DataBinding.DataSource = DMPedidoCompra.dsLISTA_PRODUTO_CUSTO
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
              Width = 395
            end
            object edtPesquisaCusto: TcxTextEdit
              Left = 135
              Top = 5
              Align = alLeft
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.LookupItemsSorted = True
              Properties.OnChange = edtPesquisaCustoPropertiesChange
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
            object edtEstoqueReservado: TcxTextEdit
              AlignWithMargins = True
              Left = 981
              Top = 5
              Margins.Left = 1
              Margins.Top = 0
              Margins.Right = 1
              Margins.Bottom = 0
              Align = alRight
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = 12713860
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 3
              Text = 'Bom'
              Width = 72
            end
            object edtEstoqueIndisponivel: TcxTextEdit
              AlignWithMargins = True
              Left = 1136
              Top = 5
              Margins.Left = 1
              Margins.Top = 0
              Margins.Right = 1
              Margins.Bottom = 0
              Align = alRight
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = 10461183
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 5
              Text = 'Baixo'
              Width = 79
            end
            object edt1: TcxTextEdit
              AlignWithMargins = True
              Left = 1055
              Top = 5
              Margins.Left = 1
              Margins.Top = 0
              Margins.Right = 1
              Margins.Bottom = 0
              Align = alRight
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = 60138
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 4
              Text = 'Razo'#225'vel'
              Width = 79
            end
          end
          object Panel3: TPanel
            Left = 2
            Top = 416
            Width = 1221
            Height = 27
            Align = alBottom
            BevelOuter = bvNone
            Caption = 'pnlButoon'
            ShowCaption = False
            TabOrder = 2
            object lblLayoutsCustos: TLabel
              AlignWithMargins = True
              Left = 950
              Top = 3
              Width = 42
              Height = 21
              Align = alRight
              Caption = 'Layout:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              Layout = tlCenter
              ExplicitHeight = 13
            end
            object ActionToolBar2: TActionToolBar
              Left = 0
              Top = 0
              Width = 947
              Height = 27
              ActionManager = actmgrLegenda
              Align = alClient
              Caption = 'ActionToolBar1'
              Color = clMenuBar
              ColorMap.DisabledFontColor = 10461087
              ColorMap.HighlightColor = clWhite
              ColorMap.BtnSelectedFont = clBlack
              ColorMap.UnusedColor = clWhite
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              Spacing = 0
            end
            object btnLayoutsCustos: TcxButton
              AlignWithMargins = True
              Left = 1195
              Top = 3
              Width = 23
              Height = 21
              Hint = 'Configurar Grid'
              Margins.Left = 0
              Align = alRight
              Caption = 'Configurar Grid'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                424D360400000000000036000000280000001000000010000000010020000000
                000000000000C40E0000C40E0000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000010000
                000A0D0A0865251A17EC5A4238EC1A13105C0000000700000000000000000000
                000000000000000000000000000000000000000000000000000100000009130E
                0C6968554CFEC9AA97FFC8AA97FF584037EA0000000E00000000000000000000
                00000000000000000001000000060000000B0000000D00000010181210697763
                58FED8BBAAFFD8BBA8FFDCC9BCFF5C433AEC0000000D00000002000000060000
                000A0000000D01010119271C1788422D25D84B332BFF3D2921E6836E63FEDCC1
                B2FFDCC2B0FFEAD7CCFF917B71FE1F16145F0000000500000006806054BDC3A3
                96FFCCB5ADFF7A6057FF937A6FFFBFA99CFFDEC8BAFFC7B0A2FFE0C8B8FFDFC7
                B7FFE9DACFFF9B857BFF95827AEC000000100000000100000008B78A79FFF6F0
                ECFFAB9991FFA08A80FFEEE1D9FFF5EDE7FFF0E4DBFFE9D6C8FFE2CCBDFFE2CE
                BFFFA08A80FFBDAFA7FFCDB7AEFF0000000D0000000000000008B98F7EFFF5EF
                EBFF8D7368FFC8B6ADFFB4A098FF8F766AFFB09C93FFD8C8BFFFE5CEBFFFD1B9
                ABFF82675DFFEDE6E0FFB89182FF0000000C0000000000000007BE9381FFD3B6
                A9FF8B6F63FFB7A299FFAE9286FFCDAFA2FFAA8E82FFAF9B92FFE6D1C3FFE6D2
                C7FF7E6459FFF1E9E4FFAE806FFF0000000B0000000000000007C19786FFF7F3
                F0FF9D857AFFC7B8B0FFD5B8ABFFF8F1EDFFEAE2DDFF71574DFFE7D4C6FFD2C0
                B8FF8C746AFFF4ECE8FFB18473FF0000000B0000000000000006C59C8BFFFBF7
                F5FFF8F2EEFFF9F2EEFFD9BCAFFFF6F0ECFFA99891FF937C72FFEEE0D8FFB09C
                92FFB9A9A2FFF7F0ECFFB58877FF0000000A0000000000000006C9A08FFFDCC1
                B5FFDCC0B3FFDCC0B3FFDABEB2FF9D8175FF8F7A72FFCABAB2FFB6A297FF9C80
                73FFD6B8AEFFDABCB1FFB88D7BFF0000000A0000000000000005CCA493FFFDF9
                F8FFFBF6F4FFFBF7F4FFDBC0B5FFAC958AFF987D6FFFA58E85FFB79C90FFF6F0
                EDFFFAF5F2FFFBF6F3FFBC907FFF000000090000000000000005CFA897FFFDFA
                F9FFFBF7F5FFFCF7F5FFDFC5B8FFFAF6F3FFFAF5F3FFF9F5F3FFDDC3B6FFFCF7
                F5FFFBF7F4FFFBF7F4FFC09584FF000000080000000000000004C38A5BFFE6C7
                9EFFD6A771FFD6A56FFFB67948FFD5A26AFFD49F69FFD49E65FFB47443FFD399
                61FFD2985FFFD1965EFFB37240FF000000080000000000000004C58E5EFFF2DB
                B5FFF2DAB3FFF0D7B0FFC6966BFFEFD4AAFFEFD2A7FFEECFA4FFBE895BFFEBCB
                9CFFEAC99AFFEAC696FFB67744FF000000070000000000000002936A48BFC68E
                60FFC58D5FFFC48C5CFFC38A5BFFC28958FFC08756FFC08554FFBE8352FFBD81
                50FFBB7F4DFFBA7E4CFF895C36C10000000400000000}
              PaintStyle = bpsGlyph
              ParentShowHint = False
              ShowHint = True
              TabOrder = 3
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnLayoutsCustosClick
            end
            object cbbLayoutCusto: TcxLookupComboBox
              AlignWithMargins = True
              Left = 998
              Top = 3
              Margins.Right = 0
              Align = alRight
              ParentFont = False
              Properties.KeyFieldNames = 'LAY_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'LAY_DESCRICAO'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListOptions.SyncMode = True
              Properties.ListSource = dsLAYOUT_CUSTO
              Properties.OnEditValueChanged = cbbLayoutCustoPropertiesEditValueChanged
              TabOrder = 1
              Width = 174
            end
            object btnSalvarLayoutCusto: TcxButton
              AlignWithMargins = True
              Left = 1172
              Top = 3
              Width = 23
              Height = 21
              Hint = 'Configurar Grid'
              Margins.Left = 0
              Margins.Right = 0
              Align = alRight
              Caption = 'Configurar Grid'
              LookAndFeel.NativeStyle = True
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                424D360400000000000036000000280000001000000010000000010020000000
                000000000000C40E0000C40E0000000000000000000000000004000000130000
                001E000000200000002000000020000000210000002100000021000000220000
                0022000000220000002300000021000000160000000500000012281E16CB3729
                1EFF463A31FFBD8150FFBC7E4DFFB97949FFB67646FFB37141FFB06D3DFFAD68
                39FFAB6535FF42362EFF3D3026FF241A13CE00000015000000193B2C21FF685C
                54FF483C34FFE8C28BFFE7C088FFE6BD85FFE5BB81FFE4B87CFFE3B579FFE2B2
                76FFE2B273FF443931FF51433AFF34261DFF0000001E000000183E2F24FF6C60
                57FF4A3F37FFD9B27DFFD8B07BFFD7AE77FFD7AB74FFD6A970FFD5A66DFFD4A5
                6AFFD4A268FF473B33FF5B4F47FF37291EFF0000001D00000016403126FF6F64
                5CFF4C4038FFFFFFFFFFF7F1EBFFF7F0EBFFF7F0EBFFF7EFEBFFF6EFEAFFF6EF
                EAFFF6EFE9FF463B34FF5D5249FF3A2C21FF0000001B00000014443429FF7367
                5FFF4F443CFFFFFFFFFFF8F2EDFFF8F1EDFFF7F1EDFFF7F0EDFFF8F1EBFFF7F0
                EBFFF7F0ECFF4A4037FF5F534BFF3D2E23FF000000190000001246372CFF776B
                63FF50453DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFF4E433BFF61544CFF403126FF0000001700000010493A2FFF796E
                66FF50453DFF61564EFF60564EFF60554DFF5F544CFF5E544CFF5E534BFF5D52
                4AFF5C5249FF5B5149FF61554DFF433429FF000000150000000E4C3D32FF7C70
                6AFF674E44FF654B42FF634A41FF61473FFF5F473EFF5C443CFF5B433AFF5941
                39FF584038FF573F37FF63574FFF46362DFF000000130000000D4E3F35FF8074
                6DFF6B5248FFF4ECE6FFE9DACEFFE9D8CDFFE9D8CCFFE9D8CBFFE8D7CAFFF3EA
                E2FFF3E9E2FF5A4139FF645850FF483A2FFF000000110000000B514236FF8277
                70FF70564DFFF9F5F2FFF4EAE4FFF1E6DEFFEBDCD2FFE9D9CCFF4E413DFF6053
                4CFFF3EAE3FF5D453CFF655951FF4C3D32FF0000000F00000009534439FF857A
                73FF755A50FFFAF6F3FFF5EDE7FFF4EDE6FFF4ECE6FFEFE2DAFF493D38FF5A4D
                46FFF4EBE4FF60483FFF655A52FF4F3F34FF0000000D0000000755453AFF887D
                76FF795E54FFFAF6F4FFF5EEE9FFF5EDE7FFF4EDE7FFF4ECE6FF473A36FF483D
                36FFE9D9CDFF644C43FF675A52FF514137FF0000000B0000000657483DFF8980
                79FF7C6157FFFAF7F4FFFAF6F4FFFAF6F4FFFAF6F3FFFAF6F3FFFAF5F2FFF5EE
                E9FFF4ECE6FF695046FF82776FFF534439FF000000090000000342352EC05849
                3DFF7F645AFF998178FF967F75FF937A72FF8E786DFF8B7269FF866E64FF8269
                5FFF7D645BFF6E544AFF56453BFF3F332BC20000000500000000000000020000
                0003000000040000000400000004000000040000000500000005000000050000
                00050000000500000006000000060000000400000001}
              OptionsImage.ImageIndex = 4
              PaintStyle = bpsGlyph
              ParentShowHint = False
              ShowHint = True
              TabOrder = 2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              OnClick = btnSalvarLayoutCustoClick
            end
          end
          object cxgrdCustoProdutos: TcxGrid
            Left = 2
            Top = 33
            Width = 1221
            Height = 383
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdbtblvwProdutoCustos: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMPedidoCompra.dsLISTA_PRODUTO_CUSTO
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
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsSelection.MultiSelect = True
              OptionsSelection.CheckBoxPosition = cbpIndicator
              OptionsSelection.CheckBoxVisibility = [cbvDataRow, cbvGroupRow, cbvColumnHeader]
              OptionsSelection.ClearPersistentSelectionOnOutsideClick = True
              OptionsSelection.ShowCheckBoxesDynamically = True
              OptionsView.CellAutoHeight = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbclmnPRDC_SELECIONADO: TcxGridDBColumn
                Caption = 'Status'
                DataBinding.FieldName = 'PRDC_ALTERAR_PRECO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Images = DMBase.ilCirculosStatus
                Properties.Items = <
                  item
                    Description = 'ATUAL'
                    ImageIndex = 1
                  end
                  item
                    Description = 'ATUAL'
                    ImageIndex = 1
                    Value = 'N'
                  end
                  item
                    Description = 'ALTERADO'
                    ImageIndex = 24
                    Value = 'S'
                  end
                  item
                    Description = 'LIGA'#199#195'O'
                    ImageIndex = 3
                    Value = 'L'
                  end
                  item
                    Description = 'SUGERIDO'
                    ImageIndex = 31
                    Value = 'G'
                  end>
                Properties.ShowDescriptions = False
                Options.Editing = False
                Options.Focusing = False
                Width = 41
              end
              object cxgrdbtblvwProdutoCustosPRD_CODIGO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_CODIGO'
                Options.Editing = False
                Options.Focusing = False
                Width = 66
              end
              object cxgrdbtblvwProdutoCustosPRDC_VARIACAO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_VARIACAO'
              end
              object cxgrdbclmncxgrdbtblvw2PRD_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_DESCRICAO'
                Options.Editing = False
                Options.Focusing = False
                Width = 293
              end
              object cxgrdbtblvwProdutoCustosPRDC_PRECO_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_CUSTO'
                Options.Editing = False
                Options.Focusing = False
                Styles.Content = cxstylCor3
                Width = 66
              end
              object cxgrdbtblvwProdutoCustosPRDC_LUCRO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_LUCRO'
                Options.Editing = False
                Options.Focusing = False
                Styles.Content = cxstylCor3
                Width = 92
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_PRECO_VENDA'
                Options.Editing = False
                Options.Focusing = False
                Styles.Content = cxstylCor3
                Width = 80
              end
              object cxgrdbtblvwProdutoCustosPRDC_CUSTO_ADICIONAL: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_CUSTO_ADICIONAL'
                PropertiesClassName = 'TcxCalcEditProperties'
                Properties.ImmediatePost = True
                Properties.OnEditValueChanged = cxgrdbtblvwProdutoCustosPRDC_CUSTO_ADICIONALPropertiesEditValueChanged
                Styles.Content = cxstylCor4
                Width = 94
              end
              object cxgrdbtblvwProdutoCustosPRDC_PRECO_CUSTO_NOVO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_CUSTO_NOVO'
                OnCustomDrawCell = cxgrdbtblvwProdutoCustosPRDC_PRECO_CUSTO_NOVOCustomDrawCell
                Options.Editing = False
                Options.Focusing = False
                Styles.Content = cxstylCor3
                Width = 82
              end
              object cxgrdbtblvwProdutoCustosPRDC_LUCRO_NOVO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_LUCRO_NOVO'
                PropertiesClassName = 'TcxCalcEditProperties'
                Properties.ImmediatePost = True
                Properties.OnEditValueChanged = cxgrdbtblvwProdutoCustosPRDC_LUCRO_NOVOPropertiesEditValueChanged
                OnCustomDrawCell = cxgrdbtblvwProdutoCustosPRDC_LUCRO_NOVOCustomDrawCell
                Options.IncSearch = False
                Width = 92
              end
              object cxgrdbtblvwProdutoCustosPRDC_PRECO_VENDA_NOVO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_VENDA_NOVO'
                PropertiesClassName = 'TcxCalcEditProperties'
                Properties.ImmediatePost = True
                Properties.OnEditValueChanged = cxgrdbtblvwProdutoCustosPRDC_PRECO_VENDA_NOVOPropertiesEditValueChanged
                Styles.Content = cxstylCor4
                Width = 94
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA_SUG: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_VENDA_SUG'
                Options.Editing = False
                Options.Focusing = False
                Styles.Content = cxstylCor3
                Width = 89
              end
              object cxgrdbtblvwProdutoCustosPRDC_ORIGEM_ITEM: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_ORIGEM_ITEM'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_EMPRESA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_EMPRESA'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
                VisibleForCustomization = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_PRODUTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRODUTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_SEQUENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_SEQUENCIA'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_DT_MOVIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_DT_MOVIMENTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_FORNECEDOR: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_FORNECEDOR'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_ORIGEM: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_ORIGEM'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_ORIGEM_ID: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_ORIGEM_ID'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_SELECIONADO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_SELECIONADO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRD_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_STATUS'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_GONDOLA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_GONDOLA'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_PRECO_VENDA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_VENDA'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_PRECO_CUSTO_LIQ: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_CUSTO_LIQ'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_PRECO_CUSTO_COMPRA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_CUSTO_COMPRA'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_CUSTO_UN: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_CUSTO_UN'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_UN_COMPRA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_UN_COMPRA'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_VALOR_ST: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_VALOR_ST'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_BC_ST: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_BC_ST'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_BC_FCP_ST: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_BC_FCP_ST'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_VALOR_FCP_ST: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_VALOR_FCP_ST'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_BASE_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_BASE_CUSTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_TIPO_DESC_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_TIPO_DESC_CUSTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_DESCONTO_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_DESCONTO_CUSTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_TIPO_DESP_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_TIPO_DESP_CUSTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_DESPESAS_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_DESPESAS_CUSTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_TIPO_ST_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_TIPO_ST_CUSTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_ICMS_ST_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_ICMS_ST_CUSTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_TIPO_IPI_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_TIPO_IPI_CUSTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_IPI_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_IPI_CUSTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_TIPO_FCP_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_TIPO_FCP_CUSTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_FCP_ST_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_FCP_ST_CUSTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_BASE_PRECO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_BASE_PRECO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_DESCONTO_PRECO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_DESCONTO_PRECO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_IMPOSTOS_PRECO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_IMPOSTOS_PRECO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_DESPESAS_PRECO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_DESPESAS_PRECO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_COMISSAO_VENDA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_COMISSAO_VENDA'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_LUCRO_DESEJADO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_LUCRO_DESEJADO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_TIPO_CALCULO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_TIPO_CALCULO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_TIPO_IMPOSTO_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_TIPO_IMPOSTO_CUSTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_IMPOSTO_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_IMPOSTO_CUSTO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_ICMS_VENDA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_ICMS_VENDA'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_CASAS_DECIMAIS: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_CASAS_DECIMAIS'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_BASE_CUSTO_VALOR: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_BASE_CUSTO_VALOR'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRD_USAR_LIGACAO: TcxGridDBColumn
                Caption = 'Usar Liga'#231#227'o'
                DataBinding.FieldName = 'PRD_USAR_LIGACAO'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
              end
              object cxgrdbtblvwProdutoCustosPRDC_MOEDA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_MOEDA'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
                VisibleForCustomization = False
              end
              object cxgrdbtblvwProdutoCustosMD_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'MD_DESCRICAO'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
                VisibleForCustomization = False
              end
              object cxgrdbtblvwProdutoCustosPDCI_QTDE_RECEBIDA: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_QTDE_RECEBIDA'
                Visible = False
                Options.Editing = False
                Options.Focusing = False
                VisibleForCustomization = False
              end
              object cxgrdbtblvwProdutoCustosPDCI_VALOR_RECEBIDO: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_VALOR_RECEBIDO'
                Visible = False
                VisibleForCustomization = False
              end
              object cxgrdbtblvwProdutoCustosPRD_UN_VENDA: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_UN_VENDA'
                Visible = False
                VisibleForCustomization = False
              end
              object cxgrdbtblvwProdutoCustosPDCI_QTDE_ESTOQUE: TcxGridDBColumn
                DataBinding.FieldName = 'PDCI_QTDE_ESTOQUE'
                Visible = False
                VisibleForCustomization = False
              end
              object cxgrdbtblvwProdutoCustosPRD_PRECO_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_PRECO_CUSTO'
                Visible = False
              end
              object cxgrdbtblvwProdutoCustosPRD_LUCRO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_LUCRO'
                Visible = False
              end
              object cxgrdbtblvwProdutoCustosPRV_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'PRV_DESCRICAO'
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxgrdbtblvwProdutoCustos
            end
          end
        end
      end
      object tsSituacao: TTabSheet
        Caption = 'Situa'#231#227'o'
        ImageIndex = 18
        object cxgrdSituacao: TcxGrid
          Left = 0
          Top = 0
          Width = 1225
          Height = 445
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = '3'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object cxgrdbtblvwSituacao: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = DMPedidoCompra.dsLISTA_PED_COMPRA_SIT
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                FieldName = 'OSI_SEQUENCIA'
              end
              item
                Format = ',0.00'
                Kind = skSum
                FieldName = 'OSI_QUANTIDADE'
              end
              item
                Format = ',0.00'
                Kind = skSum
                FieldName = 'OSI_VALOR_SUB_TOTAL'
              end
              item
                Format = ',0.00'
                Kind = skSum
                FieldName = 'OSI_VALOR_DESCONTO'
              end
              item
                Format = ',0.00'
                Kind = skSum
                FieldName = 'OSI_VALOR_ACRESCIMO'
              end
              item
                Format = ',0.00'
                Kind = skSum
                FieldName = 'OSI_VALOR_TOTAL'
              end
              item
                Format = ',0.00'
                Kind = skSum
                FieldName = 'OSI_DESC_RATEADO'
              end
              item
                Format = ',0.00'
                Kind = skSum
                FieldName = 'OSI_ACRESC_RATEADO'
              end
              item
                Format = ',0.00'
                Kind = skSum
                FieldName = 'OSI_COMISSAO_VALOR'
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
            object cxgrdbtblvwSituacaoPDCS_DATA: TcxGridDBColumn
              DataBinding.FieldName = 'PDCS_DATA'
              Width = 76
            end
            object cxgrdbtblvwSituacaoPDCS_HORA: TcxGridDBColumn
              DataBinding.FieldName = 'PDCS_HORA'
            end
            object cxgrdbtblvwSituacaoPDCS_SITUACAO: TcxGridDBColumn
              DataBinding.FieldName = 'PDCS_SITUACAO'
            end
            object cxgrdbtblvwSituacaoSIT_COR: TcxGridDBColumn
              DataBinding.FieldName = 'SIT_COR'
              PropertiesClassName = 'TcxColorComboBoxProperties'
              Properties.CustomColors = <>
              Properties.ShowDescriptions = False
              Width = 77
            end
            object cxgrdbtblvwSituacaoSIT_DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'SIT_DESCRICAO'
              Width = 244
            end
            object cxgrdbtblvwSituacaoPES_RSOCIAL_NOME: TcxGridDBColumn
              DataBinding.FieldName = 'PES_RSOCIAL_NOME'
              Width = 280
            end
            object cxgrdbtblvwSituacaoPDCS_USUARIO: TcxGridDBColumn
              DataBinding.FieldName = 'PDCS_USUARIO'
            end
            object cxgrdbtblvwSituacaoUSU_NOME: TcxGridDBColumn
              DataBinding.FieldName = 'USU_NOME'
              Width = 297
            end
          end
          object cxGridBandedTableView1: TcxGridBandedTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            Bands = <
              item
              end>
          end
          object cxGridLevel7: TcxGridLevel
            GridView = cxgrdbtblvwSituacao
          end
        end
        object Panel12: TPanel
          Left = 0
          Top = 445
          Width = 1225
          Height = 36
          Align = alBottom
          BevelInner = bvRaised
          BevelOuter = bvLowered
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
          object btnVisualizarSit: TcxButton
            Left = 3
            Top = 3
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
            OnClick = btnVisualizarSitClick
          end
          object btnAlterarSit: TcxButton
            Left = 251
            Top = 3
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
            TabOrder = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnAlterarSitClick
          end
          object btnExcluirSit: TcxButton
            Left = 375
            Top = 3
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
            TabOrder = 3
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnExcluirSitClick
          end
          object btnIncluirSit: TcxButton
            Left = 127
            Top = 3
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
            TabOrder = 1
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            OnClick = btnIncluirSitClick
          end
        end
      end
      object tsControleQualidade: TTabSheet
        Caption = 'Controle de Qualidade'
        ImageIndex = 113
        object Panel4: TPanel
          Left = 0
          Top = 0
          Width = 1225
          Height = 481
          Align = alClient
          TabOrder = 0
          object pgcControle: TPageControl
            Left = 1
            Top = 1
            Width = 1223
            Height = 479
            ActivePage = tsPedidoCompra
            Align = alClient
            Images = DMBase.ilOpcoes
            TabOrder = 0
            OnChange = pgcControleChange
            object tsPedidoCompra: TTabSheet
              Caption = 'Pedido Compra'
              ImageIndex = 69
              object Panel5: TPanel
                Left = 0
                Top = 0
                Width = 1215
                Height = 450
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
                ExplicitTop = 3
                ExplicitWidth = 1193
                ExplicitHeight = 448
                object GroupBox1: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 2
                  Width = 732
                  Height = 443
                  Margins.Top = 0
                  Align = alLeft
                  Caption = '| Produtos Recebidos |'
                  DoubleBuffered = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentDoubleBuffered = False
                  ParentFont = False
                  TabOrder = 0
                  ExplicitHeight = 444
                  object cxGrid2: TcxGrid
                    Left = 2
                    Top = 15
                    Width = 728
                    Height = 426
                    Align = alClient
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = '3'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    ExplicitHeight = 427
                    object cxGridDBTableView1: TcxGridDBTableView
                      Navigator.Buttons.CustomButtons = <>
                      ScrollbarAnnotations.CustomAnnotations = <>
                      OnFocusedRecordChanged = cxGridDBTableView1FocusedRecordChanged
                      DataController.DataSource = DMPedidoCompraControleQualidade.dsLISTA_PRODUTOS
                      DataController.Summary.DefaultGroupSummaryItems = <>
                      DataController.Summary.FooterSummaryItems = <>
                      DataController.Summary.SummaryGroups = <>
                      FilterRow.Visible = True
                      OptionsCustomize.ColumnsQuickCustomization = True
                      OptionsData.CancelOnExit = False
                      OptionsData.Deleting = False
                      OptionsData.DeletingConfirmation = False
                      OptionsData.Editing = False
                      OptionsData.Inserting = False
                      OptionsSelection.CellSelect = False
                      OptionsView.CellAutoHeight = True
                      OptionsView.Footer = True
                      OptionsView.GroupByBox = False
                      OptionsView.Indicator = True
                      Styles.Content = cxstylCor1
                      Styles.ContentEven = cxstylCor2
                      object cxGridDBTableView1PDCI_PRODUTO: TcxGridDBColumn
                        DataBinding.FieldName = 'PDCI_PRODUTO'
                        Visible = False
                      end
                      object cxGridDBTableView1PRD_CODIGO: TcxGridDBColumn
                        DataBinding.FieldName = 'PRD_CODIGO'
                        Width = 71
                      end
                      object cxGridDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                        DataBinding.FieldName = 'PRD_DESCRICAO'
                        Width = 348
                      end
                      object cxGridDBTableView1PDCI_UNIDADE: TcxGridDBColumn
                        DataBinding.FieldName = 'PDCI_UNIDADE'
                        Width = 46
                      end
                      object cxGridDBTableView1PDCI_QUANTIDADE: TcxGridDBColumn
                        Caption = 'Quantidade Recebida'
                        DataBinding.FieldName = 'PDCI_QUANTIDADE'
                        OnCustomDrawCell = cxGridDBTableView1PDCI_QUANTIDADECustomDrawCell
                        Styles.Content = cxstylCor3
                        Width = 112
                      end
                      object cxGridDBTableView1PDCI_FATOR_CONVERSAO: TcxGridDBColumn
                        DataBinding.FieldName = 'PDCI_FATOR_CONVERSAO'
                        Visible = False
                        Width = 99
                      end
                      object cxGridDBTableView1PDCI_QTDE_CONVERSAO: TcxGridDBColumn
                        DataBinding.FieldName = 'PDCI_QTDE_CONVERSAO'
                        Visible = False
                      end
                      object cxGridDBTableView1QTDE_CONTROLE_QUALIDADE: TcxGridDBColumn
                        Caption = 'Qtde Cont. Qualidade'
                        DataBinding.FieldName = 'QTDE_CONTROLE_QUALIDADE'
                        OnCustomDrawCell = cxGridDBTableView1QTDE_CONTROLE_QUALIDADECustomDrawCell
                      end
                    end
                    object cxGridLevel2: TcxGridLevel
                      GridView = cxGridDBTableView1
                    end
                  end
                end
                object GroupBox2: TGroupBox
                  AlignWithMargins = True
                  Left = 743
                  Top = 2
                  Width = 467
                  Height = 443
                  Margins.Top = 0
                  Align = alClient
                  Caption = '| Lotes |'
                  DoubleBuffered = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentDoubleBuffered = False
                  ParentFont = False
                  TabOrder = 1
                  ExplicitHeight = 444
                  object cxGrid3: TcxGrid
                    Left = 2
                    Top = 15
                    Width = 463
                    Height = 381
                    Align = alClient
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = '3'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    ExplicitHeight = 382
                    object cxGridDBTableView2: TcxGridDBTableView
                      Navigator.Buttons.CustomButtons = <>
                      ScrollbarAnnotations.CustomAnnotations = <>
                      DataController.DataSource = DMPedidoCompraControleQualidade.dsLISTA_LOTES
                      DataController.Summary.DefaultGroupSummaryItems = <>
                      DataController.Summary.FooterSummaryItems = <>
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
                      object cxGridDBTableView2LOT_LOTE: TcxGridDBColumn
                        DataBinding.FieldName = 'LOT_LOTE'
                        PropertiesClassName = 'TcxTextEditProperties'
                        Properties.Alignment.Horz = taCenter
                        GroupSummaryAlignment = taCenter
                        Width = 187
                      end
                      object cxGridDBTableView2LOT_VALIDADE: TcxGridDBColumn
                        DataBinding.FieldName = 'LOT_VALIDADE'
                        PropertiesClassName = 'TcxDateEditProperties'
                        Properties.UseNullString = True
                        Width = 84
                      end
                      object cxGridDBTableView2LMOV_QUANTIDADE: TcxGridDBColumn
                        DataBinding.FieldName = 'LMOV_QUANTIDADE'
                        Styles.Content = cxstylCor3
                        Width = 77
                      end
                      object cxGridDBTableView2LOT_QUARENTENA_ATE: TcxGridDBColumn
                        DataBinding.FieldName = 'LOT_QUARENTENA_ATE'
                        Width = 92
                      end
                    end
                    object cxGridLevel6: TcxGridLevel
                      GridView = cxGridDBTableView2
                    end
                  end
                  object Panel7: TPanel
                    Left = 2
                    Top = 396
                    Width = 463
                    Height = 45
                    Align = alBottom
                    Caption = 'pnlControlesConvUn'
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
                    ExplicitTop = 397
                    object btnControleQualidade: TcxButton
                      Left = 2
                      Top = 2
                      Width = 459
                      Height = 41
                      Align = alClient
                      Caption = 'Controle de Qualidade [F2]'
                      LookAndFeel.NativeStyle = True
                      OptionsImage.Glyph.SourceDPI = 96
                      OptionsImage.Glyph.Data = {
                        89504E470D0A1A0A0000000D4948445200000018000000180806000000E0773D
                        F80000000473424954080808087C0864880000000970485973000000B1000000
                        B101C62D498D0000001974455874536F667477617265007777772E696E6B7363
                        6170652E6F72679BEE3C1A0000039E494441544889B595EF6F536514C73FCFBD
                        ED7E752385210E41179C33F082CC2151980A86E1E2C61033D6992CC417C6C4C4
                        88242686A8FF84066224268A9A2D262099C05A6616C830D32DF1478C89666C0B
                        AD8C8D90E1C6DAF5C7BDBDCFF145DBB9AEB78E98705E9EF33DDFEFF73CE73ECF
                        85FB1C6A35C0F357AE782ACA921F29E1551457459402D9039CF64D458F9DE9EA
                        72FE9740FBC877F55A9CB780BD080D45BA7F03860C659EBCB8AB65DC0DE22926
                        A0B5F339F0CC7FB9CB0A3768711A813DEE1E5CA26DF8D261949CCD00143B4AD7
                        F354F9066ACC0A9CB4C3422AC5B85E2068DD44D01922C5E1FEDDADE75615681B
                        0EBD8DE243407994C191358FB3ADC4BFC23844630962DAE6943546521C00514A
                        8EF5EF6E3BB11C6BB8CC742827DCEEAB2D20CFB9AAF295532626474AEB96D222
                        EAA595D8821D281001FC4609BBCA36149003CC4CCFA09489BFDA8F5E141E322A
                        98D671576CDE04ADC3C13AC92EABBEC48F52852B4AA652F4F69C219148E0F578
                        01E1496F75AEBCF7E0E8C096A202CA5087002F40A5913FDCC7273E257C3DC240
                        7090C7EAEBD8F2682D46B6BB2AD302E075B47EB9B840DAE9036C80984EE709B4
                        B5B7F075CF5926262679B1F50500B41600A262E760B669187D799C2B8FE0C00F
                        A1418166BF51C2F1EA468C6590A9A99B98A6C9C68D3500245336B17892AFE43A
                        B79C38C060B029ABEE3601806445E7B5C548E2765E6DF3E64D4BE45A8444D262
                        CE4CE7C85DA3404029E9CBE840FF62843FACB982262D423496246E387C919A58
                        F226A86F0BF8DC540FFC18EA10E19B0C40D15856CDD3650F52635690B61DA256
                        92311D65C09A4267BCDCFB4DCEC5EBE77BEF4CAF5FBBAE587D793C7C63C63AF5
                        CA6BA56E35D32D19E9EC6CDE7A63E60D05D81E936845B92BF1A6D9BFD9F1E704
                        CF5E1C348F3F526B7F3239F9FDAA1348206086E15705DB011CC3A0B7A9919F1B
                        B681690EA60DC3F1384E4BD3EFD754E7D02886087377EF62DB76CAA8AC5CB7F3
                        C285BC8D173C157F89BCA994DABE246859349F0B71F0D2D0C92742A1A300E140
                        A01BE8C961D65455717B76B6B4D4B24E035D4527887477AF15DB1E0796EEFE9D
                        F979B4E344775EBEEC5764DE6601150E0486143C97C345633116E37179C0E7DB
                        5A170C5ECBE5F33FD374BA339B1B016E25532952964589C77334479E7525A6D6
                        EFF06FEE96AFBCFC279462219DFE60E5A9B846A4A3E3BDD17DFBE497FDFBC78A
                        61C25D5D9F850301090702EF16C314FE0FB231B7B8781EADD35E8F27500C2322
                        EF0311EDF17C794FAEEF47FC0337586C9A90F3AF810000000049454E44AE4260
                        82}
                      TabOrder = 0
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      OnClick = btnControleQualidadeClick
                    end
                  end
                end
              end
            end
            object tsQualidade: TTabSheet
              Caption = 'Controle de Qualidade'
              ImageIndex = 113
              object Panel8: TPanel
                Left = 0
                Top = 0
                Width = 1215
                Height = 450
                Align = alClient
                TabOrder = 0
                ExplicitLeft = -3
                ExplicitTop = -51
                object cxgrdCadastro: TcxGrid
                  AlignWithMargins = True
                  Left = 4
                  Top = 1
                  Width = 1207
                  Height = 387
                  Margins.Top = 0
                  Margins.Bottom = 0
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  LookAndFeel.NativeStyle = True
                  LookAndFeel.ScrollbarMode = sbmHybrid
                  LookAndFeel.SkinName = 'UserSkin'
                  ExplicitHeight = 415
                  object cxgrdCadastroDBTableView1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    FindPanel.ApplyInputDelay = 2000
                    FindPanel.InfoText = 'Pesquisa R'#225'pida'
                    FindPanel.Position = fppBottom
                    FindPanel.ShowClearButton = False
                    FindPanel.ShowCloseButton = False
                    FindPanel.ShowFindButton = False
                    ScrollbarAnnotations.CustomAnnotations = <>
                    DataController.DataSource = DMPedidoCompraControleQualidade.dsLISTA_CONTROLE_QUALIDADE
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Filter.AutoDataSetFilter = True
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <>
                    DataController.Summary.SummaryGroups = <>
                    FilterRow.InfoText = 'Digite para pesquisar'
                    FilterRow.Visible = True
                    FilterRow.ApplyChanges = fracImmediately
                    OptionsBehavior.IncSearch = True
                    OptionsCustomize.ColumnHiding = True
                    OptionsCustomize.ColumnsQuickCustomization = True
                    OptionsCustomize.DataRowFixing = True
                    OptionsCustomize.DataRowSizing = True
                    OptionsCustomize.GroupRowSizing = True
                    OptionsData.CancelOnExit = False
                    OptionsData.Deleting = False
                    OptionsData.DeletingConfirmation = False
                    OptionsData.Inserting = False
                    OptionsSelection.CellSelect = False
                    OptionsSelection.CheckBoxPosition = cbpIndicator
                    OptionsSelection.ShowCheckBoxesDynamically = True
                    OptionsView.NoDataToDisplayInfoText = 'N'#227'o existem dados a serem exibidos.'
                    OptionsView.Footer = True
                    OptionsView.GroupByBox = False
                    OptionsView.GroupFooters = gfAlwaysVisible
                    OptionsView.GroupRowStyle = grsOffice11
                    OptionsView.Indicator = True
                    Preview.Visible = True
                    Styles.Content = cxstylCor1
                    Styles.ContentEven = cxstylCor2
                    object cxgrdCadastroDBTableView1CLQ_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'CLQ_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'DIGITADO'
                          ImageIndex = 0
                          Value = 'D'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 2
                          Value = 'C'
                        end
                        item
                          Description = 'EM ANALISE'
                          ImageIndex = 6
                          Value = 'E'
                        end
                        item
                          Description = 'PERDA'
                          ImageIndex = 4
                          Value = 'P'
                        end
                        item
                          Description = 'REJEITADO'
                          ImageIndex = 1
                          Value = 'R'
                        end
                        item
                          Description = 'TROCA'
                          ImageIndex = 5
                          Value = 'T'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 46
                    end
                    object cxgrdCadastroDBTableView1CLQ_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'CLQ_ID'
                    end
                    object cxgrdCadastroDBTableView1CLQ_DT_LANCAMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'CLQ_DT_LANCAMENTO'
                      Width = 165
                    end
                    object cxgrdCadastroDBTableView1CLQ_SITUACAO: TcxGridDBColumn
                      DataBinding.FieldName = 'CLQ_SITUACAO'
                    end
                    object cxgrdCadastroDBTableView1SIT_COR: TcxGridDBColumn
                      Caption = 'Cor Situa'#231#227'o'
                      DataBinding.FieldName = 'SIT_COR'
                      PropertiesClassName = 'TcxColorComboBoxProperties'
                      Properties.CustomColors = <>
                      Properties.ShowDescriptions = False
                      Width = 85
                    end
                    object cxgrdCadastroDBTableView1SIT_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'SIT_DESCRICAO'
                      Width = 190
                    end
                    object cxgrdCadastroDBTableView1CLQ_LOTE: TcxGridDBColumn
                      DataBinding.FieldName = 'CLQ_LOTE'
                      Width = 187
                    end
                    object cxgrdCadastroDBTableView1CLQ_PRODUTO: TcxGridDBColumn
                      DataBinding.FieldName = 'CLQ_PRODUTO'
                    end
                    object cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PRD_DESCRICAO'
                      Width = 467
                    end
                    object cxgrdCadastroDBTableView1CLQ_QUANTIDADE: TcxGridDBColumn
                      DataBinding.FieldName = 'CLQ_QUANTIDADE'
                      Width = 86
                    end
                    object cxgrdCadastroDBTableView1CLQ_VALOR_UNITARIO: TcxGridDBColumn
                      DataBinding.FieldName = 'CLQ_VALOR_UNITARIO'
                      Width = 92
                    end
                    object cxgrdCadastroDBTableView1CLQ_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'CLQ_ORIGEM'
                      Width = 177
                    end
                    object cxgrdCadastroDBTableView1CLQ_ID_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'CLQ_ID_ORIGEM'
                      Width = 76
                    end
                    object cxgrdCadastroDBTableView1CLQ_COLABORADOR_DEFEITO: TcxGridDBColumn
                      DataBinding.FieldName = 'CLQ_COLABORADOR_DEFEITO'
                      Width = 71
                    end
                    object cxgrdCadastroDBTableView1USU_NOME_DEFEITO: TcxGridDBColumn
                      DataBinding.FieldName = 'DEF_RSOCIAL_NOME'
                      Width = 298
                    end
                    object cxgrdCadastroDBTableView1CLQ_RESPONSAVEL: TcxGridDBColumn
                      Caption = 'C'#243'd. Respons'#225'vel'
                      DataBinding.FieldName = 'CLQ_RESPONSAVEL'
                      Width = 89
                    end
                    object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'RESP_RSOCIAL_NOME'
                      Width = 298
                    end
                    object cxgrdCadastroDBTableView1CLQ_LOCAL_ESTOQUE_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'CLQ_LOCAL_ESTOQUE_ORIGEM'
                      Width = 67
                    end
                    object cxgrdCadastroDBTableView1LOCAL_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'LOCAL_ORIGEM'
                      Width = 198
                    end
                    object cxgrdCadastroDBTableView1CLQ_LOCAL_ESTOQUE_DEFEITO: TcxGridDBColumn
                      DataBinding.FieldName = 'CLQ_LOCAL_ESTOQUE_DEFEITO'
                      Width = 68
                    end
                    object cxgrdCadastroDBTableView1LOCAL_DESTINO: TcxGridDBColumn
                      DataBinding.FieldName = 'LOCAL_DESTINO'
                      Width = 198
                    end
                    object cxgrdCadastroDBTableView1CLQ_DEFEITO: TcxGridDBColumn
                      DataBinding.FieldName = 'CLQ_DEFEITO'
                      Width = 109
                    end
                  end
                  object cxgrdCadastroLevel1: TcxGridLevel
                    GridView = cxgrdCadastroDBTableView1
                  end
                end
                object pnlControlesItens: TPanel
                  Left = 1
                  Top = 415
                  Width = 1213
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
                  ExplicitLeft = 0
                  ExplicitTop = 419
                  object btnVisualizarControle: TcxButton
                    Left = 2
                    Top = 2
                    Width = 122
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
                    OnClick = btnVisualizarControleClick
                  end
                  object btnAlterarControle: TcxButton
                    Left = 124
                    Top = 2
                    Width = 122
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
                    OnClick = btnAlterarControleClick
                  end
                  object btnExcluirControle: TcxButton
                    Left = 246
                    Top = 2
                    Width = 122
                    Height = 30
                    Align = alLeft
                    Caption = 'Cancelar [F11]'
                    LookAndFeel.NativeStyle = True
                    OptionsImage.Glyph.SourceDPI = 96
                    OptionsImage.Glyph.Data = {
                      424D361200000000000036000000280000003000000018000000010020000000
                      000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF003B46E2FF3A44E2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003A44E2FF3B46
                      E2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF009D9D9DFF9D9D9DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFF9D9D
                      9DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF003B46E2FF616BF9FF616BF9FF3842E0FFFFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003842E0FF616BF9FF616B
                      F9FF3B46E2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF009D9D9DFFA5A5A5FFA5A5A5FF9C9C9CFFFFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFA5A5A5FFA5A5
                      A5FF9D9D9DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003A44
                      E1FF5660F1FF737CFEFF7E87FEFF626CF9FF3842E0FFFFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003842E0FF626CF9FF7E87FEFF737C
                      FEFF5660F1FF3A44E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D
                      9DFFA3A3A3FFA9A9A9FFAAAAAAFFA5A5A5FF9C9C9CFFFFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFA5A5A5FFAAAAAAFFA9A9
                      A9FFA3A3A3FF9D9D9DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF003842E0FF4C54
                      EAFF6169F6FF6972FCFF757FFEFF848DFEFF636DFAFF3842E0FFFFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF003842E0FF636DFAFF848DFEFF757FFEFF6972
                      FCFF6169F6FF4C54EAFF3842E0FFFFFFFF00FFFFFF00FFFFFF009C9C9CFFA0A0
                      A0FFA5A5A5FFA7A7A7FFA9A9A9FFABABABFFA6A6A6FF9C9C9CFFFFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFA6A6A6FFABABABFFA9A9A9FFA7A7
                      A7FFA5A5A5FFA0A0A0FF9C9C9CFFFFFFFF00FFFFFF00FFFFFF003741DFFF464F
                      E7FF5961F1FF626BF8FF6B74FEFF7882FEFF828CFEFF616BF9FF3943E1FFFFFF
                      FF00FFFFFF00FFFFFF003943E1FF616BF9FF828CFEFF7882FEFF6B74FEFF626B
                      F8FF5961F1FF464FE7FF3741DFFFFFFFFF00FFFFFF00FFFFFF009C9C9CFF9F9F
                      9FFFA3A3A3FFA5A5A5FFA7A7A7FFAAAAAAFFABABABFFA5A5A5FF9D9D9DFFFFFF
                      FF00FFFFFF00FFFFFF009D9D9DFFA5A5A5FFABABABFFAAAAAAFFA7A7A7FFA5A5
                      A5FFA3A3A3FF9F9F9FFF9C9C9CFFFFFFFF00FFFFFF00FFFFFF00FFFFFF003741
                      DFFF4851E8FF5C64F3FF646CF9FF6A73FDFF747DFEFF7B85FEFF5D67F7FF3B46
                      E2FFFFFFFF003B46E2FF5D67F7FF7B85FEFF747DFEFF6A73FDFF646CF9FF5C64
                      F3FF4851E8FF3741DFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C
                      9CFFA0A0A0FFA4A4A4FFA6A6A6FFA7A7A7FFA9A9A9FFAAAAAAFFA4A4A4FF9D9D
                      9DFFFFFFFF009D9D9DFFA4A4A4FFAAAAAAFFA9A9A9FFA7A7A7FFA6A6A6FFA4A4
                      A4FFA0A0A0FF9C9C9CFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF003741DFFF4851E8FF5A62F2FF616AF7FF666FFAFF6D76FEFF717BFEFF6B74
                      FEFF3B46E2FF6B74FEFF717BFEFF6D76FEFF666FFAFF616AF7FF5A62F2FF4851
                      E8FF3741DFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF009C9C9CFFA0A0A0FFA3A3A3FFA5A5A5FFA6A6A6FFA8A8A8FFA8A8A8FFA7A7
                      A7FF9D9D9DFFA7A7A7FFA8A8A8FFA8A8A8FFA6A6A6FFA5A5A5FFA3A3A3FFA0A0
                      A0FF9C9C9CFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF003741DFFF4750E7FF5860F1FF5D65F4FF616AF7FF646DF9FF6770
                      FBFF6770FBFF6770FBFF646DF9FF616AF7FF5D65F4FF5860F1FF4750E7FF3741
                      DFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF009C9C9CFF9F9F9FFFA3A3A3FFA4A4A4FFA5A5A5FFA6A6A6FFA6A6
                      A6FFA6A6A6FFA6A6A6FFA6A6A6FFA5A5A5FFA4A4A4FFA3A3A3FF9F9F9FFF9C9C
                      9CFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF003640DEFF424AE3FF4E55E9FF575FF0FF5A62F2FF5C64
                      F3FF5C64F3FF5C64F3FF5A62F2FF575FF0FF4E55E9FF424AE3FF3640DEFFFFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF009C9C9CFF9E9E9EFFA1A1A1FFA3A3A3FFA3A3A3FFA4A4
                      A4FFA4A4A4FFA4A4A4FFA3A3A3FFA3A3A3FFA1A1A1FF9E9E9EFF9C9C9CFFFFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF003640DEFF4E55E9FF575FF0FF5A62F2FF5C64
                      F3FF5C64F3FF5C64F3FF5A62F2FF575FF0FF4E55E9FF3640DEFFFFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFA1A1A1FFA3A3A3FFA3A3A3FFA4A4
                      A4FFA4A4A4FFA4A4A4FFA3A3A3FFA3A3A3FFA1A1A1FF9C9C9CFFFFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003640DEFF575FF0FF5A62F2FF5C64
                      F3FF5C64F3FF5C64F3FF5A62F2FF575FF0FF3640DEFFFFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFA3A3A3FFA3A3A3FFA4A4
                      A4FFA4A4A4FFA4A4A4FFA3A3A3FFA3A3A3FF9C9C9CFFFFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF003640DEFF4E55E9FF575FF0FF5A62F2FF5C64
                      F3FF5C64F3FF5C64F3FF5A62F2FF575FF0FF4E55E9FF3640DEFFFFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFA1A1A1FFA3A3A3FFA3A3A3FFA4A4
                      A4FFA4A4A4FFA4A4A4FFA3A3A3FFA3A3A3FFA1A1A1FF9C9C9CFFFFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF003640DEFF424AE3FF4E55E9FF575FF0FF5A62F2FF5C64
                      F3FF5C64F3FF5C64F3FF5A62F2FF575FF0FF4E55E9FF424AE3FF3640DEFFFFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF009C9C9CFF9E9E9EFFA1A1A1FFA3A3A3FFA3A3A3FFA4A4
                      A4FFA4A4A4FFA4A4A4FFA3A3A3FFA3A3A3FFA1A1A1FF9E9E9EFF9C9C9CFFFFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF003741DFFF4750E7FF5860F1FF5D65F4FF616AF7FF646DF9FF6770
                      FBFF6770FBFF6770FBFF646DF9FF616AF7FF5D65F4FF5860F1FF4750E7FF3741
                      DFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF009C9C9CFF9F9F9FFFA3A3A3FFA4A4A4FFA5A5A5FFA6A6A6FFA6A6
                      A6FFA6A6A6FFA6A6A6FFA6A6A6FFA5A5A5FFA4A4A4FFA3A3A3FF9F9F9FFF9C9C
                      9CFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF003741DFFF4851E8FF5A62F2FF616AF7FF666FFAFF6D76FEFF717BFEFF6B74
                      FEFF3B46E2FF6B74FEFF717BFEFF6D76FEFF666FFAFF616AF7FF5A62F2FF4851
                      E8FF3741DFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF009C9C9CFFA0A0A0FFA3A3A3FFA5A5A5FFA6A6A6FFA8A8A8FFA8A8A8FFA7A7
                      A7FF9D9D9DFFA7A7A7FFA8A8A8FFA8A8A8FFA6A6A6FFA5A5A5FFA3A3A3FFA0A0
                      A0FF9C9C9CFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003741
                      DFFF4851E8FF5C64F3FF646CF9FF6A73FDFF747DFEFF7B85FEFF5D67F7FF3B46
                      E2FFFFFFFF003B46E2FF5D67F7FF7B85FEFF747DFEFF6A73FDFF646CF9FF5C64
                      F3FF4851E8FF3741DFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C
                      9CFFA0A0A0FFA4A4A4FFA6A6A6FFA7A7A7FFA9A9A9FFAAAAAAFFA4A4A4FF9D9D
                      9DFFFFFFFF009D9D9DFFA4A4A4FFAAAAAAFFA9A9A9FFA7A7A7FFA6A6A6FFA4A4
                      A4FFA0A0A0FF9C9C9CFFFFFFFF00FFFFFF00FFFFFF00FFFFFF003741DFFF464F
                      E7FF5961F1FF626BF8FF6B74FEFF7882FEFF828CFEFF616BF9FF3943E1FFFFFF
                      FF00FFFFFF00FFFFFF003943E1FF616BF9FF828CFEFF7882FEFF6B74FEFF626B
                      F8FF5961F1FF464FE7FF3741DFFFFFFFFF00FFFFFF00FFFFFF009C9C9CFF9F9F
                      9FFFA3A3A3FFA5A5A5FFA7A7A7FFAAAAAAFFABABABFFA5A5A5FF9D9D9DFFFFFF
                      FF00FFFFFF00FFFFFF009D9D9DFFA5A5A5FFABABABFFAAAAAAFFA7A7A7FFA5A5
                      A5FFA3A3A3FF9F9F9FFF9C9C9CFFFFFFFF00FFFFFF00FFFFFF003842E0FF4C54
                      EAFF6169F6FF6972FCFF757FFEFF848DFEFF636DFAFF3842E0FFFFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF003842E0FF636DFAFF848DFEFF757FFEFF6972
                      FCFF6169F6FF4C54EAFF3842E0FFFFFFFF00FFFFFF00FFFFFF009C9C9CFFA0A0
                      A0FFA5A5A5FFA7A7A7FFA9A9A9FFABABABFFA6A6A6FF9C9C9CFFFFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFA6A6A6FFABABABFFA9A9A9FFA7A7
                      A7FFA5A5A5FFA0A0A0FF9C9C9CFFFFFFFF00FFFFFF00FFFFFF00FFFFFF003A44
                      E1FF5660F1FF737CFEFF7E87FEFF626CF9FF3842E0FFFFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003842E0FF626CF9FF7E87FEFF737C
                      FEFF5660F1FF3A44E1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D
                      9DFFA3A3A3FFA9A9A9FFAAAAAAFFA5A5A5FF9C9C9CFFFFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFA5A5A5FFAAAAAAFFA9A9
                      A9FFA3A3A3FF9D9D9DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF003B46E2FF616BF9FF616BF9FF3842E0FFFFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003842E0FF616BF9FF616B
                      F9FF3B46E2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF009D9D9DFFA5A5A5FFA5A5A5FF9C9C9CFFFFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009C9C9CFFA5A5A5FFA5A5
                      A5FF9D9D9DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF003B46E2FF3A44E2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003A44E2FF3B46
                      E2FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF009D9D9DFF9D9D9DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009D9D9DFF9D9D
                      9DFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
                    OptionsImage.ImageIndex = 20
                    OptionsImage.NumGlyphs = 2
                    TabOrder = 2
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    OnClick = btnExcluirControleClick
                  end
                end
                object Panel9: TPanel
                  Left = 1
                  Top = 388
                  Width = 1213
                  Height = 27
                  Align = alBottom
                  BevelOuter = bvNone
                  Caption = 'pnlButoon'
                  ShowCaption = False
                  TabOrder = 2
                  ExplicitLeft = 2
                  ExplicitTop = 453
                  ExplicitWidth = 1450
                  object acttb1: TActionToolBar
                    Left = 0
                    Top = 0
                    Width = 1213
                    Height = 27
                    ActionManager = actmgrControle
                    Align = alClient
                    Caption = 'acttb1'
                    Color = clMenuBar
                    ColorMap.DisabledFontColor = 10461087
                    ColorMap.HighlightColor = clWhite
                    ColorMap.BtnSelectedFont = clBlack
                    ColorMap.UnusedColor = clWhite
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clBlack
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    Spacing = 0
                    ExplicitLeft = -1
                    ExplicitTop = 3
                  end
                end
              end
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
        ImageIndex = 75
        ParentFont = False
        object pnlAuditoria: TPanel
          Left = 0
          Top = 0
          Width = 1225
          Height = 481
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
            Top = 420
            Width = 1215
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
            TabOrder = 1
            object grpLegenda: TGroupBox
              Left = 5
              Top = 2
              Width = 1205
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
                Left = 638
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
                Left = 545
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
                Left = 362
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
                Left = 453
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
                Left = 346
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
                Left = 432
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
                Left = 528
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
                Left = 607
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
            Width = 1215
            Height = 415
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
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
            object cxGridLevel3: TcxGridLevel
              GridView = cxgrdbtblvw1
              object cxgrdlvlCadastroLevel2: TcxGridLevel
                GridView = cxgrdbtblvwCadastroDBTableView2
              end
            end
          end
        end
      end
    end
    inherited pnlControles: TPanel
      Width = 1233
      StyleElements = [seFont, seClient, seBorder]
      ExplicitWidth = 1233
      object Label47: TLabel [0]
        Left = 3
        Top = 3
        Width = 76
        Height = 30
        Align = alLeft
        Caption = 'Situa'#231#227'o Atual: '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        ExplicitHeight = 13
      end
      inherited btnExportarTraducao: TSpeedButton
        Left = 79
        ExplicitLeft = 79
      end
      inherited btnCancelar: TcxButton
        Left = 734
        LookAndFeel.SkinName = ''
        ExplicitLeft = 734
      end
      inherited btnSalvar: TcxButton
        Left = 858
        LookAndFeel.SkinName = ''
        ExplicitLeft = 858
      end
      inherited btnConfirmar: TcxButton
        Left = 982
        LookAndFeel.SkinName = ''
        ExplicitLeft = 982
      end
      inherited btnFechar: TcxButton
        Left = 1106
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1106
      end
      inherited btnProximo: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
      object edtDescricaosituacao: TcxTextEdit
        AlignWithMargins = True
        Left = 105
        Top = 6
        Align = alLeft
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.AutoSelect = False
        Properties.HideSelection = False
        Style.Color = clBlack
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.Color = clWindow
        StyleDisabled.TextColor = clBlack
        TabOrder = 5
        Width = 231
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 72
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 400
    Top = 576
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 328
    Top = 568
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
  inherited dxlytlkndflstCamposPersonalizados: TdxLayoutLookAndFeelList
    inherited dxlytstndrdlkndflCamposPersonalizados: TdxLayoutStandardLookAndFeel
      PixelsPerInch = 96
    end
  end
  inherited flsvdlgLayoutCampos: TFileSaveDialog
    Left = 912
    Top = 288
  end
  inherited pmExportarGrid: TPopupMenu
    Left = 230
    Top = 354
  end
  object pmOpcoes: TPopupMenu
    Images = DMBase.ilOpcoes
    Left = 240
    Top = 248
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
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxgrdItens
    PopupMenus = <>
    AlwaysFireOnPopup = True
    Left = 144
    Top = 232
  end
  object dxComponentPrinter: TdxComponentPrinter
    CurrentLink = dxComponentPrinterLink1
    PreviewOptions.ShowExplorer = True
    Version = 0
    Left = 56
    Top = 336
    PixelsPerInch = 96
    object dxComponentPrinterLink1: TdxGridReportLink
      Component = cxgrdItens
      PrinterPage.DMPaper = 9
      PrinterPage.Footer = 6350
      PrinterPage.GrayShading = True
      PrinterPage.Header = 6350
      PrinterPage.Margins.Bottom = 12700
      PrinterPage.Margins.Left = 12700
      PrinterPage.Margins.Right = 12700
      PrinterPage.Margins.Top = 12700
      PrinterPage.Orientation = poLandscape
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
  object actmgrLegenda: TActionManager
    ActionBars = <
      item
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = actREcebido
                Caption = '&Recebido'
                ImageIndex = 1
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actREcebido
            Caption = '&Recebido'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = actREcebido
                Caption = '&Recebido'
                ImageIndex = 1
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actREcebido
            Caption = '&Recebido'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = actREcebido
            Caption = '&Recebido'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = actREcebido
            Caption = '&Recebido'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = actAberto
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = actParcRecebido
            Caption = '&Parcialmente Recebido'
            ImageIndex = 3
          end
          item
            Action = actREcebido
            Caption = '&Recebido'
            ImageIndex = 1
          end>
        ActionBar = ActionToolBar1
      end
      item
        Items = <
          item
            Action = actPrecoAtual
            Caption = '&Pre'#231'o de Venda Atual'
            ImageIndex = 1
          end
          item
            Action = actAlterado
            Caption = 'P&re'#231'o Venda Alterado'
            ImageIndex = 24
          end
          item
            Action = actLigacao
            Caption = '&Liga'#231#227'o'
            ImageIndex = 3
          end
          item
            Action = actSugerido
            Caption = '&Sugerido'
            ImageIndex = 31
          end>
        ActionBar = ActionToolBar2
      end>
    Images = DMBase.ilCirculosStatus
    Left = 752
    Top = 352
    StyleName = 'Platform Default'
    object actREcebido: TAction
      Category = 'Legenda'
      Caption = 'Recebido'
      ImageIndex = 1
      OnExecute = actREcebidoExecute
    end
    object actParcRecebido: TAction
      Category = 'Legenda'
      Caption = 'Parcialmente Recebido'
      ImageIndex = 3
      OnExecute = actParcRecebidoExecute
    end
    object actAberto: TAction
      Category = 'Legenda'
      Caption = 'Aberto'
      ImageIndex = 0
      OnExecute = actAbertoExecute
    end
    object actSugerido: TAction
      Category = 'Legenda'
      Caption = 'Sugerido'
      ImageIndex = 31
      OnExecute = actSugeridoExecute
    end
    object actLigacao: TAction
      Category = 'Legenda'
      Caption = 'Liga'#231#227'o'
      ImageIndex = 3
      OnExecute = actLigacaoExecute
    end
    object actAlterado: TAction
      Category = 'Legenda'
      Caption = 'Pre'#231'o Venda Alterado'
      ImageIndex = 24
      OnExecute = actAlteradoExecute
    end
    object actPrecoAtual: TAction
      Category = 'Legenda'
      Caption = 'Pre'#231'o de Venda Atual'
      ImageIndex = 1
      OnExecute = actPrecoAtualExecute
    end
  end
  object fdqryLAYOUT_CUSTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMLayoutGrid.fdtrnsLayoutGrid
    SQL.Strings = (
      'select '
      '    tb_layou_grid.lay_id,'
      '    tb_layou_grid.lay_status,'
      '    tb_layou_grid.lay_grid,'
      '    tb_layou_grid.lay_grid_descricao,'
      '    tb_layou_grid.lay_descricao,'
      '    tb_layou_grid.lay_usuario,'
      '    tb_layou_grid.lay_dt_lancamento,'
      '    tb_layou_grid.lay_todos,'
      '    tb_layou_grid.lay_padrao,'
      '    tb_layou_grid.lay_layout,'
      '    tb_layou_grid.lay_imp_orientacao,'
      '    tb_layou_grid.lay_imp_titulo_esq,'
      '    tb_layou_grid.lay_imp_titulo_centro,'
      '    tb_layou_grid.lay_imp_titulo_dir,'
      '    tb_layou_grid.lay_imp_ajustar,'
      '    tb_layou_grid.lay_imp_font,'
      '    tb_layou_grid.lay_imp_font_size,'
      '    tb_layou_grid.lay_imp_font_style,'
      '    tb_layou_grid.lay_imp_font_cor,'
      '    tb_layou_grid.lay_imp_padrao,'
      '    tb_layou_grid.lay_imp_background,'
      '    tb_layou_grid.lay_imp_cor_grid,'
      '    tb_usuario.usu_nome'
      'from tb_layou_grid'
      
        '   left outer join tb_usuario on (tb_layou_grid.lay_usuario = tb' +
        '_usuario.usu_id)'
      'where '
      '   ('
      '    (tb_layou_grid.lay_grid = :lay_grid)'
      '    and'
      '    ('
      '      (tb_layou_grid.lay_usuario = :lay_usuario)'
      '   or '
      '      (tb_layou_grid.lay_todos = '#39'S'#39')'
      '     )'
      '   )')
    Left = 392
    Top = 168
    ParamData = <
      item
        Name = 'LAY_GRID'
        DataType = ftString
        ParamType = ptInput
        Size = 50
        Value = 'FrmCadPessoa'
      end
      item
        Name = 'LAY_USUARIO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLAYOUT_CUSTOLAY_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'LAY_ID'
      Origin = 'LAY_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLAYOUT_CUSTOLAY_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'LAY_STATUS'
      Origin = 'LAY_STATUS'
      Size = 1
    end
    object fdqryLAYOUT_CUSTOLAY_GRID: TStringField
      DisplayLabel = 'Grid'
      DisplayWidth = 50
      FieldName = 'LAY_GRID'
      Origin = 'LAY_GRID'
      Size = 50
    end
    object fdqryLAYOUT_CUSTOLAY_GRID_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Grid'
      DisplayWidth = 50
      FieldName = 'LAY_GRID_DESCRICAO'
      Origin = 'LAY_GRID_DESCRICAO'
      Size = 50
    end
    object fdqryLAYOUT_CUSTOLAY_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 60
      FieldName = 'LAY_DESCRICAO'
      Origin = 'LAY_DESCRICAO'
      Size = 60
    end
    object fdqryLAYOUT_CUSTOLAY_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'LAY_DT_LANCAMENTO'
      Origin = 'LAY_DT_LANCAMENTO'
    end
    object fdqryLAYOUT_CUSTOLAY_TODOS: TStringField
      DisplayLabel = 'Todos'
      FieldName = 'LAY_TODOS'
      Origin = 'LAY_TODOS'
      Size = 1
    end
    object fdqryLAYOUT_CUSTOLAY_IMP_ORIENTACAO: TStringField
      DisplayLabel = 'Orienta'#231#227'o Impress'#227'o'
      FieldName = 'LAY_IMP_ORIENTACAO'
      Origin = 'LAY_IMP_ORIENTACAO'
      Size = 1
    end
    object fdqryLAYOUT_CUSTOLAY_IMP_AJUSTAR: TStringField
      DisplayLabel = 'Ajustar Colunas'
      FieldName = 'LAY_IMP_AJUSTAR'
      Origin = 'LAY_IMP_AJUSTAR'
      Size = 1
    end
    object fdqryLAYOUT_CUSTOLAY_LAYOUT: TBlobField
      DisplayLabel = 'Layout'
      FieldName = 'LAY_LAYOUT'
      Origin = 'LAY_LAYOUT'
    end
    object fdqryLAYOUT_CUSTOLAY_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'LAY_USUARIO'
      Origin = 'LAY_USUARIO'
    end
    object fdqryLAYOUT_CUSTOLAY_PADRAO: TStringField
      DisplayLabel = 'Padr'#227'o'
      FieldName = 'LAY_PADRAO'
      Origin = 'LAY_PADRAO'
      Size = 1
    end
    object fdqryLAYOUT_CUSTOLAY_IMP_TITULO_ESQ: TBlobField
      DisplayLabel = 'Titulo Esquerdo'
      FieldName = 'LAY_IMP_TITULO_ESQ'
      Origin = 'LAY_IMP_TITULO_ESQ'
    end
    object fdqryLAYOUT_CUSTOLAY_IMP_TITULO_CENTRO: TBlobField
      DisplayLabel = 'Titulo Centro'
      FieldName = 'LAY_IMP_TITULO_CENTRO'
      Origin = 'LAY_IMP_TITULO_CENTRO'
    end
    object fdqryLAYOUT_CUSTOLAY_IMP_TITULO_DIR: TBlobField
      DisplayLabel = 'Titulo Direita'
      FieldName = 'LAY_IMP_TITULO_DIR'
      Origin = 'LAY_IMP_TITULO_DIR'
    end
    object fdqryLAYOUT_CUSTOLAY_IMP_FONT: TStringField
      DisplayLabel = 'Fonte titulo'
      FieldName = 'LAY_IMP_FONT'
      Origin = 'LAY_IMP_FONT'
      Size = 30
    end
    object fdqryLAYOUT_CUSTOLAY_IMP_FONT_SIZE: TIntegerField
      DisplayLabel = 'Tamanho Fonte'
      FieldName = 'LAY_IMP_FONT_SIZE'
      Origin = 'LAY_IMP_FONT_SIZE'
    end
    object fdqryLAYOUT_CUSTOLAY_IMP_FONT_STYLE: TIntegerField
      DisplayLabel = 'Estilo Fonte'
      FieldName = 'LAY_IMP_FONT_STYLE'
      Origin = 'LAY_IMP_FONT_STYLE'
    end
    object fdqryLAYOUT_CUSTOLAY_IMP_FONT_COR: TStringField
      DisplayLabel = 'Cor da Fonte'
      FieldName = 'LAY_IMP_FONT_COR'
      Origin = 'LAY_IMP_FONT_COR'
    end
    object fdqryLAYOUT_CUSTOLAY_IMP_PADRAO: TStringField
      DisplayLabel = 'Impress'#227'o padr'#227'o'
      FieldName = 'LAY_IMP_PADRAO'
      Origin = 'LAY_IMP_PADRAO'
      Size = 1
    end
    object fdqryLAYOUT_CUSTOLAY_IMP_BACKGROUND: TStringField
      DisplayLabel = 'Cor de Fundo Titulo'
      FieldName = 'LAY_IMP_BACKGROUND'
      Origin = 'LAY_IMP_BACKGROUND'
    end
    object fdqryLAYOUT_CUSTOLAY_IMP_COR_GRID: TStringField
      DisplayLabel = 'Imprimir Grid Colorido'
      FieldName = 'LAY_IMP_COR_GRID'
      Origin = 'LAY_IMP_COR_GRID'
      Size = 1
    end
    object fdqryLAYOUT_CUSTOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLAYOUT_CUSTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLAYOUT_CUSTO
    Left = 384
    Top = 216
  end
  object cxGridPopupMenu2: TcxGridPopupMenu
    Grid = cxgrdCustoProdutos
    PopupMenus = <>
    Left = 880
    Top = 342
  end
  object pmExcluir: TPopupMenu
    Images = DMBase.ilControles
    Left = 424
    Top = 336
    object mniExcluirtodosqtdezerada1: TMenuItem
      Caption = 'Excluir todos qtde zerada'
      ImageIndex = 2
      OnClick = mniExcluirtodosqtdezerada1Click
    end
  end
  object pmLote: TPopupMenu
    Images = DMBase.ilControles
    Left = 936
    Top = 176
    object mniSelecionarLote1: TMenuItem
      Caption = 'Selecionar Lotes'
      ImageIndex = 80
      ShortCut = 114
      OnClick = mniSelecionarLote1Click
    end
    object GerarLotes1: TMenuItem
      Caption = 'Gerar Lotes'
      ImageIndex = 79
      ShortCut = 116
      OnClick = GerarLotes1Click
    end
  end
  object pmAlterar: TPopupMenu
    Images = DMBase.ilControles
    Left = 480
    Top = 336
    object miDescontoPedido: TMenuItem
      Caption = 'Desconto'
      ImageIndex = 59
      OnClick = miDescontoPedidoClick
    end
    object AbrirCadastrodeProdutos1: TMenuItem
      Caption = 'Abrir Cadastro de Produtos'
      ImageIndex = 8
      OnClick = AbrirCadastrodeProdutos1Click
    end
  end
  object pmNfe: TPopupMenu
    Images = DMBase.ilControles
    Left = 544
    Top = 336
    object ImportarManifestoDestinatrio1: TMenuItem
      Caption = 'Importar Manifesto Destinat'#225'rio'
      ImageIndex = 88
      OnClick = ImportarManifestoDestinatrio1Click
    end
  end
  object actmgrControle: TActionManager
    ActionBars = <
      item
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = act3
                Caption = '&Em An'#225'lise'
                ImageIndex = 6
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = act3
            Caption = '&Em An'#225'lise'
            ImageIndex = 6
          end>
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = act3
                Caption = '&Em An'#225'lise'
                ImageIndex = 6
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = act3
            Caption = '&Em An'#225'lise'
            ImageIndex = 6
          end>
      end
      item
        Items = <
          item
            Action = act3
            Caption = '&Em An'#225'lise'
            ImageIndex = 6
          end>
      end
      item
        Items = <
          item
            Action = act3
            Caption = '&Em An'#225'lise'
            ImageIndex = 6
          end>
      end
      item
        Items = <
          item
            Action = act3
            Caption = '&Em An'#225'lise'
            ImageIndex = 6
          end
          item
            Action = Action2
            Caption = '&Perda'
            ImageIndex = 4
          end
          item
            Action = Action4
            Caption = '&Troca'
            ImageIndex = 5
          end
          item
            Action = Action5
            Caption = '&Rejeitado'
            ImageIndex = 1
          end
          item
            Action = Action1
            Caption = '&Cancelado'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = act3
            Caption = '&Em An'#225'lise'
            ImageIndex = 6
          end
          item
            Action = Action2
            Caption = '&Perda'
            ImageIndex = 4
          end
          item
            Action = Action4
            Caption = '&Troca'
            ImageIndex = 5
          end
          item
            Action = Action5
            Caption = '&Rejeitado'
            ImageIndex = 1
          end>
        ActionBar = acttb1
      end>
    Images = DMBase.ilCirculosStatus
    Left = 744
    Top = 272
    StyleName = 'Platform Default'
    object act3: TAction
      Category = 'Legenda'
      Caption = 'Em An'#225'lise'
      ImageIndex = 6
      OnExecute = act3Execute
    end
    object Action1: TAction
      Category = 'Legenda'
      Caption = 'Cancelado'
      ImageIndex = 2
      OnExecute = Action1Execute
    end
    object Action2: TAction
      Category = 'Legenda'
      Caption = 'Perda'
      ImageIndex = 4
      OnExecute = Action2Execute
    end
    object Action4: TAction
      Category = 'Legenda'
      Caption = 'Troca'
      ImageIndex = 5
      OnExecute = Action4Execute
    end
    object Action5: TAction
      Category = 'Legenda'
      Caption = 'Rejeitado'
      ImageIndex = 1
      OnExecute = Action5Execute
    end
  end
end
