inherited FrmManProduto: TFrmManProduto
  Caption = 'Manuten'#231#227'o  de Produtos'
  ClientHeight = 691
  ClientWidth = 1000
  OnClose = FormClose
  ExplicitWidth = 1016
  ExplicitHeight = 730
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 631
    Width = 1000
    ExplicitTop = 631
    ExplicitWidth = 1000
    inherited btnCancelar: TcxButton
      Left = 593
      Width = 135
      LookAndFeel.SkinName = ''
      ExplicitLeft = 593
      ExplicitWidth = 135
    end
    inherited btnConfirmar: TcxButton
      Left = 728
      Width = 135
      LookAndFeel.SkinName = ''
      ExplicitLeft = 728
      ExplicitWidth = 135
    end
    inherited btnFechar: TcxButton
      Left = 863
      Width = 135
      LookAndFeel.SkinName = ''
      ExplicitLeft = 863
      ExplicitWidth = 135
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
      TabOrder = 5
    end
    object btnGondola: TcxButton
      Left = 458
      Top = 2
      Width = 135
      Height = 56
      Align = alRight
      Caption = 'G'#244'ndola [F7]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 10
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 3
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnGondolaClick
    end
    object btnVisualizarItem: TcxButton
      Left = 323
      Top = 2
      Width = 135
      Height = 56
      Align = alRight
      Caption = 'Visualizar [F4]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 87
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 4
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btniMendes: TcxButton
      Left = 188
      Top = 2
      Width = 135
      Height = 56
      Align = alRight
      Caption = 'Con. Zyon Sinc [F10]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 110
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btniMendesClick
    end
    object btnLincar: TcxButton
      Left = 53
      Top = 2
      Width = 135
      Height = 56
      Align = alRight
      Caption = 'Lincar Zyon Sinc [F6]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 110
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      ParentShowHint = False
      ShowHint = True
      TabOrder = 7
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnLincarClick
    end
  end
  inherited pnlDados: TPanel
    Width = 1000
    Height = 631
    ParentFont = False
    ExplicitWidth = 1000
    ExplicitHeight = 631
    inherited pgcManutencao: TcxPageControl
      Width = 996
      Height = 627
      ParentFont = False
      OnChange = pgcManutencaoChange
      ExplicitTop = 2
      ExplicitWidth = 996
      ExplicitHeight = 627
      ClientRectBottom = 627
      ClientRectRight = 996
      inherited tsDadosPrincipais: TcxTabSheet
        ExplicitWidth = 996
        ExplicitHeight = 603
        inherited pnlDadosPrincipais: TPanel
          Width = 996
          Height = 603
          Padding.Left = 3
          Padding.Right = 5
          Padding.Bottom = 3
          ExplicitWidth = 996
          ExplicitHeight = 603
          object pnlClient: TPanel
            Left = 5
            Top = 400
            Width = 984
            Height = 198
            Align = alClient
            BevelOuter = bvNone
            Caption = 'pnlClient'
            ShowCaption = False
            TabOrder = 2
            object pgcRodape: TcxPageControl
              Left = 653
              Top = 0
              Width = 331
              Height = 198
              Align = alClient
              TabOrder = 0
              Properties.ActivePage = tsObservacao
              Properties.CustomButtons.Buttons = <>
              ClientRectBottom = 198
              ClientRectRight = 331
              ClientRectTop = 24
              object tsObservacao: TcxTabSheet
                Caption = 'Observa'#231#227'o'
                object cxdbmPRD_OBSERVACAO: TcxDBMemo
                  Left = 0
                  Top = 0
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
                  Height = 174
                  Width = 331
                end
              end
              object tsPedidoCompra1: TcxTabSheet
                Caption = 'Pedido de Compra'
                ImageIndex = 1
                object grp7: TGroupBox
                  AlignWithMargins = True
                  Left = 3
                  Top = 3
                  Width = 325
                  Height = 168
                  Align = alClient
                  Caption = '| Dados de Refer'#234'ncia |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  DesignSize = (
                    325
                    168)
                  object lbl121: TLabel
                    Left = 10
                    Top = 28
                    Width = 147
                    Height = 13
                    Caption = 'C'#243'digo Produto no Fornecedor'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object lbl361: TLabel
                    Left = 10
                    Top = 73
                    Width = 175
                    Height = 13
                    Caption = 'Descri'#231#227'o do Produto no Fornecedor'
                    Color = clBtnFace
                    FocusControl = dbedtPRD_PROD_NOME_FORNECEDOR
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object dbedtPRD_PROD_FORNCEDOR: TcxDBTextEdit
                    Left = 10
                    Top = 44
                    DataBinding.DataField = 'PRD_PROD_FORNCEDOR'
                    DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
                    Properties.CharCase = ecUpperCase
                    Properties.MaxLength = 14
                    Properties.ReadOnly = False
                    TabOrder = 0
                    Width = 124
                  end
                  object dbedtPRD_PROD_NOME_FORNECEDOR: TcxDBTextEdit
                    Left = 10
                    Top = 89
                    Anchors = [akLeft, akTop, akRight]
                    DataBinding.DataField = 'PRD_PROD_NOME_FORNECEDOR'
                    DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    TabOrder = 1
                    OnExit = dbedtPRD_DESCRICAOExit
                    OnKeyPress = dbedtPRD_DESCRICAOKeyPress
                    Width = 305
                  end
                end
              end
            end
            object pgcObs: TcxPageControl
              Left = 0
              Top = 0
              Width = 653
              Height = 198
              Align = alLeft
              TabOrder = 1
              Properties.ActivePage = tsCombustivel
              Properties.CustomButtons.Buttons = <>
              ClientRectBottom = 198
              ClientRectRight = 653
              ClientRectTop = 24
              object tsCombustivel: TcxTabSheet
                Caption = 'G'#225's/Combust'#237'vel'
                object pnlCombustivel: TPanel
                  Left = 0
                  Top = 0
                  Width = 237
                  Height = 174
                  Align = alLeft
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlCombustivel'
                  DoubleBuffered = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentDoubleBuffered = False
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 0
                  object lbl104: TLabel
                    Left = 10
                    Top = 21
                    Width = 56
                    Height = 13
                    Caption = 'C'#243'digo ANP'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object lbl105: TLabel
                    Left = 10
                    Top = 63
                    Width = 69
                    Height = 13
                    Caption = 'Descri'#231#227'o ANP'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object lbl106: TLabel
                    Left = 10
                    Top = 105
                    Width = 90
                    Height = 13
                    Caption = 'Unidade Tribut'#225'vel'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl107: TLabel
                    Left = 133
                    Top = 105
                    Width = 73
                    Height = 13
                    Caption = 'Qtde tribut'#225'vel'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object btnAlterarUNTrib: TSpeedButton
                    Left = 102
                    Top = 121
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
                  object btnIncluirUNTrib: TSpeedButton
                    Left = 76
                    Top = 121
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
                  end
                  object lbl108: TLabel
                    Left = 130
                    Top = 21
                    Width = 63
                    Height = 13
                    Caption = 'Biodiesel (%)'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object dbedtPRDC_ANP: TcxDBTextEdit
                    Left = 10
                    Top = 37
                    DataBinding.DataField = 'PRDC_ANP'
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
                    Properties.CharCase = ecUpperCase
                    Properties.MaxLength = 14
                    Properties.ReadOnly = False
                    TabOrder = 0
                    Width = 114
                  end
                  object dbedtPRDC_DESC_ANP: TcxDBTextEdit
                    Left = 11
                    Top = 78
                    DataBinding.DataField = 'PRDC_DESC_ANP'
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
                    Width = 215
                  end
                  object cbbPRDC_UN_TRIB: TcxDBLookupComboBox
                    Left = 10
                    Top = 121
                    DataBinding.DataField = 'PRDC_UN_TRIB'
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.DropDownAutoSize = True
                    Properties.KeyFieldNames = 'UN_SIGLA'
                    Properties.ListColumns = <
                      item
                        FieldName = 'UN_SIGLA'
                      end
                      item
                        FieldName = 'UN_DESCRICAO'
                      end>
                    Properties.ListOptions.ShowHeader = False
                    Properties.ListSource = DMUnidadeMedida.dsPESQUISA_UNIDADE_MEDIDA
                    TabOrder = 3
                    Width = 65
                  end
                  object dbedtPRDC_QTDE_TRIB: TJvDBCalcEdit
                    Left = 133
                    Top = 121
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
                    DataField = 'PRDC_QTDE_TRIB'
                  end
                  object dbedtPRDC_PERC_BIODISEL: TJvDBCalcEdit
                    Left = 130
                    Top = 37
                    Width = 96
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
                    DataField = 'PRDC_PERC_BIODISEL'
                  end
                end
                object pgcGLP: TcxPageControl
                  Left = 237
                  Top = 0
                  Width = 416
                  Height = 174
                  Align = alClient
                  TabOrder = 1
                  Properties.ActivePage = tsDados
                  Properties.CustomButtons.Buttons = <>
                  ClientRectBottom = 174
                  ClientRectRight = 416
                  ClientRectTop = 24
                  object tsDados: TcxTabSheet
                    Caption = 'Dados'
                    object pnlDadosComb: TPanel
                      Left = 0
                      Top = 0
                      Width = 416
                      Height = 150
                      Align = alClient
                      Caption = 'pnlDadosComb'
                      DoubleBuffered = False
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentDoubleBuffered = False
                      ParentFont = False
                      ShowCaption = False
                      TabOrder = 0
                      object grpGas: TGroupBox
                        AlignWithMargins = True
                        Left = 4
                        Top = 4
                        Width = 140
                        Height = 142
                        Align = alLeft
                        Caption = '| G'#225's   -  (100,00 %) |'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = [fsBold]
                        ParentFont = False
                        TabOrder = 0
                        object lbl109: TLabel
                          Left = 7
                          Top = 31
                          Width = 40
                          Height = 13
                          Caption = 'GLP (%)'
                          Color = clBtnFace
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clNavy
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentColor = False
                          ParentFont = False
                        end
                        object lbl110: TLabel
                          Left = 6
                          Top = 58
                          Width = 42
                          Height = 13
                          Caption = 'GNn (%)'
                          Color = clBtnFace
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clNavy
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentColor = False
                          ParentFont = False
                        end
                        object lbl111: TLabel
                          Left = 8
                          Top = 85
                          Width = 38
                          Height = 13
                          Caption = 'GNi (%)'
                          Color = clBtnFace
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clNavy
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentColor = False
                          ParentFont = False
                        end
                        object dbedtPRDC_PGLP: TJvDBCalcEdit
                          Left = 50
                          Top = 27
                          Width = 85
                          Height = 21
                          Color = clWhite
                          DecimalPlaces = 4
                          DisplayFormat = ',0.0000'
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clWindowText
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentFont = False
                          TabOrder = 0
                          DisabledTextColor = clDefault
                          DecimalPlacesAlwaysShown = True
                          OnExit = dbedtPRD_LUCROExit
                          DataField = 'PRDC_PGLP'
                          DataSource = DMProdutoComb.dsTB_PRODUTO_COMB
                        end
                        object dbedtPRDC_PGNN: TJvDBCalcEdit
                          Left = 50
                          Top = 54
                          Width = 85
                          Height = 21
                          Color = clWhite
                          DecimalPlaces = 4
                          DisplayFormat = ',0.0000'
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clWindowText
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentFont = False
                          TabOrder = 1
                          DisabledTextColor = clDefault
                          DecimalPlacesAlwaysShown = True
                          OnExit = dbedtPRD_LUCROExit
                          DataField = 'PRDC_PGNN'
                          DataSource = DMProdutoComb.dsTB_PRODUTO_COMB
                        end
                        object dbedtPRDC_PGNI: TJvDBCalcEdit
                          Left = 50
                          Top = 81
                          Width = 85
                          Height = 21
                          Color = clWhite
                          DecimalPlaces = 4
                          DisplayFormat = ',0.0000'
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clWindowText
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentFont = False
                          TabOrder = 2
                          DisabledTextColor = clDefault
                          DecimalPlacesAlwaysShown = True
                          OnExit = dbedtPRD_LUCROExit
                          DataField = 'PRDC_PGNI'
                          DataSource = DMProdutoComb.dsTB_PRODUTO_COMB
                        end
                      end
                      object grpCfopEsp: TGroupBox
                        AlignWithMargins = True
                        Left = 150
                        Top = 4
                        Width = 262
                        Height = 142
                        Align = alClient
                        Caption = '| CFOP Espec'#237'fico |'
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = [fsBold]
                        ParentFont = False
                        TabOrder = 1
                        object lbl112: TLabel
                          Left = 7
                          Top = 24
                          Width = 65
                          Height = 13
                          Caption = 'Interno Sa'#237'da'
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clNavy
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentFont = False
                        end
                        object btnAlterarCFOP: TSpeedButton
                          Left = 96
                          Top = 40
                          Width = 25
                          Height = 21
                          Hint = 'Editar Cliente'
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
                        end
                        object btnIncluirCFOP: TSpeedButton
                          Left = 70
                          Top = 40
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
                        end
                        object lbl113: TLabel
                          Left = 127
                          Top = 24
                          Width = 94
                          Height = 13
                          Caption = 'Interestadual Sa'#237'da'
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clNavy
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentFont = False
                        end
                        object btnAlterarCFOPInter: TSpeedButton
                          Left = 216
                          Top = 40
                          Width = 25
                          Height = 21
                          Hint = 'Editar Cliente'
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
                        end
                        object btnIncluirCFOPInter: TSpeedButton
                          Left = 190
                          Top = 40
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
                        end
                        object lbl114: TLabel
                          Left = 7
                          Top = 66
                          Width = 77
                          Height = 13
                          Caption = 'Interno Entrada'
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clNavy
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentFont = False
                        end
                        object btnAlterarCFOPEnt: TSpeedButton
                          Left = 96
                          Top = 82
                          Width = 25
                          Height = 21
                          Hint = 'Editar Cliente'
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
                        end
                        object btnIncluirCfopEnt: TSpeedButton
                          Left = 75
                          Top = 85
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
                        end
                        object lbl115: TLabel
                          Left = 127
                          Top = 66
                          Width = 106
                          Height = 13
                          Caption = 'Interestadual Entrada'
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clNavy
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentFont = False
                        end
                        object btnAlterarCFOPInterEnt: TSpeedButton
                          Left = 216
                          Top = 82
                          Width = 25
                          Height = 21
                          Hint = 'Editar Cliente'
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
                        end
                        object btnIncluirCfopInterEnt: TSpeedButton
                          Left = 195
                          Top = 85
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
                        end
                        object dbedtPRDC_CFOP: TJvDBComboEdit
                          Left = 7
                          Top = 40
                          Width = 62
                          Height = 21
                          DataField = 'PRDC_CFOP'
                          DataSource = DMProdutoComb.dsTB_PRODUTO_COMB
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
                          TabOrder = 0
                        end
                        object dbedtPRDC_CFOP_INTER: TJvDBComboEdit
                          Left = 127
                          Top = 40
                          Width = 62
                          Height = 21
                          DataField = 'PRDC_CFOP_INTER'
                          DataSource = DMProdutoComb.dsTB_PRODUTO_COMB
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
                          TabOrder = 1
                        end
                        object dbedtPRDC_CFOP_ENT: TJvDBComboEdit
                          Left = 7
                          Top = 82
                          Width = 62
                          Height = 21
                          DataField = 'PRDC_CFOP_ENT'
                          DataSource = DMProdutoComb.dsTB_PRODUTO_COMB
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
                          TabOrder = 2
                        end
                        object dbedtPRDC_CFOP_INTER_ENT: TJvDBComboEdit
                          Left = 127
                          Top = 82
                          Width = 62
                          Height = 21
                          DataField = 'PRDC_CFOP_INTER_ENT'
                          DataSource = DMProdutoComb.dsTB_PRODUTO_COMB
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
                          TabOrder = 3
                        end
                      end
                    end
                  end
                  object tsOrgiemGLP: TcxTabSheet
                    Caption = 'Origem Combust'#237'vel'
                    ImageIndex = 1
                    object pnl24: TPanel
                      Left = 0
                      Top = 0
                      Width = 416
                      Height = 150
                      Align = alClient
                      BevelInner = bvLowered
                      Caption = 'Sem foto '
                      Color = clWindow
                      DoubleBuffered = False
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentDoubleBuffered = False
                      ParentFont = False
                      TabOrder = 0
                      object cxgrd1: TcxGrid
                        Left = 127
                        Top = 2
                        Width = 287
                        Height = 146
                        Align = alClient
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 0
                        object cxgrdbtblvw6: TcxGridDBTableView
                          Navigator.Buttons.CustomButtons = <>
                          ScrollbarAnnotations.CustomAnnotations = <>
                          OnFocusedRecordChanged = cxgrdbtblvwUnidadeFocusedRecordChanged
                          DataController.DataSource = DMProdutoComb.dsLISTA_PRODUTO_COMB_ORIGEM
                          DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
                          DataController.Summary.DefaultGroupSummaryItems = <>
                          DataController.Summary.FooterSummaryItems = <
                            item
                              Format = ',0'
                              Kind = skCount
                              FieldName = 'PRDC_SEQUENCIA'
                            end>
                          DataController.Summary.SummaryGroups = <>
                          OptionsData.CancelOnExit = False
                          OptionsData.Deleting = False
                          OptionsData.DeletingConfirmation = False
                          OptionsData.Inserting = False
                          OptionsSelection.CellSelect = False
                          OptionsView.GroupByBox = False
                          OptionsView.Indicator = True
                          Styles.Content = cxstylCor1
                          Styles.ContentEven = cxstylCor2
                          object cxgrdbclmnGridDBTableView6EST_SIGLA: TcxGridDBColumn
                            DataBinding.FieldName = 'EST_SIGLA'
                            Width = 37
                          end
                          object cxgrdbclmnGridDBTableView6PCBO_PERC_ORIGEM: TcxGridDBColumn
                            DataBinding.FieldName = 'PCBO_PERC_ORIGEM'
                            Styles.Content = cxstylCor3
                            Width = 68
                          end
                          object cxgrdbclmnGridDBTableView6PCBO_ORIGEM: TcxGridDBColumn
                            DataBinding.FieldName = 'PCBO_ORIGEM'
                            PropertiesClassName = 'TcxImageComboBoxProperties'
                            Properties.Items = <
                              item
                                Description = '0 - NACIONAL'
                                ImageIndex = 0
                                Value = 0
                              end
                              item
                                Description = '1 - INTERNACIONAL'
                                Value = 1
                              end>
                            Width = 139
                          end
                        end
                        object cxgrdlvl9: TcxGridLevel
                          GridView = cxgrdbtblvw6
                        end
                      end
                      object pnlOrigCom: TPanel
                        Left = 2
                        Top = 2
                        Width = 125
                        Height = 146
                        Align = alLeft
                        BevelInner = bvRaised
                        BevelOuter = bvLowered
                        Caption = 'pnl6'
                        DoubleBuffered = False
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        Padding.Left = 3
                        Padding.Top = 3
                        Padding.Right = 3
                        Padding.Bottom = 3
                        ParentDoubleBuffered = False
                        ParentFont = False
                        ShowCaption = False
                        TabOrder = 1
                        object lbl116: TLabel
                          Left = 5
                          Top = 17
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
                        object lbl117: TLabel
                          Left = 50
                          Top = 17
                          Width = 27
                          Height = 13
                          Caption = 'Valor '
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clNavy
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentFont = False
                        end
                        object cbbUFComb: TJvComboBox
                          Left = 5
                          Top = 33
                          Width = 39
                          Height = 21
                          CharCase = ecUpperCase
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clWindowText
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentFont = False
                          TabOrder = 0
                          Text = 'AL'
                          Items.Strings = (
                            'AC'
                            'AL'
                            'AM'
                            'AP'
                            'BA'
                            'CE'
                            'DF'
                            'ES'
                            'GO'
                            'MA'
                            'MG'
                            'MS'
                            'MT'
                            'PA'
                            'PB'
                            'PE'
                            'PI'
                            'PR'
                            'RJ'
                            'RN'
                            'RO'
                            'RR'
                            'RS'
                            'SC'
                            'SE'
                            'SP'
                            'TO')
                        end
                        object btnIncluirComb: TcxButton
                          Left = 3
                          Top = 87
                          Width = 55
                          Height = 29
                          LookAndFeel.NativeStyle = True
                          LookAndFeel.SkinName = ''
                          OptionsImage.Glyph.SourceDPI = 96
                          OptionsImage.Glyph.Data = {
                            89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                            610000001B744558745469746C65004164643B506C75733B426172733B526962
                            626F6E3B9506332F0000036349444154785E35927D6C535518C69F73EE6DEB64
                            63A3AEFB60A3A36E33B8C56581E0D8707E21CC1A43A2A22304FE3001512A86C4
                            E900132451FF503367420043B244364C483031465C248B4441C0980C45B4D065
                            CDBA4ECAE82AAC5DBBDE8FF3E1BD27F1397973DE9C3CBFF7233964226FC2D543
                            A53E0280443E3FD752525AB14323FA06685A3381E492F329C6ADF39954E2F8C9
                            C3DBA6018858DE940A9C2C5870C1D51BB6FAF61DBB327860F81A1BFE25297FB8
                            3127C7EFE4E5D5745E9EBB9991239766E481937FE4DE1818DB0DC0EB322EABBA
                            B63FD5EB7D6CCBBE6F1B83FE9E67BA82E084C0E4123697CAE0D109BC94805B0C
                            E7AFCC606A66EEECF75FBCBB753AFAEB2201A0BD3E7861B02914D8DBF34408A9
                            AC0D2181D3672E23319D81AB950D016CEBED824E809A722FC62E4CE17A343130
                            D4DF73507FB9FFAB551E9F6FCF93EB82B879BB088D52504A14FCC9CE4E95F79D
                            B80CD396284A8179C7D3DD1144F29FEC5BE1D73E1BA6BEB2C09BEDCD955A7CCE
                            44D1744C1687C9045C05EBFC686F0DAADCB08413D2098E89B4E1BC5779965687
                            5ED585D03ACBFDA548E7197EFA711C776EDFC5FF12200A7075F4E85975D7D4FA
                            F1F4A635A82C5F02A2956CD46D2EEB1D160B455BC19FEE5E0F4A885A45828071
                            81137D1B61DB0C1E5D43E4C8CF5858E4D0A1810BBA5CB76DEEBDB768C1E604AE
                            EA6B1F40D9121F0A265385BC0E5457530109404A8010E27805EEE60598CDA15B
                            8699C8E7CD4784EEC3F2BA00767C340A4AA9327E79300CE1505BDEFF0E9AA681
                            5082150DD5604CA26858282E1693D428E42F6666B3909068EF68C5E6171FC7E6
                            17BA611A260C93A9029C713CF7FC3A3C1BEE404B5B2398E0989FCBA190FD774C
                            CFA46243B11B4B77ADADF67BB236478E10500AA5D2121D5C48354D3A674108A1
                            56114C201E4BB1D9F86FA70880FB1EDD3E34B0A229B4E7E1350FC2E22E2011BF
                            16C3FCBD050557562DC3CA964608B8B4C4E49F4924A27F1F193F1DD9AF03B0FE
                            1AFDE03D113EDC6431B1A96575089212B4AD6D555F581280D902398343308EC9
                            EB49DC9A981A75E043000CA46D09005A49457059DB4BC78E77EDFCDAEAFDF892
                            DC3B1295EF7C13977D4E444E45E52BCE5BE7AE338555E10FDF0650EE32B30E4B
                            D24C0212A8F210EAAED3D01969BB3FD0BCDDE32BEB06D56AD5D09CCDDA66EE62
                            EED6EF43A9AB2331008603ABCEFF019D3AAD15CCD8D2E00000000049454E44AE
                            426082}
                          OptionsImage.ImageIndex = 102
                          OptionsImage.Images = DMBase.ilControles
                          SpeedButtonOptions.CanBeFocused = False
                          TabOrder = 1
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clWindowText
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = [fsBold]
                          ParentFont = False
                        end
                        object btnExcluirComb: TcxButton
                          Left = 61
                          Top = 87
                          Width = 55
                          Height = 29
                          LookAndFeel.NativeStyle = True
                          LookAndFeel.SkinName = ''
                          OptionsImage.Glyph.SourceDPI = 96
                          OptionsImage.Glyph.Data = {
                            89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                            610000001974455874536F6674776172650041646F626520496D616765526561
                            647971C9653C0000000C744558745469746C650054726173683B649A356D0000
                            024249444154785E75924F6BD44018C69FD9CC36E976975D28A52DDA562DB1C5
                            2FE021C52FE04128C52A28BD7810912E5814113D78F0E4A907BD0852C4434FF5
                            50B4071145DB83081E2C45BBBBAD8AF51F8B6CDBD5CD6EE69F99A181B0A40F09
                            79923CEFF07BDF19AA94429BC8D9A96B6FFA7ABB3DC7B10128B45A0C3F7E5657
                            E61FDD1D439B28122484F06AB5DDD9B907776E025053176EDC9652CE2041D475
                            5D63CAE532C6CF14970921DED0E14184CFE2E973578A1A7060E8204252FD5FE3
                            AE2CCCCF8EE9BA38013935397DFFD8E8B037E21E427F5F0F0AF91CD21D142CE0
                            A8FFFD87ED9D3A46DD419437BE7961F61E80CB9A8EEA62002925E5C542EF01EC
                            0629A4EB01489AC39104CD264775BB893FB526FC264177FF004AA5CD4B00A601
                            C888C0924262F9C54B8D0E4A2DA42905491128A9C03807E7C2B4111BBA151118
                            ADAF3ECF1F3F31BE3331711241AB85ADEFBF313A321C12F82855BEE2A87B04BE
                            DFC0D2D22BBC7DBD5068DF05012050522293C982520A100BD95C0E969582440A
                            99AE2C0801A410D0598D1F23302F4C2A820EDB41486E2663DBB62E306D394E67
                            E83974265A2022507BDB2826CFCF98FE95A4900A86C40A6F2194FEAE7D442012
                            0F92101C003197E01ACA583D40E3A24C5C541FA04882F3A8084CA3EF2DC6431F
                            CF542A15E3955271021D94918D500D03E73C2193D402E7D50FAB6B3D9D8E6D82
                            1B9B9FC1183733F8F8691D8D860FC1D9D6BE0B1025E79E3E59BCDA95CDA090CF
                            E3D7970A1817085A0C6BEFDF210818A8957EBC2FC1B3C587D701DC8A9D0D2BC1
                            33C4F41F3E8F1596C01C0CF00000000049454E44AE426082}
                          OptionsImage.ImageIndex = 103
                          OptionsImage.Images = DMBase.ilControles
                          SpeedButtonOptions.CanBeFocused = False
                          TabOrder = 2
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clWindowText
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = [fsBold]
                          ParentFont = False
                        end
                        object edtOrigemComb: TJvCalcEdit
                          Left = 50
                          Top = 33
                          Width = 66
                          Height = 21
                          TabOrder = 3
                          DecimalPlacesAlwaysShown = False
                        end
                        object cbbOrigemComb: TJvComboBox
                          Left = 5
                          Top = 62
                          Width = 111
                          Height = 21
                          CharCase = ecUpperCase
                          Font.Charset = DEFAULT_CHARSET
                          Font.Color = clWindowText
                          Font.Height = -11
                          Font.Name = 'Tahoma'
                          Font.Style = []
                          ParentFont = False
                          TabOrder = 4
                          Text = '0 - NACIONAL'
                          Items.Strings = (
                            '0 - NACIONAL'
                            '1 - INTERNACIONAL')
                          ItemIndex = 0
                        end
                      end
                    end
                  end
                end
              end
              object tsMedicamento: TcxTabSheet
                Caption = 'Medicamentos'
                ImageIndex = 1
                object pnl25: TPanel
                  Left = 0
                  Top = 0
                  Width = 653
                  Height = 174
                  Align = alClient
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlCombustivel'
                  DoubleBuffered = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentDoubleBuffered = False
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 0
                  object lbl118: TLabel
                    Left = 10
                    Top = 43
                    Width = 73
                    Height = 13
                    Caption = 'C'#243'digo ANVISA'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object lbl119: TLabel
                    Left = 130
                    Top = 43
                    Width = 141
                    Height = 13
                    Caption = 'Motivo da isen'#231#227'o da ANVISA'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object lbl120: TLabel
                    Left = 10
                    Top = 85
                    Width = 111
                    Height = 13
                    Caption = 'Pre'#231'o m'#225'x. consumidor'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object dbedtPMED_COD_ANVISA: TcxDBTextEdit
                    Left = 10
                    Top = 59
                    Hint = 
                      'Utilizar o n'#250'mero do registro ANVISA ou preencher com o literal ' +
                      #8220'ISENTO'#8221', no caso de medicamento isento de registro na ANVISA.'
                    DataBinding.DataField = 'PMED_COD_ANVISA'
                    ParentFont = False
                    ParentShowHint = False
                    Properties.Alignment.Horz = taCenter
                    Properties.CharCase = ecUpperCase
                    Properties.MaxLength = 14
                    Properties.ReadOnly = False
                    ShowHint = True
                    TabOrder = 0
                    Width = 114
                  end
                  object dbedtPMED_MOTIVO_ISENCAO: TcxDBTextEdit
                    Left = 130
                    Top = 59
                    DataBinding.DataField = 'PMED_MOTIVO_ISENCAO'
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.ReadOnly = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 1
                    Width = 503
                  end
                  object dbedtPMED_PRECO_MAX_CONSUMIDOR: TJvDBCalcEdit
                    Left = 10
                    Top = 101
                    Width = 111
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
                    DataField = 'PMED_PRECO_MAX_CONSUMIDOR'
                  end
                end
              end
              object tsInformacoes: TcxTabSheet
                Caption = 'Informa'#231#245'es Adicionais Fiscal'
                ImageIndex = 2
                object pnl27: TPanel
                  Left = 0
                  Top = 0
                  Width = 653
                  Height = 174
                  Align = alClient
                  DoubleBuffered = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentDoubleBuffered = False
                  ParentFont = False
                  TabOrder = 0
                  object Label177: TLabel
                    Left = 4
                    Top = 8
                    Width = 191
                    Height = 13
                    Margins.Top = 10
                    Caption = 'Informa'#231#227'o Adicional C177 - Sped Fiscal'
                    Color = clBtnFace
                    FocusControl = edtPRD_INF_ADC_C177
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object edtPRD_INF_ADC_C177: TcxDBTextEdit
                    Left = 4
                    Top = 24
                    DataBinding.DataField = 'PRD_INF_ADC_C177'
                    DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    Properties.MaxLength = 8
                    Properties.ReadOnly = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -12
                    Style.Font.Name = 'Segoe UI'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 0
                    Width = 637
                  end
                  object dbmmoPRD_INFADPROD: TcxDBMemo
                    AlignWithMargins = True
                    Left = 4
                    Top = 64
                    Align = alBottom
                    DataBinding.DataField = 'PRD_INFADPROD'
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
                    TabOrder = 1
                    Height = 106
                    Width = 645
                  end
                end
              end
            end
          end
          object pnlCentro: TPanel
            Left = 5
            Top = 327
            Width = 984
            Height = 73
            Margins.Left = 0
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Align = alTop
            BevelOuter = bvNone
            Caption = 'pnlCentro'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 1
            object grpVolume: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 432
              Height = 67
              Align = alLeft
              Caption = '| Volume |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl45: TLabel
                Left = 259
                Top = 20
                Width = 52
                Height = 13
                Caption = 'Peso Bruto'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl46: TLabel
                Left = 172
                Top = 20
                Width = 59
                Height = 13
                Caption = 'Peso L'#237'quido'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label1: TLabel
                Left = 346
                Top = 20
                Width = 51
                Height = 13
                Caption = 'Mt. C'#250'bico'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label36: TLabel
                Left = 114
                Top = 20
                Width = 34
                Height = 13
                Caption = 'Volume'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label108: TLabel
                Left = 10
                Top = 20
                Width = 26
                Height = 13
                Caption = 'Fator'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object dbedtPRD_PESO_LIQUIDO: TJvDBCalcEdit
                Left = 172
                Top = 36
                Width = 81
                Height = 21
                DecimalPlaces = 3
                DisplayFormat = ',0.000'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 2
                DecimalPlacesAlwaysShown = True
                DataField = 'PRD_PESO_LIQUIDO'
                DataSource = DMProduto.dsTB_PRODUTO
              end
              object dbedtPRD_PESO_BRUTO: TJvDBCalcEdit
                Left = 259
                Top = 36
                Width = 81
                Height = 21
                DecimalPlaces = 3
                DisplayFormat = ',0.000'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 3
                DecimalPlacesAlwaysShown = True
                DataField = 'PRD_PESO_BRUTO'
                DataSource = DMProduto.dsTB_PRODUTO
              end
              object dbedtPRD_METRAGEM_CUBICA: TJvDBCalcEdit
                Left = 346
                Top = 36
                Width = 77
                Height = 21
                DecimalPlaces = 4
                DisplayFormat = ',0.0000'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 4
                DecimalPlacesAlwaysShown = True
                DataField = 'PRD_METRAGEM_CUBICA'
                DataSource = DMProduto.dsTB_PRODUTO
              end
              object dbedtPRD_VOLUME: TJvDBCalcEdit
                Left = 114
                Top = 36
                Width = 52
                Height = 21
                DecimalPlaces = 0
                DisplayFormat = '0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 1
                DecimalPlacesAlwaysShown = True
                DataField = 'PRD_VOLUME'
                DataSource = DMProduto.dsTB_PRODUTO
              end
              object dbcbbPRD_FATOR_VOLUME: TJvDBComboBox
                Left = 10
                Top = 36
                Width = 98
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'PRD_FATOR_VOLUME'
                DataSource = DMProduto.dsTB_PRODUTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'MULTIPLICAR'
                  'DIVIDIR')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'M'
                  'D')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
                OnExit = dbcbbPRD_STATUSExit
              end
            end
            object grpEstoque: TGroupBox
              AlignWithMargins = True
              Left = 441
              Top = 3
              Width = 540
              Height = 67
              Align = alClient
              Caption = '| Estoque |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object lbl23: TLabel
                Left = 109
                Top = 20
                Width = 77
                Height = 13
                Caption = 'M'#237'nimo Dep'#243'sito'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl24: TLabel
                Left = 10
                Top = 20
                Width = 55
                Height = 13
                Caption = 'M'#237'nimo Loja'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl26: TLabel
                Left = 208
                Top = 20
                Width = 20
                Height = 13
                Caption = 'Loja'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl27: TLabel
                Left = 307
                Top = 20
                Width = 42
                Height = 13
                Caption = 'Dep'#243'sito'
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
                Left = 406
                Top = 20
                Width = 52
                Height = 13
                Caption = 'Reservado'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object dbedtPRD_ESTOQUE_MINIMO_NF: TJvDBCalcEdit
                Left = 10
                Top = 36
                Width = 93
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 0
                DecimalPlacesAlwaysShown = True
                DataField = 'PRD_ESTOQUE_MINIMO_NF'
                DataSource = DMProduto.dsTB_PRODUTO
              end
              object dbedtPRD_ESTOQUE_MINIMO: TJvDBCalcEdit
                Left = 109
                Top = 36
                Width = 93
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 1
                DecimalPlacesAlwaysShown = True
                DataField = 'PRD_ESTOQUE_MINIMO'
                DataSource = DMProduto.dsTB_PRODUTO
              end
              object dbedtESTOQUE_RESERVADO: TcxDBTextEdit
                Left = 406
                Top = 36
                DataBinding.DataField = 'ESTOQUE_RESERVADO'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                Style.Color = 12572159
                StyleDisabled.Color = 12572159
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 115
              end
              object dbedtESTOQUE_PRODUTO_NF1: TcxDBTextEdit
                Left = 208
                Top = 36
                DataBinding.DataField = 'ESTOQUE_PRODUTO_NF'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 3
                Width = 93
              end
              object dbedtESTOQUE_PRODUTO1: TcxDBTextEdit
                Left = 307
                Top = 36
                DataBinding.DataField = 'ESTOQUE_PRODUTO'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 4
                Width = 93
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
                TabOrder = 5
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
                TabOrder = 6
                Visible = False
                ZeroEmpty = False
                DecimalPlacesAlwaysShown = True
              end
            end
          end
          object pnlTopo: TPanel
            Left = 5
            Top = 2
            Width = 984
            Height = 325
            Align = alTop
            BevelOuter = bvNone
            Caption = 'pnlTopo'
            ShowCaption = False
            TabOrder = 0
            object pgcImagemCobBarrasPromocao: TcxPageControl
              AlignWithMargins = True
              Left = 689
              Top = 3
              Width = 292
              Height = 319
              Align = alRight
              BiDiMode = bdLeftToRight
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentBiDiMode = False
              ParentFont = False
              TabOrder = 1
              Properties.ActivePage = tsCodBarras
              Properties.CustomButtons.Buttons = <>
              Properties.MultiLine = True
              ClientRectBottom = 319
              ClientRectRight = 292
              ClientRectTop = 24
              object tsCodBarras: TcxTabSheet
                Caption = 'C'#243'd. de Barras'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                object pnl7: TPanel
                  Left = 0
                  Top = 0
                  Width = 292
                  Height = 295
                  Align = alClient
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnl6'
                  DoubleBuffered = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Padding.Left = 3
                  Padding.Top = 3
                  Padding.Right = 3
                  Padding.Bottom = 3
                  ParentDoubleBuffered = False
                  ParentFont = False
                  TabOrder = 0
                  object btnExcluirCodBarras: TSpeedButton
                    Left = 218
                    Top = 5
                    Width = 31
                    Height = 24
                    Hint = 'Excluir C'#243'digo Barras'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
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
                    ParentShowHint = False
                    ShowHint = True
                    OnClick = btnExcluirCodBarrasClick
                  end
                  object btnIncluirCodBarras: TSpeedButton
                    Left = 188
                    Top = 5
                    Width = 31
                    Height = 24
                    Hint = 'Incluir C'#243'digo Barras'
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
                    OnClick = btnIncluirCodBarrasClick
                  end
                  object btnBarras: TSpeedButton
                    Left = 248
                    Top = 5
                    Width = 31
                    Height = 24
                    Hint = 'Gerar C'#243'digo Barras'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      36040000424D3604000000000000360000002800000010000000100000000100
                      2000000000000004000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000000000070000
                      000B0000000C0000000C0000000C0000000C0000000C0000000C0000000C0000
                      000C0000000C0000000D0000000D0000000C0000000800000002825B4DBEB57E
                      6CFFB47D6BFFB47C6AFFB47C6AFFB37B6AFFB37B69FFB37B69FFB27A68FFB27A
                      67FFB27967FFB17967FFB27866FFB17866FF7F5549BF00000007B88170FFFCF8
                      F6FFFCF7F5FFFBF7F4FFFBF7F4FFFBF7F4FFFBF7F3FFFBF6F3FFFAF5F3FFFBF5
                      F2FFFBF5F2FFFAF5F1FFFAF5F1FFFAF4F1FFB27968FF0000000BBA8573FFFCF9
                      F7FFF8EFEAFFF8EFEAFFF8EFE9FFF8EFE9FFF7EFE9FFF8EFE9FFF7EEE8FFF7EE
                      E7FFF7EEE7FFF7EDE7FFF7EDE6FFFBF6F2FFB47C6AFF0000000BBC8877FFFDFB
                      F9FFF9F1EDFF4F3D36FFF9F1EBFFF8F0EBFFF8F0EBFFF9F0EAFFF8F0EAFFF8EF
                      EAFFF8EFEAFF4E3B34FFF7EFE9FFFBF7F5FFB67F6DFF0000000ABF8B7AFFFDFB
                      FAFFF9F3EFFF59463DFFC3B8B3FF513E37FFD9D0CBFF503E37FFC2B7B1FF4F3D
                      36FFD9CEC9FF57443BFFF8F0EBFFFCF9F7FFB98271FF00000009C18F7EFFFEFC
                      FCFFFAF4F1FF5B483EFFC7BCB6FF5B473EFFDCD3CDFF59463DFFC6BBB6FF5946
                      3DFFDBD2CCFF59463CFFF9F1EDFFFDFAF8FFBB8675FF00000008C49482FFFEFD
                      FDFFFBF6F3FF5D493FFFC8BEB9FF5C483EFFDDD4D0FF5C473EFFC8BCB7FF5B47
                      3DFFDCD3CEFF5A463DFFF9F3F0FFFDFBFAFFBD8A78FF00000008C69786FFFEFE
                      FDFFFCF7F5FF5E4A40FFC9BFBBFF5D4A3FFFDDD5D2FF5D493FFFC8BEB9FF5C49
                      3FFFDDD5D0FF5C493EFFFAF4F1FFFEFCFBFFBF8D7CFF00000007C89B8AFFFFFE
                      FEFFFCF8F7FF5F4C41FFCAC0BCFF5F4B41FFDED7D4FF5E4B40FFCAC0BBFF5E4A
                      40FFDDD6D2FF5E4A40FFFBF7F4FFFEFDFCFFC39180FF00000006CB9E8DFFFFFF
                      FEFFFCFAF9FFFDFAF9FFFCF9F8FFFDF9F7FFFCF9F8FFFCF9F7FFFCF9F7FFFDF8
                      F7FFFCF8F6FFFCF8F6FFFCF8F6FFFEFEFDFFC59484FF00000006CDA191FFFFFF
                      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFFFE
                      FEFFFFFEFEFFFFFEFEFFFFFEFEFFFFFEFEFFC89987FF000000059A796DBFCFA3
                      93FFCEA393FFCEA292FFCDA292FFCDA191FFCDA090FFCDA08FFFCC9F8FFFCB9F
                      8EFFCC9E8EFFCB9D8DFFCB9D8CFFCA9D8CFF967467C000000003000000020000
                      0003000000030000000300000003000000030000000300000003000000030000
                      0003000000040000000400000004000000030000000200000001000000000000
                      0000000000000000000000000000000000000000000000000000000000000000
                      0000000000000000000000000000000000000000000000000000}
                    Layout = blGlyphBottom
                    ParentFont = False
                    ParentShowHint = False
                    ShowHint = True
                    Spacing = 0
                    OnClick = btnBarrasClick
                  end
                  object pnlCodigoBarras: TPanel
                    Left = 5
                    Top = 49
                    Width = 282
                    Height = 241
                    Align = alBottom
                    BevelInner = bvLowered
                    Caption = 'Sem foto '
                    Color = clWindow
                    ParentBackground = False
                    TabOrder = 1
                    object cxgrdCodigoBarras: TcxGrid
                      Left = 2
                      Top = 2
                      Width = 278
                      Height = 237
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
                        OnFocusedRecordChanged = cxgrdbtblvwUnidadeFocusedRecordChanged
                        DataController.DataSource = DMProduto.dsLISTA_CODIGO_BARRAS
                        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
                        DataController.Summary.DefaultGroupSummaryItems = <>
                        DataController.Summary.FooterSummaryItems = <
                          item
                            Format = ',0'
                            Kind = skCount
                            FieldName = 'PRDC_SEQUENCIA'
                            Column = cxgrdbclmncxgrdbtblvw2PRDC_SEQUENCIA
                          end>
                        DataController.Summary.SummaryGroups = <>
                        FilterRow.Visible = True
                        OptionsData.CancelOnExit = False
                        OptionsData.Deleting = False
                        OptionsData.DeletingConfirmation = False
                        OptionsData.Inserting = False
                        OptionsView.Footer = True
                        OptionsView.GroupByBox = False
                        OptionsView.Indicator = True
                        Styles.Content = cxstylCor1
                        Styles.ContentEven = cxstylCor2
                        object cxgrdbclmncxgrdbtblvw2PRDC_SEQUENCIA: TcxGridDBColumn
                          DataBinding.FieldName = 'PRDC_SEQUENCIA'
                          FooterAlignmentHorz = taCenter
                          GroupSummaryAlignment = taCenter
                          HeaderAlignmentHorz = taCenter
                          HeaderGlyphAlignmentHorz = taCenter
                          Options.Editing = False
                          Width = 39
                        end
                        object cxgrdbclmncxgrdbtblvw2PRDC_COD_BARRAS: TcxGridDBColumn
                          DataBinding.FieldName = 'PRDC_COD_BARRAS'
                          Options.Editing = False
                          Styles.Content = cxstylCor3
                          Width = 122
                        end
                        object cxgrdbclmncxgrdbtblvw2PRDC_PRINCIPAL: TcxGridDBColumn
                          DataBinding.FieldName = 'PRDC_PRINCIPAL'
                          PropertiesClassName = 'TcxCheckBoxProperties'
                          Properties.ImmediatePost = True
                          Properties.NullStyle = nssUnchecked
                          Properties.ValueChecked = 'S'
                          Properties.ValueUnchecked = 'N'
                          Width = 45
                        end
                        object cxgrdbtblvw2PRDC_CONVERSAO: TcxGridDBColumn
                          DataBinding.FieldName = 'PRDC_CONVERSAO'
                          PropertiesClassName = 'TcxCheckBoxProperties'
                          Properties.NullStyle = nssUnchecked
                          Properties.ReadOnly = True
                          Properties.ValueChecked = 'S'
                          Properties.ValueUnchecked = 'N'
                          Options.Editing = False
                          Width = 37
                        end
                      end
                      object cxgrdlvl2: TcxGridLevel
                        GridView = cxgrdbtblvw2
                      end
                    end
                  end
                  object edtCodigoBarras: TcxTextEdit
                    Left = 5
                    Top = 7
                    Properties.CharCase = ecUpperCase
                    Properties.MaxLength = 20
                    TabOrder = 0
                    OnKeyPress = edtCodigoBarrasKeyPress
                    Width = 182
                  end
                end
              end
              object tsImagem: TcxTabSheet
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
                  Width = 292
                  Height = 295
                  Align = alClient
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlImagem'
                  Color = clWhite
                  ParentBackground = False
                  ShowCaption = False
                  TabOrder = 0
                  object lblImagem: TLabel
                    Left = 2
                    Top = 267
                    Width = 288
                    Height = 26
                    Align = alBottom
                    Alignment = taCenter
                    Caption = 
                      'Bot'#227'o direito para op'#231#245'es / Duplo clique busca Banco de Dados AJ' +
                      ' Solutions'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clGray
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    Transparent = False
                    Layout = tlCenter
                    WordWrap = True
                    ExplicitTop = 263
                    ExplicitWidth = 271
                  end
                  object dbimgPRD_IMAGEM: TcxDBImage
                    Left = 2
                    Top = 2
                    Align = alClient
                    DataBinding.DataField = 'PRD_IMAGEM'
                    DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                    Properties.Caption = 'Imagem do Produto'
                    Properties.CustomFilter = '*.*'
                    Properties.FitMode = ifmStretch
                    Properties.GraphicClassName = 'TdxPNGImage'
                    Properties.OnEditValueChanged = dbimgPRD_IMAGEMPropertiesEditValueChanged
                    ShowHint = True
                    TabOrder = 0
                    Transparent = True
                    ZoomingOptions.ShowZoomTrackBar = True
                    OnDblClick = dbimgPRD_IMAGEMDblClick
                    Height = 265
                    Width = 288
                  end
                end
              end
              object tsPromocao: TcxTabSheet
                Caption = 'Promo'#231#227'o'
                ImageIndex = 2
                object Panel2: TPanel
                  Left = 0
                  Top = 0
                  Width = 292
                  Height = 295
                  Align = alClient
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnl6'
                  Padding.Left = 3
                  Padding.Top = 3
                  Padding.Right = 3
                  Padding.Bottom = 3
                  ParentBackground = False
                  ShowCaption = False
                  TabOrder = 0
                  object grpPromocaoQtde: TGroupBox
                    Left = 5
                    Top = 85
                    Width = 282
                    Height = 205
                    Align = alBottom
                    Caption = '| Promo'#231#227'o por Quantidade|'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 0
                    object Panel3: TPanel
                      Left = 2
                      Top = 15
                      Width = 278
                      Height = 188
                      Align = alClient
                      BevelInner = bvLowered
                      Caption = 'Sem foto '
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentBackground = False
                      ParentFont = False
                      TabOrder = 0
                      object cxgrdPromocao: TcxGrid
                        Left = 2
                        Top = 2
                        Width = 274
                        Height = 149
                        Align = alClient
                        Font.Charset = DEFAULT_CHARSET
                        Font.Color = clWindowText
                        Font.Height = -11
                        Font.Name = 'Tahoma'
                        Font.Style = []
                        ParentFont = False
                        TabOrder = 0
                        object cxGridDBTableView1: TcxGridDBTableView
                          Navigator.Buttons.CustomButtons = <>
                          ScrollbarAnnotations.CustomAnnotations = <>
                          OnFocusedRecordChanged = cxgrdbtblvwUnidadeFocusedRecordChanged
                          DataController.DataSource = DMProduto.dsLISTA_PRODUTO_PROMOCAO
                          DataController.Summary.DefaultGroupSummaryItems = <>
                          DataController.Summary.FooterSummaryItems = <
                            item
                              Format = ',0'
                              Kind = skCount
                              FieldName = 'PRDM_SEQUENCIA'
                              Column = cxGridDBTableView1PRDM_QTDE_INI
                            end>
                          DataController.Summary.SummaryGroups = <>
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
                          object cxGridDBTableView1PRDM_QTDE_INI: TcxGridDBColumn
                            DataBinding.FieldName = 'PRDM_QTDE_INI'
                            Width = 78
                          end
                          object cxGridDBTableView1PRDM_QTDE_FIM: TcxGridDBColumn
                            DataBinding.FieldName = 'PRDM_QTDE_FIM'
                            Width = 80
                          end
                          object cxGridDBTableView1PRDM_VALOR_PROM: TcxGridDBColumn
                            DataBinding.FieldName = 'PRDM_VALOR_PROM'
                            Styles.Content = cxstylCor3
                            Width = 74
                          end
                        end
                        object cxGridLevel4: TcxGridLevel
                          GridView = cxGridDBTableView1
                        end
                      end
                      object Panel4: TPanel
                        Left = 2
                        Top = 151
                        Width = 274
                        Height = 35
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
                        TabOrder = 1
                        DesignSize = (
                          274
                          35)
                        object btnIncluirPromocao: TBitBtn
                          Left = 3
                          Top = 2
                          Width = 127
                          Height = 30
                          Anchors = [akLeft, akBottom]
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
                          Spacing = 2
                          TabOrder = 0
                          OnClick = btnIncluirPromocaoClick
                        end
                        object btnExcluirPromocao: TBitBtn
                          Left = 133
                          Top = 2
                          Width = 127
                          Height = 30
                          Anchors = [akLeft, akBottom]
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
                          TabOrder = 1
                          OnClick = btnExcluirPromocaoClick
                        end
                      end
                    end
                  end
                  object grpPromocaoData: TGroupBox
                    Left = 5
                    Top = 5
                    Width = 282
                    Height = 80
                    Align = alClient
                    Caption = '| Promo'#231#227'o por Data|'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 1
                    object Label4: TLabel
                      Left = 3
                      Top = 17
                      Width = 51
                      Height = 13
                      Caption = 'Data Inicio'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label5: TLabel
                      Left = 94
                      Top = 17
                      Width = 48
                      Height = 13
                      Caption = 'Data Final'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label9: TLabel
                      Left = 186
                      Top = 17
                      Width = 77
                      Height = 13
                      Caption = 'Pre'#231'o Promo'#231#227'o'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object dbedtPRD_DT_INI_PROM: TJvDBDateEdit
                      Left = 3
                      Top = 33
                      Width = 88
                      Height = 21
                      DataField = 'PRD_DT_INI_PROM'
                      DataSource = DMProduto.dsTB_PRODUTO
                      CheckOnExit = True
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      ShowNullDate = False
                      TabOrder = 0
                    end
                    object dbedtPRD_DT_FIM_PROM: TJvDBDateEdit
                      Left = 94
                      Top = 33
                      Width = 89
                      Height = 21
                      DataField = 'PRD_DT_FIM_PROM'
                      DataSource = DMProduto.dsTB_PRODUTO
                      CheckOnExit = True
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      ShowNullDate = False
                      TabOrder = 1
                    end
                    object dbedtPRD_VALOR_PROM: TJvDBCalcEdit
                      Left = 186
                      Top = 33
                      Width = 84
                      Height = 21
                      Color = clCream
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = [fsBold]
                      ParentFont = False
                      TabOrder = 2
                      DecimalPlacesAlwaysShown = True
                      OnExit = dbedtPRD_VALOR_PROMExit
                      DataField = 'PRD_VALOR_PROM'
                      DataSource = DMProduto.dsTB_PRODUTO
                    end
                  end
                end
              end
            end
            object pnlTopoEsquerda: TPanel
              Left = 0
              Top = 0
              Width = 686
              Height = 325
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
                Width = 680
                Height = 195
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
                  Left = 10
                  Top = 62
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
                  Left = 10
                  Top = 104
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
                object lbl39: TLabel
                  Left = 326
                  Top = 104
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
                object lbl40: TLabel
                  Left = 10
                  Top = 146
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
                object btnAlterarSubgrupo: TSpeedButton
                  Left = 625
                  Top = 120
                  Width = 25
                  Height = 21
                  Hint = 'Editar Cliente'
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
                  OnClick = btnAlterarSubgrupoClick
                end
                object btnIncluirSubGrupo: TSpeedButton
                  Left = 600
                  Top = 120
                  Width = 25
                  Height = 21
                  Hint = 'Incluir Cliente'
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
                  OnClick = btnIncluirSubGrupoClick
                end
                object btnAlterarMarca: TSpeedButton
                  Left = 295
                  Top = 162
                  Width = 25
                  Height = 21
                  Hint = 'Editar Cliente'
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
                  OnClick = btnAlterarMarcaClick
                end
                object btnIncluirMarca: TSpeedButton
                  Left = 270
                  Top = 162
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
                  OnClick = btnIncluirMarcaClick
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
                object lbl42: TLabel
                  Left = 234
                  Top = 20
                  Width = 79
                  Height = 13
                  Caption = 'Tipo de Produto '
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object btnAlterarGrupo: TSpeedButton
                  Left = 295
                  Top = 120
                  Width = 25
                  Height = 21
                  Hint = 'Editar Cliente'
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
                object btnIncluirGrupo: TSpeedButton
                  Left = 270
                  Top = 120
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
                object lbl35: TLabel
                  Left = 326
                  Top = 146
                  Width = 36
                  Height = 13
                  Caption = 'Liga'#231#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object btnAlterarLigacao: TSpeedButton
                  Left = 625
                  Top = 162
                  Width = 25
                  Height = 21
                  Hint = 'Editar Cliente'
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
                  OnClick = btnAlterarLigacaoClick
                end
                object btnIncluirLigacao: TSpeedButton
                  Left = 600
                  Top = 162
                  Width = 25
                  Height = 21
                  Hint = 'Incluir Cliente'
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
                  OnClick = btnIncluirLigacaoClick
                end
                object lblReferencia: TLabel
                  Left = 396
                  Top = 20
                  Width = 52
                  Height = 13
                  Caption = 'Refer'#234'ncia'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object lbl29: TLabel
                  Left = 530
                  Top = 17
                  Width = 57
                  Height = 13
                  Caption = 'Localiza'#231#227'o '
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object dbedtPRD_DESCRICAO: TcxDBTextEdit
                  Left = 10
                  Top = 78
                  DataBinding.DataField = 'PRD_DESCRICAO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ReadOnly = False
                  TabOrder = 5
                  OnExit = dbedtPRD_DESCRICAOExit
                  OnKeyPress = dbedtPRD_DESCRICAOKeyPress
                  Width = 640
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
                    'INATIVO'
                    'LIGA'#199#195'O'
                    'PROMO'#199#195'O'
                    'BALAN'#199'O')
                  ParentFont = False
                  TabOrder = 1
                  UpdateFieldImmediatelly = True
                  Values.Strings = (
                    'A'
                    'I'
                    'L'
                    'P'
                    'B')
                  ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                  ListSettings.OutfilteredValueFont.Color = clRed
                  ListSettings.OutfilteredValueFont.Height = -11
                  ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                  ListSettings.OutfilteredValueFont.Style = []
                  OnExit = dbcbbPRD_STATUSExit
                end
                object dbcbbPRD_GRUPO: TcxDBLookupComboBox
                  Left = 10
                  Top = 120
                  DataBinding.DataField = 'PRD_GRUPO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentFont = False
                  ParentShowHint = False
                  Properties.CharCase = ecUpperCase
                  Properties.KeyFieldNames = 'PGRU_ID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'PGRU_DESCRICAO'
                    end
                    item
                      FieldName = 'PGRU_ID'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListOptions.SyncMode = True
                  Properties.ListSource = DMProdGrupo.dsLISTA_GRUPO
                  ShowHint = False
                  StyleDisabled.TextColor = clWindowText
                  TabOrder = 6
                  OnEditing = dbcbbPRD_GRUPOEditing
                  OnExit = dbcbbPRD_GRUPOExit
                  Width = 260
                end
                object dbcbbPRD_SUBGRUPO: TcxDBLookupComboBox
                  Left = 326
                  Top = 120
                  DataBinding.DataField = 'PRD_SUBGRUPO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ImmediatePost = True
                  Properties.KeyFieldNames = 'PSGR_ID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'PSGR_DESCRICAO'
                    end
                    item
                      FieldName = 'PSGR_ID'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListOptions.SyncMode = True
                  Properties.ListSource = DMProdSubGrupo.dsPESQUISA_SUB_GRUPO
                  TabOrder = 7
                  Width = 274
                end
                object dbcbbPRD_MARCA: TcxDBLookupComboBox
                  Left = 10
                  Top = 162
                  DataBinding.DataField = 'PRD_MARCA'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.KeyFieldNames = 'PMAR_ID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'PMAR_DESCRICAO'
                    end
                    item
                      FieldName = 'PMAR_ID'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListSource = DMProdMarca.dsLISTA_MARCA
                  TabOrder = 8
                  Width = 260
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
                object dbcbbPRD_TIPO_PRODUTO: TJvDBComboBox
                  Left = 234
                  Top = 36
                  Width = 156
                  Height = 21
                  Style = csOwnerDrawFixed
                  DataField = 'PRD_TIPO_PRODUTO'
                  DataSource = DMProduto.dsTB_PRODUTO
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ItemHeight = 15
                  Items.Strings = (
                    'NORMAL'
                    'BALAN'#199'A'
                    'GRADE'
                    'VE'#205'CULO'
                    'SERVI'#199'O'
                    'MAT'#201'RIA PRIMA'
                    'USO E CONSUMO'
                    'PRODUTO ACABADO'
                    'RESTAURANTE'
                    'G'#193'S / COMBUST'#205'VEL'
                    'MEDICAMENTOS')
                  ParentFont = False
                  TabOrder = 2
                  UpdateFieldImmediatelly = True
                  Values.Strings = (
                    'N'
                    'B'
                    'G'
                    'V'
                    'S'
                    'M'
                    'U'
                    'P'
                    'R'
                    'C'
                    'I')
                  ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                  ListSettings.OutfilteredValueFont.Color = clRed
                  ListSettings.OutfilteredValueFont.Height = -11
                  ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                  ListSettings.OutfilteredValueFont.Style = []
                  OnEnter = dbcbbPRD_TIPO_PRODUTOEnter
                  OnExit = dbcbbPRD_TIPO_PRODUTOExit
                end
                object dbcbbPRD_LIGACAO: TcxDBLookupComboBox
                  Left = 326
                  Top = 162
                  DataBinding.DataField = 'PRD_LIGACAO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.ImmediateDropDownWhenActivated = True
                  Properties.ImmediatePost = True
                  Properties.KeyFieldNames = 'PLIG_ID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'PLIG_DESCRICAO'
                    end
                    item
                      FieldName = 'PLIG_ID'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListOptions.SyncMode = True
                  Properties.ListSource = DMProdLigacao.dsLISTA_LIGACAO
                  Properties.OnEditValueChanged = dbcbbPRD_LIGACAOPropertiesEditValueChanged
                  TabOrder = 9
                  OnExit = dbcbbPRD_LIGACAOExit
                  Width = 274
                end
                object dbedtPRD_REFERENCIA: TcxDBTextEdit
                  Left = 396
                  Top = 33
                  DataBinding.DataField = 'PRD_REFERENCIA'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 14
                  Properties.ReadOnly = False
                  TabOrder = 3
                  Width = 124
                end
                object dbedtPRD_LOCAL: TcxDBTextEdit
                  Left = 526
                  Top = 33
                  DataBinding.DataField = 'PRD_LOCAL'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 14
                  Properties.ReadOnly = False
                  TabOrder = 4
                  Width = 124
                end
              end
              object grpDadosCompra: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 204
                Width = 200
                Height = 118
                Align = alLeft
                Caption = '| Dados de Compra |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
                object lbl31: TLabel
                  Left = 10
                  Top = 24
                  Width = 39
                  Height = 13
                  Caption = 'Unidade'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl14: TLabel
                  Left = 103
                  Top = 66
                  Width = 64
                  Height = 13
                  Caption = 'Custo L'#237'quido'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object lbl21: TLabel
                  Left = 123
                  Top = 24
                  Width = 49
                  Height = 13
                  Caption = 'Cx Master'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object lbl1: TLabel
                  Left = 10
                  Top = 66
                  Width = 58
                  Height = 13
                  Caption = 'Pre'#231'o Custo'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object dbcbbPRD_UN_COMPRA: TcxDBLookupComboBox
                  Left = 10
                  Top = 40
                  DataBinding.DataField = 'PRD_UN_COMPRA'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.KeyFieldNames = 'UN_SIGLA'
                  Properties.ListColumns = <
                    item
                      FieldName = 'UN_DESCRICAO'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListSource = DMUnidadeMedida.dsPESQUISA_UNIDADE_MEDIDA
                  TabOrder = 0
                  Width = 107
                end
                object dbedtPRD_PRECO_CUSTO: TJvDBCalcEdit
                  Left = 10
                  Top = 82
                  Width = 87
                  Height = 21
                  Flat = False
                  ParentFlat = False
                  Color = clCream
                  DecimalPlaces = 4
                  DisplayFormat = ',0.0000'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  ShowButton = False
                  TabOrder = 2
                  DisabledColor = clCream
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPRD_PRECO_CUSTOExit
                  DataField = 'PRD_PRECO_CUSTO'
                  DataSource = DMProduto.dsTB_PRODUTO
                end
                object dbedtPRD_CAIXA_MASTER: TJvDBCalcEdit
                  Left = 123
                  Top = 40
                  Width = 69
                  Height = 21
                  Flat = False
                  ParentFlat = False
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowButton = False
                  TabOrder = 1
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPRD_PRECO_CUSTOExit
                  DataField = 'PRD_CAIXA_MASTER'
                  DataSource = DMProduto.dsTB_PRODUTO
                end
                object dbedtPRD_PRECO_CUSTO_LIQ: TJvDBCalcEdit
                  Left = 103
                  Top = 82
                  Width = 89
                  Height = 21
                  Flat = False
                  ParentFlat = False
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowButton = False
                  TabOrder = 3
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPRD_PRECO_CUSTOExit
                  DataField = 'PRD_PRECO_CUSTO_LIQ'
                  DataSource = DMProduto.dsTB_PRODUTO
                end
              end
              object grpRestricoes: TGroupBox
                AlignWithMargins = True
                Left = 627
                Top = 204
                Width = 56
                Height = 118
                Align = alClient
                Caption = '| Restri'#231#245'es |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Padding.Left = 3
                Padding.Top = 2
                ParentBackground = False
                ParentFont = False
                TabOrder = 4
                object dbchkPRD_CALCULA_COMISSAO: TcxDBCheckBox
                  Left = 5
                  Top = 31
                  AutoSize = False
                  Caption = 'Calcula Comiss'#227'o'
                  DataBinding.DataField = 'PRD_CALCULA_COMISSAO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentBackground = False
                  ParentFont = False
                  Properties.NullStyle = nssUnchecked
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowText
                  StyleDisabled.TextColor = clBtnText
                  TabOrder = 0
                  Height = 23
                  Width = 117
                end
                object dbchkPRD_APLICA_DESCONTO: TcxDBCheckBox
                  Left = 5
                  Top = 77
                  AutoSize = False
                  Caption = 'Desconto'
                  DataBinding.DataField = 'PRD_APLICA_DESCONTO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentBackground = False
                  ParentFont = False
                  Properties.NullStyle = nssUnchecked
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowText
                  StyleDisabled.TextColor = clBtnText
                  TabOrder = 2
                  Height = 23
                  Width = 117
                end
                object dbchkPRD_CONTROLA_ESTOQUE: TcxDBCheckBox
                  Left = 5
                  Top = 54
                  AutoSize = False
                  Caption = 'Controlar estoque'
                  DataBinding.DataField = 'PRD_CONTROLA_ESTOQUE'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentBackground = False
                  ParentFont = False
                  Properties.NullStyle = nssUnchecked
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowText
                  StyleDisabled.TextColor = clBtnText
                  TabOrder = 1
                  Height = 23
                  Width = 117
                end
                object dbedtPRD_LIMITE_DESCONTO: TJvDBCalcEdit
                  Left = 122
                  Top = 78
                  Width = 49
                  Height = 21
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowButton = False
                  TabOrder = 3
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PRD_LIMITE_DESCONTO'
                  DataSource = DMProduto.dsTB_PRODUTO
                end
                object cxDBCheckBox1: TcxDBCheckBox
                  Left = 126
                  Top = 31
                  AutoSize = False
                  Caption = 'Exportar Apk'
                  DataBinding.DataField = 'PRD_EXPORTAR'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentBackground = False
                  ParentFont = False
                  Properties.NullStyle = nssUnchecked
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -12
                  Style.Font.Name = 'Segoe UI'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowText
                  StyleDisabled.TextColor = clBtnText
                  TabOrder = 4
                  Height = 23
                  Width = 117
                end
                object cxDBCheckBox2: TcxDBCheckBox
                  Left = 126
                  Top = 54
                  AutoSize = False
                  Caption = 'Cupom Expresso'
                  DataBinding.DataField = 'PRD_CUPOM_EXPRESSO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentBackground = False
                  ParentFont = False
                  Properties.NullStyle = nssUnchecked
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -12
                  Style.Font.Name = 'Segoe UI'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowText
                  StyleDisabled.TextColor = clBtnText
                  TabOrder = 5
                  Height = 23
                  Width = 117
                end
              end
              object grpDadosVenda1: TGroupBox
                AlignWithMargins = True
                Left = 209
                Top = 204
                Width = 203
                Height = 118
                Align = alLeft
                Caption = '| Dados de Venda |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 2
                object Label103: TLabel
                  Left = 131
                  Top = 24
                  Width = 57
                  Height = 13
                  Caption = 'Markup (%)'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object Label104: TLabel
                  Left = 12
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
                object Label105: TLabel
                  Left = 12
                  Top = 24
                  Width = 39
                  Height = 13
                  Caption = 'Unidade'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label106: TLabel
                  Left = 106
                  Top = 66
                  Width = 66
                  Height = 13
                  Caption = 'Pre'#231'o a Prazo'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object dbedtPRD_PRECO_VENDA2: TJvDBCalcEdit
                  Left = 12
                  Top = 82
                  Width = 88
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
                  ShowButton = False
                  TabOrder = 2
                  DisabledTextColor = clDefault
                  DisabledColor = clCream
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPRD_PRECO_VENDAExit
                  DataField = 'PRD_PRECO_VENDA'
                  DataSource = DMProduto.dsTB_PRODUTO
                end
                object JvDBCalcEdit2: TJvDBCalcEdit
                  Left = 129
                  Top = 39
                  Width = 65
                  Height = 21
                  Color = clWhite
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowButton = False
                  TabOrder = 1
                  DisabledTextColor = clDefault
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPRD_LUCROExit
                  DataField = 'PRD_LUCRO'
                  DataSource = DMProduto.dsTB_PRODUTO
                end
                object cxDBLookupComboBox1: TcxDBLookupComboBox
                  Left = 12
                  Top = 40
                  DataBinding.DataField = 'PRD_UN_VENDA'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.KeyFieldNames = 'UN_SIGLA'
                  Properties.ListColumns = <
                    item
                      FieldName = 'UN_DESCRICAO'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListSource = DMUnidadeMedida.dsPESQUISA_UNIDADE_MEDIDA
                  TabOrder = 0
                  Width = 111
                end
                object dbedtPRD_PRECO_VENDA_SHOPPING1: TJvDBCalcEdit
                  Left = 106
                  Top = 82
                  Width = 88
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
                  ShowButton = False
                  TabOrder = 3
                  DisabledTextColor = clDefault
                  DisabledColor = clCream
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPRD_PRECO_VENDAExit
                  DataField = 'PRD_PRECO_VENDA_SHOPPING'
                  DataSource = DMProduto.dsTB_PRODUTO
                end
              end
              object grpDadosVenda: TGroupBox
                AlignWithMargins = True
                Left = 418
                Top = 204
                Width = 203
                Height = 118
                Align = alLeft
                Caption = '| Dados de Venda |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 3
                object lblMarkup: TLabel
                  Left = 12
                  Top = 66
                  Width = 57
                  Height = 13
                  Caption = 'Markup (%)'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object lbl44: TLabel
                  Left = 93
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
                object lbl32: TLabel
                  Left = 12
                  Top = 24
                  Width = 39
                  Height = 13
                  Caption = 'Unidade'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl54: TLabel
                  Left = 129
                  Top = 24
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
                object dbedtPRD_PRECO_VENDA: TJvDBCalcEdit
                  Left = 93
                  Top = 82
                  Width = 102
                  Height = 21
                  AutoSize = False
                  Color = clCream
                  DecimalPlaces = 4
                  DisplayFormat = ',0.0000'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  ShowButton = False
                  TabOrder = 3
                  DisabledTextColor = clDefault
                  DisabledColor = clCream
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPRD_PRECO_VENDAExit
                  DataField = 'PRD_PRECO_VENDA'
                  DataSource = DMProduto.dsTB_PRODUTO
                end
                object dbedtPRD_LUCRO: TJvDBCalcEdit
                  Left = 10
                  Top = 82
                  Width = 77
                  Height = 21
                  AutoSize = False
                  Color = clWhite
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowButton = False
                  TabOrder = 2
                  DisabledTextColor = clDefault
                  DisabledColor = clMenuHighlight
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPRD_LUCROExit
                  DataField = 'PRD_LUCRO'
                  DataSource = DMProduto.dsTB_PRODUTO
                end
                object dbcbbPRD_UN_VENDA: TcxDBLookupComboBox
                  Left = 12
                  Top = 40
                  DataBinding.DataField = 'PRD_UN_VENDA'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  Properties.KeyFieldNames = 'UN_SIGLA'
                  Properties.ListColumns = <
                    item
                      FieldName = 'UN_DESCRICAO'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListSource = DMUnidadeMedida.dsPESQUISA_UNIDADE_MEDIDA
                  TabOrder = 0
                  Width = 111
                end
                object dbedtPRD_COMISSAO_PERC: TJvDBCalcEdit
                  Left = 129
                  Top = 40
                  Width = 66
                  Height = 21
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowButton = False
                  TabOrder = 1
                  DecimalPlacesAlwaysShown = True
                  DataField = 'PRD_COMISSAO_PERC'
                  DataSource = DMProduto.dsTB_PRODUTO
                end
              end
            end
          end
        end
      end
      object tsDadosFiscais: TcxTabSheet
        Caption = 'Dados Fiscais'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 3
        ParentFont = False
        object pnlTributacao: TPanel
          Left = 0
          Top = 0
          Width = 996
          Height = 603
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
          TabOrder = 0
          object pnlTributacaolTop: TPanel
            Left = 5
            Top = 52
            Width = 986
            Height = 176
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvNone
            Caption = 'pnlTributacaolTop'
            ShowCaption = False
            TabOrder = 0
            DesignSize = (
              986
              176)
            object lbl10: TLabel
              Left = 11
              Top = 5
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
            object lbl18: TLabel
              Left = 11
              Top = 47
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
              Left = 666
              Top = 5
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
              ExplicitLeft = 662
            end
            object btnAlterarNCM: TSpeedButton
              Left = 787
              Top = 21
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
              ExplicitLeft = 783
            end
            object btnIncluirNCM: TSpeedButton
              Left = 761
              Top = 21
              Width = 25
              Height = 21
              Hint = 'Incluir Cliente'
              Anchors = [akTop, akRight]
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
              OnClick = btnIncluirNCMClick
              ExplicitLeft = 757
            end
            object lbl30: TLabel
              Left = 253
              Top = 5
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
              Left = 343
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
              OnClick = btnAlterarGrupoTribClick
            end
            object btnIncluirGrupoNCM: TSpeedButton
              Left = 317
              Top = 21
              Width = 25
              Height = 21
              Hint = 'Incluir Cliente'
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
              OnClick = btnIncluirGrupoNCMClick
            end
            object lbl43: TLabel
              Left = 369
              Top = 5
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
            object lbl57: TLabel
              Left = 818
              Top = 6
              Width = 25
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'CEST'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ExplicitLeft = 814
            end
            object btnAlterarCest: TSpeedButton
              Left = 935
              Top = 21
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
              OnClick = btnAlterarCestClick
              ExplicitLeft = 931
            end
            object btnIncluirCest: TSpeedButton
              Left = 909
              Top = 21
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
              OnClick = btnIncluirCestClick
              ExplicitLeft = 905
            end
            object dbcbbPRDT_TIPO_PRODUTO: TJvDBComboBox
              Left = 11
              Top = 21
              Width = 236
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PRDT_TIPO_PRODUTO'
              DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '2'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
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
            object dbcbbPRDT_ICMS_ORIGEM: TJvDBComboBox
              Left = 11
              Top = 63
              Width = 949
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'PRDT_ICMS_ORIGEM'
              DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Anchors = [akLeft, akTop, akRight]
              ItemHeight = 15
              Items.Strings = (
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
              TabOrder = 5
              Values.Strings = (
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
              Left = 666
              Top = 21
              Width = 93
              Height = 21
              DataField = 'PRD_NCM'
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
              Anchors = [akTop, akRight]
              NumGlyphs = 2
              ParentFont = False
              TabOrder = 3
              OnButtonClick = dbedtPRD_NCMButtonClick
              OnExit = dbedtPRD_NCMExit
              OnKeyDown = dbedtPRD_NCMKeyDown
            end
            object dbedtPRDT_GRUPO_TRIB: TJvDBComboEdit
              Left = 253
              Top = 21
              Width = 63
              Height = 21
              DataField = 'PRDT_GRUPO_TRIB'
              DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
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
            object cbbPRDT_GRUPO_TRIB: TcxDBLookupComboBox
              Left = 369
              Top = 21
              Anchors = [akLeft, akTop, akRight]
              DataBinding.DataField = 'PRDT_GRUPO_TRIB'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'TRB_ID'
              Properties.ListColumns = <
                item
                  MinWidth = 80
                  FieldName = 'TRB_DESCRICAO'
                end
                item
                  FieldName = 'TRB_NCM'
                end>
              Properties.ListOptions.ShowHeader = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 2
              OnExit = dbedtPRDT_GRUPO_TRIBExit
              Width = 291
            end
            object dbedtPRDT_CEST: TJvDBComboEdit
              Left = 818
              Top = 21
              Width = 89
              Height = 21
              DataField = 'PRDT_CEST'
              DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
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
              TabOrder = 4
              OnButtonClick = dbedtPRDT_CESTButtonClick
              OnExit = dbedtPRDT_CESTExit
            end
            object pnlCSOSN: TPanel
              Left = 1
              Top = 133
              Width = 984
              Height = 42
              Align = alBottom
              BevelOuter = bvNone
              Caption = 'pnlCSOSN'
              ShowCaption = False
              TabOrder = 7
              DesignSize = (
                984
                42)
              object lbl9: TLabel
                Left = 9
                Top = 0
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
              object dbcbbPRDT_ICMS_CSOSN: TJvDBComboBox
                Left = 9
                Top = 17
                Width = 949
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'PRDT_ICMS_CSOSN'
                DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = '2'
                Font.Style = []
                Anchors = [akLeft, akTop, akRight]
                ItemHeight = 15
                Items.Strings = (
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
                  '900 - OUTROS.'
                  '02 - TRIBUTA'#199#195'O MONOF'#193'SICA PR'#211'PRIA SOBRE COMBUST'#205'VEIS'
                  
                    '15 - TRIBUTA'#199#195'O MONOF'#193'SICA PR'#211'PRIA E COM RESPONSABILIDADE PELA R' +
                    'ETEN'#199#195'O SOBRE COMBUST'#205'VEIS '
                  
                    '53 - TRIBUTA'#199#195'O MONOF'#193'SICA SOBRE COMBUST'#205'VEIS COM RECOLHIMENTO D' +
                    'IFERIDO'
                  
                    '61 - TRIBUTA'#199#195'O MONOF'#193'SICA SOBRE COMBUST'#205'VEIS COBRADA ANTERIORME' +
                    'NTE'
                  ''
                  ''
                  ''
                  '')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  '101'
                  '102'
                  '103'
                  '201'
                  '202'
                  '203'
                  '300'
                  '400'
                  '500'
                  '900'
                  '02'
                  '15'
                  '53'
                  '61')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
                OnExit = dbcbbPRDT_ICMS_CSOSNExit
              end
            end
            object pnlCST: TPanel
              Left = 1
              Top = 91
              Width = 984
              Height = 42
              Align = alBottom
              BevelOuter = bvNone
              Caption = 'pnlCST'
              ShowCaption = False
              TabOrder = 6
              DesignSize = (
                984
                42)
              object lbl11: TLabel
                Left = 9
                Top = 0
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
              object dbcbbPRDT_ICMS_CST: TJvDBComboBox
                Left = 9
                Top = 16
                Width = 949
                Height = 21
                Style = csOwnerDrawVariable
                DataField = 'PRDT_ICMS_CST'
                DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = '2'
                Font.Style = []
                Anchors = [akLeft, akTop, akRight]
                ItemHeight = 15
                Items.Strings = (
                  '00 - TRIBUTADA INTEGRALMENTE '
                  '02 - TRIBUTA'#199#195'O MONOF'#193'SICA PR'#211'PRIA SOBRE COMBUST'#205'VEIS'
                  '10 - TRIBUTADA E COM COBRAN'#199'A DO ICMS POR ST TRIBUT'#193'RIA '
                  
                    '15 - TRIBUTA'#199#195'O MONOF'#193'SICA PR'#211'PRIA E COM RESPONSABILIDADE PELA R' +
                    'ETEN'#199#195'O SOBRE COMBUST'#205'VEIS '
                  '20 - COM REDU'#199#195'O DE BASE DE C'#193'LCULO '
                  '30 - ISENTA OU N'#195'O TRIBUTADA E COM COBRAN'#199'A DO ICMS POR ST '
                  '40 - ISENTA '
                  '41 - N'#195'O TRIBUTADA '
                  '50 - SUSPENS'#195'O '
                  '51 - DIFERIMENTO '
                  
                    '53 - TRIBUTA'#199#195'O MONOF'#193'SICA SOBRE COMBUST'#205'VEIS COM RECOLHIMENTO D' +
                    'IFERIDO'
                  '60 - ICMS COBRADO ANTERIORMENTE POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA '
                  
                    '61 - TRIBUTA'#199#195'O MONOF'#193'SICA SOBRE COMBUST'#205'VEIS COBRADA ANTERIORME' +
                    'NTE'
                  '70 - COM REDU'#199#195'O DE BASE DE C'#193'LCULO E COBRAN'#199'A DO ICMS POR ST '
                  '90 - OUTRAS  '
                  ''
                  ''
                  ''
                  '')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  '00'
                  '02'
                  '10'
                  '15'
                  '20'
                  '30'
                  '40'
                  '41'
                  '50'
                  '51'
                  '53'
                  '60'
                  '61'
                  '70'
                  '90')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
                OnExit = dbcbbPRDT_ICMS_CSTExit
              end
            end
          end
          object pgcTrib: TcxPageControl
            Left = 5
            Top = 228
            Width = 986
            Height = 370
            Align = alClient
            TabOrder = 1
            Properties.ActivePage = tsReformaTrib
            Properties.CustomButtons.Buttons = <>
            ClientRectBottom = 370
            ClientRectRight = 986
            ClientRectTop = 24
            object tsICMS: TcxTabSheet
              Caption = 'Impostos'
              object pnlICMS: TPanel
                Left = 0
                Top = 0
                Width = 986
                Height = 346
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnl1'
                ShowCaption = False
                TabOrder = 0
                ExplicitTop = 1
                object pnl2: TPanel
                  Left = 2
                  Top = 2
                  Width = 982
                  Height = 104
                  Align = alTop
                  BevelOuter = bvNone
                  Caption = 'pnl1'
                  ShowCaption = False
                  TabOrder = 0
                  ExplicitTop = -1
                  object grpMonofasico: TGroupBox
                    AlignWithMargins = True
                    Left = 3
                    Top = 0
                    Width = 578
                    Height = 104
                    Margins.Top = 0
                    Margins.Bottom = 0
                    Caption = 'ICMS Monof'#225'sico'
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
                    object lbl55: TLabel
                      Left = 10
                      Top = 19
                      Width = 49
                      Height = 13
                      Caption = 'ICMS (R$)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lbl58: TLabel
                      Left = 10
                      Top = 60
                      Width = 80
                      Height = 13
                      Caption = 'Motivo Redu'#231#227'o '
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl59: TLabel
                      Left = 417
                      Top = 19
                      Width = 77
                      Height = 13
                      Caption = 'Diferimento (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lbl60: TLabel
                      Left = 310
                      Top = 19
                      Width = 98
                      Height = 13
                      Caption = 'ICMS Reten'#231#227'o (R$)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lbl61: TLabel
                      Left = 110
                      Top = 19
                      Width = 73
                      Height = 13
                      Caption = 'Red. ICMS (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lbl62: TLabel
                      Left = 210
                      Top = 19
                      Width = 83
                      Height = 13
                      Caption = 'ICMS Retido Ant.'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object dbedtPRDT_ICMS_MONO: TJvDBCalcEdit
                      Left = 10
                      Top = 35
                      Width = 94
                      Height = 21
                      DecimalPlaces = 4
                      DisplayFormat = ',0.00##'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 0
                      DecimalPlacesAlwaysShown = False
                      DataField = 'PRDT_ICMS_MONO'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbcbbPRDT_ICMS_MOT_RED_MONO: TJvDBComboBox
                      Left = 10
                      Top = 76
                      Width = 508
                      Height = 21
                      Style = csOwnerDrawVariable
                      DataField = 'PRDT_ICMS_MOT_RED_MONO'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = '2'
                      Font.Style = []
                      ItemHeight = 15
                      Items.Strings = (
                        '1 - TRANSPORTE COLETIVO DE PASSAGEIROS'
                        '9 - OUTROS')
                      ParentFont = False
                      TabOrder = 5
                      UpdateFieldImmediatelly = True
                      Values.Strings = (
                        '1'
                        '9')
                      ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                      ListSettings.OutfilteredValueFont.Color = clRed
                      ListSettings.OutfilteredValueFont.Height = -11
                      ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                      ListSettings.OutfilteredValueFont.Style = []
                    end
                    object dbedtPRDT_MONO_DIF_ALIQ: TJvDBCalcEdit
                      Left = 417
                      Top = 35
                      Width = 101
                      Height = 21
                      Hint = 'Percentual diferimento CST 51'
                      DecimalPlaces = 4
                      DisplayFormat = ',0.00##'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 4
                      DecimalPlacesAlwaysShown = False
                      DataField = 'PRDT_MONO_DIF_ALIQ'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_ICMS_MONO_RETEN: TJvDBCalcEdit
                      Left = 310
                      Top = 35
                      Width = 101
                      Height = 21
                      DecimalPlaces = 4
                      DisplayFormat = ',0.00##'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 3
                      DecimalPlacesAlwaysShown = False
                      DataField = 'PRDT_ICMS_MONO_RETEN'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_ICMS_RED_MONO: TJvDBCalcEdit
                      Left = 110
                      Top = 35
                      Width = 94
                      Height = 21
                      DecimalPlaces = 4
                      DisplayFormat = ',0.00##'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 1
                      DecimalPlacesAlwaysShown = False
                      DataField = 'PRDT_ICMS_RED_MONO'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_ICMS_MONO_RET: TJvDBCalcEdit
                      Left = 210
                      Top = 35
                      Width = 94
                      Height = 21
                      DecimalPlaces = 4
                      DisplayFormat = ',0.00##'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 2
                      DecimalPlacesAlwaysShown = False
                      DataField = 'PRDT_ICMS_MONO_RET'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                  end
                  object grpICMS: TGroupBox
                    AlignWithMargins = True
                    Left = 3
                    Top = 0
                    Width = 578
                    Height = 104
                    Margins.Top = 0
                    Margins.Bottom = 0
                    Align = alLeft
                    Caption = 'ICMS'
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
                      Left = 267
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
                    object lbl63: TLabel
                      Left = 345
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
                    object lbl64: TLabel
                      Left = 423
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
                    object lbl65: TLabel
                      Left = 10
                      Top = 16
                      Width = 102
                      Height = 13
                      Caption = 'Modalidade BC. ICMS'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl66: TLabel
                      Left = 10
                      Top = 60
                      Width = 98
                      Height = 13
                      Caption = 'Motivo Desonera'#231#227'o'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl67: TLabel
                      Left = 264
                      Top = 59
                      Width = 79
                      Height = 13
                      Caption = 'C'#243'digo Benef'#237'cio'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lbl68: TLabel
                      Left = 501
                      Top = 16
                      Width = 39
                      Height = 13
                      Caption = 'Dif. (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lblBCICMS: TLabel
                      Left = 189
                      Top = 16
                      Width = 52
                      Height = 13
                      Caption = 'Pre'#231'o Tab.'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lbl69: TLabel
                      Left = 383
                      Top = 59
                      Width = 105
                      Height = 13
                      Caption = 'C'#243'd. Cr'#233'd. Presumido'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lbl70: TLabel
                      Left = 502
                      Top = 60
                      Width = 54
                      Height = 13
                      Caption = 'Cr'#233'dito(%)'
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
                      Left = 267
                      Top = 32
                      Width = 72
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
                      DataField = 'PRDT_ICMS_ALIQ'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_ICMS_RED_BC: TJvDBCalcEdit
                      Left = 345
                      Top = 32
                      Width = 72
                      Height = 21
                      DecimalPlaces = 4
                      DisplayFormat = ',0.00##'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 3
                      DecimalPlacesAlwaysShown = False
                      DataField = 'PRDT_ICMS_RED_BC'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_FCP_ALIQ: TJvDBCalcEdit
                      Left = 423
                      Top = 32
                      Width = 72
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
                      DataField = 'PRDT_FCP_ALIQ'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbcbbPRDT_ICMS_MOD_BC: TJvDBComboBox
                      Left = 10
                      Top = 32
                      Width = 173
                      Height = 21
                      Style = csOwnerDrawVariable
                      DataField = 'PRDT_ICMS_MOD_BC'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = '2'
                      Font.Style = []
                      ItemHeight = 15
                      Items.Strings = (
                        ' 0 - MARGEM VALOR AGREGADO (%)'
                        ' 1 - PAUTA (VALOR)'
                        ' 2 - PRE'#199'O TABELADO M'#193'X. (VALOR)'
                        ' 3 - VALOR DA OPERA'#199#195'O')
                      ParentFont = False
                      TabOrder = 0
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
                    object dbcbbPRDT_MOT_DESON: TJvDBComboBox
                      Left = 10
                      Top = 76
                      Width = 248
                      Height = 21
                      Style = csOwnerDrawVariable
                      DataField = 'PRDT_MOT_DESON'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                      DropDownWidth = 500
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = '2'
                      Font.Style = []
                      ItemHeight = 15
                      Items.Strings = (
                        '0 - N'#194'O POSSUI'
                        '1 - T'#193'XI'
                        '2 - DEFICIENTE F'#205'SICO'
                        '3 - PRODUTOR AGROPECU'#193'RIO;'
                        '4 - FROTISTA/LOCADORA'
                        '5 - DIPLOM'#193'TICO/CONSULAR'
                        '6 - AMAZ'#212'NIA E '#193'REAS DE LIVRE COM'#201'RCIO'
                        '7 - SUFRAMA'
                        '8 - VENDA A '#211'RG'#195'O P'#218'BLICO'
                        '9 - OUTROS'
                        '10 - DEFICIENTE CONDUTOR'
                        '11 - DEFICIENTE N'#195'O CONDUTOR'
                        '12 - ORG'#195'O FOMENTO'
                        '90 - SOLICITA'#199#195'O FISCO')
                      ParentFont = False
                      TabOrder = 6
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
                        '90')
                      ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                      ListSettings.OutfilteredValueFont.Color = clRed
                      ListSettings.OutfilteredValueFont.Height = -11
                      ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                      ListSettings.OutfilteredValueFont.Style = []
                    end
                    object dbedtPRDT_COD_BENEF: TcxDBTextEdit
                      Left = 264
                      Top = 76
                      DataBinding.DataField = 'PRDT_COD_BENEF'
                      DataBinding.DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                      ParentFont = False
                      Properties.Alignment.Horz = taCenter
                      Properties.CharCase = ecUpperCase
                      Properties.MaxLength = 14
                      Properties.ReadOnly = False
                      Style.Font.Charset = DEFAULT_CHARSET
                      Style.Font.Color = clWindowText
                      Style.Font.Height = -11
                      Style.Font.Name = 'Segoe UI'
                      Style.Font.Style = []
                      Style.IsFontAssigned = True
                      TabOrder = 7
                      Width = 113
                    end
                    object dbedtPRDT_DIF_ALIQ: TJvDBCalcEdit
                      Left = 501
                      Top = 32
                      Width = 70
                      Height = 21
                      Hint = 'Percentual diferimento CST 51'
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 5
                      DecimalPlacesAlwaysShown = True
                      DataField = 'PRDT_DIF_ALIQ'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_ICMS_BC: TJvDBCalcEdit
                      Left = 189
                      Top = 32
                      Width = 72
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
                      DataField = 'PRDT_ICMS_BC'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_COD_CRED_PRESUMIDO: TcxDBTextEdit
                      Left = 383
                      Top = 76
                      DataBinding.DataField = 'PRDT_COD_CRED_PRESUMIDO'
                      DataBinding.DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                      ParentFont = False
                      Properties.Alignment.Horz = taCenter
                      Properties.CharCase = ecUpperCase
                      Properties.MaxLength = 14
                      Properties.ReadOnly = False
                      Style.Font.Charset = DEFAULT_CHARSET
                      Style.Font.Color = clWindowText
                      Style.Font.Height = -11
                      Style.Font.Name = 'Segoe UI'
                      Style.Font.Style = []
                      Style.IsFontAssigned = True
                      TabOrder = 8
                      Width = 113
                    end
                    object dbedtPRDT_CRED_PRESUMIDO_ALIQ: TJvDBCalcEdit
                      Left = 501
                      Top = 76
                      Width = 70
                      Height = 21
                      Hint = 'Percentual diferimento CST 51'
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 9
                      DecimalPlacesAlwaysShown = True
                      DataField = 'PRDT_CRED_PRESUMIDO_ALIQ'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                  end
                  object grpICMSST: TGroupBox
                    AlignWithMargins = True
                    Left = 587
                    Top = 0
                    Width = 392
                    Height = 104
                    Margins.Top = 0
                    Margins.Bottom = 0
                    Align = alClient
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
                    object lbl71: TLabel
                      Left = 10
                      Top = 60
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
                    object lbl72: TLabel
                      Left = 188
                      Top = 60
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
                    object lblMVA: TLabel
                      Left = 99
                      Top = 60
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
                    object lbl73: TLabel
                      Left = 277
                      Top = 60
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
                    object lbl74: TLabel
                      Left = 10
                      Top = 18
                      Width = 117
                      Height = 13
                      Caption = 'Modalidade BC. ICMS ST'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object dbedtPRDT_ICMS_ST_ALIQ: TJvDBCalcEdit
                      Left = 10
                      Top = 76
                      Width = 83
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
                      DataField = 'PRDT_ICMS_ST_ALIQ'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_ICMS_ST_RED_BC: TJvDBCalcEdit
                      Left = 188
                      Top = 76
                      Width = 83
                      Height = 21
                      DecimalPlaces = 4
                      DisplayFormat = ',0.00##'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 3
                      DecimalPlacesAlwaysShown = False
                      DataField = 'PRDT_ICMS_ST_RED_BC'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_ICMS_MVA: TJvDBCalcEdit
                      Left = 99
                      Top = 76
                      Width = 83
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
                      DataField = 'PRDT_ICMS_MVA'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_FCP_ST_ALIQ: TJvDBCalcEdit
                      Left = 277
                      Top = 76
                      Width = 81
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
                      DataField = 'PRDT_FCP_ST_ALIQ'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbcbbPRDT_ICMS_ST_MOD_BC: TJvDBComboBox
                      Left = 10
                      Top = 34
                      Width = 348
                      Height = 21
                      Style = csOwnerDrawVariable
                      DataField = 'PRDT_ICMS_ST_MOD_BC'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = '2'
                      Font.Style = []
                      ItemHeight = 15
                      Items.Strings = (
                        '0 '#8211' PRE'#199'O TABELADO OU M'#193'XIMO SUGERIDO'
                        '1 - LISTA NEGATIVA (VALOR)'
                        '2 - LISTA POSITIVA (VALOR)'
                        '3 - LISTA NEUTRA (VALOR)'
                        '4 - MARGEM VALOR AGREGADO (%)'
                        '5 - PAUTA (VALOR)')
                      ParentFont = False
                      TabOrder = 0
                      UpdateFieldImmediatelly = True
                      Values.Strings = (
                        '0'
                        '1'
                        '2'
                        '3'
                        '4'
                        '5')
                      ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                      ListSettings.OutfilteredValueFont.Color = clRed
                      ListSettings.OutfilteredValueFont.Height = -11
                      ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                      ListSettings.OutfilteredValueFont.Style = []
                    end
                  end
                end
                object pnl22: TPanel
                  Left = 2
                  Top = 106
                  Width = 982
                  Height = 104
                  Align = alTop
                  BevelOuter = bvNone
                  Caption = 'pnl1'
                  ShowCaption = False
                  TabOrder = 1
                  object grpRetencao: TGroupBox
                    AlignWithMargins = True
                    Left = 587
                    Top = 0
                    Width = 392
                    Height = 104
                    Margins.Top = 0
                    Margins.Bottom = 0
                    Align = alClient
                    Caption = '| Grupo Repasse ICMS - Valores Retidos por ST |'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 1
                    object lbl75: TLabel
                      Left = 10
                      Top = 18
                      Width = 56
                      Height = 13
                      Caption = 'BC ICMS ST'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lbl76: TLabel
                      Left = 128
                      Top = 18
                      Width = 67
                      Height = 13
                      Caption = 'Valor ICMS ST'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lbl77: TLabel
                      Left = 10
                      Top = 60
                      Width = 50
                      Height = 13
                      Caption = 'BC FCP ST'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lbl78: TLabel
                      Left = 246
                      Top = 60
                      Width = 61
                      Height = 13
                      Caption = 'Valor FCP ST'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lbl79: TLabel
                      Left = 246
                      Top = 18
                      Width = 79
                      Height = 13
                      Caption = 'ICMS Subistituto'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lbl80: TLabel
                      Left = 122
                      Top = 60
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
                    object dbedtPRDT_ST_BC_RET: TJvDBCalcEdit
                      Left = 10
                      Top = 34
                      Width = 112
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
                      DataField = 'PRDT_ST_BC_RET'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_ST_VALOR_RET: TJvDBCalcEdit
                      Left = 128
                      Top = 34
                      Width = 112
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
                      DataField = 'PRDT_ST_VALOR_RET'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_FCP_ST_BC_RET: TJvDBCalcEdit
                      Left = 10
                      Top = 76
                      Width = 112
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
                      DataField = 'PRDT_FCP_ST_BC_RET'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_FCP_ST_VALOR_RET: TJvDBCalcEdit
                      Left = 246
                      Top = 76
                      Width = 112
                      Height = 21
                      DisplayFormat = ',0.00'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 5
                      DecimalPlacesAlwaysShown = True
                      DataField = 'PRDT_FCP_ST_VALOR_RET'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_ICMS_VALOR_RET: TJvDBCalcEdit
                      Left = 246
                      Top = 34
                      Width = 112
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
                      DataField = 'PRDT_ICMS_VALOR_RET'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_FCP_ST_ALIQ_RET: TJvDBCalcEdit
                      Left = 128
                      Top = 76
                      Width = 112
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
                      DataField = 'PRDT_FCP_ST_ALIQ_RET'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                  end
                  object grpIPI: TGroupBox
                    AlignWithMargins = True
                    Left = 3
                    Top = 0
                    Width = 578
                    Height = 104
                    Margins.Top = 0
                    Margins.Bottom = 0
                    Align = alLeft
                    Caption = '| IPI |'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 0
                    object lbl81: TLabel
                      Left = 483
                      Top = 18
                      Width = 72
                      Height = 13
                      Caption = 'Aliq. Sa'#237'da (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lbl82: TLabel
                      Left = 11
                      Top = 18
                      Width = 208
                      Height = 13
                      Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria - IPI Sa'#237'da'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl83: TLabel
                      Left = 11
                      Top = 60
                      Width = 220
                      Height = 13
                      Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria - IPI Entrada'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lbl84: TLabel
                      Left = 483
                      Top = 60
                      Width = 84
                      Height = 13
                      Caption = 'Aliq. Entrada (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lbl85: TLabel
                      Left = 420
                      Top = 18
                      Width = 22
                      Height = 13
                      Caption = 'Enq.'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object dbedtPRDT_IPI_ALIQ: TJvDBCalcEdit
                      Left = 483
                      Top = 33
                      Width = 87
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
                      DataField = 'PRDT_IPI_ALIQ'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbcbbPRDT_IPI_CST: TJvDBComboBox
                      Left = 11
                      Top = 34
                      Width = 403
                      Height = 21
                      Style = csOwnerDrawVariable
                      DataField = 'PRDT_IPI_CST'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ItemHeight = 15
                      Items.Strings = (
                        '50 - SA'#205'DA TRIBUTADA'
                        '51 - SA'#205'DA TRIBUT'#193'VEL COM AL'#205'QUOTA ZERO'
                        '52 - SA'#205'DA ISENTA'
                        '53 - SA'#205'DA N'#195'O-TRIBUTADA'
                        '54 - SA'#205'DA IMUNE'
                        '55 - SA'#205'DA COM SUSPENS'#195'O'
                        '99 - OUTRAS SA'#205'DAS')
                      ParentFont = False
                      TabOrder = 1
                      Values.Strings = (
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
                    object dbcbbPRDT_IPI_CST_ENT: TJvDBComboBox
                      Left = 11
                      Top = 76
                      Width = 466
                      Height = 21
                      Style = csOwnerDrawVariable
                      DataField = 'PRDT_IPI_CST_ENT'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ItemHeight = 15
                      Items.Strings = (
                        '00 - ENTRADA COM RECUPERA'#199#195'O DE CR'#201'DITO'
                        '01 - ENTRADA TRIBUT'#193'VEL COM AL'#205'QUOTA ZERO'
                        '02 - ENTRADA ISENTA'
                        '03 - ENTRADA N'#195'O-TRIBUTADA'
                        '04 - ENTRADA IMUNE'
                        '05 - ENTRADA COM SUSPENS'#195'O'
                        '49 - OUTRAS ENTRADAS')
                      ParentFont = False
                      TabOrder = 3
                      Values.Strings = (
                        '00'
                        '01'
                        '02'
                        '03'
                        '04'
                        '05'
                        '49')
                      ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                      ListSettings.OutfilteredValueFont.Color = clRed
                      ListSettings.OutfilteredValueFont.Height = -11
                      ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                      ListSettings.OutfilteredValueFont.Style = []
                    end
                    object dbedtPRDT_IPI_ALIQ_ENT: TJvDBCalcEdit
                      Left = 483
                      Top = 76
                      Width = 87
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
                      DataField = 'PRDT_IPI_ALIQ_ENT'
                      DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    end
                    object dbedtPRDT_IPI_ENQ: TcxDBTextEdit
                      Left = 420
                      Top = 34
                      DataBinding.DataField = 'PRDT_IPI_ENQ'
                      DataBinding.DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                      ParentFont = False
                      TabOrder = 2
                      Width = 57
                    end
                  end
                end
                object grpPIS: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 272
                  Width = 976
                  Height = 62
                  Margins.Top = 0
                  Margins.Bottom = 0
                  Align = alTop
                  Caption = '| PIS /COFINS Entrada|'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 3
                  DesignSize = (
                    976
                    62)
                  object lbl86: TLabel
                    Left = 766
                    Top = 18
                    Width = 38
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'PIS (%)'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    ExplicitLeft = 762
                  end
                  object lbl87: TLabel
                    Left = 10
                    Top = 18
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
                  object lbl88: TLabel
                    Left = 859
                    Top = 18
                    Width = 60
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'COFINS (%)'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    ExplicitLeft = 855
                  end
                  object lbl89: TLabel
                    Left = 671
                    Top = 19
                    Width = 58
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Tipo Cr'#233'dito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ExplicitLeft = 667
                  end
                  object dbedtPRDT_PIS_ALIQ_ENT: TJvDBCalcEdit
                    Left = 766
                    Top = 34
                    Width = 87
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
                    DataField = 'PRDT_PIS_ALIQ_ENT'
                    DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                  end
                  object dbcbbPRDT_PIS_CST_ENT: TJvDBComboBox
                    Left = 10
                    Top = 34
                    Width = 655
                    Height = 21
                    Style = csOwnerDrawVariable
                    DataField = 'PRDT_PIS_CST_ENT'
                    DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Anchors = [akLeft, akTop, akRight]
                    ItemHeight = 15
                    Items.Strings = (
                      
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
                  object dbedtPRDT_COFINS_ALIQ_ENT: TJvDBCalcEdit
                    Left = 859
                    Top = 34
                    Width = 87
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Anchors = [akTop, akRight]
                    ParentFont = False
                    TabOrder = 3
                    DecimalPlacesAlwaysShown = True
                    DataField = 'PRDT_CONFINS_ALIQ_ENT'
                    DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                  end
                  object dbedtPRDT_TIPO_CREDITO: TJvDBComboEdit
                    Left = 671
                    Top = 34
                    Width = 89
                    Height = 21
                    DataField = 'PRDT_TIPO_CREDITO'
                    DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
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
                  end
                end
                object grpCONFINS: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 210
                  Width = 976
                  Height = 62
                  Margins.Top = 0
                  Margins.Bottom = 0
                  Align = alTop
                  Caption = '| PIS / COFINS Sa'#237'da|'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 2
                  DesignSize = (
                    976
                    62)
                  object lbl90: TLabel
                    Left = 766
                    Top = 18
                    Width = 41
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'PIS  (%)'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    ExplicitLeft = 762
                  end
                  object lbl91: TLabel
                    Left = 10
                    Top = 18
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
                  object lbl92: TLabel
                    Left = 859
                    Top = 18
                    Width = 38
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'COFINS'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    ExplicitLeft = 855
                  end
                  object lbl93: TLabel
                    Left = 671
                    Top = 18
                    Width = 57
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Nat. receita'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    ExplicitLeft = 667
                  end
                  object lbl94: TLabel
                    Left = 576
                    Top = 18
                    Width = 69
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'Contrib. Social'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    ExplicitLeft = 572
                  end
                  object dbedtPRDT_PIS_ALIQ_SAI: TJvDBCalcEdit
                    Left = 766
                    Top = 34
                    Width = 87
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Anchors = [akTop, akRight]
                    ParentFont = False
                    TabOrder = 3
                    DecimalPlacesAlwaysShown = True
                    DataField = 'PRDT_PIS_ALIQ_SAI'
                    DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                  end
                  object dbcbbPRDT_PIS_CST_SAI: TJvDBComboBox
                    Left = 10
                    Top = 34
                    Width = 560
                    Height = 21
                    Style = csOwnerDrawVariable
                    DataField = 'PRDT_PIS_CST_SAI'
                    DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Anchors = [akLeft, akTop, akRight]
                    ItemHeight = 15
                    Items.Strings = (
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
                      '99 - OUTRAS OPERA'#199#213'ES')
                    ParentFont = False
                    TabOrder = 0
                    Values.Strings = (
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
                      '99')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object dbedtPRDT_CONFINS_ALIQ_SAI: TJvDBCalcEdit
                    Left = 859
                    Top = 34
                    Width = 87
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
                    DataField = 'PRDT_CONFINS_ALIQ_SAI'
                    DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
                  end
                  object dbedtPRDT_PIS_NAT: TJvDBComboEdit
                    Left = 671
                    Top = 34
                    Width = 89
                    Height = 21
                    DataField = 'PRDT_PIS_NAT'
                    DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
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
                    TabOrder = 2
                  end
                  object dbedtPRDT_CONTRIB_SOCIAL: TJvDBComboEdit
                    Left = 576
                    Top = 34
                    Width = 89
                    Height = 21
                    DataField = 'PRDT_CONTRIB_SOCIAL'
                    DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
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
                  end
                end
              end
            end
            object tsReformaTrib: TcxTabSheet
              Caption = 'Reforma Tribut'#225'ria'
              ImageIndex = 2
              object pnlReforma: TPanel
                Left = 0
                Top = 0
                Width = 986
                Height = 346
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvNone
                Caption = 'pnl1'
                ShowCaption = False
                TabOrder = 0
                object pnlReformaTop: TPanel
                  Left = 1
                  Top = 1
                  Width = 984
                  Height = 47
                  Align = alTop
                  BevelOuter = bvNone
                  Caption = 'pnl1'
                  ShowCaption = False
                  TabOrder = 0
                  DesignSize = (
                    984
                    47)
                  object lbl95: TLabel
                    Left = 173
                    Top = 5
                    Width = 48
                    Height = 13
                    Anchors = [akTop, akRight]
                    Caption = 'cClassTrib'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ExplicitLeft = 126
                  end
                  object lbl96: TLabel
                    Left = 5
                    Top = 5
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
                  object btnInccluirRegra: TSpeedButton
                    Left = 69
                    Top = 21
                    Width = 25
                    Height = 21
                    Hint = 'Incluir Cliente'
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
                    OnClick = btnInccluirRegraClick
                  end
                  object btnAlterarRegra: TSpeedButton
                    Left = 95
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
                    OnClick = btnAlterarRegraClick
                  end
                  object chckPRD_CESTA_BASICA: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 270
                    Top = 18
                    Margins.Top = 10
                    Anchors = [akTop, akRight]
                    AutoSize = False
                    Caption = 'Comp'#245'em Cesta B'#225'sica'
                    DataBinding.DataField = 'PRD_CESTA_BASICA'
                    DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                    ParentFont = False
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 0
                    Transparent = True
                    Height = 25
                    Width = 138
                  end
                  object dbedtPRDT_REGRA_TRIBUTARIA: TJvDBComboEdit
                    Left = 5
                    Top = 21
                    Width = 63
                    Height = 21
                    DataField = 'PRDT_REGRA_TRIBUTARIA'
                    DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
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
                  object edtClassTrib: TcxTextEdit
                    Left = 173
                    Top = 21
                    Anchors = [akTop, akRight]
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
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
                    TabOrder = 2
                    Width = 90
                  end
                  object chckPRD_REFEICAO: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 418
                    Top = 18
                    Margins.Top = 10
                    Anchors = [akTop, akRight]
                    AutoSize = False
                    Caption = 'Refei'#231#227'o'
                    DataBinding.DataField = 'PRD_REFEICAO'
                    DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                    ParentFont = False
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 3
                    Transparent = True
                    Height = 25
                    Width = 82
                  end
                end
                object grp4: TGroupBox
                  AlignWithMargins = True
                  Left = 4
                  Top = 179
                  Width = 978
                  Height = 163
                  Align = alBottom
                  Caption = 'Imposto Seletivo'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 1
                  object edtDescricaoClassTrib: TcxMemo
                    AlignWithMargins = True
                    Left = 5
                    Top = 59
                    Align = alClient
                    Properties.ReadOnly = True
                    Properties.ScrollBars = ssVertical
                    TabOrder = 1
                    Height = 99
                    Width = 968
                  end
                  object pnl23: TPanel
                    Left = 2
                    Top = 15
                    Width = 974
                    Height = 41
                    Align = alTop
                    BevelOuter = bvNone
                    Caption = 'pnlCST'
                    ShowCaption = False
                    TabOrder = 0
                    DesignSize = (
                      974
                      41)
                    object lbl97: TLabel
                      Left = 8
                      Top = 2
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
                    object lbl98: TLabel
                      Left = 108
                      Top = 2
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
                    object lbl99: TLabel
                      Left = 670
                      Top = 1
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
                      ExplicitLeft = 623
                    end
                    object lbl100: TLabel
                      Left = 723
                      Top = 0
                      Width = 32
                      Height = 13
                      Caption = 'IS (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object lbl101: TLabel
                      Left = 823
                      Top = 0
                      Width = 79
                      Height = 13
                      Caption = 'IS por Unid. (%)'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object dbedtRTB_CST_CBS_IBS: TJvDBComboEdit
                      Left = 8
                      Top = 18
                      Width = 94
                      Height = 21
                      DataField = 'RTB_CST_CBS_IBS'
                      Enabled = False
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
                      TabOrder = 0
                    end
                    object cbbRTB_CST_CBS_IBS: TcxDBLookupComboBox
                      Left = 108
                      Top = 18
                      Anchors = [akLeft, akTop, akRight]
                      DataBinding.DataField = 'RTB_CST_CBS_IBS'
                      Enabled = False
                      ParentFont = False
                      Properties.CharCase = ecUpperCase
                      Properties.KeyFieldNames = 'CST_CODIGO'
                      Properties.ListColumns = <
                        item
                          FieldName = 'CST_DESCRICAO'
                        end>
                      Properties.ListOptions.ShowHeader = False
                      Style.Font.Charset = DEFAULT_CHARSET
                      Style.Font.Color = clWindowText
                      Style.Font.Height = -11
                      Style.Font.Name = 'Tahoma'
                      Style.Font.Style = [fsBold]
                      Style.HotTrack = False
                      Style.IsFontAssigned = True
                      TabOrder = 1
                      Width = 556
                    end
                    object dbedtRTB_CLASS_TRIB: TJvDBComboEdit
                      Left = 670
                      Top = 17
                      Width = 94
                      Height = 21
                      DataField = 'RTB_CLASS_TRIB'
                      Enabled = False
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
                      TabOrder = 2
                    end
                    object dbedtRTB_IBS_MUN_ALIQ: TJvDBCalcEdit
                      Left = 723
                      Top = 17
                      Width = 94
                      Height = 21
                      DisplayFormat = ',0.00'
                      Enabled = False
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 3
                      DecimalPlacesAlwaysShown = True
                      DataField = 'RTB_IBS_MUN_ALIQ'
                    end
                    object dbedtRTB_IBS_MUN_RED: TJvDBCalcEdit
                      Left = 823
                      Top = 17
                      Width = 94
                      Height = 21
                      DisplayFormat = ',0.00'
                      Enabled = False
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      TabOrder = 4
                      DecimalPlacesAlwaysShown = True
                      DataField = 'RTB_IBS_MUN_RED'
                    end
                  end
                end
                object mmoDescricaoRegraTRib: TcxMemo
                  AlignWithMargins = True
                  Left = 4
                  Top = 51
                  Align = alClient
                  ParentFont = False
                  Properties.ReadOnly = True
                  Properties.ScrollBars = ssVertical
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  TabOrder = 2
                  Height = 122
                  Width = 978
                end
              end
            end
            object tsLog: TcxTabSheet
              Caption = 'Log'
              ImageIndex = 1
              object grp5: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 462
                Height = 340
                Align = alLeft
                Caption = '| Envio |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentBackground = False
                ParentFont = False
                TabOrder = 0
                object mmo1: TMemo
                  AlignWithMargins = True
                  Left = 5
                  Top = 18
                  Width = 452
                  Height = 317
                  Cursor = crHandPoint
                  Align = alClient
                  Lines.Strings = (
                    '')
                  ScrollBars = ssVertical
                  TabOrder = 0
                end
                object mmo2: TMemo
                  AlignWithMargins = True
                  Left = 5
                  Top = 18
                  Width = 452
                  Height = 317
                  Cursor = crHandPoint
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Lines.Strings = (
                    '')
                  ParentFont = False
                  ScrollBars = ssVertical
                  TabOrder = 1
                end
              end
              object grp6: TGroupBox
                AlignWithMargins = True
                Left = 471
                Top = 3
                Width = 512
                Height = 340
                Align = alClient
                Caption = '| Retorno |'
                TabOrder = 1
                object mmo3: TMemo
                  AlignWithMargins = True
                  Left = 5
                  Top = 18
                  Width = 502
                  Height = 317
                  Cursor = crHandPoint
                  Align = alClient
                  Lines.Strings = (
                    '')
                  ScrollBars = ssVertical
                  TabOrder = 0
                end
              end
            end
          end
          object pnl26: TPanel
            Left = 5
            Top = 5
            Width = 986
            Height = 47
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvNone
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
            TabOrder = 2
            object lbl102: TLabel
              Left = 10
              Top = 3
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
            object lbl103: TLabel
              Left = 137
              Top = 3
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              FocusControl = dbedtPRD_DESCRICAO2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPRD_ID2: TcxDBTextEdit
              Left = 10
              Top = 19
              DataBinding.DataField = 'PRD_ID'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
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
              Width = 121
            end
            object dbedtPRD_DESCRICAO2: TcxDBTextEdit
              Left = 137
              Top = 19
              DataBinding.DataField = 'PRD_DESCRICAO'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
              Enabled = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 815
            end
          end
        end
      end
      object tsServico: TcxTabSheet
        Caption = 'Servi'#231'o'
        ImageIndex = 14
        object pnlServico: TPanel
          Left = 0
          Top = 0
          Width = 996
          Height = 603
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
          object Panel25: TPanel
            Left = 2
            Top = 145
            Width = 992
            Height = 77
            Align = alTop
            BevelOuter = bvNone
            Caption = 'pnlTop'
            ShowCaption = False
            TabOrder = 1
            object grpISS: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 0
              Width = 99
              Height = 74
              Margins.Top = 0
              Margins.Right = 0
              Align = alLeft
              Caption = '| ISS (%) |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object dbedtPRDS_ALIQ_ISS: TJvDBCalcEdit
                Left = 10
                Top = 22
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
                DataField = 'PRDS_ALIQ_ISS'
                DataSource = DMProduto.dsTB_PRODUTO_SERVICO
              end
              object dbchkPRDS_ISS_RETIDO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 9
                Top = 46
                Caption = 'Retido'
                DataBinding.DataField = 'PRDS_ISS_RETIDO'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO_SERVICO
                ParentFont = False
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 1
              end
            end
            object grpPISServ: TGroupBox
              AlignWithMargins = True
              Left = 105
              Top = 0
              Width = 99
              Height = 74
              Margins.Top = 0
              Margins.Right = 0
              Align = alLeft
              Caption = '| PIS (%) |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object dbedtPRDS_ALIQ_PIS: TJvDBCalcEdit
                Left = 10
                Top = 22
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
                DataField = 'PRDS_ALIQ_PIS'
                DataSource = DMProduto.dsTB_PRODUTO_SERVICO
              end
              object dbchkPRDS_PIS_RETIDO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 10
                Top = 46
                Caption = 'Retido'
                DataBinding.DataField = 'PRDS_PIS_RETIDO'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO_SERVICO
                ParentFont = False
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 1
              end
            end
            object grpCOFINSServ: TGroupBox
              AlignWithMargins = True
              Left = 207
              Top = 0
              Width = 99
              Height = 74
              Margins.Top = 0
              Margins.Right = 0
              Align = alLeft
              Caption = '| COFINS (%) |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object dbedtPRDS_ALIQ_COFINS: TJvDBCalcEdit
                Left = 10
                Top = 22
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
                DataField = 'PRDS_ALIQ_COFINS'
                DataSource = DMProduto.dsTB_PRODUTO_SERVICO
              end
              object dbchkPRDS_COFINS_RETIDO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 10
                Top = 46
                Caption = 'Retido'
                DataBinding.DataField = 'PRDS_COFINS_RETIDO'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO_SERVICO
                ParentFont = False
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 1
              end
            end
            object grpCSLL: TGroupBox
              AlignWithMargins = True
              Left = 309
              Top = 0
              Width = 99
              Height = 74
              Margins.Top = 0
              Margins.Right = 0
              Align = alLeft
              Caption = '| CSLL (%) |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              object dbedtPRDS_ALIQ_CSLL: TJvDBCalcEdit
                Left = 10
                Top = 22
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
                DataField = 'PRDS_ALIQ_CSLL'
                DataSource = DMProduto.dsTB_PRODUTO_SERVICO
              end
              object dbchkPRDS_CSLL_RETIDO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 11
                Top = 46
                Caption = 'Retido'
                DataBinding.DataField = 'PRDS_CSLL_RETIDO'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO_SERVICO
                ParentFont = False
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 1
              end
            end
            object grpINSS: TGroupBox
              AlignWithMargins = True
              Left = 513
              Top = 0
              Width = 99
              Height = 74
              Margins.Top = 0
              Margins.Right = 0
              Align = alLeft
              Caption = '| INSS (%) |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 5
              object dbedtPRDS_ALIQ_INSS: TJvDBCalcEdit
                Left = 10
                Top = 22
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
                DataField = 'PRDS_ALIQ_INSS'
                DataSource = DMProduto.dsTB_PRODUTO_SERVICO
              end
              object dbchkPRDS_INSS_RETIDO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 10
                Top = 46
                Caption = 'Retido'
                DataBinding.DataField = 'PRDS_INSS_RETIDO'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO_SERVICO
                ParentFont = False
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 1
              end
            end
            object grpIR: TGroupBox
              AlignWithMargins = True
              Left = 411
              Top = 0
              Width = 99
              Height = 74
              Margins.Top = 0
              Margins.Right = 0
              Align = alLeft
              Caption = '| IR (%) |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 4
              object dbedtPRDS_ALIQ_IR: TJvDBCalcEdit
                Left = 10
                Top = 22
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
                DataField = 'PRDS_ALIQ_IR'
                DataSource = DMProduto.dsTB_PRODUTO_SERVICO
              end
              object dbchkPRDS_IR_RETIDO: TcxDBCheckBox
                AlignWithMargins = True
                Left = 10
                Top = 46
                Caption = 'Retido'
                DataBinding.DataField = 'PRDS_IR_RETIDO'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO_SERVICO
                ParentFont = False
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 1
              end
            end
            object dbchkPRDS_INCENTIVADOR_CULTURAL: TcxDBCheckBox
              AlignWithMargins = True
              Left = 761
              Top = 22
              AutoSize = False
              Caption = 'Incentivador Cultural'
              DataBinding.DataField = 'PRDS_INCENTIVADOR_CULTURAL'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO_SERVICO
              ParentFont = False
              Properties.ImmediatePost = True
              Properties.MultiLine = True
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 6
              Height = 30
              Width = 138
            end
            object GroupBox3: TGroupBox
              AlignWithMargins = True
              Left = 615
              Top = 0
              Width = 99
              Height = 74
              Margins.Top = 0
              Margins.Right = 0
              Align = alLeft
              Caption = '| Dedu'#231#227'o (%) |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 7
              object dbedtPRDS_ALIQ_DEDUCAO: TJvDBCalcEdit
                Left = 10
                Top = 22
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
                DataField = 'PRDS_ALIQ_DEDUCAO'
                DataSource = DMProduto.dsTB_PRODUTO_SERVICO
              end
            end
          end
          object pnlTopServico: TPanel
            Left = 2
            Top = 2
            Width = 992
            Height = 143
            Align = alTop
            BevelOuter = bvNone
            Caption = 'pnlTop'
            ShowCaption = False
            TabOrder = 0
            DesignSize = (
              992
              143)
            object btnAlterarLC116: TSpeedButton
              Left = 165
              Top = 20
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
              ExplicitLeft = 130
            end
            object btnIncluirLC116: TSpeedButton
              Left = 139
              Top = 21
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
              ExplicitLeft = 104
            end
            object Label8: TLabel
              Left = 577
              Top = 48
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
            object Label10: TLabel
              Left = 773
              Top = 47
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
            object Label19: TLabel
              Left = 10
              Top = 5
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
            object btnAlterarNBS: TSpeedButton
              Left = 165
              Top = 64
              Width = 66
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
              ExplicitLeft = 130
            end
            object btnIncluirNBS: TSpeedButton
              Left = 139
              Top = 63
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
              ExplicitLeft = 104
            end
            object Label22: TLabel
              Left = 10
              Top = 47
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
            object Label23: TLabel
              Left = 577
              Top = 6
              Width = 79
              Height = 13
              Caption = 'C'#243'digo Municipal'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label74: TLabel
              Left = 773
              Top = 5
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
            object Label75: TLabel
              Left = 675
              Top = 6
              Width = 27
              Height = 13
              Caption = 'CNAE'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label116: TLabel
              Left = 10
              Top = 89
              Width = 215
              Height = 13
              Caption = 'CST PIS COFINS - C'#243'digo Situa'#231#227'o Tribut'#225'ria'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label127: TLabel
              Left = 577
              Top = 90
              Width = 126
              Height = 13
              Caption = 'C'#243'digo Situa'#231#227'o Tribut'#225'ria'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPRDS_COD_NACIONAL: TJvDBComboEdit
              Left = 11
              Top = 21
              Width = 93
              Height = 21
              DataField = 'PRDS_COD_NACIONAL'
              DataSource = DMProduto.dsTB_PRODUTO_SERVICO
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
              TabOrder = 0
              OnButtonClick = dbedtPRDS_COD_NACIONALButtonClick
            end
            object dbcbbPRDS_EXIGENCIA_ISS: TJvDBComboBox
              Left = 577
              Top = 63
              Width = 190
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PRDS_EXIGENCIA_ISS'
              DataSource = DMProduto.dsTB_PRODUTO_SERVICO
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
              TabOrder = 7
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
            object dbedtPRDS_NR_PROCESSO: TcxDBTextEdit
              Left = 773
              Top = 63
              DataBinding.DataField = 'PRDS_NR_PROCESSO'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO_SERVICO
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
              TabOrder = 8
              Width = 126
            end
            object edtDescLC116: TcxTextEdit
              Left = 109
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
              Style.Font.Style = []
              Style.TextStyle = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBlack
              StyleDisabled.TextStyle = []
              TabOrder = 1
              Height = 21
              Width = 462
            end
            object dbedtPRDS_NBS: TJvDBComboEdit
              Left = 11
              Top = 63
              Width = 93
              Height = 21
              DataField = 'PRDS_NBS'
              DataSource = DMProduto.dsTB_PRODUTO_SERVICO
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
              TabOrder = 5
            end
            object edtDescNBS: TcxTextEdit
              Left = 109
              Top = 63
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
              TabOrder = 6
              Height = 21
              Width = 462
            end
            object dbedtPRDS_COD_MUNICIPAL: TcxDBTextEdit
              Left = 577
              Top = 21
              DataBinding.DataField = 'PRDS_COD_MUNICIPAL'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO_SERVICO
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
              Width = 92
            end
            object dbcbbPRDS_RESP_RETENCAO: TJvDBComboBox
              Left = 773
              Top = 21
              Width = 126
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PRDS_RESP_RETENCAO'
              DataSource = DMProduto.dsTB_PRODUTO_SERVICO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'TOMADOR'
                'PRESTADOR')
              ParentFont = False
              TabOrder = 4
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
            object dbedtPRDS_CNAE: TcxDBTextEdit
              Left = 675
              Top = 21
              DataBinding.DataField = 'PRDS_CNAE'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO_SERVICO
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
              Width = 92
            end
            object dbcbbPRDS_CST_PIS_COFINS: TJvDBComboBox
              Left = 10
              Top = 105
              Width = 561
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'PRDS_CST_PIS_COFINS'
              DataSource = DMProduto.dsTB_PRODUTO_SERVICO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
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
              TabOrder = 9
              Values.Strings = (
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
            object dbcbbPRDS_COD_SIT_TRIB: TJvDBComboBox
              Left = 577
              Top = 105
              Width = 322
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PRDS_COD_SIT_TRIB'
              DataSource = DMProduto.dsTB_PRODUTO_SERVICO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'NORMAL'
                'RETIDA'
                'SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                'ISENTA')
              ParentFont = False
              TabOrder = 10
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'N'
                'R'
                'S'
                'I')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
          object pnlMarcador: TPanel
            Left = 2
            Top = 222
            Width = 992
            Height = 67
            Align = alTop
            TabOrder = 2
            object GroupBox2: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 1
              Width = 404
              Height = 62
              Margins.Top = 0
              Margins.Right = 0
              Align = alLeft
              Caption = '| Marcador para C'#225'lculo da Quantidade  |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbltIPO: TLabel
                Left = 15
                Top = 16
                Width = 83
                Height = 13
                Caption = 'Tipo de Marcador'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object cbbPRDS_TIPO_MARCADOR: TJvDBComboBox
                Left = 16
                Top = 35
                Width = 162
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'PRDS_TIPO_MARCADOR'
                DataSource = DMProduto.dsTB_PRODUTO_SERVICO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'NENHUM'
                  'DATA'
                  'N'#218'MERO'
                  'HORA'
                  'DATA/MULTIPLICADOR')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  '0'
                  'D'
                  'N'
                  'H'
                  'M')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbchkBoxCalcula_Automatico_Marcador: TcxDBCheckBox
                AlignWithMargins = True
                Left = 203
                Top = 20
                Caption = 'Calcula Autom'#225'tico ao Faturar'
                DataBinding.DataField = 'PRDS_CALCULA_AUT_MARCADOR'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO_SERVICO
                ParentFont = False
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TransparentBorder = False
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 1
              end
              object cxDBCheckBox3: TcxDBCheckBox
                AlignWithMargins = True
                Left = 203
                Top = 42
                Caption = 'Obrigar C'#243'digo Marcador'
                DataBinding.DataField = 'PRDS_OBRIGA_CODIGO_MARCADOR'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO_SERVICO
                ParentFont = False
                Properties.ImmediatePost = True
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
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
          end
          object grpReformaServico: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 292
            Width = 986
            Height = 306
            Align = alClient
            Caption = ' Reforma Tribut'#225'ria'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            object Panel39: TPanel
              Left = 2
              Top = 62
              Width = 982
              Height = 47
              Align = alTop
              BevelOuter = bvNone
              Caption = 'pnl1'
              ShowCaption = False
              TabOrder = 0
              DesignSize = (
                982
                47)
              object Label179: TLabel
                Left = 145
                Top = 5
                Width = 48
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'cClassTrib'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ExplicitLeft = 136
              end
              object Label186: TLabel
                Left = 5
                Top = 5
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
              object SpeedButton5: TSpeedButton
                Left = 79
                Top = 21
                Width = 25
                Height = 21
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
                OnClick = SpeedButton5Click
              end
              object SpeedButton6: TSpeedButton
                Left = 105
                Top = 21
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
                OnClick = SpeedButton6Click
              end
              object Label189: TLabel
                Left = 263
                Top = 5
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
                Left = 338
                Top = 5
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
              object dbedtPRDT_REGRA_TRIBUTARIA_SERV: TJvDBComboEdit
                Left = 5
                Top = 21
                Width = 73
                Height = 21
                DataField = 'PRDT_REGRA_TRIBUTARIA'
                DataSource = DMProduto.dsTB_PRODUTO_TRIBUTO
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
              end
              object edtClassTribServ: TcxTextEdit
                Left = 145
                Top = 21
                Anchors = [akTop, akRight]
                ParentFont = False
                Properties.Alignment.Horz = taCenter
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
                Width = 124
              end
              object edtCSTDescricaoServ: TcxTextEdit
                Left = 338
                Top = 21
                AutoSize = False
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 2
                Height = 21
                Width = 627
              end
              object edtCSTRegraServ: TcxTextEdit
                Left = 272
                Top = 21
                Anchors = [akTop, akRight]
                ParentFont = False
                Properties.Alignment.Horz = taCenter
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
                TabOrder = 3
                Width = 69
              end
            end
            object mmoDescricaoRegraServ: TcxMemo
              AlignWithMargins = True
              Left = 5
              Top = 112
              Align = alClient
              ParentFont = False
              Properties.ReadOnly = True
              Properties.ScrollBars = ssVertical
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 1
              Height = 189
              Width = 976
            end
            object Panel40: TPanel
              Left = 2
              Top = 15
              Width = 982
              Height = 47
              Align = alTop
              BevelOuter = bvNone
              Caption = 'pnl1'
              ShowCaption = False
              TabOrder = 2
              DesignSize = (
                982
                47)
              object Label187: TLabel
                Left = 179
                Top = 5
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
                ExplicitLeft = 136
              end
              object Label188: TLabel
                Left = 5
                Top = 5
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
                Left = 79
                Top = 21
                Width = 25
                Height = 21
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
                OnClick = btnIncluirIndOpClick
              end
              object btnAlterarIndOp: TSpeedButton
                Left = 105
                Top = 21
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
                OnClick = btnAlterarIndOpClick
              end
              object dbedtPRDS_IND_OPERACAO: TJvDBComboEdit
                Left = 5
                Top = 21
                Width = 73
                Height = 21
                DataField = 'PRDS_IND_OPERACAO'
                DataSource = DMProduto.dsTB_PRODUTO_SERVICO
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
              end
              object edtIndOpDescricao: TcxTextEdit
                Left = 145
                Top = 21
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
                Width = 829
              end
            end
          end
        end
      end
      object tsBalanca: TcxTabSheet
        Caption = 'Balan'#231'a'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 10
        ParentFont = False
        object pnlBalanca: TPanel
          Left = 0
          Top = 0
          Width = 996
          Height = 603
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlBalanca'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          ExplicitLeft = -3
          ExplicitTop = -2
          object pnlInformacoesNutriionais: TPanel
            Left = 2
            Top = 49
            Width = 992
            Height = 552
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Informa'#231#227'o Nutricional'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -20
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            VerticalAlignment = taAlignTop
            object Label11: TLabel
              Left = 12
              Top = 30
              Width = 92
              Height = 13
              Caption = 'Quantidade Por'#231#227'o'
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
              Left = 119
              Top = 30
              Width = 75
              Height = 13
              Caption = 'Unidade Por'#231#227'o'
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
              Left = 220
              Top = 30
              Width = 59
              Height = 13
              Caption = 'Parte inteira'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label14: TLabel
              Left = 303
              Top = 30
              Width = 65
              Height = 13
              Caption = 'Parte Decimal'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label15: TLabel
              Left = 380
              Top = 30
              Width = 73
              Height = 13
              Caption = 'Medida Caseira'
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
              Left = 504
              Top = 30
              Width = 99
              Height = 13
              Caption = 'Descri'#231#227'o Nutricional'
              Color = clBtnFace
              FocusControl = dbedtPRDN_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtPRDN_PORCAO_QTDE: TJvDBCalcEdit
              Left = 12
              Top = 46
              Width = 100
              Height = 21
              Flat = False
              ParentFlat = False
              DecimalPlaces = 0
              DisplayFormat = '0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              DecimalPlacesAlwaysShown = True
              DataField = 'PRDN_PORCAO_QTDE'
              DataSource = DMProduto.dsTB_PRODUTO_NUTRICIONAL
            end
            object Panel6: TPanel
              Left = 2
              Top = 103
              Width = 988
              Height = 447
              Align = alBottom
              BevelOuter = bvNone
              Caption = 'Quantidade por Por'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = []
              Padding.Top = 20
              ParentFont = False
              TabOrder = 6
              VerticalAlignment = taAlignTop
              object pnlQtdePorcao: TPanel
                Left = 457
                Top = 20
                Width = 531
                Height = 427
                Margins.Left = 0
                Margins.Right = 0
                Align = alClient
                BevelOuter = bvNone
                Caption = 'pnl2'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object Panel8: TPanel
                  AlignWithMargins = True
                  Left = 0
                  Top = 3
                  Width = 528
                  Height = 36
                  Margins.Left = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Valor Energ'#233'tico (Kcal = Kj)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 0
                  object dbedtPRDN_VALOR_ENERGETICO: TJvDBCalcEdit
                    Left = 147
                    Top = 6
                    Width = 126
                    Height = 24
                    Flat = False
                    ParentFlat = False
                    DecimalPlaces = 0
                    DisplayFormat = '0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DecimalPlacesAlwaysShown = True
                    DataField = 'PRDN_VALOR_ENERGETICO'
                    DataSource = DMProduto.dsTB_PRODUTO_NUTRICIONAL
                  end
                end
                object Panel9: TPanel
                  AlignWithMargins = True
                  Left = 0
                  Top = 45
                  Width = 528
                  Height = 36
                  Margins.Left = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Carboidratos (g)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 1
                  object dbedtPRDN_CARBOIDRATO: TJvDBCalcEdit
                    Left = 147
                    Top = 6
                    Width = 126
                    Height = 24
                    Flat = False
                    ParentFlat = False
                    DecimalPlaces = 1
                    DisplayFormat = ',0.0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DecimalPlacesAlwaysShown = True
                    DataField = 'PRDN_CARBOIDRATO'
                    DataSource = DMProduto.dsTB_PRODUTO_NUTRICIONAL
                  end
                end
                object Panel10: TPanel
                  AlignWithMargins = True
                  Left = 0
                  Top = 87
                  Width = 528
                  Height = 36
                  Margins.Left = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Prote'#237'nas (g)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 2
                  object dbedtPRDN_PROTEINA: TJvDBCalcEdit
                    Left = 147
                    Top = 6
                    Width = 126
                    Height = 24
                    Flat = False
                    ParentFlat = False
                    DecimalPlaces = 1
                    DisplayFormat = ',0.0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DecimalPlacesAlwaysShown = True
                    DataField = 'PRDN_PROTEINA'
                    DataSource = DMProduto.dsTB_PRODUTO_NUTRICIONAL
                  end
                end
                object Panel11: TPanel
                  AlignWithMargins = True
                  Left = 0
                  Top = 129
                  Width = 528
                  Height = 36
                  Margins.Left = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Gorduras Totais (g)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 3
                  object dbedtPRDN_GORDURA_TOTAL: TJvDBCalcEdit
                    Left = 147
                    Top = 6
                    Width = 126
                    Height = 24
                    Flat = False
                    ParentFlat = False
                    DecimalPlaces = 1
                    DisplayFormat = ',0.0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DecimalPlacesAlwaysShown = True
                    DataField = 'PRDN_GORDURA_TOTAL'
                    DataSource = DMProduto.dsTB_PRODUTO_NUTRICIONAL
                  end
                end
                object Panel12: TPanel
                  AlignWithMargins = True
                  Left = 0
                  Top = 171
                  Width = 528
                  Height = 36
                  Margins.Left = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Gorduras Saturadas (g)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 4
                  object dbedtPRDN_GORDURA_SATURADA: TJvDBCalcEdit
                    Left = 147
                    Top = 6
                    Width = 126
                    Height = 24
                    Flat = False
                    ParentFlat = False
                    DecimalPlaces = 1
                    DisplayFormat = ',0.0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DecimalPlacesAlwaysShown = True
                    DataField = 'PRDN_GORDURA_SATURADA'
                    DataSource = DMProduto.dsTB_PRODUTO_NUTRICIONAL
                  end
                end
                object Panel13: TPanel
                  AlignWithMargins = True
                  Left = 0
                  Top = 213
                  Width = 528
                  Height = 36
                  Margins.Left = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Gorduras Trans (g)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 5
                  object dbedtPRDN_GORDURA_TRANS: TJvDBCalcEdit
                    Left = 147
                    Top = 6
                    Width = 126
                    Height = 24
                    Flat = False
                    ParentFlat = False
                    DecimalPlaces = 1
                    DisplayFormat = ',0.0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DecimalPlacesAlwaysShown = True
                    DataField = 'PRDN_GORDURA_TRANS'
                    DataSource = DMProduto.dsTB_PRODUTO_NUTRICIONAL
                  end
                end
                object Panel14: TPanel
                  AlignWithMargins = True
                  Left = 0
                  Top = 255
                  Width = 528
                  Height = 36
                  Margins.Left = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Fibra Alimentar (g)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 6
                  object dbedtPRDN_FIBRA: TJvDBCalcEdit
                    Left = 147
                    Top = 6
                    Width = 126
                    Height = 24
                    Flat = False
                    ParentFlat = False
                    DecimalPlaces = 1
                    DisplayFormat = ',0.0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DecimalPlacesAlwaysShown = True
                    DataField = 'PRDN_FIBRA'
                    DataSource = DMProduto.dsTB_PRODUTO_NUTRICIONAL
                  end
                end
                object Panel15: TPanel
                  AlignWithMargins = True
                  Left = 0
                  Top = 297
                  Width = 528
                  Height = 36
                  Margins.Left = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'S'#243'dio (g)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 7
                  object dbedtPRDN_SODIO: TJvDBCalcEdit
                    Left = 147
                    Top = 6
                    Width = 126
                    Height = 24
                    Flat = False
                    ParentFlat = False
                    DecimalPlaces = 3
                    DisplayFormat = ',0.000'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -13
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    DecimalPlacesAlwaysShown = True
                    DataField = 'PRDN_SODIO'
                    DataSource = DMProduto.dsTB_PRODUTO_NUTRICIONAL
                  end
                end
              end
              object Panel16: TPanel
                Left = 0
                Top = 20
                Width = 457
                Height = 427
                Margins.Left = 0
                Margins.Right = 0
                Align = alLeft
                BevelOuter = bvNone
                Caption = 'pnl2'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowCaption = False
                TabOrder = 1
                object pnlCarboidratos: TPanel
                  AlignWithMargins = True
                  Left = 3
                  Top = 45
                  Width = 454
                  Height = 36
                  Margins.Right = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Carboidratos (g)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -15
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                end
                object pnlProteinas: TPanel
                  AlignWithMargins = True
                  Left = 3
                  Top = 87
                  Width = 454
                  Height = 36
                  Margins.Right = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Prote'#237'nas (g)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -15
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                end
                object pnlValorEnergetico: TPanel
                  AlignWithMargins = True
                  Left = 3
                  Top = 3
                  Width = 454
                  Height = 36
                  Margins.Right = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Valor Energ'#233'tico (Kcal = Kj)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -15
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 2
                end
                object pnlGordTotais: TPanel
                  AlignWithMargins = True
                  Left = 3
                  Top = 129
                  Width = 454
                  Height = 36
                  Margins.Right = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Gorduras Totais (g)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -15
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 3
                end
                object pnlGordSaturadas: TPanel
                  AlignWithMargins = True
                  Left = 3
                  Top = 171
                  Width = 454
                  Height = 36
                  Margins.Right = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Gorduras Saturadas (g)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -15
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 4
                end
                object pnlGordTrans: TPanel
                  AlignWithMargins = True
                  Left = 3
                  Top = 213
                  Width = 454
                  Height = 36
                  Margins.Right = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Gorduras Trans (g)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -15
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 5
                end
                object pnlFibra: TPanel
                  AlignWithMargins = True
                  Left = 3
                  Top = 255
                  Width = 454
                  Height = 36
                  Margins.Right = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'Fibra Alimentar (g)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -15
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 6
                end
                object pnlSodio: TPanel
                  AlignWithMargins = True
                  Left = 3
                  Top = 297
                  Width = 454
                  Height = 36
                  Margins.Right = 0
                  Align = alTop
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'S'#243'dio (g)'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -15
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 7
                end
              end
            end
            object dbcbbPRDN_PORCAO_UN: TJvDBComboBox
              Left = 119
              Top = 46
              Width = 95
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'PRDN_PORCAO_UN'
              DataSource = DMProduto.dsTB_PRODUTO_NUTRICIONAL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'GRAMA'
                'MILILITROS'
                'UNIDADE')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '0'
                '1'
                '2')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPRDN_PART_INT: TJvDBCalcEdit
              Left = 220
              Top = 46
              Width = 77
              Height = 21
              Flat = False
              ParentFlat = False
              DecimalPlaces = 0
              DisplayFormat = '0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              DecimalPlacesAlwaysShown = True
              DataField = 'PRDN_PART_INT'
              DataSource = DMProduto.dsTB_PRODUTO_NUTRICIONAL
            end
            object dbcbbPRDN_PART_DECIMAL: TJvDBComboBox
              Left = 303
              Top = 46
              Width = 71
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'PRDN_PART_DECIMAL'
              DataSource = DMProduto.dsTB_PRODUTO_NUTRICIONAL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                '0'
                '1/4'
                '1/3'
                '1/2'
                '2/3')
              ParentFont = False
              TabOrder = 3
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '0'
                '1'
                '2'
                '3'
                '4'
                '5')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbPRDN_MED_CASERIA: TJvDBComboBox
              Left = 380
              Top = 46
              Width = 118
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'PRDN_MED_CASERIA'
              DataSource = DMProduto.dsTB_PRODUTO_NUTRICIONAL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'COLHER SOPA'
                'COLHER CAF'#201
                'COLHER CH'#193
                'X'#205'CARA'
                'DE X'#205'CARA'
                'UNIDADE'
                'PACOTE '
                'FATIA'
                'FATIA FINA'
                'PEDACO'
                'FOLHA '
                'PAO'
                'BISCOITO'
                'BISNAGUINHA'
                'DISCO'
                'COPO '
                'PORCAO'
                'TABLETE'
                'SACHE'
                'ALMODEGA'
                'BIFE'
                'FIL'#201
                'CONCHA'
                'BALA'
                'PRATO FUNDO'
                'PITADA'
                'LATA')
              ParentFont = False
              TabOrder = 4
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
                '14'
                '15'
                '16'
                '17'
                '18'
                '19'
                '20'
                '21'
                '22'
                '23'
                '24'
                '25'
                '26')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPRDN_DESCRICAO: TcxDBTextEdit
              Left = 504
              Top = 46
              DataBinding.DataField = 'PRDN_DESCRICAO'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO_NUTRICIONAL
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 5
              Width = 400
            end
          end
          object Panel17: TPanel
            Left = 2
            Top = 2
            Width = 992
            Height = 47
            Align = alTop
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
            ShowCaption = False
            TabOrder = 1
            object Label16: TLabel
              Left = 10
              Top = 3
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
            object Label17: TLabel
              Left = 113
              Top = 3
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              FocusControl = cxDBTextEdit3
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label18: TLabel
              Left = 526
              Top = 3
              Width = 25
              Height = 13
              Caption = 'Tecla'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label21: TLabel
              Left = 609
              Top = 3
              Width = 40
              Height = 13
              Caption = 'Validade'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label25: TLabel
              Left = 692
              Top = 3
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
            object Label27: TLabel
              Left = 417
              Top = 3
              Width = 73
              Height = 13
              Caption = 'C'#243'digo Balan'#231'a'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl13: TLabel
              Left = 785
              Top = 5
              Width = 55
              Height = 13
              Caption = 'Congelador'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label84: TLabel
              Left = 846
              Top = 5
              Width = 45
              Height = 13
              Caption = 'Geladeira'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object cxDBTextEdit2: TcxDBTextEdit
              Left = 10
              Top = 19
              DataBinding.DataField = 'PRD_ID'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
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
              Width = 97
            end
            object cxDBTextEdit3: TcxDBTextEdit
              Left = 113
              Top = 19
              DataBinding.DataField = 'PRD_DESCRICAO'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
              Enabled = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 299
            end
            object dbedtPRD_BALANCA_TECLA: TJvDBCalcEdit
              Left = 524
              Top = 19
              Width = 77
              Height = 21
              Flat = False
              ParentFlat = False
              DecimalPlaces = 0
              DisplayFormat = '0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 3
              DecimalPlacesAlwaysShown = True
              DataField = 'PRD_BALANCA_TECLA'
              DataSource = DMProduto.dsTB_PRODUTO
            end
            object dbedtPRD_BALANCA_VALIDADE: TJvDBCalcEdit
              Left = 607
              Top = 19
              Width = 77
              Height = 21
              Flat = False
              ParentFlat = False
              DecimalPlaces = 0
              DisplayFormat = '0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 4
              DecimalPlacesAlwaysShown = True
              DataField = 'PRD_BALANCA_VALIDADE'
              DataSource = DMProduto.dsTB_PRODUTO
            end
            object dbcbbPRD_BALANCA_TIPO: TJvDBComboBox
              Left = 690
              Top = 19
              Width = 87
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'PRD_BALANCA_TIPO'
              DataSource = DMProduto.dsTB_PRODUTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'PESO'
                'UNIDADE'
                'EAN')
              ParentFont = False
              TabOrder = 5
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '0'
                '1'
                '2')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPRD_BALANCA_CODIGO1: TJvDBCalcEdit
              Left = 418
              Top = 19
              Width = 100
              Height = 21
              Flat = False
              ParentFlat = False
              Color = 14862079
              DecimalPlaces = 0
              DisplayFormat = '0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowButton = False
              TabOrder = 2
              DecimalPlacesAlwaysShown = True
              OnEnter = dbedtPRD_BALANCA_CODIGO1Enter
              OnExit = dbedtPRD_BALANCA_CODIGO1Exit
              DataField = 'PRD_BALANCA_CODIGO'
              DataSource = DMProduto.dsTB_PRODUTO
            end
            object dbedtPRD_CONGELADOR: TJvDBCalcEdit
              Left = 783
              Top = 20
              Width = 55
              Height = 21
              Flat = False
              ParentFlat = False
              DecimalPlaces = 0
              DisplayFormat = '0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 6
              DecimalPlacesAlwaysShown = True
              DataField = 'PRD_CONGELADOR'
              DataSource = DMProduto.dsTB_PRODUTO
            end
            object dbedtPRD_GELADEIRA: TJvDBCalcEdit
              Left = 844
              Top = 20
              Width = 55
              Height = 21
              Flat = False
              ParentFlat = False
              DecimalPlaces = 0
              DisplayFormat = '0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 7
              DecimalPlacesAlwaysShown = True
              DataField = 'PRD_GELADEIRA'
              DataSource = DMProduto.dsTB_PRODUTO
            end
          end
        end
      end
      object tsComposicao: TcxTabSheet
        Caption = 'Composi'#231#227'o'
        ImageIndex = 9
        object pnl6: TPanel
          Left = 0
          Top = 0
          Width = 996
          Height = 603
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
          object pnl14: TPanel
            Left = 2
            Top = 555
            Width = 992
            Height = 46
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
            DesignSize = (
              992
              46)
            object btnIncluirComposicao: TBitBtn
              Left = 123
              Top = 8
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
              Spacing = 2
              TabOrder = 1
              OnClick = btnIncluirComposicaoClick
            end
            object btnAlterarComposicao: TBitBtn
              Left = 236
              Top = 8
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
              OnClick = btnAlterarComposicaoClick
            end
            object btnExcluirComposicao: TBitBtn
              Left = 349
              Top = 8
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
              OnClick = btnExcluirComposicaoClick
            end
            object btnVisualizarComposicao: TBitBtn
              Left = 10
              Top = 8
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
              OnClick = btnVisualizarComposicaoClick
            end
            object btnOpcoes: TcxButton
              Left = 462
              Top = 8
              Width = 122
              Height = 30
              Caption = 'Op'#231#245'es [F6]'
              DropDownMenu = pmOpcoes
              Kind = cxbkOfficeDropDown
              OptionsImage.Glyph.SourceDPI = 96
              OptionsImage.Glyph.Data = {
                89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                6100000017744558745469746C65004C6567656E643B43686172743B4C697374
                B02F90D4000001DA49444154785E8592316B544110C77FABE799C2426C3C34C4
                B3B1B0140421A0C6809F414410915824C561A1162AB132A08290CAA4318A04AD
                45B08AB6FA010296293CBCF35492E8DDBBDCCE8E30BB8F5B8EA0FFE2CD9BFFBE
                B7FB9B99754BAB9FD69C73538C48957F4A42F8387BE5CC7405DCD4CCA5D3EC26
                B5C7EE2B4BAB9FCF03AE1242006063A141F04AB1B9456D7E19147043148D0900
                070F540941B10D54D57077BA9EB1DA3845B363B9036ECFBFA15EAF2512B53877
                ED9CC574B0AB8844C6ADD64F7E7DED205E80B8E9E2C26546D52BBCAD4924C04A
                5094E38F5F80535097F0357EEC924D2E452412EC91100CF9C1FB36F7DFB568BC
                DE40138102E4D18C18C58748603B29F4FA03C60FEDA3D5DEA1D4CDBBAFA8D78F
                A0243294C6CC742A41CA1E0414F8D1D9A6DD142C4F1378F6E42A99CCEC5A0F14
                EFA524103396AF9F20160C257FB7EFCDD3E14C7138CB7CD903EF2341EFE559B6
                5726F9FEF4547E1BB39F4D966BD0342D5C2280E2B767FFE1097ACD2F28CE28E6
                EE3CA77EEC2830BC4CB7662F2682548217B512363B7F906FEBD683927865F106
                6AD8510AD683A020A289C04782930FD7716AC05909310B993756DD6BBE944DEC
                15C5DABD476F2F6445A3D989B9A1942F8E81EF7F00C40155A0323A2FFE2F0F0C
                FE02B32438F6456A29650000000049454E44AE426082}
              TabOrder = 4
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object pnl15: TPanel
            Left = 2
            Top = 2
            Width = 992
            Height = 47
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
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
            ExplicitTop = -4
            object lbl52: TLabel
              Left = 10
              Top = 3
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
            object lbl53: TLabel
              Left = 137
              Top = 3
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              FocusControl = dbedtPRD_DESCRICAO5
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPRD_ID5: TcxDBTextEdit
              Left = 10
              Top = 19
              DataBinding.DataField = 'PRD_ID'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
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
              Width = 121
            end
            object dbedtPRD_DESCRICAO5: TcxDBTextEdit
              Left = 137
              Top = 19
              DataBinding.DataField = 'PRD_DESCRICAO'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
              Enabled = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 767
            end
          end
          object pnlTitulo: TPanel
            Left = 2
            Top = 49
            Width = 992
            Height = 41
            Align = alTop
            BevelOuter = bvNone
            Caption = 'Composi'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
          end
          object cxgrdComposicao: TcxGrid
            Left = 2
            Top = 90
            Width = 992
            Height = 465
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            ExplicitLeft = -2
            ExplicitTop = 96
            object cxgrdbtblvwComposicao: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMProduto.dsLISTA_PRODUTO_COMPOSICAO
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'PRDC_PRODUTO'
                  Column = cxgrdbclmncxgrdbtblvw5PRDC_DT_INICIO
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'VALOR_TOTAL_CUSTO'
                  Column = cxgrdbtblvwComposicaoVALOR_TOTAL_CUSTO
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  Column = gridItensDBTableViewcxgrdbtblvw5PRDC_PORCENTAGEM
                end>
              DataController.Summary.SummaryGroups = <>
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.HideSelection = True
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbclmnPRDC_ORDEM: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_ORDEM'
                Width = 44
              end
              object cxgrdbclmncxgrdbtblvw5PRDC_DT_INICIO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_DT_INICIO'
                Width = 76
              end
              object cxgrdbclmncxgrdbtblvw5PRDC_MATERIA_PRIMA: TcxGridDBColumn
                Caption = 'C'#243'digo'
                DataBinding.FieldName = 'PRDC_MATERIA_PRIMA'
                Width = 70
              end
              object cxgrdbclmncxgrdbtblvw5PRD_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_DESCRICAO'
                Width = 183
              end
              object cxgrdbclmncxgrdbtblvw5PRD_UN_VENDA: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_UN_VENDA'
                Width = 33
              end
              object cxgrdbclmncxgrdbtblvw5PRDC_QUANTIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_QUANTIDADE'
                Width = 70
              end
              object cxgrdbclmncxgrdbtblvw5PRD_PRECO_VENDA: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_PRECO_VENDA'
                Visible = False
                Width = 84
              end
              object cxgrdbtblvwComposicaoVALOR_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'VALOR_TOTAL'
                Visible = False
                Styles.Content = cxstylCor3
                Width = 98
              end
              object cxgrdbtblvwComposicaoPRD_PRECO_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_PRECO_CUSTO'
                Width = 74
              end
              object cxgrdbtblvwComposicaoVALOR_TOTAL_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'VALOR_TOTAL_CUSTO'
                Width = 82
              end
              object gridItensDBTableViewcxgrdbtblvw5PRDC_PORCENTAGEM: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PORCENTAGEM'
                Width = 84
              end
              object gridItensDBTableView1PRD_ESTOQUE: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_ESTOQUE'
                Width = 80
              end
              object gridItensDBTableView1PRD_ESTOQUE_NF: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_ESTOQUE_NF'
                Width = 80
              end
            end
            object cxgrdlvl6: TcxGridLevel
              GridView = cxgrdbtblvwComposicao
            end
          end
        end
      end
      object tsRestaurante: TcxTabSheet
        Caption = 'Restaurante'
        ImageIndex = 11
        object pnlRestaurante: TPanel
          Left = 0
          Top = 0
          Width = 996
          Height = 603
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
          object Panel22: TPanel
            Left = 2
            Top = 555
            Width = 992
            Height = 46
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
            DesignSize = (
              992
              46)
            object btnIncluirComplemento: TBitBtn
              Left = 118
              Top = 8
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
              Spacing = 2
              TabOrder = 1
              OnClick = btnIncluirComplementoClick
            end
            object btnAlterarComplemento: TBitBtn
              Left = 231
              Top = 8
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
              OnClick = btnAlterarComplementoClick
            end
            object btnExcluirComplemento: TBitBtn
              Left = 344
              Top = 8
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
              OnClick = btnExcluirComplementoClick
            end
            object btnVisualizarComplemento: TBitBtn
              Left = 5
              Top = 8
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
              OnClick = btnVisualizarComplementoClick
            end
            object btnExportar: TBitBtn
              Left = 463
              Top = 8
              Width = 112
              Height = 30
              Anchors = [akLeft, akBottom]
              Caption = 'Exportar [F6]'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                76060000424D7606000000000000360400002800000018000000180000000100
                08000000000040020000120B0000120B0000000100000000000000000000FFFF
                FF007F7EB0007B79AF00FF00FF00FBFAFB00E2D9DC00A3676B00A4676900A669
                6B00A5686A00A6696A00A5696A00A66A6B00AA6F7000AA707000AF828200FFFE
                FE00AB7572009F6B6500A36B6400B07F7600A56B5F00A7756B00AC695900AC7F
                7500AF6A5600811E00008320010083210100B5837400A77D7000BD9082008E2F
                0C00B67660008A2B0700983E19009A442000DCC2B80095380F0095391100963A
                1300963B1300963C1500963D1600973D1700A4512C00BF7D6000BC826800AF8B
                7B00B8755500CF9D8400B7928000D5B19F00CF906C00CE957500E6D5CC00EEE0
                D800FAF3EF00B0643700C4866200D1926D00D59A7700DCA17D00C5A48F00E0BB
                A500F6E9E100F3E7E000B4642F00DA9D7500DCA37E00E6C7B200FEF7F200D387
                4900D4894A00D18A4F00E6A97800E7AB7900E9B08100E7B08200E7C6AC00CBAF
                9800E1974E00FAF0E600FCF8F400E0AB6F00EBC59C00F4E3D100F8F0E700F0D0
                A900E0C2A000F4D7B500F0D5B400F2D9BB00F3DABC00E9BC7F00EAC08800EDC6
                9300EECB9E00F8E5CC00FFF4E500EEC28000F2C98C00F3CE9700F6D3A000F4DA
                B500F8E3C500EFC48000EFC58100EFC58300F0C78800F8D39600F2CE9500F4D4
                A000F3D3A000FBDCAD00F6D9AB00FEE9C700FCEACE00F4CB8200F3CA8200F4CC
                8300EEC58000F4CC8600F6CE8900F6D19100F0CE9300F8D9A000FAE2B700FCD4
                8400FFE0A400FBE0AD00EBD9B700FFFEFC00F8D48400FFF6D800FFFEF800FFFC
                E600FFFED700FFFFF600FFFFFC00004F0000004C000000520100015503000154
                0300025C040002580300025C0500025B050003720800036E070003690700035F
                060005890C00068F0D0005620A0004800B0005840C000698100006920E00057E
                0C00056F0C00067F0D00097811000EA51D000B7B16000A6E12000F821C0015A4
                280018A92D00138423001BB733001CA035001A922F0023BC41002DC24F0030C6
                560035C660003FDC6F003ED96F0042E0750045E67A00F4F6FA002E50FC00889E
                FF00889DFC002D4EFA002D4DF4002D4BF2002D48E6002C46DE008692D700001E
                FF000222FF000222FE000221FC000323FE000324FE000323FB002C46E6002B44
                DE00828CDC008087CF007E84D500000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000040404040404
                04040404040404080D090B0B0C0C0C0B0B08040404040404040404040404040F
                8A80837F7D7B7886810C040404040404040404040404040E875DCBC8C7C90365
                770C040404040404040404040404041289CAC3C1C1C1C402770C040404040404
                04040404040404198BBDC1C1C1C1C1BF7C0C040404040404040404040404041E
                01C5C1C1C1C1C1C76F0C040404040404040404040404043701BBC1C1C1C1C1BE
                820B040404040404040404040404043E01BAC2C1C1C1C3C05A0A040404040404
                040404040404043F0101B9B8C6BCCC5131070404040404040404040404040446
                01010101855820141318080808080808080808080808044F0101010101B7104B
                4A040875697471706E6C7A796B08044E053A3A3A54391522040408765E5C5962
                61605F6C6B08044C363D3D3D3D9CA704040408502D2C2B2A292827446B080404
                040404048FAEB590040417642E1B1B1B1B1B1C556D0804040404048DABB4B6B0
                9004178C471D1B1B1B1B3B7E66080404040490A8B2B3B1AAA990308C53321B1B
                1B235672670804040404909090ADAF9090903D8C4842211B1B3C5B7368080404
                040404048EA6AC9004043D8C0111331B24636A84400804040404040491A4A590
                0404458C01011125415735341F0804040404040499A39F900404458C01010143
                88381616161A04040404040498A09E9004044D8C010101010106165249040404
                040404979B9A900404044D3A3A3A3A3A3A26162F0490909194A2A19D96900404
                04044D3D3D3D3D3D3D3D16040404909092959293910404040404}
              ParentFont = False
              Spacing = 2
              TabOrder = 4
              Visible = False
              OnClick = btnExportarClick
            end
          end
          object Panel23: TPanel
            Left = 2
            Top = 2
            Width = 992
            Height = 50
            Align = alTop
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
            ShowCaption = False
            TabOrder = 1
            DesignSize = (
              992
              50)
            object Label81: TLabel
              Left = 10
              Top = 5
              Width = 80
              Height = 13
              Caption = 'Local de Preparo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnAlterarLocalPreparo: TSpeedButton
              Left = 114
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
              OnClick = btnAlterarLocalPreparoClick
            end
            object btnIncluirLocalPreparo: TSpeedButton
              Left = 88
              Top = 21
              Width = 25
              Height = 21
              Hint = 'Incluir Cliente'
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
              OnClick = btnIncluirLocalPreparoClick
            end
            object Label82: TLabel
              Left = 140
              Top = 5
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
            object Label83: TLabel
              Left = 453
              Top = 5
              Width = 54
              Height = 13
              Caption = 'Impressora'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl28: TLabel
              Left = 847
              Top = 5
              Width = 37
              Height = 13
              Caption = 'Balan'#231'a'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtPRD_LOCAL_PREPARO: TJvDBComboEdit
              Left = 10
              Top = 21
              Width = 77
              Height = 21
              DataField = 'PRD_LOCAL_PREPARO'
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
              TabOrder = 0
              OnButtonClick = dbedtPRD_LOCAL_PREPAROButtonClick
              OnExit = dbedtPRD_LOCAL_PREPAROExit
            end
            object edtDescricaoLocalPreparo: TcxTextEdit
              Left = 140
              Top = 21
              Anchors = [akLeft, akTop, akRight]
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 1
              Width = 354
            end
            object edtImpressoraLocalPraparo: TcxTextEdit
              Left = 453
              Top = 21
              Anchors = [akLeft, akTop, akRight]
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 2
              Width = 435
            end
            object dbcbbPRD_ESPECIAL1: TJvDBComboBox
              Left = 848
              Top = 21
              Width = 53
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'PRD_ESPECIAL'
              DataSource = DMProduto.dsTB_PRODUTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '2'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'SIM'
                'NAO')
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
          object Panel21: TPanel
            Left = 463
            Top = 52
            Width = 450
            Height = 414
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnl6'
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ShowCaption = False
            TabOrder = 2
            object cxgrdModoPreparo: TcxGrid
              Left = 5
              Top = 46
              Width = 440
              Height = 328
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvw4: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                OnFocusedRecordChanged = cxgrdbtblvwUnidadeFocusedRecordChanged
                DataController.DataSource = DMProduto.dsLISTA_MODO_PREPARO
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'PRDM_SEQUENCIA'
                  end>
                DataController.Summary.SummaryGroups = <>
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
                object gridItensDBTableViewcxgrdbtblvw4PRMP_MODO_PREPARO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRMP_MODO_PREPARO'
                  Width = 48
                end
                object gridItensDBTableViewcxgrdbtblvw4MDP_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'MDP_DESCRICAO'
                  Width = 336
                end
              end
              object cxgrdlvl7: TcxGridLevel
                GridView = cxgrdbtblvw4
              end
            end
            object pnl13: TPanel
              Left = 5
              Top = 374
              Width = 440
              Height = 35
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
              TabOrder = 1
              DesignSize = (
                440
                35)
              object btnIncluirModoPrep: TBitBtn
                Left = 115
                Top = 2
                Width = 98
                Height = 30
                Anchors = [akLeft, akBottom]
                Caption = 'Incluir [F5]'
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
                Spacing = 2
                TabOrder = 0
                OnClick = btnIncluirModoPrepClick
              end
              object btnAlterarModoPrep: TBitBtn
                Left = 214
                Top = 2
                Width = 101
                Height = 30
                Anchors = [akLeft, akBottom]
                Caption = 'Alterar [F6]'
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
                OnClick = btnAlterarModoPrepClick
              end
              object btnExcluirModoPrep: TBitBtn
                Left = 316
                Top = 2
                Width = 102
                Height = 30
                Anchors = [akLeft, akBottom]
                Caption = 'Excluir [F8]'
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
                OnClick = btnExcluirModoPrepClick
              end
              object btnVisualizarModoPrep: TBitBtn
                Left = 2
                Top = 2
                Width = 112
                Height = 30
                Anchors = [akLeft, akBottom]
                Caption = 'Visualizar [F9]'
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
                OnClick = btnVisualizarModoPrepClick
              end
            end
            object pnl16: TPanel
              Left = 5
              Top = 5
              Width = 440
              Height = 41
              Align = alTop
              BevelOuter = bvNone
              Caption = 'Modo Preparo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              ExplicitTop = 6
            end
          end
          object pnl17: TPanel
            Left = 2
            Top = 52
            Width = 460
            Height = 503
            Align = alLeft
            Caption = 'pnl17'
            TabOrder = 3
            object cxgrdComplemento: TcxGrid
              AlignWithMargins = True
              Left = 4
              Top = 45
              Width = 452
              Height = 454
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwComplemento: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = DMProduto.dsLISTA_PROD_COMPLEMENTO
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'PCO_COMPLEMENTO'
                    Column = cxgrdbtblvwComplementoCOM_STATUS
                  end>
                DataController.Summary.SummaryGroups = <>
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsSelection.HideSelection = True
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                object cxgrdbtblvwComplementoCOM_STATUS: TcxGridDBColumn
                  DataBinding.FieldName = 'COM_STATUS'
                  PropertiesClassName = 'TcxImageComboBoxProperties'
                  Properties.Images = DMBase.ilCirculosStatus
                  Properties.Items = <
                    item
                      Description = 'ADICIONAR'
                      ImageIndex = 18
                      Value = 'A'
                    end
                    item
                      Description = 'RETIRAR'
                      ImageIndex = 19
                      Value = 'R'
                    end
                    item
                      Description = 'INATIVO'
                      ImageIndex = 2
                      Value = 'I'
                    end>
                  Properties.ShowDescriptions = False
                  Width = 51
                end
                object cxgrdbtblvwComplementoPCO_COMPLEMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PCO_COMPLEMENTO'
                  Width = 84
                end
                object cxgrdbtblvwComplementoCOM_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'COM_DESCRICAO'
                  Width = 182
                end
                object cxgrdbtblvwComplementoCOM_VALOR: TcxGridDBColumn
                  DataBinding.FieldName = 'COM_VALOR'
                  Width = 91
                end
              end
              object cxGridLevel6: TcxGridLevel
                GridView = cxgrdbtblvwComplemento
              end
            end
            object pnl18: TPanel
              Left = 1
              Top = 1
              Width = 458
              Height = 41
              Align = alTop
              BevelOuter = bvNone
              Caption = 'Complementos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
            end
          end
        end
      end
      object tsGrade: TcxTabSheet
        Caption = 'Grade do Produto'
        ImageIndex = 6
        object pnlGrade: TPanel
          Left = 0
          Top = 0
          Width = 996
          Height = 603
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
          object cxgrdGrade: TcxGrid
            Left = 2
            Top = 49
            Width = 992
            Height = 506
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdbtblvwCores: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMProduto.dsLISTA_PRODUTO_GRADE
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'PRDG_GRADE'
                  Column = cxgrdbclmnCoresPRDG_GRADE
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'ESTOQUE_GRADE'
                  Column = cxgrdbclmnCoresESTOQUE_GRADE
                end>
              DataController.Summary.SummaryGroups = <>
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.HideSelection = True
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbclmnCoresPRDG_GRADE: TcxGridDBColumn
                DataBinding.FieldName = 'PRDG_GRADE'
                PropertiesClassName = 'TcxTextEditProperties'
                Width = 46
              end
              object cxgrdbclmnCoresGRA_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'GRA_DESCRICAO'
                Width = 545
              end
              object cxgrdbclmnCoresPRDG_REFERENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDG_REFERENCIA'
                Width = 127
              end
              object cxgrdbclmnCoresESTOQUE_GRADE: TcxGridDBColumn
                DataBinding.FieldName = 'ESTOQUE_GRADE'
                Styles.Content = cxstylCor3
                Width = 96
              end
            end
            object cxgrdlvl3: TcxGridLevel
              GridView = cxgrdbtblvwCores
            end
          end
          object pnl9: TPanel
            Left = 2
            Top = 555
            Width = 992
            Height = 46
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
            TabOrder = 1
            DesignSize = (
              992
              46)
            object btnIncluirGrade: TBitBtn
              Left = 123
              Top = 8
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
              Spacing = 2
              TabOrder = 1
              OnClick = btnIncluirGradeClick
            end
            object btnAlterarGrade: TBitBtn
              Left = 236
              Top = 8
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
              OnClick = btnAlterarGradeClick
            end
            object btnExcluirGrade: TBitBtn
              Left = 349
              Top = 8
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
              OnClick = btnExcluirGradeClick
            end
            object btnVisualizarGrade: TBitBtn
              Left = 10
              Top = 8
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
              OnClick = btnVisualizarGradeClick
            end
          end
          object pnl8: TPanel
            Left = 2
            Top = 2
            Width = 992
            Height = 47
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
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
            TabOrder = 2
            ExplicitTop = -4
            object lbl47: TLabel
              Left = 10
              Top = 3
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
            object lbl48: TLabel
              Left = 136
              Top = 3
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              FocusControl = dbedt2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl49: TLabel
              Left = 776
              Top = 3
              Width = 66
              Height = 13
              Caption = 'Estoque Total'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object cxDBTextEdit1: TcxDBTextEdit
              Left = 10
              Top = 19
              DataBinding.DataField = 'PRD_ID'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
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
              Width = 121
            end
            object dbedt2: TcxDBTextEdit
              Left = 136
              Top = 19
              DataBinding.DataField = 'PRD_DESCRICAO'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
              Enabled = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 634
            end
            object dbedt3: TJvDBCalcEdit
              Left = 776
              Top = 19
              Width = 121
              Height = 21
              Flat = False
              ParentFlat = False
              DisplayFormat = ',0.00'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              DisabledTextColor = clWindowText
              DecimalPlacesAlwaysShown = True
              DataField = 'ESTOQUE_PRODUTO'
              DataSource = DMProduto.dsTB_PRODUTO
            end
          end
        end
      end
      object tsConversaoUnidades: TcxTabSheet
        Caption = 'Convers'#227'o Unidades'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 5
        ParentFont = False
        object pnlConvesaoUnidades: TPanel
          Left = 0
          Top = 0
          Width = 996
          Height = 603
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlChassi'
          TabOrder = 0
          object cxgrdConvUnidade: TcxGrid
            Left = 2
            Top = 49
            Width = 992
            Height = 506
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdbtblvwUnidade: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              OnFocusedRecordChanged = cxgrdbtblvwUnidadeFocusedRecordChanged
              DataController.DataSource = DMProduto.dsLISTA_PRODUTO_UNIDADE
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'PRDU_SEQUENCIA'
                  Column = cxgrdbclmncxgrdbtblvw1PRDU_SEQUENCIA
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
              object cxgrdbclmncxgrdbtblvw1PRDU_SEQUENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDU_SEQUENCIA'
              end
              object cxgrdbtblvwUnidadePRDU_COD_BARRAS: TcxGridDBColumn
                DataBinding.FieldName = 'PRDU_COD_BARRAS'
                Width = 118
              end
              object cxgrdbclmnUnidadePRDU_UNIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'PRDU_UNIDADE'
                Width = 89
              end
              object cxgrdbclmnUnidadeUN_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'UN_DESCRICAO'
                Width = 196
              end
              object cxgrdbclmncxgrdbtblvw1PRDU_FATOR_CONVERSAO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDU_FATOR_CONVERSAO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Alignment.Horz = taCenter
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
                Properties.PopupAlignment = taCenter
                Width = 111
              end
              object cxgrdbclmncxgrdbtblvw1PRDU_QUANTIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'PRDU_QUANTIDADE'
                Width = 108
              end
              object cxgrdbclmncxgrdbtblvw1PRDU_PRECO_VENDA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDU_PRECO_VENDA'
                Styles.Content = cxstylCor3
              end
            end
            object cxGridLevel3: TcxGridLevel
              GridView = cxgrdbtblvwUnidade
            end
          end
          object pnlControlesConvUnidades: TPanel
            Left = 2
            Top = 555
            Width = 992
            Height = 46
            Align = alBottom
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            DesignSize = (
              992
              46)
            object btnIncluirUnidade: TBitBtn
              Left = 123
              Top = 8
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
              Spacing = 2
              TabOrder = 1
              OnClick = btnIncluirUnidadeClick
            end
            object btnAlterarUnidade: TBitBtn
              Left = 236
              Top = 8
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
              OnClick = btnAlterarUnidadeClick
            end
            object btnExcluirUnidade: TBitBtn
              Left = 349
              Top = 8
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
              OnClick = btnExcluirUnidadeClick
            end
            object btnVisualizarUnidade: TBitBtn
              Left = 10
              Top = 8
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
              OnClick = btnVisualizarUnidadeClick
            end
            object edtDescricaoConversao: TcxTextEdit
              Left = 510
              Top = 9
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextStyle = [fsBold]
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clRed
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 4
              Width = 368
            end
          end
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 992
            Height = 47
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 2
            object lbl6: TLabel
              Left = 17
              Top = 3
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
            object lbl7: TLabel
              Left = 144
              Top = 3
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              FocusControl = dbedtPRD_DESCRICAO3
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl8: TLabel
              Left = 650
              Top = 3
              Width = 66
              Height = 13
              Caption = 'Estoque Total'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lblEstoqueUnidade: TLabel
              Left = 777
              Top = 3
              Width = 55
              Height = 13
              Caption = 'Estoque Un'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtPRD_ID3: TcxDBTextEdit
              Left = 17
              Top = 19
              DataBinding.DataField = 'PRD_ID'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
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
              Width = 121
            end
            object dbedtPRD_DESCRICAO3: TcxDBTextEdit
              Left = 144
              Top = 19
              DataBinding.DataField = 'PRD_DESCRICAO'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
              Enabled = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 500
            end
            object dbedt4: TJvDBCalcEdit
              Left = 650
              Top = 19
              Width = 121
              Height = 21
              Flat = False
              ParentFlat = False
              DecimalPlaces = 4
              DisplayFormat = ',0.0000'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              DisabledTextColor = clWindowText
              DecimalPlacesAlwaysShown = True
              DataField = 'ESTOQUE_PRODUTO'
              DataSource = DMProduto.dsTB_PRODUTO
            end
            object edtEstoqueUnidade: TJvCalcEdit
              Left = 777
              Top = 19
              Width = 121
              Height = 21
              DecimalPlaces = 4
              DisplayFormat = ',0.0000'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 3
              DisabledTextColor = clWindowText
              DecimalPlacesAlwaysShown = True
            end
          end
        end
      end
      object tsVeiculo: TcxTabSheet
        Caption = 'Ve'#237'culo'
        ImageIndex = 10
        object pnlVeiculo: TPanel
          Left = 0
          Top = 0
          Width = 996
          Height = 603
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlVeiculo'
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
          object grpCoresVeiculo: TGroupBox
            Left = 5
            Top = 2
            Width = 682
            Height = 330
            Align = alClient
            Caption = '| Cores do Ve'#237'culo |'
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
            object pnlCores: TPanel
              Left = 5
              Top = 15
              Width = 672
              Height = 310
              Align = alClient
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlCores'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ShowCaption = False
              TabOrder = 0
              object cxgrdProdutoCores: TcxGrid
                Left = 2
                Top = 2
                Width = 668
                Height = 306
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object cxGridDBTableViewCores: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataSource = DMProduto.dsLISTA_PRODUTO_CORES
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'PRDC_PROD_COR'
                      Column = cxGridDBTableViewCoresPCOR_STATUS
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'ESTOQUE_COR'
                      Column = cxGridDBTableViewCoresESTOQUE_COR
                    end>
                  DataController.Summary.SummaryGroups = <>
                  OptionsData.CancelOnExit = False
                  OptionsData.Deleting = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Editing = False
                  OptionsData.Inserting = False
                  OptionsSelection.CellSelect = False
                  OptionsSelection.HideSelection = True
                  OptionsView.Footer = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  object cxGridDBTableViewCoresPCOR_STATUS: TcxGridDBColumn
                    DataBinding.FieldName = 'PCOR_STATUS'
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Images = DMBase.ilCirculosStatus
                    Properties.Items = <
                      item
                        Description = 'INATIVO'
                        ImageIndex = 2
                        Value = 'I'
                      end
                      item
                        Description = 'ATIVO'
                        ImageIndex = 0
                        Value = 'A'
                      end>
                    Properties.PopupAlignment = taCenter
                    Properties.ShowDescriptions = False
                    Width = 43
                  end
                  object cxGridDBTableViewCoresPRDC_PROD_COR: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDC_PROD_COR'
                    Width = 60
                  end
                  object cxGridDBTableViewCoresPCOR_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'PCOR_DESCRICAO'
                    Width = 275
                  end
                  object cxGridDBTableViewCoresESTOQUE_COR: TcxGridDBColumn
                    DataBinding.FieldName = 'ESTOQUE_COR'
                    Styles.Content = cxstylCor3
                    Width = 102
                  end
                end
                object cxGridLevel1: TcxGridLevel
                  GridView = cxGridDBTableViewCores
                end
              end
            end
          end
          object grpChassi: TGroupBox
            Left = 5
            Top = 332
            Width = 986
            Height = 266
            Align = alBottom
            Caption = '| Chassis do Ve'#237'culo |'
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
            TabOrder = 2
            object pnlChassi: TPanel
              Left = 5
              Top = 15
              Width = 976
              Height = 200
              Align = alClient
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlChassi'
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              TabOrder = 0
              object cxgrdChassi: TcxGrid
                Left = 5
                Top = 5
                Width = 966
                Height = 190
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object cxGridDBTableView2: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataSource = DMProduto.dsLISTA_PRODUTO_CHASSI
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'PVCH_CHASSI'
                      Column = cxGridDBTableView2PVCH_STATUS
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
                  object cxGridDBTableView2PVCH_STATUS: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_STATUS'
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Images = DMBase.ilCirculosStatus
                    Properties.Items = <
                      item
                        Description = 'DISPONIVEL'
                        ImageIndex = 0
                        Value = 'D'
                      end
                      item
                        Description = 'VENDIDO'
                        ImageIndex = 1
                        Value = 'V'
                      end
                      item
                        Description = 'DEMONSTRA'#199#195'O'
                        ImageIndex = 6
                        Value = 'M'
                      end>
                    Properties.ShowDescriptions = False
                    Width = 40
                  end
                  object cxGridDBTableView2PVCH_CHASSI: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_CHASSI'
                    Width = 122
                  end
                  object cxGridDBTableView2PVCH_CONDICAO_CHASSI: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_CONDICAO_CHASSI'
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Items = <
                      item
                        Description = 'NORMAL'
                        ImageIndex = 0
                        Value = 'N'
                      end
                      item
                        Description = 'REMARCADO'
                        Value = 'R'
                      end>
                    Properties.PopupAlignment = taCenter
                    Width = 72
                  end
                  object cxGridDBTableView2PVCH_NUMERO_MOTOR: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_NUMERO_MOTOR'
                  end
                  object cxGridDBTableView2PVCH_SERIE: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_SERIE'
                  end
                  object cxGridDBTableView2PVCH_ANO_FABRICACAO: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_ANO_FABRICACAO'
                  end
                  object cxGridDBTableView2PVCH_ANO_MODELO: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_ANO_MODELO'
                  end
                  object cxGridDBTableView2PVCH_PROD_COR: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_PROD_COR'
                  end
                  object cxGridDBTableView2PCOR_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'PCOR_DESCRICAO'
                  end
                  object cxGridDBTableView2PVCH_TIPO_PINTURA: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_TIPO_PINTURA'
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Items = <
                      item
                        Description = 'SOLIDA'
                        ImageIndex = 0
                        Value = '1'
                      end
                      item
                        Description = 'MET'#193'LICA'
                        Value = '2'
                      end
                      item
                        Description = 'PEROLIZADA'
                        Value = '3'
                      end>
                    Properties.PopupAlignment = taCenter
                    Width = 86
                  end
                  object cxGridDBTableView2PVCH_COR_MONTADORA: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_COR_MONTADORA'
                    Width = 80
                  end
                  object cxGridDBTableView2PVCH_COR_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_COR_DESCRICAO'
                    Width = 214
                  end
                  object cxGridDBTableView2PVCH_COR_DENATRAN: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_COR_DENATRAN'
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Items = <
                      item
                        Description = 'AMARELO'
                        ImageIndex = 0
                        Value = '01'
                      end
                      item
                        Description = 'AZUL'
                        Value = '02'
                      end
                      item
                        Description = 'BEGE'
                        Value = '03'
                      end
                      item
                        Description = 'BRANCA'
                        Value = '04'
                      end
                      item
                        Description = 'CINZA'
                        Value = '05'
                      end
                      item
                        Description = 'DOURADA'
                        Value = '06'
                      end
                      item
                        Description = 'GRENA'
                        Value = '07'
                      end
                      item
                        Description = 'LARANJA'
                        Value = '08'
                      end
                      item
                        Description = 'MARRON'
                        Value = '09'
                      end
                      item
                        Description = 'PRATA'
                        Value = '10'
                      end
                      item
                        Description = 'PRETA'
                        Value = '11'
                      end
                      item
                        Description = 'ROSA'
                        Value = '12'
                      end
                      item
                        Description = 'ROXA'
                        Value = '13'
                      end
                      item
                        Description = 'VERDE'
                        Value = '14'
                      end
                      item
                        Description = 'VERMELHA'
                        Value = '15'
                      end
                      item
                        Description = 'FANTASIA'
                        Value = '16'
                      end>
                    Properties.PopupAlignment = taCenter
                    Width = 94
                  end
                  object cxGridDBTableView2PVCH_ORIGEM: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_ORIGEM'
                  end
                  object cxGridDBTableView2PVCH_ORIGEM_NUMERO: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_ORIGEM_NUMERO'
                    Width = 85
                  end
                  object cxGridDBTableView2PVCH_DT_ORIGEM: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_DT_ORIGEM'
                  end
                  object cxGridDBTableView2PVCH_SAIDA: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_SAIDA'
                  end
                  object cxGridDBTableView2PVCH_SAIDA_NUMERO: TcxGridDBColumn
                    DataBinding.FieldName = 'PVCH_SAIDA_NUMERO'
                    Width = 76
                  end
                end
                object cxgrdlvChassi: TcxGridLevel
                  GridView = cxGridDBTableView2
                end
              end
            end
            object Panel18: TPanel
              Left = 5
              Top = 215
              Width = 976
              Height = 46
              Align = alBottom
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Padding.Left = 3
              Padding.Right = 3
              Padding.Bottom = 3
              TabOrder = 1
              DesignSize = (
                976
                46)
              object btnIncluirChassi: TBitBtn
                Left = 437
                Top = 8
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
                Spacing = 2
                TabOrder = 2
                OnClick = btnIncluirChassiClick
              end
              object btnAlterarChassi: TBitBtn
                Left = 550
                Top = 8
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
                TabOrder = 3
                OnClick = btnAlterarChassiClick
              end
              object btnExcluirChassi: TBitBtn
                Left = 663
                Top = 8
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
                TabOrder = 4
                OnClick = btnExcluirChassiClick
              end
              object grpLegendaCores: TGroupBox
                Left = 5
                Top = 2
                Width = 292
                Height = 39
                Align = alLeft
                Caption = 'Legenda'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                object Label35: TLabel
                  Left = 240
                  Top = 19
                  Width = 45
                  Height = 13
                  Caption = 'VENDIDO'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lblAberto: TLabel
                  Left = 29
                  Top = 19
                  Width = 59
                  Height = 13
                  Caption = 'DISPON'#205'VEL'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object img4: TImage
                  Left = 6
                  Top = 16
                  Width = 18
                  Height = 18
                  Center = True
                  Picture.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                    00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                    097048597300000B0F00000B0F0192F903A50000001C74455874536F66747761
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
                object img5: TImage
                  Left = 219
                  Top = 16
                  Width = 18
                  Height = 18
                  Picture.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                    00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                    097048597300000B0F00000B0F0192F903A50000001C74455874536F66747761
                    72650041646F62652046697265776F726B732043533571B5E336000003C94944
                    4154384F6D920D4CD47518C71FFE779D40EA6EA78D0E5094E2ED80A10112930D
                    5761E24B526E2E181AD1ACC54BAB15156FD941BC1CC88C9750E4CE977396C779
                    65B384646A711C1E2AC7242A04030C4F0C844B39E8B8DDFAF6FB5F3B88E17FFB
                    ECF93ECFFF79BEBF67FFFF8F003C12FA19FE741D59741575748DD1C5742FFC1F
                    D5CBB3B870C92AA31FACC7E9E2B459D46EC38A4E3B9619ED105EB1830CB3666A
                    9F3D4E57ECA18BE61624DAD10CD2DE73C82E5950D43F038D7916CADB3614DE9C
                    C1ABDD56441A1EC2B3F501A8F92F079D9FCC58303B271A0732A9F116F6EAC761
                    9E76C0E6F807BD163B5ACC7F4375CB0A79CF03BCD9398984CBE3907C7D1774DA
                    CCB893B9C088AA6E8491A21B09BA415CFE630A37276D1899B2A377C2868ED119
                    9C1B9A82EA570BF28CE3486EBD8B67B4C3F054F6831A18CA81B079A35CBD5652
                    DA89A21F47A0348DE15CBF056DB71FC2746F1A5DA3D3E8345BA1EBB3A0B46314
                    E9DF0FE359751FBC6A7A20A830811426ADD383325B6494D532E1F16E2B761CE9
                    C6FE96DF51A31F81FAFA28EA0D7770C46846D38D3F51DF61C63BDF0E60DBD11E
                    C8AAAE616571073C0ADB41B96D1394D72623DAA3CBA1D433A0642D285587B892
                    36EC6DECC20B950624D55DC5074DBF20EF9B3E7CACFB0DA92A1362150688DFBB
                    00C1DBE7E19EDD02CA68066536E710251E530A5E3A811529A7C1ED548376A821
                    7CE514A4E9CC34EF027696FF84972BF448AAD4237EFF453C95FD1D04C94DA0DD
                    1A76388B296C8114AD9228B6B6DA2DEE0B04249F4248EA5758F27C0328AE1EDC
                    730D7872971AC1691A04BEA641F0EB4DF049FE12C22D2AD06625888F8947415B
                    8FF15413C9CAD328A4DCE1155F07BFCD87C1455482220E30585C77005CE44170
                    518CE8CF414C13D3B4A11A14C388AD61D43A584C23F2CA179377C1A0676031C4
                    A1A520DF4F407E9FCEB3460E51D067783CBCDCC9D2080544A165A0C0125010EB
                    0F291B6451FCDFEF97E6CB991984AB0AC1F41C6EACB6ECE922F8AC57606D4C15
                    D66EA8C21A86749D024B59DDCD87F57B17C8E7EF914FE1725618E6CDFE8F87BF
                    1CAB222B218BAF4154E221446F3D84A82DF5CE5CCA36E3F81971CEF23923A7F0
                    2E0867DC7799F0A749424A10B0F12062B61FC68B2927B06DCF49861A91CC946D
                    749FC41F86CFCDBB8433917E1440D25C236FC4B16FF54458194237D562D32E15
                    76BFA5416AF619C42535421C243792282B60C1AC4B088542811BD163ECAE4B68
                    E51BFBC8EBFDB342DFFC217170F1985F74C558E0C6AA21DFF5F2B32449DFC7F7
                    F0BD02F62C32E2717777E73822E1DC4BF25F4D82EDB144090C6EB5ABCEF78844
                    22CE9503A07F014CFDD626CFF7A7C00000000049454E44AE426082}
                  Proportional = True
                end
                object Label37: TLabel
                  Left = 120
                  Top = 19
                  Width = 84
                  Height = 13
                  Caption = 'DEMONSTRA'#199#195'O'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Image1: TImage
                  Left = 97
                  Top = 16
                  Width = 18
                  Height = 18
                  AutoSize = True
                  Center = True
                  Picture.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                    00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                    097048597300000B1000000B1001AD23BD750000001C74455874536F66747761
                    72650041646F62652046697265776F726B732043533571B5E336000003954944
                    4154384F6D946B4C935718804F0B02AD0A3F4408ACB2CE293A50862211DD2633
                    C1859B8641452D43B63F236313B36546B4206326C625BB3A8D2EF107CB509299
                    2C5B66C6CCFCB10D25EAE67059DC904B5BE868A180655C6A55DA676F8B370C4D
                    9E9ED373DEF739EF39DFF9AA8059F82111BFB19E80E102E87AC128EDB27A6849
                    9C3D1EF5F8401843861ADCCA8A27162656C164A6F0B4F4E7C2589495D1E49A50
                    DCCCBC474413450BE9D4B76115C1F82770D72674C32D2966E20CFCF73E0C6581
                    331C5C716DF80A16CE22FA3B82CBFA4BB41BC1D72543F2F14FC26DE97B2F8BB8
                    053C8D30D800B617245C0B376265E252C474FE7DD1CF497B6991D287CFC19D11
                    110C4A2BF8A42AEF75D992E48C7C0B8E432229862B09705152DB97EE7D28EAB0
                    C4D3A4B1D2BA1546AF4AF9BF4AFBA708E48CBD76D95627DC1491E314741C84AB
                    3BE0FC22F85EAA3AA7B762AB8B9F1635A7EDE7A89AE2F802F8E3B09CC179D982
                    9C4B4F33FCF531743741E749A9E21DF8A900BE4B85E618F852034D61539C5DB9
                    7F5AF4C58A560E6A02D44A850764F29703F063257CB55656AE82560B5CA815C9
                    EBF0F54638210FE34389FD54F84CF9392DF921916581034BEC14479F873D7AA8
                    96807D517024031AA5822639935342E326194B91C5E47CEB24E6BD107E3E4A70
                    8444537B165F9BAA9CEB0F9CD84EE0C816FC150AFF6B8A40750C81BA64A85F06
                    0DCB45B0581689842A11ECBAC76E111D5A7E2D241AAF7EE6D858B126E07D379D
                    C9B796325E24576A9B62B254D8AEC56BD672AB2C0C9F59E1DBA1B8FD8A502EEC
                    54DC795513B86B493D16128D3498D206722387DD45D1B80B75B85F52B8731543
                    7982B4C385618C94E8B969124AE7E129D1E1D9A2428C96EA86270E97A44D9F91
                    7CF5E5279EB4662A6C590AFB3A698560DBF76224FD857138B71A719506798A01
                    930157FE7CFAB31583A644799C8F5CC8FE7D1506EB73D19EAE67155D19C26A45
                    F79A30AC39F1F4BE9C8CA36C358E9D9938CA856D2BB0E72660CB8EF6B86ACA0C
                    334441FA4CA91BACEBE78F77A78B44443DEBF5D80B9EC4615E85F38D1C9CD5F9
                    B8DEDECCBF156BB1E5C48FD9739FD8703F77862888F3CDBC949E1CC3C59E3511
                    B2CD287A0B92428903BBF319AA35E3AADA84B528B9CD6E4A915BF9302FC8838E
                    56ABD5C84F8DDAF5C1BCB3C559E5BF67279EBE9E6BBCD29197F4CF0D73C66FED
                    A6F4E66FF25756A825EB629452E11A8D66CEACA220415930E8C164E5E7D18B74
                    E1716AC9467927EE8D293547E21EFB3F42FD0F83F157EAF81ECFAF0000000049
                    454E44AE426082}
                  Proportional = True
                end
              end
              object btnVisualizarChassi: TBitBtn
                Left = 324
                Top = 8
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
                TabOrder = 1
                OnClick = btnVisualizarChassiClick
              end
              object btnBaixarChassi: TBitBtn
                Left = 776
                Top = 8
                Width = 112
                Height = 30
                Anchors = [akLeft, akBottom]
                Caption = 'Baixar [F5]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  36040000424D3604000000000000360000002800000010000000100000000100
                  2000000000000004000000000000000000000000000000000000000000000000
                  000000000002000000090000000E0000000F0000000F00000010000000100000
                  0010000000100000000F0000000A000000020000000000000000000000000000
                  0000000000081E5943C0287657FF277355FF267052FF256D50FF256C4EFF246A
                  4BFF226749FF226547FF174733C10000000A0000000000000000000000000000
                  000000000009389C79FF61E1BFFF47D3ADFF44D0A9FF42CEA5FF40CCA2FF3ECA
                  9FFF3CC79CFF38C599FF267052FF0000000A0000000000000000000000000000
                  00000000000430856AC140B28DFF3FAE8AFF3DAB87FF3CA884FF3BA581FF39A2
                  7FFF389E7BFF369B79FF266D54C1000000040000000000000000000000000000
                  000000000000000000010000000200000002000000030B20176D0A1B136F0000
                  0004000000030000000200000002000000000000000000000000000000000000
                  000000000000000000000000000000000003040C092E21664AF41C583FF6030A
                  072F000000030000000000000000000000000000000000000000000000000000
                  00000000000000000000000000010001010C1B4F39CA2FB084FF2CAB7EFF143F
                  2BCD0001010D0000000100000000000000000000000000000000000000000000
                  000000000000000000010000000512352788329C78FF35CA99FF35C999FF298E
                  6AFF0E291D8B0000000600000001000000000000000000000000000000000000
                  00000000000000000003091A1343328968FD42CEA2FF38CC9DFF37CB9CFF3CCB
                  9DFF256F53FD07140E4700000003000000000000000000000000000000000000
                  00000000000102060413297156E24FCCA5FF41D1A4FF3ECFA2FF3CCEA1FF3DCE
                  A0FF3FC198FF1D553DE302050417000000010000000000000000000000000000
                  0000000000031F5641AA65C4A7FF8BE9CFFF86E7CEFF74E4C5FF73E4C5FF66DF
                  BDFF6CDFBEFF5DB69AFF153E2DAE000000040000000000000000000000000000
                  0000000000033FA280FF3FA07FFF3E9F7FFFB8F5E6FF8CEDD6FF8CEDD5FF9BEF
                  DBFF389071FF388F71FF378E6FFF000000040000000000000000000000000000
                  000000000001000000030000000741A585FFC9F9EFFF9EF4E1FF9EF3E0FFADF5
                  E6FF3B9878FF0000000900000004000000010000000000000000000000000000
                  000000000000000000000000000344AC89FFDEFCF7FFDEFCF7FFDEFCF7FFDEFC
                  F7FF3F9E7EFF0000000400000000000000000000000000000000000000000000
                  0000000000000000000000000002308569BF41B48EFF41B48EFF41B48EFF41B4
                  8EFF2E8166B90000000200000000000000000000000000000000000000000000
                  0000000000000000000000000000000000010000000200000002000000020000
                  0002000000020000000000000000000000000000000000000000}
                ParentFont = False
                TabOrder = 5
                OnClick = btnBaixarChassiClick
              end
            end
          end
          object grpDadosVeiculo: TGroupBox
            Left = 687
            Top = 2
            Width = 304
            Height = 330
            Align = alRight
            Caption = 'Dados Ve'#237'culo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitLeft = 688
            ExplicitTop = -4
            object Label41: TLabel
              Left = 16
              Top = 105
              Width = 92
              Height = 13
              Caption = 'Capacidade Tra'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label50: TLabel
              Left = 208
              Top = 63
              Width = 41
              Height = 13
              Caption = 'Pot'#234'ncia'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label59: TLabel
              Left = 16
              Top = 147
              Width = 81
              Height = 13
              Caption = 'Tipo Combust'#237'vel'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label61: TLabel
              Left = 131
              Top = 63
              Width = 52
              Height = 13
              Caption = 'Cilindradas'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label62: TLabel
              Left = 207
              Top = 105
              Width = 71
              Height = 13
              Caption = 'Dist'#226'ncia Eixos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label63: TLabel
              Left = 119
              Top = 105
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
            object Label64: TLabel
              Left = 16
              Top = 21
              Width = 71
              Height = 13
              Caption = 'Tipo de Ve'#237'culo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label65: TLabel
              Left = 156
              Top = 21
              Width = 87
              Height = 13
              Caption = 'Esp'#233'cie de Ve'#237'culo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label66: TLabel
              Left = 16
              Top = 63
              Width = 109
              Height = 13
              Caption = 'C'#243'digo Marca / Modelo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbcbbPRDV_TIPO_COMBUSTIVEL: TJvDBComboBox
              Left = 16
              Top = 163
              Width = 278
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'PRDV_TIPO_COMBUSTIVEL'
              DataSource = DMProduto.dsTB_PRODUTO_VEIC
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                '01 - ALCOOL'
                '02 - GASOLINA'
                '03 - DIESEL'
                '04 - GASOGENIO'
                '05 - GAS METANO'
                '06 - ELETRICO/FONTE INTERNA'
                '07 - ELETRICO/FONTE EXTERNA'
                '08 - GASOL/GAS NATURAL COMBUSTIVEL'
                '09 - ALCOOL/GAS NATURAL COMBUSTIVEL'
                '10 - DIESEL/GAS NATURAL COMBUSTIVEL'
                '11 - VIDE/CAMPO/OBSERVACAO'
                '12 - ALCOOL/GAS NATURAL VEICULAR'
                '13 - GASOLINA/GAS NATURAL VEICULAR'
                '14 - DIESEL/GAS NATURAL VEICULAR'
                '15 - GAS NATURAL VEICULAR'
                '16 - ALCOOL/GASOLINA'
                '17 - GASOLINA/ALCOOL/GAS NATURAL'
                '18 - GASOLINA/ELETRICO')
              ParentFont = False
              TabOrder = 8
              UpdateFieldImmediatelly = True
              Values.Strings = (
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
                '11'
                '12'
                '13'
                '14'
                '15'
                '16'
                '17'
                '18')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPRDV_CMT: TJvDBCalcEdit
              Left = 16
              Top = 121
              Width = 97
              Height = 21
              DecimalPlaces = 4
              DisplayFormat = ',0.0000'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              MaxLength = 9
              ParentFont = False
              TabOrder = 5
              DecimalPlacesAlwaysShown = True
              DataField = 'PRDV_CMT'
              DataSource = DMProduto.dsTB_PRODUTO_VEIC
            end
            object dbedtPRDV_POTENCIA: TJvDBCalcEdit
              Left = 208
              Top = 79
              Width = 86
              Height = 21
              DisplayFormat = '0.##'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              MaxLength = 4
              MaxValue = 9999.000000000000000000
              ParentFont = False
              TabOrder = 4
              DecimalPlacesAlwaysShown = False
              DataField = 'PRDV_POTENCIA'
              DataSource = DMProduto.dsTB_PRODUTO_VEIC
            end
            object dbedtPRDV_CILINDRADAS: TJvDBCalcEdit
              Left = 131
              Top = 79
              Width = 71
              Height = 21
              DisplayFormat = '0.##'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              MaxLength = 4
              MaxValue = 9999.000000000000000000
              ParentFont = False
              TabOrder = 3
              DecimalPlacesAlwaysShown = False
              DataField = 'PRDV_CILINDRADAS'
              DataSource = DMProduto.dsTB_PRODUTO_VEIC
            end
            object dbedtPRDV_LOTACAO: TJvDBCalcEdit
              Left = 119
              Top = 121
              Width = 82
              Height = 21
              DecimalPlaces = 0
              DisplayFormat = '0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              MaxLength = 4
              ParentFont = False
              TabOrder = 6
              DecimalPlacesAlwaysShown = True
              DataField = 'PRDV_LOTACAO'
              DataSource = DMProduto.dsTB_PRODUTO_VEIC
            end
            object dbedtPRDV_DIST_ENTRE_EIXOS: TJvDBCalcEdit
              Left = 207
              Top = 121
              Width = 87
              Height = 21
              DisplayFormat = '0.##'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              MaxLength = 4
              MaxValue = 9999.000000000000000000
              ParentFont = False
              TabOrder = 7
              DecimalPlacesAlwaysShown = False
              DataField = 'PRDV_DIST_ENTRE_EIXOS'
              DataSource = DMProduto.dsTB_PRODUTO_VEIC
            end
            object dbcbbPRDV_ESPECIE_VEICULO: TJvDBComboBox
              Left = 156
              Top = 37
              Width = 138
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'PRDV_ESPECIE_VEICULO'
              DataSource = DMProduto.dsTB_PRODUTO_VEIC
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                '1 - PASSAGEIRO'
                '2 - CARGA'
                '3 - MISTO'
                '4 - CORRIDA'
                '5 - TRA'#199#195'O'
                '6 - ESPECIAL')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '1'
                '2'
                '3'
                '4'
                '5'
                '6')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtPRDV_MARCA_MODELO: TcxDBTextEdit
              Left = 16
              Top = 79
              DataBinding.DataField = 'PRDV_MARCA_MODELO'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO_VEIC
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
              Width = 109
            end
            object dbcbbPRDV_TIPO_VEICULO: TJvDBComboBox
              Left = 16
              Top = 37
              Width = 134
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'PRDV_TIPO_VEICULO'
              DataSource = DMProduto.dsTB_PRODUTO_VEIC
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                '02 - CICLOMOTO'
                '03 - MOTONETA'
                '04 - MOTOCICLO'
                '05 - TRICICLO'
                '06 - AUTOM'#211'VEL'
                '07 - MICRO'#212'NIBUS'
                '08 - '#212'NIBUS'
                '10 - REBOQUE'
                '13 - CAMINHONETA'
                '14 - CAMINH'#195'O'
                '17 - C. TRATOR'
                '22 - ESP / '#212'NIBUS'
                '23 - MISTO / CAM'
                '24 - CARGA / CAM ')
              ParentFont = False
              TabOrder = 0
              UpdateFieldImmediatelly = True
              Values.Strings = (
                '2'
                '3'
                '4'
                '5'
                '6'
                '7'
                '8'
                '10'
                '13'
                '14'
                '17'
                '22'
                '23'
                '24')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
        end
      end
      object tsBijouteria: TcxTabSheet
        Caption = 'SemiJ'#243'ias'
        ImageIndex = 10
        object pnlBijouteria: TPanel
          Left = 0
          Top = 0
          Width = 996
          Height = 603
          Align = alClient
          TabOrder = 0
          object pnlDadosBijouteria: TPanel
            Left = 1
            Top = 1
            Width = 994
            Height = 134
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlTopo'
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ShowCaption = False
            TabOrder = 0
            object grpRegiao: TGroupBox
              AlignWithMargins = True
              Left = 8
              Top = 67
              Width = 361
              Height = 62
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alLeft
              Caption = '| Fornecedor |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object btnIncluirFornecedor: TSpeedButton
                Left = 77
                Top = 33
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
                OnClick = btnIncluirSetorClick
              end
              object btnAlterarSetor: TSpeedButton
                Left = 103
                Top = 71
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
                OnClick = btnAlterarSetorClick
              end
              object Label85: TLabel
                Left = 10
                Top = 17
                Width = 33
                Height = 13
                Caption = 'C'#243'digo'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label86: TLabel
                Left = 103
                Top = 17
                Width = 60
                Height = 13
                Caption = 'Raz'#227'o Social'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtPRD_FORNECEDOR: TJvDBComboEdit
                Left = 10
                Top = 33
                Width = 66
                Height = 21
                DataField = 'PRD_FORNECEDOR'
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
                TabOrder = 0
                OnButtonClick = dbedtPRD_FORNECEDORButtonClick
                OnExit = dbedtPRD_FORNECEDORExit
              end
              object edtNomeFornecedor: TcxTextEdit
                Left = 103
                Top = 33
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 1
                Width = 248
              end
            end
            object GroupBox6: TGroupBox
              AlignWithMargins = True
              Left = 503
              Top = 67
              Width = 243
              Height = 62
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alLeft
              Caption = '| Custos |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object Label89: TLabel
                Left = 10
                Top = 17
                Width = 42
                Height = 13
                Caption = 'Bruto R$'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label90: TLabel
                Left = 86
                Top = 17
                Width = 46
                Height = 13
                Caption = 'Banho R$'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label91: TLabel
                Left = 162
                Top = 17
                Width = 40
                Height = 13
                Caption = 'Total R$'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object dbedtPRD_CUSTO1: TJvDBCalcEdit
                Left = 10
                Top = 33
                Width = 70
                Height = 21
                Flat = False
                ParentFlat = False
                Color = 11586303
                DecimalPlaces = 4
                DisplayFormat = ',0.0000'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ShowButton = False
                TabOrder = 0
                DisabledColor = clCream
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPRD_CUSTO1Exit
                DataField = 'PRD_CUSTO1'
                DataSource = DMProduto.dsTB_PRODUTO
              end
              object dbedtPRD_CUSTO2: TJvDBCalcEdit
                Left = 86
                Top = 33
                Width = 70
                Height = 21
                Flat = False
                ParentFlat = False
                Color = 16765650
                DecimalPlaces = 4
                DisplayFormat = ',0.0000'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ShowButton = False
                TabOrder = 1
                DisabledColor = clCream
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtPRD_CUSTO2Exit
                DataField = 'PRD_CUSTO2'
                DataSource = DMProduto.dsTB_PRODUTO
              end
              object cxDBTextEdit7: TcxDBTextEdit
                Left = 162
                Top = 33
                DataBinding.DataField = 'FC_CUSTO_TOTAL'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.CharCase = ecUpperCase
                Properties.MaxLength = 14
                Properties.ReadOnly = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                StyleDisabled.Color = 8454143
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 70
              end
            end
            object pnl21: TPanel
              Left = 5
              Top = 5
              Width = 984
              Height = 62
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              object grp3: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 0
                Width = 402
                Height = 62
                Margins.Top = 0
                Margins.Bottom = 0
                Align = alClient
                Caption = '| Produto |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
                object Label99: TLabel
                  Left = 10
                  Top = 17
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
                object cxDBTextEdit5: TcxDBTextEdit
                  Left = 10
                  Top = 33
                  DataBinding.DataField = 'PRD_DESCRICAO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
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
                  Width = 301
                end
              end
              object GroupBox7: TGroupBox
                AlignWithMargins = True
                Left = 411
                Top = 0
                Width = 400
                Height = 62
                Margins.Top = 0
                Margins.Bottom = 0
                Align = alRight
                Caption = '| Valores |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
                object Label92: TLabel
                  Left = 92
                  Top = 17
                  Width = 62
                  Height = 13
                  Caption = 'Atacado (%)'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object Label93: TLabel
                  Left = 244
                  Top = 17
                  Width = 42
                  Height = 13
                  Caption = 'Loja (%)'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object Label96: TLabel
                  Left = 168
                  Top = 17
                  Width = 64
                  Height = 13
                  Caption = 'Atacado (R$)'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object Label97: TLabel
                  Left = 320
                  Top = 17
                  Width = 44
                  Height = 13
                  Caption = 'Loja (R$)'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object lbl15: TLabel
                  Left = 10
                  Top = 17
                  Width = 31
                  Height = 13
                  Caption = 'Varejo'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object dbedtFC_PERC_ATACADO: TcxDBTextEdit
                  Left = 92
                  Top = 33
                  DataBinding.DataField = 'FC_PERC_ATACADO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  Enabled = False
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 14
                  Properties.ReadOnly = False
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = 13290239
                  StyleDisabled.Color = clWhite
                  StyleDisabled.TextColor = clWindowText
                  StyleHot.Color = 13290239
                  TabOrder = 1
                  Width = 70
                end
                object dbedtFC_PERC_VAREJO: TcxDBTextEdit
                  Left = 244
                  Top = 33
                  DataBinding.DataField = 'FC_PERC_VAREJO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  Enabled = False
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 14
                  Properties.ReadOnly = False
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.Color = clWhite
                  StyleDisabled.TextColor = clWindowText
                  TabOrder = 2
                  Width = 70
                end
                object dbedtPRD_PRECO_VENDA_ATACADO: TcxDBTextEdit
                  Left = 168
                  Top = 33
                  DataBinding.DataField = 'PRD_PRECO_VENDA_ATACADO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 14
                  Properties.ReadOnly = False
                  Properties.OnChange = dbedtPRD_PRECO_VENDA_ATACADOPropertiesChange
                  Style.Color = 14277119
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clBtnShadow
                  StyleDisabled.Color = 13290239
                  StyleDisabled.TextColor = clWindowText
                  StyleHot.Color = 13290239
                  TabOrder = 3
                  Width = 70
                end
                object dbedtPRD_PRECO_VENDA_VAREJO: TcxDBTextEdit
                  Left = 320
                  Top = 33
                  DataBinding.DataField = 'PRD_PRECO_VENDA_VAREJO'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 14
                  Properties.ReadOnly = False
                  Properties.OnChange = dbedtPRD_PRECO_VENDA_VAREJOPropertiesChange
                  Style.Color = 14811105
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.Color = 14811105
                  StyleDisabled.TextColor = clWindowText
                  TabOrder = 4
                  Width = 70
                end
                object dbedtPRD_PRECO_VENDA1: TJvDBCalcEdit
                  Left = 10
                  Top = 33
                  Width = 76
                  Height = 21
                  Color = 16768185
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  ShowButton = False
                  TabOrder = 0
                  DisabledTextColor = clDefault
                  DisabledColor = clCream
                  DecimalPlacesAlwaysShown = True
                  OnExit = dbedtPRD_PRECO_VENDAExit
                  DataField = 'PRD_PRECO_VENDA'
                  DataSource = DMProduto.dsTB_PRODUTO
                end
              end
              object chckPRD_ESPECIAL: TcxDBCheckBox
                Left = 402
                Top = -4
                Caption = 'Especial'
                DataBinding.DataField = 'PRD_ESPECIAL'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                ParentFont = False
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = 'S'
                Properties.ValueUnchecked = 'N'
                Properties.OnChange = chckPRD_ESPECIALPropertiesChange
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.BorderColor = clWindowText
                StyleDisabled.TextColor = clBtnText
                TabOrder = 2
              end
              object grpShopping: TGroupBox
                AlignWithMargins = True
                Left = 817
                Top = 0
                Width = 164
                Height = 62
                Margins.Top = 0
                Margins.Bottom = 0
                Align = alRight
                Caption = '| Shopping |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 3
                object Label100: TLabel
                  Left = 10
                  Top = 17
                  Width = 43
                  Height = 13
                  Caption = 'Perc (%)'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object Label102: TLabel
                  Left = 86
                  Top = 17
                  Width = 51
                  Height = 13
                  Caption = 'Pre'#231'o (R$)'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object dbedtFC_PERC_SHOPPING: TcxDBTextEdit
                  Left = 10
                  Top = 33
                  DataBinding.DataField = 'FC_PERC_SHOPPING'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  Enabled = False
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 14
                  Properties.ReadOnly = False
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.Color = clWhite
                  StyleDisabled.TextColor = clWindowText
                  TabOrder = 0
                  Width = 70
                end
                object dbedtPRD_PRECO_VENDA_SHOPPING: TcxDBTextEdit
                  Left = 86
                  Top = 33
                  DataBinding.DataField = 'PRD_PRECO_VENDA_SHOPPING'
                  DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
                  Properties.CharCase = ecUpperCase
                  Properties.MaxLength = 14
                  Properties.ReadOnly = False
                  Properties.OnChange = dbedtPRD_PRECO_VENDA_VAREJOPropertiesChange
                  Style.Color = 14811105
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = [fsBold]
                  Style.IsFontAssigned = True
                  StyleDisabled.Color = 14811105
                  StyleDisabled.TextColor = clWindowText
                  TabOrder = 1
                  Width = 70
                end
              end
            end
            object GroupBox1: TGroupBox
              Left = 833
              Top = 67
              Width = 156
              Height = 62
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alRight
              Caption = '|Etiqueta |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              object Image2: TImage
                Left = 10
                Top = 17
                Width = 140
                Height = 17
                Center = True
                Enabled = False
                Picture.Data = {
                  0B546478504E47496D61676589504E470D0A1A0A0000000D49484452000000E1
                  0000005C0802000000178545860000000467414D410000B18F0BFC6105000000
                  097048597300000EC300000EC301C76FA86400000EEE49444154785EEDDA4D96
                  5BC5B64561FEA1C6A04A0FE800FDA02D748026BBC6C098CB0DF65CD698CEAD88
                  CC38B66C81CE575A9E3B8F959685CD7D8FCFFE3E9DEEDBF9193DDDBBF3337ABA
                  77E767F474EFCECFE8E9DE9D9FD1D3BD3BF819FDACCC367A011D2E6CA323A924
                  15176F502C07C9A1B8F40D8AB9AF77E7ABB7F54EB11C8A0BDBDCD9A0580EC585
                  8D59818BF79623CF0C7EBDBED10BE870611B1D4925A9B878836239480EC5A56F
                  50CC7DBD3B5FBDAD778AE5505CD8E6CE06C572282E6CCC0A5CBCB71C7966F0EB
                  F58D5E40870BDBE8482A49C5C51B14CB4172282E7D8362EEEBDDF9EA6DBD532C
                  87E2C236773628964371616356E0E2BDE5C833835FAF6FF4023A5CD846475249
                  2A2EDEA0580E924371E91B14735FEFCE576FEB9D62391417B6B9B341B11C8A0B
                  1BB30217EF2D479E19FC7A7DA317D0E1C2363A924A5271F106C572901C8A4BDF
                  A098FB7A77BE7A5BEF14CBA1B8B0CD9D0D8AE5505CD89815B8786F39F2CCE0D7
                  EB1BBD800E17B6D19154928A8B37289683E4505CFA06C5DCD7BBF3D5DB7AA758
                  0EC5856DEE6C502C87E2C2C6ACC0C57BCB916706BF5EDFE80574B8B08D8EA492
                  545CBC41B11C2487E2D23728E6BEDE9DAFDED63BC572282E6C73678362391417
                  3666052EDE5B8E3C33F8F5FA462FA0C3856D742495A4E2E20D8AE520391497BE
                  4131F7F5EE7CF5B6DE29964371619B3B1B14CBA1B8B0312B70F1DE72E499C1AF
                  D7377A011D2E6CA323A92415176F502C07C9A1B8F40D8AB9AF77E7ABB7F54EB1
                  1C8A0BDBDCD9A0580EC5858D59818BF79623CF0C7EBDBED10BE870611B1D4925
                  A9B878836239480EC5A56F50CC7DBD3B5FBDAD778AE5505CD8E6CE06C572282E
                  6CCC0A5CBCB71C7966F0EBF58D5E40870BDBE8482A49C5C51B14CB4172282E7D
                  8362EEEBDDF9EA6DBD532C87E2C236773628964371616356E0E2BDE5C833835F
                  AF6FF4023A5CD8464752492A2EDEA0580E924371E91B14735FEFCE576FEB9D62
                  391417B6B9B341B11C8A0B1BB30217EF2D479E19FC7A7DA317D0E1C2363A924A
                  5271F106C572901C8A4BDFA098FB7A77BE7A5BEF14CBA1B8B0CD9D0D8AE5505C
                  D89815B8786F39F2CCE0D7EB1BBD800E17B6D19154928A8B37289683E4505CFA
                  06C5DCD7BBF3D5DB7AA7580EC5856DEE6C502C87E2C2C6ACC0C57BCB916706BF
                  5EDFE80574B8B08D8EA492545CBC41B11C2487E2D23728E6BEDE9DAFDED63BC5
                  72282E6C736783623914173666052EDE5B8E3C33F8F5FA462FA0C3856D742495
                  A4E2E20D8AE520391497BE4131F7F5EE7CF5B6DE29964371619B3B1B14CBA1B8
                  B0312B70F1DE72E499C1AFD7377A011D2E6CA323A92415176F502C07C9A1B8F4
                  0D8AB9AF77E7ABB7F54EB11C8A0BDBDCD9A0580EC5858D59818BF79623CF0C7E
                  BDBED10BE870611B1D4925A9B878836239480EC5A56F50CC7DBD3B5FBDAD778A
                  E5505CD8E6CE06C572282E6CCC0A5CBCB71C7966F0EBF58D5E40870BDBE8482A
                  49C5C51B14CB4172282E7D8362EEEBDDF9EA6DBD532C87E2C236773628964371
                  616356E0E2BDE5C833835FAF6FF4023A5CD8464752492A2EDEA0580E924371E9
                  1B14735FEFCE576FEB9D62391417B6B9B341B11C8A0B1BB30217EF2D479E19FC
                  7A7DA317D0E1C2363A924A5271F106C572901C8A4BDFA098FB7A77BE7A5BEF14
                  CBA1B8B0CD9D0D8AE5505CD89815B8786F39F2CCE0D7EB1BBD800E17B6D19154
                  928A8B37289683E4505CFA06C5DCD7BBF3D5DB7AA7580EC5856DEE6C502C87E2
                  C2C6ACC0C57BCB916706BF5EDFE80574B8B08D8EA492545CBC41B11C2487E2D2
                  3728E6BEDE9DAFDED63BC572282E6C736783623914173666052EDE5B8E3C33F8
                  F5FA462FA0C3856D742495A4E2E20D8AE520391497BE4131F7F5EE7CF5B6DE29
                  964371619B3B1B14CBA1B8B0312B70F1DE72E499C1AFD7377A011D2E6CA323A9
                  2415176F502C07C9A1B8F40D8AB9AF77E7ABB7F54EB11C8A0BDBDCD9A0580EC5
                  858D59818BF79623CF0C7EBDBED10BE870611B1D4925A9B878836239480EC5A5
                  6F50CC7DBD3B5FBDAD778AE5505CD8E6CE06C572282E6CCC0A5CBCB71C7966F0
                  EBF58D5E40870BDBE8482A49C5C51B14CB4172282E7D8362EEEBDDF9EA6DBD53
                  2C87E2C236773628964371616356E0E2BDE5C833835FAF6FF4023A5CD8464752
                  492A2EDEA0580E924371E91B14735FEFCE576FEB9D62391417B6B9B341B11C8A
                  0B1BB30217EF2D479E19FC7A7DA317D0E1C2363A924A5271F106C572901C8A4B
                  DFA098FB7A77BE7A5BEF14CBA1B8B0CD9D0D8AE5505CD89815B8786F39F2CCE0
                  D7EB1BBD800E17B6D19154928A8B37289683E4505CFA06C5DCD7BBF3D5DB7AA7
                  580EC5856DEE6C502C87E2C2C6ACC0C57BCB916706BF5EDFE80574B8B08D8EA4
                  92545CBC41B11C2487E2D23728E6BEDE9DAFDED63BC572282E6C736783623914
                  173666052EDE5B8E3C33F8F5FA462FA0C3856D742495A4E2E20D8AE520391497
                  BE4131F7F5EE7CF5B6DE29964371619B3B1B14CBA1B8B0312B70F1DE72E499C1
                  AFD7377A011D2E6CA323A92415176F502C07C9A1B8F40D8AB9AF77E7ABB7F54E
                  B11C8A0BDBDCD9A0580EC5858D59818BF79623CF0C7EBDBED10BE870611B1D49
                  25A9B878836239480EC5A56F50CC7DBD3B5FBDAD778AE5505CD8E6CE06C57228
                  2E6CCC0A5CBCB71C7966F0EBF58D5E40870BDBE8482A49C5C51B14CB4172282E
                  7D8362EEEBDDF9EA6DBD532C87E2C236773628964371616356E0E2BDE5C83383
                  5FAF6FF4023A5CD8464752492A2EDEA0580E924371E91B14735FEFCE576FEB9D
                  62391417B6B9B341B11C8A0B1BB30217EF2D479E19FC7A7DA317D0E1C2363A92
                  4A5271F106C572901C8A4BDFA098FB7A77BE7A5BEF14CBA1B8B0CD9D0D8AE550
                  5CD89815B8786F39F2CCE0D7EB1BBD800E17B6D19154928A8B37289683E4505C
                  FA06C5DCD7BBF3D5DB7AA7580EC5856DEE6C502C87E2C2C6ACC0C57BCB916706
                  BF5EDFE80574B8B08D8EA492545CBC41B11C2487E2D23728E6BEDE9DAFDED63B
                  C572282E6C736783623914173666052EDE5B8E3C33F8F5FA462FA0C3856D7424
                  95A4E2E20D8AE520391497BE4131F7F5EE7CF5B6DE29964371619B3B1B14CBA1
                  B8B0312B70F1DE72E499C1AFD7377A011D2E6CA323A92415176F502C07C9A1B8
                  F40D8AB9AF77E7ABB7F54EB11C8A0BDBDCD9A0580EC5858D59818BF79623CF0C
                  7EBDBED10BE870611B1D4925A9B878836239480EC5A56F50CC7DBD3B5FBDAD77
                  8AE5505CD8E6CE06C572282E6CCC0AFAD7B0B71C7966F0EBF50D5F8D0E17B6D1
                  9154928A8B37289683E4505CFA0657735FEFCE576FEB9D62391417B6B9B341B1
                  1C8A0B1BB30217EF2D479E193EFFFCF3ABAFCD462FA0C3856D742495A4E2E20D
                  8AE520391497BE4131F7F5EE7CF5B6DE29964371619B3B1B14CBA1B8B0312B70
                  F1DE72E499E1FC8C9AFB7A77BE7A5BEF14CBA1B8B0CD9D0D8AE5505CD89815B8
                  786F39F2CC303EA303DBAFCD462FA0C3856D742495A4E2E20D8AE520391497BE
                  4131F7F5EE7CF5B6DE29964371619B3B1B14CBA1B8B0312B70F1DE72E499E18B
                  2FBE383FA317EEEBDDF9EA6DBD532C87E2C236773628964371616356E0E2BDE5
                  C833C3975F7E797E462FDCD7BBF3D5DB7AA7580EC5856DEE6C502C87E2C2C6AC
                  C0C57BCB916786AFBEFA6AFC51CAF66BB3D10BE870611B1D4925A9B878836239
                  480EC5A56F50CC7DBD3B5FBDAD778AE5505CD8E6CE06C572282E6CCC0A5CBCB7
                  5C7FE67FE5CD9B377FFDF5D71894D7AF5F731DBEFEFAEBF3337AE1BEDE9DAFDE
                  D63BC572282E6C736783623914173666052EDE5BA6CF8C0F251FD0811F32F0CD
                  37DF9C9FD10BF7F5EE7CF5B6DE29964371619B3B1B14CBA1B8B0312B70F1DEF2
                  D267FC011DBEFDF6DBF1AFA46CBF361BBD800E17B6D19154928A8B37289683E4
                  505CFA06C5DCD7BBF3D5DB7AA7580EC5856DEE6C502C87E2C2C6ACC0C57BCB4B
                  9F393FA31714735FEFCE576FEB9D62391417B6B9B341B11C8A0B1BB30217EF2D
                  CF3FF3E4D389F3336AEEEBDDF9EA6DBD532C87E2C236773628964371616356E0
                  E2BDE5F967B63EA38FCCEF83F723F3FBE0BDE59967C607F4FC8CBE90DF07EF47
                  E6F7C17BCBEA99AB9F4E9C9FD1CEEF83F723F3FBE0BDE5E0FB787E463BBF0FDE
                  8FCCEF83F796679E99FD517A7E463BBF0FDE8FCCEF83F796D5338BBFEB67FF37
                  FC47E6F7C1FB91F97DF0DEB27A66F1199DFDFF421F99DF07EF47E6F7C17BCBF4
                  99F1015D7C4667FF4DC923F3FB30C6E5BF0B7B644FDE93CBDE72F0B335FE65F4
                  EA7F9BF7C8FC3E8C3767FC63CC7E64E37DB8BC277E7FB65C7F66F127285EF819
                  7DF5EAD59B376FF8237948FD58D62FCAF522B5792D7FFCF147EA357E1FC6FBF3
                  FDF7DFB3AFCAAB9624B9FCD73C33F9BAB752DF4A6D727E2BB5C9F9ADD426E7B7
                  52DFF541FE2CBBE167F4F7DF7FBFFCA77DFF52F5E6BF63FC23975BE3F7E1BBEF
                  BEFBE9A79FD84FE4276A722E4F7EF8C1F18A437E2C39BC2BB7A5F165FDCD19FF
                  A05EFE3EF1FBB365FA195D7F67E3337A79BDABAF7DF9E3333FFEAF18BFA2D9C7
                  D4EFC30F3FFCF0CB2FBFB01FC4D5DFEE9F7FFEF9F2F789DF9F2D479E199EFD8C
                  F66FF7AAABBFB0C33EECCF36337B09BF0F3FFEF8E3AFBFFECA7E1CFDFDFFEDB7
                  DF2E7F9FF8FDD972F033FAACFEED0E57E347F0C2177DE1B737BE66FCBB697EF0
                  11F56FAF974FEB46DFCFAD3EA3FC5D9F1FBCF5E4D7F0E487B7E3175ABCE2932F
                  BBEC2746FF549FD1AC7B75A3EFF0569FD1A17FC75BBF861BFD82C74FFB9E3FF3
                  78FC937C466FC1EF86F7138B93BDE46B0EB8E167F489AD5F40BD2737F9050FEF
                  F9338FC73FEC67F476BFD22DFFBCE393EF6471BA78C9D71CF3F1FE1C1D3F5CFC
                  1F6E2EC66FFF455253EFC6D3B7E36ABC85F12A8BEFED3FE955C90F266EF7E6DF
                  EA333A7E17FB37FDCF87E8DAAF64C4F1F11D8F5CFE2DB6BE70FA6BBE7ABD1A6F
                  61BCCAFD7F469FBC1BFC10493B9EFD8C1EFB695FE8269FD1F15BB8F5BBC87B87
                  A4A5AB5F793562713A60FC54FF8ACF68FF5B6B7CDBFC293050BC17EAF7F393FD
                  926FF2197DE1AFFCA319BF3197DFB0F7FFDEC6E37FFEF9677E70C75EF2CBAC37
                  E3837DD98D7CBCFFCDF4098DF7F7F2197DFF3F12FCB3EDAADFEB3BFAA7F75FE1
                  4E3FA337FD8D7CCF8FE9FB7C6FF511BDFEF8E2F4E03EF167B4FFC65086FCF89A
                  67BF608DC787FCB84AD60B6C7D7157AFFC5E3FC3A3B9D567F4D3FE36F03918F2
                  E33BF3F1BF375EB1CB597278576E2569225FF441FD37FF7D74BC59E36FF31BBD
                  651F53FDBE7F985F05FF8633FE4DFAD99F93AFBC487D2B552E3FE7902FFAA01E
                  E27F339DFED5CECFE8E9DE9D9FD1D3BD3B3FA3A77B777E464FF7EEFC8C9EEEDB
                  DF7FFF1FA35914B2B27EFC300000000049454E44AE426082}
              end
              object lblBar1: TLabel
                Left = 10
                Top = 34
                Width = 40
                Height = 16
                Alignment = taCenter
                AutoSize = False
                Caption = '99999'
                Font.Charset = ANSI_CHARSET
                Font.Color = clRed
                Font.Height = -11
                Font.Name = 'Times New Roman'
                Font.Style = []
                ParentFont = False
              end
              object lblBar2: TLabel
                Left = 56
                Top = 34
                Width = 40
                Height = 16
                Alignment = taCenter
                AutoSize = False
                Caption = '99999'
                Font.Charset = ANSI_CHARSET
                Font.Color = clGreen
                Font.Height = -11
                Font.Name = 'Times New Roman'
                Font.Style = []
                ParentFont = False
              end
              object lblBar3: TLabel
                Left = 102
                Top = 34
                Width = 48
                Height = 16
                Alignment = taCenter
                AutoSize = False
                Caption = '999999'
                Font.Charset = ANSI_CHARSET
                Font.Color = clBlue
                Font.Height = -11
                Font.Name = 'Times New Roman'
                Font.Style = []
                ParentFont = False
              end
              object lblBarDescricao: TLabel
                Left = 10
                Top = 46
                Width = 140
                Height = 14
                Alignment = taCenter
                AutoSize = False
                Caption = '99999'
                Font.Charset = ANSI_CHARSET
                Font.Color = clMaroon
                Font.Height = -8
                Font.Name = 'Times New Roman'
                Font.Style = []
                ParentFont = False
                Layout = tlCenter
              end
            end
            object GroupBox8: TGroupBox
              Left = 372
              Top = 67
              Width = 128
              Height = 62
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alLeft
              Caption = '| C'#243'digo de Barras |'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 4
              object dbedtPRDC_COD_BARRAS: TcxDBTextEdit
                Left = 10
                Top = 33
                DataBinding.DataField = 'PRDC_COD_BARRAS'
                DataBinding.DataSource = DMProduto.dsLISTA_CODIGO_BARRAS
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.CharCase = ecUpperCase
                Properties.MaxLength = 14
                Properties.ReadOnly = False
                Style.Color = clInfoBk
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 108
              end
            end
          end
          object pnl3: TPanel
            Left = 1
            Top = 135
            Width = 994
            Height = 467
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnl6'
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ShowCaption = False
            TabOrder = 1
            object grp1: TGroupBox
              AlignWithMargins = True
              Left = 8
              Top = 8
              Width = 241
              Height = 451
              Align = alLeft
              Caption = '| Saldo atual |'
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
              object cxgrdListaEstoque: TcxGrid
                AlignWithMargins = True
                Left = 8
                Top = 21
                Width = 225
                Height = 387
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object cxgrdbtblvw3: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  OnFocusedRecordChanged = cxgrdbtblvwUnidadeFocusedRecordChanged
                  DataController.DataSource = DMProduto.dsLISTA_ESTOQUES
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'PRDM_SEQUENCIA'
                    end>
                  DataController.Summary.SummaryGroups = <>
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
                  object cxgrdbclmncxgrdbtblvw3TIPM_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'TIPM_DESCRICAO'
                    VisibleForEditForm = bFalse
                    Width = 100
                  end
                  object cxgrdbclmncxgrdbtblvw3ESTOQUE_PRODUTO: TcxGridDBColumn
                    DataBinding.FieldName = 'ESTOQUE_PRODUTO'
                    Width = 87
                  end
                end
                object cxgrdlvl5: TcxGridLevel
                  GridView = cxgrdbtblvw3
                end
              end
              object pnl20: TPanel
                Left = 5
                Top = 411
                Width = 231
                Height = 35
                Align = alBottom
                BevelOuter = bvNone
                TabOrder = 1
                object btnIncluirBijouteria: TBitBtn
                  Left = 0
                  Top = 0
                  Width = 115
                  Height = 35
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
                  Spacing = 2
                  TabOrder = 0
                  OnClick = btnIncluirBijouteriaClick
                end
                object btnAlterarBijouteria: TBitBtn
                  Left = 115
                  Top = 0
                  Width = 115
                  Height = 35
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
                  OnClick = btnAlterarBijouteriaClick
                end
              end
            end
            object grp2: TGroupBox
              AlignWithMargins = True
              Left = 255
              Top = 8
              Width = 731
              Height = 451
              Align = alClient
              Caption = '| Movimenta'#231#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object cxGrid2: TcxGrid
                AlignWithMargins = True
                Left = 5
                Top = 59
                Width = 721
                Height = 387
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object cxGridDBTableView3: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataModeController.GridMode = True
                  DataController.DataModeController.GridModeBufferCount = 30
                  DataController.DataModeController.SyncMode = False
                  DataController.DataSource = DMProduto.dsLISTA_SETOR_MOV
                  DataController.Filter.Options = [fcoCaseInsensitive]
                  DataController.Filter.OnChanged = cxgrdbtblvwMovProdutoDataControllerFilterChanged
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'PRDM_SEQUENCIA'
                      Column = cxgrdbclmnPRDM_SEQUENCIA
                    end>
                  DataController.Summary.SummaryGroups = <>
                  FilterRow.Visible = True
                  FilterRow.ApplyChanges = fracDelayed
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
                  OnColumnHeaderClick = cxgrdbtblvwMovProdutoColumnHeaderClick
                  object cxgrdbclmnPRDM_SEQUENCIA: TcxGridDBColumn
                    Caption = 'Seq.'
                    DataBinding.FieldName = 'PRDM_SEQUENCIA'
                    Width = 46
                  end
                  object cxgrdbclmnPRDM_TIPO: TcxGridDBColumn
                    Caption = 'Tipo'
                    DataBinding.FieldName = 'PRDM_TIPO'
                    Width = 43
                  end
                  object cxgrdbclmnPRDM_DT_MOVIMENTO: TcxGridDBColumn
                    Caption = 'Dt. Movimento'
                    DataBinding.FieldName = 'PRDM_DT_MOVIMENTO'
                    Width = 79
                  end
                  object cxgrdbclmnPRDM_QUANTIDADE: TcxGridDBColumn
                    Caption = 'Quantidade'
                    DataBinding.FieldName = 'PRDM_QUANTIDADE'
                    Width = 72
                  end
                  object cxgrdbclmnESTOQUE_ATUAL: TcxGridDBColumn
                    Caption = 'Estoque Geral'
                    DataBinding.FieldName = 'ESTOQUE_ATUAL'
                    Width = 83
                  end
                  object cxgrdbclmnPRDM_HISTORICO: TcxGridDBColumn
                    Caption = 'Hist'#243'rico'
                    DataBinding.FieldName = 'PRDM_HISTORICO'
                    Width = 414
                  end
                  object cxgrdbclmnPRDM_CUSTO_DIA: TcxGridDBColumn
                    Caption = 'Custo Dia'
                    DataBinding.FieldName = 'PRDM_CUSTO_DIA'
                    Styles.Content = cxstylCor3
                    Width = 80
                  end
                  object cxgrdbclmnPRDM_CUSTO_DIA_TOTAL: TcxGridDBColumn
                    Caption = 'Custo Total'
                    DataBinding.FieldName = 'PRDM_CUSTO_DIA_TOTAL'
                    Styles.Content = cxstylCor3
                    Width = 80
                  end
                  object cxgrdbclmnPRDM_CUSTO_UN: TcxGridDBColumn
                    Caption = 'Custo M'#233'dio'
                    DataBinding.FieldName = 'PRDM_CUSTO_UN'
                    VisibleForEditForm = bTrue
                    Width = 80
                  end
                  object cxgrdbclmnPRDM_CUSTO: TcxGridDBColumn
                    Caption = 'M'#233'dio Total'
                    DataBinding.FieldName = 'PRDM_CUSTO'
                    Width = 80
                  end
                  object cxgrdbclmnPRDM_ORIGEM_MOVIMENTO: TcxGridDBColumn
                    Caption = 'Origem'
                    DataBinding.FieldName = 'PRDS_ORIGEM_MOVIMENTO'
                    DataBinding.IsNullValueType = True
                  end
                  object cxgrdbclmnPRDM_ORIGEM_NUMERO: TcxGridDBColumn
                    Caption = 'C'#243'd. Origem'
                    DataBinding.FieldName = 'PRDM_ORIGEM_NUMERO'
                    Width = 68
                  end
                  object cxgrdbclmnPRDM_DT_LANCAMENTO: TcxGridDBColumn
                    Caption = 'Data Hora Lan'#231'amento'
                    DataBinding.FieldName = 'PRDM_DT_LANCAMENTO'
                    Width = 144
                  end
                  object cxgrdbclmnPRDM_USUARIO: TcxGridDBColumn
                    Caption = 'Usu'#225'rio'
                    DataBinding.FieldName = 'PRDM_USUARIO'
                  end
                  object cxgrdbclmnUSU_NOME: TcxGridDBColumn
                    Caption = 'Nome Usu'#225'rio'
                    DataBinding.FieldName = 'USU_NOME'
                    Width = 269
                  end
                end
                object cxGridLevel5: TcxGridLevel
                  GridView = cxGridDBTableView3
                end
              end
              object pnl19: TPanel
                Left = 2
                Top = 15
                Width = 727
                Height = 41
                Align = alTop
                BevelOuter = bvNone
                TabOrder = 1
                object Label94: TLabel
                  Left = 11
                  Top = 15
                  Width = 27
                  Height = 13
                  Caption = 'Inicial'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label95: TLabel
                  Left = 142
                  Top = 15
                  Width = 22
                  Height = 13
                  Caption = 'Final'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtDtIniMov: TJvDateEdit
                  Left = 41
                  Top = 11
                  Width = 94
                  Height = 21
                  CheckOnExit = True
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowNullDate = False
                  TabOrder = 0
                end
                object edtDtFimMov: TJvDateEdit
                  Left = 167
                  Top = 11
                  Width = 94
                  Height = 21
                  CheckOnExit = True
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowNullDate = False
                  TabOrder = 1
                end
                object btnFiltrarMovimentoSetor: TBitBtn
                  Left = 267
                  Top = 7
                  Width = 122
                  Height = 29
                  Caption = 'Filtrar [F1]'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Glyph.Data = {
                    36040000424D3604000000000000360000002800000010000000100000000100
                    2000000000000004000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000030000000D000000190000001A0000
                    000E000000030000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000D112B4A8C1A4E9CF6194D9BF60F28
                    478D0000000E0000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000172762ABFFD6EDF7FF5DB1E5FF225C
                    A5FF000000190000000000000000000000000000000000000000000000000000
                    000000000000000000000000000000000019255FA9FFC1E6F5FF56AEE3FF2058
                    A3FF0000001B0000000000000000000000000000000000000000000000000000
                    000000000000000000000000000000000017235CA7FFABE2F6FF4DABE4FF1F56
                    A2FF000000190000000000000000000000000000000000000000000000000000
                    00000000000000000000000000020000001B225BA6FF8FD6F4FF45A5E1FF1E54
                    A1FF0000001E0000000200000000000000000000000000000000000000000000
                    00000000000000000005000102160F28498A225AA6FF77CAEEFF3BA0DEFF1E53
                    A1FF081E3F8D0001021800000006000000010000000000000000000000000000
                    000000000005040B112D22568DD03B81C4FF4E96D2FF4AA1D9FF3592D1FF2F7E
                    C6FF2465B0FF113A76D202070E31000000070000000100000000000000000000
                    0004060F18332F70AFEE569FD6FF7CC0E8FF93CFEFFF5BBFE9FF41ADDFFF3287
                    CEFF3485D2FF3181C9FF1A5095EF030A14390000000500000000000000010000
                    000B265D8FC962ACDDFF86CDEFFFC3EAF9FFA8E2F8FF6BCFF0FF47BAE6FF398F
                    D4FF2F7ACBFF3C92DBFF368ACFFF17417BCD0000000F00000001000000030E23
                    34534992CCFF8BD2F1FFBAE9F9FFE2F7FDFFAFE7F9FF72D4F2FF4ABFE8FF3F98
                    D8FF2B73C8FF3486D2FF43A2E2FF2A70BAFF09182E5A00000005000000062252
                    7AA96BB6E1FF99E1F7FFDFF7FDFFF5FCFFFFB1EBFBFF76D7F3FF4DC5EAFF47A2
                    DEFF2A72C6FF2F7ACBFF44A2E4FF3891D4FF163C6CAE0000000A00000007357D
                    B5EC91D5F2FFC5EFFBFFF1FCFEFFEBFAFDFFE4F9FDFFDFF8FDFFDAF7FDFFD5F6
                    FDFFC7ECF9FFA1D1EEFF86CBF1FF4FADE5FF21599FEC0000000C000000053C8B
                    C8FFF2FAFDFFB9C6E2FF6884C0FF3C64B1FF0F43A4FF1451ADFF1B60B8FF2471
                    C1FF529CD6FF76BBE6FFAAE0F4FFC5F0FBFF2665B0FE0000000A000000021530
                    455E468DC1F093C7E7FFC7E6F4FFE4F4FBFFE8F7FCFFF4FCFEFFEFFBFDFFD6F2
                    FAFFCAEBF8FFA6D6EFFF71AFDCFF316FB0F10D233D6400000004000000000000
                    000203070A111633476026577BA1316F9FCF3275AADE3885C4FF3681C2FF2D6C
                    A5DE286298D11D4872A410284164020509150000000400000001}
                  ParentFont = False
                  TabOrder = 2
                  OnClick = btnFiltrarMovimentoSetorClick
                end
              end
            end
          end
        end
      end
      object tsPetShop: TcxTabSheet
        Caption = 'Pet Shop'
        ImageIndex = 13
        object pnlPetShop: TPanel
          Left = 0
          Top = 0
          Width = 996
          Height = 603
          Align = alClient
          TabOrder = 0
          object pnlAgenda: TPanel
            Left = 1
            Top = 1
            Width = 994
            Height = 72
            Align = alTop
            TabOrder = 0
            object grpInformacao: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 986
              Height = 64
              Align = alClient
              Caption = '| Informa'#231#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object Label98: TLabel
                Left = 760
                Top = 20
                Width = 40
                Height = 13
                Caption = 'Validade'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl20: TLabel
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
              object lbl25: TLabel
                Left = 111
                Top = 20
                Width = 46
                Height = 13
                Caption = 'Descri'#231#227'o'
                FocusControl = dbedtPRD_DESCRICAO1
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label101: TLabel
                Left = 843
                Top = 20
                Width = 41
                Height = 13
                Caption = 'Agendar'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtPRD_BALANCA_VALIDADE1: TJvDBCalcEdit
                Left = 760
                Top = 36
                Width = 77
                Height = 21
                Flat = False
                ParentFlat = False
                DecimalPlaces = 0
                DisplayFormat = '0'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                DecimalPlacesAlwaysShown = True
                DataField = 'PRD_BALANCA_VALIDADE'
                DataSource = DMProduto.dsTB_PRODUTO
              end
              object dbedtPRD_ID1: TcxDBTextEdit
                Left = 10
                Top = 36
                DataBinding.DataField = 'PRD_ID'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO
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
                TabOrder = 1
                Width = 95
              end
              object dbedtPRD_DESCRICAO1: TcxDBTextEdit
                Left = 111
                Top = 36
                DataBinding.DataField = 'PRD_DESCRICAO'
                DataBinding.DataSource = DMProduto.dsTB_PRODUTO
                Enabled = False
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 643
              end
              object dbcbbPRD_ESPECIAL: TJvDBComboBox
                Left = 843
                Top = 36
                Width = 53
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'PRD_ESPECIAL'
                DataSource = DMProduto.dsTB_PRODUTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = '2'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'SIM'
                  'NAO')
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
          object pnlAgendamento: TPanel
            Left = 1
            Top = 73
            Width = 994
            Height = 529
            Align = alClient
            TabOrder = 1
            object grp21: TGroupBox
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 986
              Height = 521
              Align = alClient
              Caption = '| Agendamento |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object cxgrdListaAgendamento: TcxGrid
                AlignWithMargins = True
                Left = 5
                Top = 59
                Width = 976
                Height = 457
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object cxgrdbtblvw5: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataModeController.GridMode = True
                  DataController.DataModeController.GridModeBufferCount = 30
                  DataController.DataModeController.SyncMode = False
                  DataController.DataSource = DMProduto.dsLISTA_AGENDAMENTO
                  DataController.Filter.Options = [fcoCaseInsensitive]
                  DataController.Filter.OnChanged = cxgrdbtblvwMovProdutoDataControllerFilterChanged
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'PRDM_SEQUENCIA'
                    end>
                  DataController.Summary.SummaryGroups = <>
                  FilterRow.Visible = True
                  FilterRow.ApplyChanges = fracDelayed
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
                  OnColumnHeaderClick = cxgrdbtblvwMovProdutoColumnHeaderClick
                  object cxgrdbclmncxgrdbtblvw5AGD_ID_AGE: TcxGridDBColumn
                    Caption = 'C'#243'digo'
                    DataBinding.FieldName = 'AGD_ID_AGE'
                  end
                  object cxgrdbclmncxgrdbtblvw5AGD_START_AGE: TcxGridDBColumn
                    Caption = 'Agendado para'
                    DataBinding.FieldName = 'AGD_START_AGE'
                  end
                  object cxgrdbclmncxgrdbtblvw5AGD_CLIENTE: TcxGridDBColumn
                    Caption = 'C'#243'd. Cliente'
                    DataBinding.FieldName = 'AGD_CLIENTE'
                    Width = 71
                  end
                  object cxgrdbclmncxgrdbtblvw5AGD_CAPTION: TcxGridDBColumn
                    Caption = 'Raz'#227'o Social'
                    DataBinding.FieldName = 'AGD_CAPTION'
                    Width = 513
                  end
                end
                object cxgrdlvl8: TcxGridLevel
                  GridView = cxgrdbtblvw5
                end
              end
              object pnl191: TPanel
                Left = 2
                Top = 15
                Width = 982
                Height = 41
                Align = alTop
                BevelOuter = bvNone
                TabOrder = 1
                object lbl16: TLabel
                  Left = 11
                  Top = 15
                  Width = 27
                  Height = 13
                  Caption = 'Inicial'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object lbl19: TLabel
                  Left = 142
                  Top = 15
                  Width = 22
                  Height = 13
                  Caption = 'Final'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object edtDtIniAgenda: TJvDateEdit
                  Left = 41
                  Top = 11
                  Width = 94
                  Height = 21
                  CheckOnExit = True
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowNullDate = False
                  TabOrder = 0
                end
                object edtDtFimAgenda: TJvDateEdit
                  Left = 167
                  Top = 11
                  Width = 94
                  Height = 21
                  CheckOnExit = True
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowNullDate = False
                  TabOrder = 1
                end
                object btnFiltrarAgenda: TBitBtn
                  Left = 267
                  Top = 7
                  Width = 122
                  Height = 29
                  Caption = 'Filtrar [F1]'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Glyph.Data = {
                    36040000424D3604000000000000360000002800000010000000100000000100
                    2000000000000004000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000030000000D000000190000001A0000
                    000E000000030000000000000000000000000000000000000000000000000000
                    00000000000000000000000000000000000D112B4A8C1A4E9CF6194D9BF60F28
                    478D0000000E0000000000000000000000000000000000000000000000000000
                    0000000000000000000000000000000000172762ABFFD6EDF7FF5DB1E5FF225C
                    A5FF000000190000000000000000000000000000000000000000000000000000
                    000000000000000000000000000000000019255FA9FFC1E6F5FF56AEE3FF2058
                    A3FF0000001B0000000000000000000000000000000000000000000000000000
                    000000000000000000000000000000000017235CA7FFABE2F6FF4DABE4FF1F56
                    A2FF000000190000000000000000000000000000000000000000000000000000
                    00000000000000000000000000020000001B225BA6FF8FD6F4FF45A5E1FF1E54
                    A1FF0000001E0000000200000000000000000000000000000000000000000000
                    00000000000000000005000102160F28498A225AA6FF77CAEEFF3BA0DEFF1E53
                    A1FF081E3F8D0001021800000006000000010000000000000000000000000000
                    000000000005040B112D22568DD03B81C4FF4E96D2FF4AA1D9FF3592D1FF2F7E
                    C6FF2465B0FF113A76D202070E31000000070000000100000000000000000000
                    0004060F18332F70AFEE569FD6FF7CC0E8FF93CFEFFF5BBFE9FF41ADDFFF3287
                    CEFF3485D2FF3181C9FF1A5095EF030A14390000000500000000000000010000
                    000B265D8FC962ACDDFF86CDEFFFC3EAF9FFA8E2F8FF6BCFF0FF47BAE6FF398F
                    D4FF2F7ACBFF3C92DBFF368ACFFF17417BCD0000000F00000001000000030E23
                    34534992CCFF8BD2F1FFBAE9F9FFE2F7FDFFAFE7F9FF72D4F2FF4ABFE8FF3F98
                    D8FF2B73C8FF3486D2FF43A2E2FF2A70BAFF09182E5A00000005000000062252
                    7AA96BB6E1FF99E1F7FFDFF7FDFFF5FCFFFFB1EBFBFF76D7F3FF4DC5EAFF47A2
                    DEFF2A72C6FF2F7ACBFF44A2E4FF3891D4FF163C6CAE0000000A00000007357D
                    B5EC91D5F2FFC5EFFBFFF1FCFEFFEBFAFDFFE4F9FDFFDFF8FDFFDAF7FDFFD5F6
                    FDFFC7ECF9FFA1D1EEFF86CBF1FF4FADE5FF21599FEC0000000C000000053C8B
                    C8FFF2FAFDFFB9C6E2FF6884C0FF3C64B1FF0F43A4FF1451ADFF1B60B8FF2471
                    C1FF529CD6FF76BBE6FFAAE0F4FFC5F0FBFF2665B0FE0000000A000000021530
                    455E468DC1F093C7E7FFC7E6F4FFE4F4FBFFE8F7FCFFF4FCFEFFEFFBFDFFD6F2
                    FAFFCAEBF8FFA6D6EFFF71AFDCFF316FB0F10D233D6400000004000000000000
                    000203070A111633476026577BA1316F9FCF3275AADE3885C4FF3681C2FF2D6C
                    A5DE286298D11D4872A410284164020509150000000400000001}
                  ParentFont = False
                  TabOrder = 2
                  OnClick = btnFiltrarAgendaClick
                end
              end
            end
          end
        end
      end
      object tsMovimentacao: TcxTabSheet
        Caption = 'Movimenta'#231#245'es Dep'#243'sito'
        ImageIndex = 1
        object pnlMovimentacoes: TPanel
          Left = 0
          Top = 0
          Width = 996
          Height = 603
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          ShowCaption = False
          TabOrder = 0
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 992
            Height = 47
            Align = alTop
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
            object lblEstoque: TLabel
              Left = 558
              Top = 3
              Width = 66
              Height = 13
              Caption = 'Estoque Total'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label54: TLabel
              Left = 673
              Top = 3
              Width = 59
              Height = 13
              Caption = 'Custo M'#233'dio'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label55: TLabel
              Left = 788
              Top = 4
              Width = 66
              Height = 13
              Caption = 'Valor Estoque'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtESTOQUE_PRODUTO: TJvDBCalcEdit
              Left = 558
              Top = 19
              Width = 109
              Height = 21
              Flat = False
              ParentFlat = False
              Color = clInfoBk
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ReadOnly = True
              TabOrder = 0
              DisabledTextColor = clWindowText
              DecimalPlacesAlwaysShown = True
              DataField = 'ESTOQUE_PRODUTO'
              DataSource = DMProduto.dsTB_PRODUTO
            end
            object dbedtCUSTO_MEDIO: TJvDBCalcEdit
              Left = 673
              Top = 19
              Width = 109
              Height = 21
              Flat = False
              ParentFlat = False
              Color = clCream
              DecimalPlaces = 4
              DisplayFormat = ',0.0000'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ReadOnly = True
              TabOrder = 1
              DisabledColor = clCream
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPRD_PRECO_CUSTOExit
              DataField = 'CUSTO_MEDIO'
              DataSource = DMProduto.dsTB_PRODUTO
            end
            object dbedtFC_VALOR_ESTOQUE: TJvDBCalcEdit
              Left = 788
              Top = 19
              Width = 109
              Height = 21
              Flat = False
              ParentFlat = False
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ReadOnly = True
              TabOrder = 2
              DisabledColor = clCream
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPRD_PRECO_CUSTOExit
              DataField = 'FC_VALOR_ESTOQUE'
              DataSource = DMProduto.dsTB_PRODUTO
            end
            object grpPerido: TGroupBox
              Left = 2
              Top = 2
              Width = 412
              Height = 43
              Align = alLeft
              Caption = '| Filtrar Movimenta'#231#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              object Label2: TLabel
                Left = 13
                Top = 20
                Width = 27
                Height = 13
                Caption = 'Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label3: TLabel
                Left = 152
                Top = 20
                Width = 22
                Height = 13
                Caption = 'Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtDataInicial: TJvDateEdit
                Left = 46
                Top = 16
                Width = 94
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 0
              end
              object edtDataFinal: TJvDateEdit
                Left = 180
                Top = 16
                Width = 94
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 1
              end
              object btnFiltrarMovDep: TBitBtn
                Left = 287
                Top = 11
                Width = 122
                Height = 29
                Caption = 'Filtrar [F1]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  36040000424D3604000000000000360000002800000010000000100000000100
                  2000000000000004000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000030000000D000000190000001A0000
                  000E000000030000000000000000000000000000000000000000000000000000
                  00000000000000000000000000000000000D112B4A8C1A4E9CF6194D9BF60F28
                  478D0000000E0000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000172762ABFFD6EDF7FF5DB1E5FF225C
                  A5FF000000190000000000000000000000000000000000000000000000000000
                  000000000000000000000000000000000019255FA9FFC1E6F5FF56AEE3FF2058
                  A3FF0000001B0000000000000000000000000000000000000000000000000000
                  000000000000000000000000000000000017235CA7FFABE2F6FF4DABE4FF1F56
                  A2FF000000190000000000000000000000000000000000000000000000000000
                  00000000000000000000000000020000001B225BA6FF8FD6F4FF45A5E1FF1E54
                  A1FF0000001E0000000200000000000000000000000000000000000000000000
                  00000000000000000005000102160F28498A225AA6FF77CAEEFF3BA0DEFF1E53
                  A1FF081E3F8D0001021800000006000000010000000000000000000000000000
                  000000000005040B112D22568DD03B81C4FF4E96D2FF4AA1D9FF3592D1FF2F7E
                  C6FF2465B0FF113A76D202070E31000000070000000100000000000000000000
                  0004060F18332F70AFEE569FD6FF7CC0E8FF93CFEFFF5BBFE9FF41ADDFFF3287
                  CEFF3485D2FF3181C9FF1A5095EF030A14390000000500000000000000010000
                  000B265D8FC962ACDDFF86CDEFFFC3EAF9FFA8E2F8FF6BCFF0FF47BAE6FF398F
                  D4FF2F7ACBFF3C92DBFF368ACFFF17417BCD0000000F00000001000000030E23
                  34534992CCFF8BD2F1FFBAE9F9FFE2F7FDFFAFE7F9FF72D4F2FF4ABFE8FF3F98
                  D8FF2B73C8FF3486D2FF43A2E2FF2A70BAFF09182E5A00000005000000062252
                  7AA96BB6E1FF99E1F7FFDFF7FDFFF5FCFFFFB1EBFBFF76D7F3FF4DC5EAFF47A2
                  DEFF2A72C6FF2F7ACBFF44A2E4FF3891D4FF163C6CAE0000000A00000007357D
                  B5EC91D5F2FFC5EFFBFFF1FCFEFFEBFAFDFFE4F9FDFFDFF8FDFFDAF7FDFFD5F6
                  FDFFC7ECF9FFA1D1EEFF86CBF1FF4FADE5FF21599FEC0000000C000000053C8B
                  C8FFF2FAFDFFB9C6E2FF6884C0FF3C64B1FF0F43A4FF1451ADFF1B60B8FF2471
                  C1FF529CD6FF76BBE6FFAAE0F4FFC5F0FBFF2665B0FE0000000A000000021530
                  455E468DC1F093C7E7FFC7E6F4FFE4F4FBFFE8F7FCFFF4FCFEFFEFFBFDFFD6F2
                  FAFFCAEBF8FFA6D6EFFF71AFDCFF316FB0F10D233D6400000004000000000000
                  000203070A111633476026577BA1316F9FCF3275AADE3885C4FF3681C2FF2D6C
                  A5DE286298D11D4872A410284164020509150000000400000001}
                ParentFont = False
                TabOrder = 2
                OnClick = btnFiltrarMovDepClick
              end
            end
          end
          object cxgrdCadastro: TcxGrid
            AlignWithMargins = True
            Left = 5
            Top = 52
            Width = 986
            Height = 546
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdbtblvwMovProduto: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataModeController.GridMode = True
              DataController.DataModeController.GridModeBufferCount = 30
              DataController.DataModeController.SyncMode = False
              DataController.DataSource = DMProduto.dsLISTA_PRODUTO_MOV
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Filter.OnChanged = cxgrdbtblvwMovProdutoDataControllerFilterChanged
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'PRDM_SEQUENCIA'
                  Column = cxgrdbtblvwMovProdutoPRDM_SEQUENCIA
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracDelayed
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
              OnColumnHeaderClick = cxgrdbtblvwMovProdutoColumnHeaderClick
              object cxgrdbtblvwMovProdutoPRDM_SEQUENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDM_SEQUENCIA'
                Width = 46
              end
              object cxgrdbtblvwMovProdutoPRDM_TIPO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDM_TIPO'
                Width = 43
              end
              object cxgrdbtblvwMovProdutoPRDM_DT_MOVIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDM_DT_MOVIMENTO'
                Width = 79
              end
              object cxgrdbtblvwMovProdutoPRDM_QUANTIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'PRDM_QUANTIDADE'
                Width = 72
              end
              object cxgrdbtblvwMovProdutoESTOQUE_ATUAL: TcxGridDBColumn
                DataBinding.FieldName = 'ESTOQUE_ATUAL'
                Width = 83
              end
              object cxgrdbtblvwMovProdutoPRDM_HISTORICO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDM_HISTORICO'
                Width = 414
              end
              object gridItensDBTableView1PRDM_CUSTO_DIA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDM_CUSTO_DIA'
                Styles.Content = cxstylCor3
                Width = 80
              end
              object gridItensDBTableView1PRDM_CUSTO_DIA_TOTAL: TcxGridDBColumn
                Caption = 'Custo Total'
                DataBinding.FieldName = 'PRDM_CUSTO_DIA_TOTAL'
                Styles.Content = cxstylCor3
                Width = 80
              end
              object gridItensDBTableView1PRDM_CUSTO_UN: TcxGridDBColumn
                Caption = 'Custo M'#233'dio'
                DataBinding.FieldName = 'PRDM_CUSTO_UN'
                VisibleForEditForm = bTrue
                Width = 80
              end
              object gridItensDBTableView1PRDM_CUSTO: TcxGridDBColumn
                Caption = 'M'#233'dio Total'
                DataBinding.FieldName = 'PRDM_CUSTO'
                Width = 80
              end
              object cxgrdbtblvwMovProdutoPRDM_GRADE: TcxGridDBColumn
                DataBinding.FieldName = 'PRDM_GRADE'
              end
              object cxgrdbtblvwMovProdutoGRA_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'GRA_DESCRICAO'
                Width = 171
              end
              object cxgrdbtblvwMovProdutoESTOQUE_GRADE_ATUAL: TcxGridDBColumn
                DataBinding.FieldName = 'ESTOQUE_GRADE_ATUAL'
                Width = 95
              end
              object cxgrdbtblvwMovProdutoPRDM_ORIGEM_MOVIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDM_ORIGEM_MOVIMENTO'
              end
              object cxgrdbtblvwMovProdutoPRDM_ORIGEM_NUMERO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDM_ORIGEM_NUMERO'
                Width = 68
              end
              object cxgrdbtblvwMovProdutoPRDM_DT_LANCAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDM_DT_LANCAMENTO'
                Width = 144
              end
              object cxgrdbtblvwMovProdutoPRDM_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDM_USUARIO'
              end
              object cxgrdbtblvwMovProdutoUSU_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'USU_NOME'
                Width = 269
              end
            end
            object cxgrdCadastroLevel1: TcxGridLevel
              GridView = cxgrdbtblvwMovProduto
            end
          end
        end
      end
      object tsMovimentacaoNF: TcxTabSheet
        Caption = 'Movimentacao Loja'
        ImageIndex = 7
        object pnl4: TPanel
          Left = 0
          Top = 0
          Width = 996
          Height = 603
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          ShowCaption = False
          TabOrder = 0
          object pnl5: TPanel
            Left = 2
            Top = 2
            Width = 992
            Height = 47
            Align = alTop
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
            object lbl17: TLabel
              Left = 558
              Top = 3
              Width = 66
              Height = 13
              Caption = 'Estoque Total'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label56: TLabel
              Left = 673
              Top = 3
              Width = 59
              Height = 13
              Caption = 'Custo M'#233'dio'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label57: TLabel
              Left = 788
              Top = 3
              Width = 66
              Height = 13
              Caption = 'Valor Estoque'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtESTOQUE_PRODUTO_NF: TJvDBCalcEdit
              Left = 558
              Top = 19
              Width = 109
              Height = 21
              Flat = False
              ParentFlat = False
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ReadOnly = True
              TabOrder = 0
              DisabledTextColor = clWindowText
              DecimalPlacesAlwaysShown = True
              DataField = 'ESTOQUE_PRODUTO_NF'
              DataSource = DMProduto.dsTB_PRODUTO
            end
            object dbedtCUSTO_MEDIO_NF: TJvDBCalcEdit
              Left = 673
              Top = 19
              Width = 109
              Height = 21
              Flat = False
              ParentFlat = False
              Color = clCream
              DecimalPlaces = 4
              DisplayFormat = ',0.0000'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ReadOnly = True
              TabOrder = 1
              DisabledColor = clCream
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPRD_PRECO_CUSTOExit
              DataField = 'CUSTO_MEDIO_NF'
              DataSource = DMProduto.dsTB_PRODUTO
            end
            object dbedtFC_VALOR_ESTOQUE_NF: TJvDBCalcEdit
              Left = 788
              Top = 19
              Width = 109
              Height = 21
              Flat = False
              ParentFlat = False
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ReadOnly = True
              TabOrder = 2
              DisabledColor = clCream
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPRD_PRECO_CUSTOExit
              DataField = 'FC_VALOR_ESTOQUE_NF'
              DataSource = DMProduto.dsTB_PRODUTO
            end
            object GroupBox4: TGroupBox
              Left = 2
              Top = 2
              Width = 412
              Height = 43
              Align = alLeft
              Caption = '| Filtrar Movimenta'#231#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              object Label6: TLabel
                Left = 13
                Top = 20
                Width = 27
                Height = 13
                Caption = 'Inicial'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label7: TLabel
                Left = 152
                Top = 20
                Width = 22
                Height = 13
                Caption = 'Final'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtDtInicioLoja: TJvDateEdit
                Left = 46
                Top = 16
                Width = 94
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 0
              end
              object edtDtFinalLoja: TJvDateEdit
                Left = 180
                Top = 16
                Width = 94
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 1
              end
              object btnFiltrarMovLoja: TBitBtn
                Left = 287
                Top = 11
                Width = 122
                Height = 29
                Caption = 'Filtrar [F1]'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  36040000424D3604000000000000360000002800000010000000100000000100
                  2000000000000004000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000030000000D000000190000001A0000
                  000E000000030000000000000000000000000000000000000000000000000000
                  00000000000000000000000000000000000D112B4A8C1A4E9CF6194D9BF60F28
                  478D0000000E0000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000172762ABFFD6EDF7FF5DB1E5FF225C
                  A5FF000000190000000000000000000000000000000000000000000000000000
                  000000000000000000000000000000000019255FA9FFC1E6F5FF56AEE3FF2058
                  A3FF0000001B0000000000000000000000000000000000000000000000000000
                  000000000000000000000000000000000017235CA7FFABE2F6FF4DABE4FF1F56
                  A2FF000000190000000000000000000000000000000000000000000000000000
                  00000000000000000000000000020000001B225BA6FF8FD6F4FF45A5E1FF1E54
                  A1FF0000001E0000000200000000000000000000000000000000000000000000
                  00000000000000000005000102160F28498A225AA6FF77CAEEFF3BA0DEFF1E53
                  A1FF081E3F8D0001021800000006000000010000000000000000000000000000
                  000000000005040B112D22568DD03B81C4FF4E96D2FF4AA1D9FF3592D1FF2F7E
                  C6FF2465B0FF113A76D202070E31000000070000000100000000000000000000
                  0004060F18332F70AFEE569FD6FF7CC0E8FF93CFEFFF5BBFE9FF41ADDFFF3287
                  CEFF3485D2FF3181C9FF1A5095EF030A14390000000500000000000000010000
                  000B265D8FC962ACDDFF86CDEFFFC3EAF9FFA8E2F8FF6BCFF0FF47BAE6FF398F
                  D4FF2F7ACBFF3C92DBFF368ACFFF17417BCD0000000F00000001000000030E23
                  34534992CCFF8BD2F1FFBAE9F9FFE2F7FDFFAFE7F9FF72D4F2FF4ABFE8FF3F98
                  D8FF2B73C8FF3486D2FF43A2E2FF2A70BAFF09182E5A00000005000000062252
                  7AA96BB6E1FF99E1F7FFDFF7FDFFF5FCFFFFB1EBFBFF76D7F3FF4DC5EAFF47A2
                  DEFF2A72C6FF2F7ACBFF44A2E4FF3891D4FF163C6CAE0000000A00000007357D
                  B5EC91D5F2FFC5EFFBFFF1FCFEFFEBFAFDFFE4F9FDFFDFF8FDFFDAF7FDFFD5F6
                  FDFFC7ECF9FFA1D1EEFF86CBF1FF4FADE5FF21599FEC0000000C000000053C8B
                  C8FFF2FAFDFFB9C6E2FF6884C0FF3C64B1FF0F43A4FF1451ADFF1B60B8FF2471
                  C1FF529CD6FF76BBE6FFAAE0F4FFC5F0FBFF2665B0FE0000000A000000021530
                  455E468DC1F093C7E7FFC7E6F4FFE4F4FBFFE8F7FCFFF4FCFEFFEFFBFDFFD6F2
                  FAFFCAEBF8FFA6D6EFFF71AFDCFF316FB0F10D233D6400000004000000000000
                  000203070A111633476026577BA1316F9FCF3275AADE3885C4FF3681C2FF2D6C
                  A5DE286298D11D4872A410284164020509150000000400000001}
                ParentFont = False
                TabOrder = 2
                OnClick = btnFiltrarMovLojaClick
              end
            end
          end
          object cxgrdMovProdutoNF: TcxGrid
            AlignWithMargins = True
            Left = 5
            Top = 52
            Width = 986
            Height = 546
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdbtblvwMovProdutoNF: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              OnCellDblClick = cxgrdbtblvwMovProdutoNFCellDblClick
              DataController.DataModeController.GridMode = True
              DataController.DataModeController.GridModeBufferCount = 30
              DataController.DataModeController.SyncMode = False
              DataController.DataSource = DMProduto.dsLISTA_PRODUTO_MOV_NF
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Filter.OnChanged = cxgrdbtblvwMovProdutoNFDataControllerFilterChanged
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'PRDM_SEQUENCIA'
                  Column = cxgrdbclmnMovProdutoNFPMNF_SEQUENCIA
                end
                item
                  Format = ',0.0000'
                  Kind = skSum
                  Column = cxgrdbclmnMovProdutoNFPMNF_QUANTIDADE
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracDelayed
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
              OnColumnHeaderClick = cxgrdbtblvwMovProdutoNFColumnHeaderClick
              object cxgrdbclmnMovProdutoNFPMNF_SEQUENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'PMNF_SEQUENCIA'
                Width = 46
              end
              object cxgrdbclmnMovProdutoNFPMNF_TIPO: TcxGridDBColumn
                DataBinding.FieldName = 'PMNF_TIPO'
                Width = 43
              end
              object cxgrdbclmnMovProdutoNFPMNF_DT_MOVIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PMNF_DT_MOVIMENTO'
                Width = 79
              end
              object cxgrdbclmnMovProdutoNFPMNF_QUANTIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'PMNF_QUANTIDADE'
                Width = 72
              end
              object cxgrdbclmnMovProdutoNFESTOQUE_ATUAL: TcxGridDBColumn
                DataBinding.FieldName = 'ESTOQUE_ATUAL'
                Width = 83
              end
              object cxgrdbclmnMovProdutoNFPMNF_HISTORICO: TcxGridDBColumn
                DataBinding.FieldName = 'PMNF_HISTORICO'
                Width = 414
              end
              object gridItensDBTableView1PMNF_CUSTO_DIA: TcxGridDBColumn
                Caption = 'Custo Unit'#225'rio'
                DataBinding.FieldName = 'PMNF_CUSTO_DIA'
                Styles.Content = cxstylCor3
                Width = 80
              end
              object gridItensDBTableView1PMNF_CUSTO_DIA_TOTAL: TcxGridDBColumn
                Caption = 'Custo Total'
                DataBinding.FieldName = 'PMNF_CUSTO_DIA_TOTAL'
                Styles.Content = cxstylCor3
                Width = 80
              end
              object gridItensDBTableView1PMNF_CUSTO_UN: TcxGridDBColumn
                Caption = 'Custo M'#233'dio'
                DataBinding.FieldName = 'PMNF_CUSTO_UN'
                Width = 80
              end
              object gridItensDBTableView1MovProdutoNFColumn2: TcxGridDBColumn
                Caption = 'M'#233'dio Total'
                DataBinding.FieldName = 'PMNF_CUSTO'
                Width = 80
              end
              object cxgrdbclmnMovProdutoNFPMNF_ORIGEM_MOVIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PMNF_ORIGEM_MOVIMENTO'
                Width = 80
              end
              object cxgrdbclmnMovProdutoNFPMNF_ORIGEM_NUMERO: TcxGridDBColumn
                DataBinding.FieldName = 'PMNF_ORIGEM_NUMERO'
                Width = 90
              end
              object cxgrdbclmnMovProdutoNFPMNF_DT_LANCAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PMNF_DT_LANCAMENTO'
                Width = 140
              end
              object cxgrdbclmnMovProdutoNFPMNF_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'PMNF_USUARIO'
                Width = 60
              end
              object cxgrdbclmnMovProdutoNFUSU_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'USU_NOME'
                Width = 300
              end
            end
            object cxgrdlvl1: TcxGridLevel
              GridView = cxgrdbtblvwMovProdutoNF
            end
          end
        end
      end
      object tsCustos: TcxTabSheet
        Caption = 'Custos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 8
        ParentFont = False
        object pnl10: TPanel
          Left = 0
          Top = 0
          Width = 996
          Height = 603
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
          object pnl11: TPanel
            Left = 2
            Top = 555
            Width = 992
            Height = 46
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
            DesignSize = (
              992
              46)
            object btn4: TBitBtn
              Left = 123
              Top = 8
              Width = 112
              Height = 30
              Anchors = [akLeft, akBottom]
              Caption = 'Incluir [F2]'
              Enabled = False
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
              Visible = False
            end
            object btn5: TBitBtn
              Left = 236
              Top = 8
              Width = 112
              Height = 30
              Anchors = [akLeft, akBottom]
              Caption = 'Alterar [F3]'
              Enabled = False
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
              Visible = False
            end
            object btn7: TBitBtn
              Left = 10
              Top = 8
              Width = 112
              Height = 30
              Anchors = [akLeft, akBottom]
              Caption = 'Visualizar [F4]'
              Enabled = False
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
              Visible = False
            end
            object btn6: TBitBtn
              Left = 349
              Top = 8
              Width = 112
              Height = 30
              Anchors = [akLeft, akBottom]
              Caption = 'Excluir [F10]'
              Enabled = False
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
              Visible = False
            end
          end
          object pnl12: TPanel
            Left = 2
            Top = 2
            Width = 992
            Height = 47
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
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
            object lbl22: TLabel
              Left = 10
              Top = 3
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
            object lbl33: TLabel
              Left = 136
              Top = 3
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              FocusControl = dbedt6
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl50: TLabel
              Left = 854
              Top = 4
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
            object lbl51: TLabel
              Left = 637
              Top = 4
              Width = 58
              Height = 13
              Caption = 'Pre'#231'o Custo'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label24: TLabel
              Left = 752
              Top = 5
              Width = 59
              Height = 13
              Caption = 'Custo M'#233'dio'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedt5: TcxDBTextEdit
              Left = 10
              Top = 19
              DataBinding.DataField = 'PRD_ID'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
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
              Width = 121
            end
            object dbedt6: TcxDBTextEdit
              Left = 137
              Top = 20
              DataBinding.DataField = 'PRD_DESCRICAO'
              DataBinding.DataSource = DMProduto.dsTB_PRODUTO
              Enabled = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 494
            end
            object dbedt7: TJvDBCalcEdit
              Left = 867
              Top = 20
              Width = 109
              Height = 21
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPRD_PRECO_VENDAExit
              DataField = 'PRD_PRECO_VENDA'
              DataSource = DMProduto.dsTB_PRODUTO
            end
            object dbedt8: TJvDBCalcEdit
              Left = 637
              Top = 20
              Width = 109
              Height = 21
              Flat = False
              ParentFlat = False
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              DisabledColor = clCream
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPRD_PRECO_CUSTOExit
              DataField = 'PRD_PRECO_CUSTO'
              DataSource = DMProduto.dsTB_PRODUTO
            end
            object JvDBCalcEdit1: TJvDBCalcEdit
              Left = 752
              Top = 20
              Width = 109
              Height = 21
              Flat = False
              ParentFlat = False
              Color = clCream
              DecimalPlaces = 4
              DisplayFormat = ',0.0000'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              ReadOnly = True
              TabOrder = 4
              DisabledColor = clCream
              DecimalPlacesAlwaysShown = True
              OnExit = dbedtPRD_PRECO_CUSTOExit
              DataField = 'CUSTO_MEDIO'
              DataSource = DMProduto.dsTB_PRODUTO
            end
          end
          object cxgrdCustoProdutos: TcxGrid
            Left = 2
            Top = 49
            Width = 992
            Height = 506
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            object cxgrdbtblvwCustos: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataModeController.GridMode = True
              DataController.DataSource = DMProduto.dsLISTA_PRODUTO_CUSTO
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
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              OnColumnHeaderClick = cxgrdbtblvwCustosColumnHeaderClick
              object cxgrdbclmncxgrdbtblvw3PRDC_SEQUENCIA: TcxGridDBColumn
                Caption = 'Seq.'
                DataBinding.FieldName = 'PRDC_SEQUENCIA'
                Width = 45
              end
              object cxgrdbclmncxgrdbtblvw3PRDC_ALTERAR_PRECO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_ALTERAR_PRECO'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Alignment.Horz = taCenter
                Properties.Items = <
                  item
                    Description = 'SIM'
                    ImageIndex = 0
                    Value = 'S'
                  end
                  item
                    Description = 'N'#195'O'
                    Value = 'N'
                  end>
                Width = 57
              end
              object cxgrdbclmncxgrdbtblvw3PRDC_DT_MOVIMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_DT_MOVIMENTO'
                Width = 77
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_PRECO_CUSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_CUSTO'
                Options.Editing = False
                Width = 68
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_LUCRO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_LUCRO'
                Options.Editing = False
                Width = 74
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_VENDA'
                Options.Editing = False
                Width = 70
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_PRECO_NOTA: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_NOTA'
                Options.Editing = False
                Width = 72
              end
              object cxgrdbclmncxgrdbtblvw3PRDC_PRECO_CUSTO_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_CUSTO_TOTAL'
                Styles.Content = cxstylCor3
                Width = 73
              end
              object cxgrdbtblvwCustosPRDC_PRECO_CUSTO_LIQ: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_CUSTO_LIQ'
                Styles.Content = cxstylCor3
                Width = 63
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_LUCRO_NOVO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_LUCRO_NOVO'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 86
              end
              object cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA_SUG: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_VENDA_SUG'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 84
              end
              object cxgrdbclmncxgrdbtblvw3PRDC_PRECO_VENDA_NOVO: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_PRECO_VENDA_NOVO'
                Styles.Content = cxstylCor3
                Width = 80
              end
              object cxgrdbclmncxgrdbtblvw3PRDC_FORNECEDOR: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_FORNECEDOR'
              end
              object cxgrdbclmncxgrdbtblvw3FOR_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'FOR_RSOCIAL_NOME'
                Width = 264
              end
              object cxgrdbclmncxgrdbtblvw3PRDC_ORIGEM: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_ORIGEM'
                GroupSummaryAlignment = taCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 72
              end
              object cxgrdbclmncxgrdbtblvw3PRDC_ORIGEM_ID: TcxGridDBColumn
                DataBinding.FieldName = 'PRDC_ORIGEM_ID'
                Width = 90
              end
            end
            object cxgrdlvl4: TcxGridLevel
              GridView = cxgrdbtblvwCustos
            end
          end
        end
      end
      object tsAuditoria: TcxTabSheet
        Caption = 'Auditoria'
        ImageIndex = 4
        object pnlAuditoria: TPanel
          Left = 0
          Top = 0
          Width = 996
          Height = 603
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
          object pnlLegenda: TPanel
            Left = 5
            Top = 542
            Width = 986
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
            object grpLegenda: TGroupBox
              Left = 5
              Top = 2
              Width = 976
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
            Width = 986
            Height = 537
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
    Left = 760
    Top = 504
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 434
    Top = 164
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
    Left = 774
    Top = 474
  end
  object pmOpcoes: TPopupMenu
    Left = 544
    Top = 400
    object ImprimirDados: TMenuItem
      Caption = 'Imprimir Relat'#243'rio'
      ImageIndex = 3
      OnClick = ImprimirDadosClick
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
        OnClick = ExportarrExcelClick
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
        OnClick = ExportarTexto1Click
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
        OnClick = ExportarHTMLClick
      end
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
  object ilOpcoes: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 33031016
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
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000001B744558745469746C65004164643B506C75733B426172733B526962
          626F6E3B9506332F0000036349444154785E35927D6C535518C69F73EE6DEB64
          63A3AEFB60A3A36E33B8C56581E0D8707E21CC1A43A2A22304FE3001512A86C4
          E900132451FF503367420043B244364C483031465C248B4441C0980C45B4D065
          CDBA4ECAE82AAC5DBBDE8FF3E1BD27F1397973DE9C3CBFF7233964226FC2D543
          A53E0280443E3FD752525AB14323FA06685A3381E492F329C6ADF39954E2F8C9
          C3DBA6018858DE940A9C2C5870C1D51BB6FAF61DBB327860F81A1BFE25297FB8
          3127C7EFE4E5D5745E9EBB9991239766E481937FE4DE1818DB0DC0EB322EABBA
          B63FD5EB7D6CCBBE6F1B83FE9E67BA82E084C0E4123697CAE0D109BC94805B0C
          E7AFCC606A66EEECF75FBCBB753AFAEB2201A0BD3E7861B02914D8DBF34408A9
          AC0D2181D3672E23319D81AB950D016CEBED824E809A722FC62E4CE17A343130
          D4DF73507FB9FFAB551E9F6FCF93EB82B879BB088D52504A14FCC9CE4E95F79D
          B80CD396284A8179C7D3DD1144F29FEC5BE1D73E1BA6BEB2C09BEDCD955A7CCE
          44D1744C1687C9045C05EBFC686F0DAADCB08413D2098E89B4E1BC5779965687
          5ED585D03ACBFDA548E7197EFA711C776EDFC5FF12200A7075F4E85975D7D4FA
          F1F4A635A82C5F02A2956CD46D2EEB1D160B455BC19FEE5E0F4A885A45828071
          81137D1B61DB0C1E5D43E4C8CF5858E4D0A1810BBA5CB76DEEBDB768C1E604AE
          EA6B1F40D9121F0A265385BC0E5457530109404A8010E27805EEE60598CDA15B
          8699C8E7CD4784EEC3F2BA00767C340A4AA9327E79300CE1505BDEFF0E9AA681
          5082150DD5604CA26858282E1693D428E42F6666B3909068EF68C5E6171FC7E6
          17BA611A260C93A9029C713CF7FC3A3C1BEE404B5B2398E0989FCBA190FD774C
          CFA46243B11B4B77ADADF67BB236478E10500AA5D2121D5C48354D3A674108A1
          56114C201E4BB1D9F86FA70880FB1EDD3E34B0A229B4E7E1350FC2E22E2011BF
          16C3FCBD050557562DC3CA964608B8B4C4E49F4924A27F1F193F1DD9AF03B0FE
          1AFDE03D113EDC6431B1A96575089212B4AD6D555F581280D902398343308EC9
          EB49DC9A981A75E043000CA46D09005A49457059DB4BC78E77EDFCDAEAFDF892
          DC3B1295EF7C13977D4E444E45E52BCE5BE7AE338555E10FDF0650EE32B30E4B
          D24C0212A8F210EAAED3D01969BB3FD0BCDDE32BEB06D56AD5D09CCDDA66EE62
          EED6EF43A9AB2331008603ABCEFF019D3AAD15CCD8D2E00000000049454E44AE
          426082}
        FileName = 'Images\Actions\Add_16x16.png'
        Keywords = 'Actions;Add'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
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
        FileName = 'Images\Edit\Edit_16x16.png'
        Keywords = 'Edit;Edit'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          610000001974455874536F6674776172650041646F626520496D616765526561
          647971C9653C0000000C744558745469746C650054726173683B649A356D0000
          024249444154785E75924F6BD44018C69FD9CC36E976975D28A52DDA562DB1C5
          2FE021C52FE04128C52A28BD7810912E5814113D78F0E4A907BD0852C4434FF5
          50B4071145DB83081E2C45BBBBAD8AF51F8B6CDBD5CD6EE69F99A181B0A40F09
          79923CEFF07BDF19AA94429BC8D9A96B6FFA7ABB3DC7B10128B45A0C3F7E5657
          E61FDD1D439B28122484F06AB5DDD9B907776E025053176EDC9652CE2041D475
          5D63CAE532C6CF14970921DED0E14184CFE2E973578A1A7060E8204252FD5FE3
          AE2CCCCF8EE9BA38013935397DFFD8E8B037E21E427F5F0F0AF91CD21D142CE0
          A8FFFD87ED9D3A46DD419437BE7961F61E80CB9A8EEA62002925E5C542EF01EC
          0629A4EB01489AC39104CD264775BB893FB526FC264177FF004AA5CD4B00A601
          C888C0924262F9C54B8D0E4A2DA42905491128A9C03807E7C2B4111BBA151118
          ADAF3ECF1F3F31BE3331711241AB85ADEFBF313A321C12F82855BEE2A87B04BE
          DFC0D2D22BBC7DBD5068DF05012050522293C982520A100BD95C0E969582440A
          99AE2C0801A410D0598D1F23302F4C2A820EDB41486E2663DBB62E306D394E67
          E83974265A2022507BDB2826CFCF98FE95A4900A86C40A6F2194FEAE7D442012
          0F92101C003197E01ACA583D40E3A24C5C541FA04882F3A8084CA3EF2DC6431F
          CF542A15E3955271021D94918D500D03E73C2193D402E7D50FAB6B3D9D8E6D82
          1B9B9FC1183733F8F8691D8D860FC1D9D6BE0B1025E79E3E59BCDA95CDA090CF
          E3D7970A1817085A0C6BEFDF210818A8957EBC2FC1B3C587D701DC8A9D0D2BC1
          33C4F41F3E8F1596C01C0CF00000000049454E44AE426082}
        FileName = 'Images\Actions\Trash_16x16.png'
        Keywords = 'Actions;Trash'
      end
      item
        ImageClass = 'TdxSmartImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          6100000023744558745469746C650043616E63656C3B53746F703B457869743B
          426172733B526962626F6E3B4C9696B20000038849444154785E1D906B4C5367
          18C7FF3DBD40CB1A2E32B55C9D598B4CA675D8D13836652E9B0359B67D589665
          3259E644A52571644474CB4CB6ECC23770C4449DD38D2885005E4683AB69C616
          8DA12384264EC8AAAC0C9149A1175ACEE9E939CFDE9EE7E477F2CBFFB924E720
          E6E943CC3B8895D12B00A0FEE3D08167A75A5BBAEEB71D9D081E6B4DA549FBDD
          A3CEEFDD1F3658016818AA98A71FD1915E202DE980A19D741E3EF6E0F8A7FC7F
          673B6979E002C5BC43B4C2581EB8480BE7BA68E6441BEF3B72F03300990C8E1D
          5016554E7B55D6C1ED9543C6C2B5BB739FDF025988838424E4240F10A0D2EAA0
          D26540AD37203CFE17C2C187A3EDBFDE7CF3DAD4748403A06EA8A8E830AC5FB3
          3B7BAB1901B717AE23DFE1CEC5EBEC90A0E0EB71A3CFD981C0B017C6F252180B
          D6BD74BCFA856E003A0CBDFD966DF250532AD4FF038DB734D18557DF21CFB08F
          2E37B5D370ED5E72D7D52BEEF9654CE9F91C1FD392EB0C4D3A0E4BE7F6ECD909
          CFDEFAD381AF4ED0A3D35FD399E272BA3F3D478F971234FD2044BDCE930AF798
          CF2FAED0DF5373CACCFCA92F2970B29DDCAFD7F56B48945E918201C41738945A
          2D581C7461ADA3192AB50AD64F9A010272730CC8D4AA313BE44289D58CF85D3F
          2411504BB28D93845489145E041F9CC1863C09A11BD7E1EFEA86240339463DB2
          B3F59025C0DFD98DD0C83594E6886C360831F408523265D208BC0021B20A35A7
          82B8BC0429C2239A10D812417988007088B14C8A8421EA75A094044A8A48F200
          17E78587629220B370E69F2884EA3750F07E23245946868E43A64EA3B8695F23
          F8EA7A046763EC780AC9640AF155FEB1269AE0BD91AC8CFDF910108E26F15A5B
          33788D1E860CF6CDE7CF225D45FB3F02A0C7CE36076E5CBD84825C3562A20E4B
          097E0CAD051B5FFCA97C9BE4ABAEA05B2FDBE9E6BE0F880F8568FCDB0E1AA9AA
          646C579C654AEF564D15FDB96333FDBCC94A8E751B6A0140DF5168B9E42A7B86
          266AB6D2ED1A1BF559CAC853B58DFCB576F2D7D9D3AE64B777D96862D716EA2F
          2BA76F4CE62B008C1A00C2F9C57F9D8DA2C99212C5E72C85323699F320A77FD2
          72040021DF9885F56BF2204457706F9EC74C4CF2F744169A012430DBF21E00A8
          2B754F98BEC82EEEED7AF2291A306FA451EBD3346633938FF13BF341969D62BD
          CF738AAF6ED6EA4B006882CE77A14ABFD255D2799903606830E4EF28E274070C
          1C67D74255041044C25C9CE43B4149F8B16735F41B8038DB9300E07F6924ECFB
          01D589CC0000000049454E44AE426082}
        FileName = 'Images\Actions\Cancel_16x16.png'
        Keywords = 'Actions;Cancel'
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxgrdComposicao
    PopupMenus = <>
    Left = 856
    Top = 480
  end
  object dxComponentPrinter: TdxComponentPrinter
    CurrentLink = dxComponentPrinterLink1
    PreviewOptions.ShowExplorer = True
    Version = 0
    Left = 472
    Top = 552
    PixelsPerInch = 96
    object dxComponentPrinterLink1: TdxGridReportLink
      Active = True
      Component = cxgrdComposicao
      DateFormat = 0
      PageNumberFormat = pnfNumeral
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
      ReportDocument.CreationDate = 46168.913783078700000000
      TimeFormat = 0
      OptionsCards.AutoWidth = True
      OptionsCards.InterCardsSpaceHorz = 2
      OptionsCards.InterCardsSpaceVert = 2
      OptionsCards.KeepSameHeight = False
      OptionsSelection.ProcessExactSelection = True
      OptionsSize.AutoWidth = True
      OptionsView.Caption = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
