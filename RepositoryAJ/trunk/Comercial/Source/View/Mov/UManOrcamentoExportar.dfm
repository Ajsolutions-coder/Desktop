inherited FrmManOrcamentoExportar: TFrmManOrcamentoExportar
  BorderIcons = [biMaximize]
  Caption = 'Exportar Itens Or'#231'amento'
  ClientHeight = 608
  ClientWidth = 1079
  WindowState = wsMaximized
  ExplicitWidth = 1095
  ExplicitHeight = 647
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 548
    Width = 1079
    ExplicitTop = 548
    ExplicitWidth = 1079
    inherited btnCancelar: TcxButton
      Left = 774
      LookAndFeel.SkinName = ''
      ExplicitLeft = 774
    end
    inherited btnConfirmar: TcxButton
      Left = 875
      LookAndFeel.SkinName = ''
      ExplicitLeft = 875
    end
    inherited btnFechar: TcxButton
      Left = 976
      LookAndFeel.SkinName = ''
      ExplicitLeft = 976
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 1079
    Height = 548
    ExplicitWidth = 1079
    ExplicitHeight = 548
    inherited pgcManutencao: TPageControl
      Width = 1075
      Height = 544
      ExplicitWidth = 1075
      ExplicitHeight = 544
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1067
        ExplicitHeight = 516
        inherited pnlDadosPrincipais: TPanel
          Width = 1067
          Height = 516
          ExplicitWidth = 1067
          ExplicitHeight = 516
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1063
            Height = 75
            Align = alTop
            BevelOuter = bvNone
            Caption = 'pnlCabecalho'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            object grpCabecalho: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 672
              Height = 69
              Align = alClient
              Caption = '| Venda |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl11: TLabel
                Left = 97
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
              object lbl20: TLabel
                Left = 9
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
              object lbl17: TLabel
                Left = 200
                Top = 20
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
              object lbl2: TLabel
                Left = 303
                Top = 20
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
              object dbedtORC_DT_EMISSAO: TJvDBDateEdit
                Left = 97
                Top = 36
                Width = 97
                Height = 21
                DataField = 'ORC_DT_EMISSAO'
                DataSource = DMOrcamento.dsTB_ORCAMENTO
                Enabled = False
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
              object dbedtORC_ID: TcxDBTextEdit
                Left = 9
                Top = 36
                DataBinding.DataField = 'ORC_ID'
                DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                Style.Color = clInactiveBorder
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TextStyle = [fsBold]
                Style.IsFontAssigned = True
                StyleDisabled.Color = clInactiveBorder
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 83
              end
              object dbedtORC_CLIENTE: TJvDBComboEdit
                Left = 200
                Top = 36
                Width = 96
                Height = 21
                DataField = 'ORC_CLIENTE'
                DataSource = DMOrcamento.dsTB_ORCAMENTO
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
                TabOrder = 2
                DisabledTextColor = clBlack
              end
              object edtRazaoCliente: TcxTextEdit
                Left = 303
                Top = 36
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 3
                Width = 360
              end
            end
            object GroupBox1: TGroupBox
              AlignWithMargins = True
              Left = 681
              Top = 3
              Width = 379
              Height = 69
              Align = alRight
              Caption = '| Totalizadores |'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              DesignSize = (
                379
                69)
              object Label1: TLabel
                Left = 253
                Top = 15
                Width = 90
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Total Exportado'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ExplicitLeft = 276
              end
              object Label2: TLabel
                Left = 7
                Top = 15
                Width = 70
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Total Pedido'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ExplicitLeft = 16
              end
              object Label3: TLabel
                Left = 130
                Top = 15
                Width = 112
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Qtde Itens Exportar'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ExplicitLeft = 139
              end
              object dbedtFC_TOTAL_EXPORTADO: TcxDBCurrencyEdit
                Left = 253
                Top = 31
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'FC_TOTAL_EXPORTADO'
                DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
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
                Width = 117
              end
              object dbedtORC_VALOR_TOTAL: TcxDBCurrencyEdit
                Left = 7
                Top = 31
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'ORC_VALOR_TOTAL'
                DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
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
                Width = 117
              end
              object dbedtFC_QTDE_ITENS_EXPORTAR: TcxDBCurrencyEdit
                Left = 130
                Top = 31
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'FC_QTDE_ITENS_EXPORTAR'
                DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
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
                Width = 117
              end
            end
          end
          object pnlProdutos: TPanel
            Left = 2
            Top = 77
            Width = 1063
            Height = 437
            Align = alClient
            BevelOuter = bvNone
            Caption = 'pnlProdutos'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object grpProdutos: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 1057
              Height = 431
              Align = alClient
              BiDiMode = bdLeftToRight
              Caption = '| Produtos  |'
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
              TabOrder = 0
              object pnl1: TPanel
                Left = 5
                Top = 15
                Width = 1047
                Height = 32
                Align = alTop
                Alignment = taLeftJustify
                BevelInner = bvLowered
                Caption = '                       Visualizando:'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -16
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
                object btnDesmarcar: TBitBtn
                  Left = 33
                  Top = 4
                  Width = 25
                  Height = 24
                  Hint = 'Desmarcar Todos'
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
                  TabOrder = 0
                  OnClick = btnDesmarcarClick
                end
                object btnMarcar: TBitBtn
                  Left = 6
                  Top = 4
                  Width = 25
                  Height = 24
                  Hint = 'Marcar Todos'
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
                  TabOrder = 1
                  OnClick = btnMarcarClick
                end
                object dbedtPEVI_PRODUTO: TcxDBTextEdit
                  Left = 230
                  Top = 7
                  DataBinding.DataField = 'ORCI_PRODUTO'
                  DataBinding.DataSource = DMOrcamento.dsEXPORTAR_ORCAMENTO_ITEM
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
                  Width = 121
                end
                object dbedtPDV_ITEM_PROD_DESCRICAO: TcxDBTextEdit
                  Left = 357
                  Top = 7
                  DataBinding.DataField = 'PRD_DESCRICAO'
                  DataBinding.DataSource = DMOrcamento.dsEXPORTAR_ORCAMENTO_ITEM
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
                  TabOrder = 3
                  Width = 678
                end
                object btnDesmarcarNegativos: TBitBtn
                  Left = 59
                  Top = 4
                  Width = 25
                  Height = 24
                  Hint = 'Marcar Apenas os que possui estoque suficiente'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -16
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Glyph.Data = {
                    36050000424D3605000000000000360400002800000010000000100000000100
                    0800000000000001000000000000000000000001000000010000FF00FF000013
                    5A0000166A0000166C000018740000197800001B8200001B8400001C8600001E
                    9200001F940000219E000024AD000025B1000025B5000026B9000027BC000028
                    C0000029C500002AC900002ACD00002BD000002CD200002CD500002DD900002E
                    DD00002FE1000030E6000030E9000031EC000032F1000033F4000034F9000136
                    FE00073BFF000A3DFF000D3FFF000F41FF001344FF001747FF001949FF001E4D
                    FF002552FF002955FF002E59FF003761FF003B64FF003F67FF00456CFF004F74
                    FF005B7DFF006182FF006585FF006988FF00718FFF007390FF007592FF007F9A
                    FF00819BFF008BA3FF008FA6FF0097ADFF009BB0FF00FFFFFF00000000000000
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
                    0000000000000000000000000808050303030303030303010000000C13120F0E
                    0C0C0C0C0C0C0C0A010000131C19191513120F0F0F12120E030000151F1C1915
                    1312120F0F0E120C03000015221F1C1A191313130F0F0F0C030000192B25201C
                    19191513130F120C030000153129203F3F3F3F3F3F13120C03000015352C243F
                    3F3F3F3F3F15130F05000019382D26201F1F1F1B1A19190F080000153A302A29
                    2420201F1C1B1A130A0000153C322C2A29242420201C1C190B0000193D3C3534
                    312D2B2420201F1A0C000015363D3E3C39342D292220201C0F0000001F262926
                    26201F1B19191912000000000000000000000000000000000000}
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 4
                  OnClick = btnDesmarcarNegativosClick
                end
                object btnEquilibrar: TBitBtn
                  Left = 84
                  Top = 4
                  Width = 25
                  Height = 24
                  Hint = 
                    'Equilibrar Estoques - Marcar os que estoque loja maior ou igual ' +
                    'que o estoque dep'#243'sito'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -16
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Glyph.Data = {
                    36050000424D3605000000000000360400002800000010000000100000000100
                    08000000000000010000120B0000120B00000001000000000000FF00FF000156
                    000006880500037A0500096F0C0003680C00035811000564140016A62D000164
                    16000F994600137A4C00046A4C00005D430009725D000043370002544B0052FE
                    FF003FF2FF0034EDFF0047E3F40013E1FF0020E3FF0049D3E5000DD7FF002FBF
                    DD0000CEFF0003CFFF000FC7F4001EC0E70029C6EA000186AB0017BBE70000B6
                    F200006A8B000BB2E60024A4CA00249FC50001ACE7000266890007A0D4000E99
                    CA001490BC00009AD7000090CC000677A6000987BA000976A0001387B6001789
                    B4001780AC001881AB001D8CB600006EA10000577E000183BC000172A5000F7E
                    AD000F76A5001379A700157BAA00187EAA00278AB5000079B500006FA500006D
                    A1000173AB000672A7000B98DE000872A6001170A0000076B7000073B200006E
                    AB00006AA600006AA500006CA500006BA400005C9000166F9F000069A6000A60
                    9600006DB700004B8200094B7E0004457B00094A7D0001407800000000000000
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
                    5353535300000000000000000000535329282B2C535300000000000000531711
                    1316181B1A2153000000000000005353141E201C535300000000000000000000
                    53414E53000000000000000000000000004D4E00000000000000000053535300
                    004C4E0051441F0D270053531D23265354404E4F190E0604092253332A2E3742
                    56384E3E0B0103080736005300000053002D4E000F0A02051000000057005500
                    002F4E0000000C0000000000463B3A39432524504835524A000000003D343130
                    453C324B3F473F49000000000000000000535300000000000000000000000000
                    5312155300000000000000000000000053535353000000000000}
                  ParentFont = False
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 5
                  OnClick = btnEquilibrarClick
                end
              end
              object cxgrdItens: TcxGrid
                Left = 5
                Top = 47
                Width = 1047
                Height = 379
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = '3'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object cxgrdbtblvwItens: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  OnCustomDrawCell = cxgrdbtblvwItensCustomDrawCell
                  DataController.DataSource = DMOrcamento.dsEXPORTAR_ORCAMENTO_ITEM
                  DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'ORCI_SEQUENCIAL'
                      Column = cxgrdbtblvwItensORCI_IMPORTAR
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'ORCI_VALOR_TOTAL'
                      Column = cxgrdbtblvwItensORCI_VALOR_TOTAL
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'ORCI_QUANTIDADE'
                      Column = cxgrdbtblvwItensORCI_QUANTIDADE
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'PEVI_VALOR_TOTAL'
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'PEVI_VALOR_TOTAL_NF'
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
                  object cxgrdbtblvwItensORCI_IMPORTAR: TcxGridDBColumn
                    Caption = 'Exportar'
                    DataBinding.FieldName = 'ORCI_IMPORTAR'
                    PropertiesClassName = 'TcxCheckBoxProperties'
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Properties.OnChange = cxgrdbtblvwItensORCI_IMPORTARPropertiesChange
                    Width = 53
                  end
                  object cxgrdbtblvwItensORCI_SEQUENCIAL: TcxGridDBColumn
                    Caption = 'Seq.'
                    DataBinding.FieldName = 'ORCI_SEQUENCIAL'
                    Options.Editing = False
                    Width = 63
                  end
                  object cxgrdbtblvwItensORCI_PRODUTO: TcxGridDBColumn
                    Caption = 'Produto'
                    DataBinding.FieldName = 'ORCI_PRODUTO'
                    Options.Editing = False
                    Width = 66
                  end
                  object cxgrdbtblvwItensPRD_DESCRICAO: TcxGridDBColumn
                    Caption = 'Descri'#231#227'o do Produto'
                    DataBinding.FieldName = 'PRD_DESCRICAO'
                    Options.Editing = False
                    Width = 596
                  end
                  object cxgrdbtblvwItensORCI_UNIDADE: TcxGridDBColumn
                    Caption = 'Und.'
                    DataBinding.FieldName = 'ORCI_UNIDADE'
                    Options.Editing = False
                    Width = 28
                  end
                  object cxgrdbtblvwItensORCI_QUANTIDADE: TcxGridDBColumn
                    Caption = 'Quantidade'
                    DataBinding.FieldName = 'ORCI_QUANTIDADE'
                    Options.Editing = False
                    Width = 77
                  end
                  object cxgrdbtblvwItensORCI_VALOR_UNITARIO: TcxGridDBColumn
                    Caption = 'Vlr Unit'#225'rio'
                    DataBinding.FieldName = 'ORCI_VALOR_UNITARIO'
                    Options.Editing = False
                    Styles.Content = cxstylCor3
                    Width = 82
                  end
                  object cxgrdbtblvwItensORCI_VALOR_TOTAL: TcxGridDBColumn
                    Caption = 'Vlr Total Item'
                    DataBinding.FieldName = 'ORCI_VALOR_TOTAL'
                    Options.Editing = False
                    Styles.Content = cxstylCor3
                    Width = 79
                  end
                  object cxgrdbtblvwItensORCI_VALOR_DESCONTO: TcxGridDBColumn
                    Caption = 'Vlr Desc.'
                    DataBinding.FieldName = 'ORCI_VALOR_DESCONTO'
                    Options.Editing = False
                    Styles.Content = cxstylCor3
                    Width = 65
                  end
                  object cxgrdbtblvwItensORCI_VALOR_ACRESCIMO: TcxGridDBColumn
                    Caption = 'Vlr Acr'#233's.'
                    DataBinding.FieldName = 'ORCI_VALOR_ACRESCIMO'
                    Options.Editing = False
                    Styles.Content = cxstylCor3
                    Width = 73
                  end
                  object cxgrdbtblvwItensESTOQUE_NF: TcxGridDBColumn
                    Caption = 'Estoque Loja'
                    DataBinding.FieldName = 'ESTOQUE_NF'
                    Options.Editing = False
                    Styles.Content = cxstylCor3
                    Width = 82
                  end
                  object cxgrdbclmnItensESTOQUE_PRODUTO: TcxGridDBColumn
                    Caption = 'Estoque Dep'#243'sito'
                    DataBinding.FieldName = 'ESTOQUE_PRODUTO'
                    Width = 96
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
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 312
    Top = 496
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 56
    Top = 496
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 496
    PixelsPerInch = 96
  end
end
