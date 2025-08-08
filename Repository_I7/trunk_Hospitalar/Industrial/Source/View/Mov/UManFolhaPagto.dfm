inherited FrmManFolhaPagto: TFrmManFolhaPagto
  Caption = 'Manuten'#231#227'o de Folha de Pagamento'
  ClientHeight = 529
  ClientWidth = 1128
  ExplicitWidth = 1134
  ExplicitHeight = 558
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 483
    Width = 1128
    ExplicitTop = 483
    ExplicitWidth = 1128
    inherited btnFechar: TBitBtn
      Left = 996
      ExplicitLeft = 996
    end
    inherited btnCancelar: TBitBtn
      Left = 867
      ExplicitLeft = 867
    end
    inherited btnConfirmar: TBitBtn
      Left = 995
      ExplicitLeft = 995
    end
  end
  inherited pnlDados: TPanel
    Width = 1128
    Height = 483
    ExplicitWidth = 1128
    ExplicitHeight = 483
    inherited pgcManutencao: TPageControl
      Width = 1124
      Height = 479
      ExplicitWidth = 1124
      ExplicitHeight = 479
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1116
        ExplicitHeight = 451
        inherited pnlDadosPrincipais: TPanel
          Width = 1116
          Height = 451
          ExplicitWidth = 1116
          ExplicitHeight = 451
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1112
            Height = 64
            Align = alTop
            BevelOuter = bvNone
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 0
            object grpCompetencia: TGroupBox
              AlignWithMargins = True
              Left = 930
              Top = 3
              Width = 179
              Height = 58
              Align = alRight
              Caption = '| Compet'#234'ncia |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object lbl12: TLabel
                Left = 9
                Top = 15
                Width = 19
                Height = 13
                Caption = 'M'#234's'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label6: TLabel
                Left = 124
                Top = 15
                Width = 19
                Height = 13
                Caption = 'Ano'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbFLP_MES: TJvDBComboBox
                Left = 9
                Top = 31
                Width = 109
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'FLP_MES'
                DataSource = DMFolhaPagamento.dsTB_FOLHA_PAGAMENTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'JANEIRO'
                  'FEVEREIRO'
                  'MAR'#199'O'
                  'ABRIL'
                  'MAIO'
                  'JUNHO'
                  'JULHO'
                  'AGOSTO'
                  'SETEMBRO'
                  'OUTUBRO'
                  'NOVEMBRO'
                  'DEZEMBRO')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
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
                  '12')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtFLP_ANO: TcxDBTextEdit
                Left = 124
                Top = 31
                DataBinding.DataField = 'FLP_ANO'
                DataBinding.DataSource = DMFolhaPagamento.dsTB_FOLHA_PAGAMENTO
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.CharCase = ecUpperCase
                Properties.UseLeftAlignmentOnEditing = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = -1
                TabOrder = 1
                Width = 45
              end
            end
            object grpCabecalho: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 921
              Height = 58
              Align = alClient
              Caption = '| Cabe'#231'alho |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object Label3: TLabel
                Left = 116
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
              object Label4: TLabel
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
              object Label5: TLabel
                Left = 231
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
              object Label7: TLabel
                Left = 427
                Top = 15
                Width = 59
                Height = 13
                Caption = 'Colaborador'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object SpeedButton3: TSpeedButton
                Left = 554
                Top = 31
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
                OnClick = SpeedButton3Click
              end
              object SpeedButton4: TSpeedButton
                Left = 528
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
                OnClick = SpeedButton4Click
              end
              object Label8: TLabel
                Left = 580
                Top = 15
                Width = 27
                Height = 13
                Caption = 'Nome'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label9: TLabel
                Left = 329
                Top = 15
                Width = 80
                Height = 13
                Caption = 'Data Pagamento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbFLP_STATUS: TJvDBComboBox
                Left = 116
                Top = 31
                Width = 109
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'FLP_STATUS'
                DataSource = DMFolhaPagamento.dsTB_FOLHA_PAGAMENTO
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'ABERTO'
                  'BAIXADO'
                  'CANCELADO')
                ParentFont = False
                TabOrder = 1
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'A'
                  'B'
                  'C')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtFLP_ID: TcxDBTextEdit
                Left = 10
                Top = 31
                DataBinding.DataField = 'FLP_ID'
                DataBinding.DataSource = DMFolhaPagamento.dsTB_FOLHA_PAGAMENTO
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
                Width = 100
              end
              object dbedtFLP_DT_EMISSAO: TJvDBDateEdit
                Left = 231
                Top = 31
                Width = 92
                Height = 21
                DataField = 'FLP_DT_EMISSAO'
                DataSource = DMFolhaPagamento.dsTB_FOLHA_PAGAMENTO
                CheckOnExit = True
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
              object edtNomeColaborador: TcxTextEdit
                Left = 580
                Top = 31
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 5
                Width = 331
              end
              object dbedtFLP_COLABORADOR: TJvDBComboEdit
                Left = 427
                Top = 31
                Width = 100
                Height = 21
                DataField = 'FLP_COLABORADOR'
                DataSource = DMFolhaPagamento.dsTB_FOLHA_PAGAMENTO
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
                TabOrder = 4
                OnButtonClick = dbedtFLP_COLABORADORButtonClick
                OnEnter = dbedtFLP_COLABORADOREnter
                OnExit = dbedtFLP_COLABORADORExit
                OnKeyDown = dbedtFLP_COLABORADORKeyDown
                DisabledTextColor = clCaptionText
              end
              object dbedtFLP_DT_PAGAMENTO: TJvDBDateEdit
                Left = 329
                Top = 31
                Width = 92
                Height = 21
                DataField = 'FLP_DT_PAGAMENTO'
                DataSource = DMFolhaPagamento.dsTB_FOLHA_PAGAMENTO
                CheckOnExit = True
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
            end
          end
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 69
            Width = 1106
            Height = 377
            Align = alClient
            Caption = '| Ocorr'#234'ncias do Colaborador |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object cxgrdCadastro: TcxGrid
              Left = 2
              Top = 15
              Width = 1102
              Height = 322
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdCadastroDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                DataController.DataModeController.SmartRefresh = True
                DataController.DataSource = DMFolhaPagamento.dsLISTA_FOLHA_PAG_OCORRENCIA
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'FLPC_COL_OCORRENCIA'
                    Column = cxgrdCadastroDBTableView1FLP_COL_OCORRENCIA
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'DESCONTOS'
                    Column = cxgrdCadastroDBTableView1DESCONTOS
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'VENCIMENTOS'
                    Column = cxgrdCadastroDBTableView1VENCIMENTOS
                  end>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Clique aqui para definir filtro'
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracImmediately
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
                object cxgrdCadastroDBTableView1COC_STATUS: TcxGridDBColumn
                  DataBinding.FieldName = 'COC_STATUS'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = DMBase.ilCirculosStatus
                  Properties.Items = <
                    item
                      Description = 'ABERTO'
                      ImageIndex = 0
                      Value = 'A'
                    end
                    item
                      Description = 'BAIXADO'
                      ImageIndex = 1
                      Value = 'B'
                    end
                    item
                      Description = 'FIXO'
                      ImageIndex = 4
                      Value = 'F'
                    end
                    item
                      Description = 'CANCELADO'
                      ImageIndex = 2
                      Value = 'C'
                    end>
                  Properties.ShowDescriptions = False
                  Width = 41
                end
                object cxgrdCadastroDBTableView1FLP_COL_OCORRENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'FLPC_COL_OCORRENCIA'
                  Width = 86
                end
                object cxgrdCadastroDBTableView1FLP_OCORRENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'FLPC_OCORRENCIA'
                  Width = 68
                end
                object cxgrdCadastroDBTableView1FLP_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'FLPC_DESCRICAO'
                  Width = 420
                end
                object cxgrdCadastroDBTableView1FLP_TIPO: TcxGridDBColumn
                  DataBinding.FieldName = 'FLPC_TIPO'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.Items = <
                    item
                      Description = 'CR'#201'DITO'
                      ImageIndex = 0
                      Value = 'C'
                    end
                    item
                      Description = 'D'#201'BITO'
                      Value = 'D'
                    end>
                  Width = 82
                end
                object cxgrdCadastroDBTableView1FLP_FATOR: TcxGridDBColumn
                  DataBinding.FieldName = 'FLPC_FATOR'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.Items = <
                    item
                      Description = 'R$'
                      ImageIndex = 0
                      Value = 'V'
                    end
                    item
                      Description = '%'
                      Value = 'P'
                    end>
                  Width = 48
                end
                object cxgrdCadastroDBTableView1FLP_VALOR: TcxGridDBColumn
                  DataBinding.FieldName = 'FLPC_VALOR'
                  Width = 52
                end
                object cxgrdCadastroDBTableView1VENCIMENTOS: TcxGridDBColumn
                  DataBinding.FieldName = 'VENCIMENTOS'
                  Styles.Content = cxstylCor3
                  Width = 114
                end
                object cxgrdCadastroDBTableView1DESCONTOS: TcxGridDBColumn
                  DataBinding.FieldName = 'DESCONTOS'
                  Styles.Content = cxstylCor3
                end
              end
              object cxgrdCadastroLevel1: TcxGridLevel
                GridView = cxgrdCadastroDBTableView1
              end
            end
            object pnlControlesItens: TPanel
              Left = 2
              Top = 337
              Width = 1102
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
              TabOrder = 1
              object lbl6: TLabel
                Left = 845
                Top = 8
                Width = 113
                Height = 19
                Caption = 'Valor L'#237'quido:'
                FocusControl = dbedtFLP_VALOR_TOTAL
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label1: TLabel
                Left = 581
                Top = 8
                Width = 107
                Height = 19
                Caption = 'Sal'#225'rio Base:'
                FocusControl = dbedtFLP_SALARIO_BASE
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object btnIncluirItem: TBitBtn
                Left = 4
                Top = 4
                Width = 127
                Height = 30
                Hint = 
                  'Carregar as ocor'#234'ncias do colaborador refer'#234'nte a data de compet' +
                  #234'ncia'
                Align = alLeft
                Caption = 'Carregar [F2]'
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
                ParentShowHint = False
                ShowHint = True
                Spacing = 2
                TabOrder = 0
                OnClick = btnIncluirItemClick
              end
              object dbedtFLP_VALOR_TOTAL: TcxDBCurrencyEdit
                Left = 966
                Top = 5
                DataBinding.DataField = 'FLP_VALOR_TOTAL'
                DataBinding.DataSource = DMFolhaPagamento.dsTB_FOLHA_PAGAMENTO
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
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 126
              end
              object dbedtFLP_SALARIO_BASE: TcxDBCurrencyEdit
                Left = 696
                Top = 5
                DataBinding.DataField = 'FLP_SALARIO_BASE'
                DataBinding.DataSource = DMFolhaPagamento.dsTB_FOLHA_PAGAMENTO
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
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 126
              end
              object btnLimpar: TBitBtn
                Left = 131
                Top = 4
                Width = 127
                Height = 30
                Align = alLeft
                Caption = ' Limpar [F7]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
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
                TabOrder = 3
                OnClick = btnLimparClick
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 40
    Top = 512
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 40
    Top = 560
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 616
    PixelsPerInch = 96
  end
end
