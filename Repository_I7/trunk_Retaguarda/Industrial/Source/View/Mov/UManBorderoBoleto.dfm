inherited FrmManBorderoBoleto: TFrmManBorderoBoleto
  Caption = 'Manuten'#231#227'o Border'#244' de Boleto'
  ClientHeight = 557
  ClientWidth = 1090
  ExplicitWidth = 1096
  ExplicitHeight = 586
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 511
    Width = 1090
    ExplicitTop = 511
    ExplicitWidth = 1090
    inherited btnFechar: TBitBtn
      Left = 958
      ExplicitLeft = 958
    end
    inherited btnCancelar: TBitBtn
      Left = 833
      ExplicitLeft = 833
    end
    inherited btnConfirmar: TBitBtn
      Left = 958
      ExplicitLeft = 958
    end
  end
  inherited pnlDados: TPanel
    Width = 1090
    Height = 511
    ExplicitWidth = 1090
    ExplicitHeight = 511
    inherited pgcManutencao: TPageControl
      Width = 1086
      Height = 507
      ExplicitWidth = 1086
      ExplicitHeight = 507
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1078
        ExplicitHeight = 479
        inherited pnlDadosPrincipais: TPanel
          Width = 1078
          Height = 479
          ExplicitWidth = 1078
          ExplicitHeight = 479
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1074
            Height = 71
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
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
              Left = 5
              Top = 5
              Width = 836
              Height = 61
              Align = alClient
              Caption = '| Cabe'#231'alho |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                836
                61)
              object lbl2: TLabel
                Left = 10
                Top = 17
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
              object lbl4: TLabel
                Left = 111
                Top = 17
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
              object lbl5: TLabel
                Left = 474
                Top = 17
                Width = 38
                Height = 13
                Caption = 'Ag'#234'ncia'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl6: TLabel
                Left = 356
                Top = 17
                Width = 29
                Height = 13
                Caption = 'Conta'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl7: TLabel
                Left = 559
                Top = 17
                Width = 29
                Height = 13
                Caption = 'Banco'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl8: TLabel
                Left = 619
                Top = 17
                Width = 59
                Height = 13
                Caption = 'Nome Banco'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl9: TLabel
                Left = 225
                Top = 17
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
              object dbedtBDB_ID: TcxDBTextEdit
                Left = 10
                Top = 33
                DataBinding.DataField = 'BDB_ID'
                DataBinding.DataSource = DMBorderoBoleto.dsTB_BORDERO_BOLETO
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
                Width = 95
              end
              object dbedtBDB_DT_EMISSAO: TJvDBDateEdit
                Left = 111
                Top = 33
                Width = 108
                Height = 21
                DataField = 'BDB_DT_EMISSAO'
                DataSource = DMBorderoBoleto.dsTB_BORDERO_BOLETO
                ReadOnly = True
                CheckOnExit = True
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
              object dbedtBDB_BANCO: TcxDBTextEdit
                Left = 559
                Top = 33
                DataBinding.DataField = 'BDB_BANCO'
                DataBinding.DataSource = DMBorderoBoleto.dsTB_BORDERO_BOLETO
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
                StyleDisabled.TextColor = clBackground
                TabOrder = 5
                Width = 54
              end
              object edtNomeBanco: TcxTextEdit
                Left = 619
                Top = 33
                Anchors = [akLeft, akTop, akRight]
                Enabled = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.TextColor = clBackground
                TabOrder = 6
                Width = 208
              end
              object dbedtBDB_BANCO_AGENCIA: TcxDBTextEdit
                Left = 474
                Top = 33
                DataBinding.DataField = 'BDB_BANCO_AGENCIA'
                DataBinding.DataSource = DMBorderoBoleto.dsTB_BORDERO_BOLETO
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
                StyleDisabled.TextColor = clBackground
                TabOrder = 4
                Width = 79
              end
              object dbedtBDB_CONTA: TJvDBComboEdit
                Left = 356
                Top = 33
                Width = 112
                Height = 21
                DataField = 'BDB_CONTA'
                DataSource = DMBorderoBoleto.dsTB_BORDERO_BOLETO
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
                OnButtonClick = dbedtBDB_CONTAButtonClick
                OnChange = dbedtBDB_CONTAChange
                OnExit = dbedtBDB_CONTAExit
                OnKeyDown = dbedtBDB_CONTAKeyDown
              end
              object dbcbbBDB_STATUS: TJvDBComboBox
                Left = 225
                Top = 33
                Width = 125
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'BDB_STATUS'
                DataSource = DMBorderoBoleto.dsTB_BORDERO_BOLETO
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'ATIVO'
                  'CANCELADO')
                ParentFont = False
                TabOrder = 1
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'A'
                  'C')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
            end
            object grpDesconto: TGroupBox
              AlignWithMargins = True
              Left = 847
              Top = 5
              Width = 222
              Height = 61
              Align = alRight
              Caption = '| Valor Descontado pelo Banco |'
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
              TabOrder = 1
              object lbl14: TLabel
                Left = 10
                Top = 17
                Width = 79
                Height = 13
                Caption = 'Desconto (%)'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lbl15: TLabel
                Left = 115
                Top = 17
                Width = 29
                Height = 13
                Caption = 'Valor'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object dbedtBDB_DESCONTO: TJvDBCalcEdit
                Left = 10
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
                TabOrder = 0
                ZeroEmpty = False
                DisabledTextColor = clBackground
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtBDB_DESCONTOExit
                DataField = 'BDB_DESCONTO'
                DataSource = DMBorderoBoleto.dsTB_BORDERO_BOLETO
                EmptyIsNull = True
              end
              object dbedtBDB_VALOR_DESCONTO: TJvDBCalcEdit
                Left = 115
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
                TabOrder = 1
                ZeroEmpty = False
                DisabledTextColor = clBackground
                DecimalPlacesAlwaysShown = True
                OnExit = dbedtBDB_VALOR_DESCONTOExit
                DataField = 'BDB_VALOR_DESCONTO'
                DataSource = DMBorderoBoleto.dsTB_BORDERO_BOLETO
                EmptyIsNull = True
              end
            end
          end
          object grpBoletos: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 76
            Width = 1068
            Height = 398
            Align = alClient
            Caption = '| Boletos |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object pnlTotais: TPanel
              Left = 2
              Top = 349
              Width = 1064
              Height = 47
              Align = alBottom
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlTotais'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowCaption = False
              TabOrder = 0
              DesignSize = (
                1064
                47)
              object lbl1: TLabel
                Left = 600
                Top = 4
                Width = 72
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Qtde Boletos'
                FocusControl = dbedtBDB_QTDE_BOLETOS
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lbl3: TLabel
                Left = 715
                Top = 4
                Width = 74
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Valor Boletos'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lbl10: TLabel
                Left = 945
                Top = 4
                Width = 77
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Total Border'#244
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lbl11: TLabel
                Left = 830
                Top = 4
                Width = 99
                Height = 13
                Anchors = [akTop, akRight]
                Caption = 'Valor Descontado'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object btnExcluirChequeRec: TBitBtn
                Left = 139
                Top = 9
                Width = 130
                Height = 30
                Anchors = [akLeft, akBottom]
                Caption = 'Excluir [F9]'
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
                TabOrder = 1
                OnClick = btnExcluirChequeRecClick
              end
              object btnSelChequeRec: TBitBtn
                Left = 8
                Top = 9
                Width = 130
                Height = 30
                Anchors = [akLeft, akBottom]
                Caption = 'Sel. Boletos [F8]'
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
                TabOrder = 0
                OnClick = btnSelChequeRecClick
              end
              object dbedtBDB_QTDE_BOLETOS: TcxDBCurrencyEdit
                Left = 600
                Top = 20
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'BDB_QTDE_BOLETOS'
                DataBinding.DataSource = DMBorderoBoleto.dsTB_BORDERO_BOLETO
                ParentFont = False
                Properties.DisplayFormat = ',0.00'
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clGreen
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.TextColor = clBlack
                Style.IsFontAssigned = True
                TabOrder = 2
                Width = 109
              end
              object dbedtBDB_VALOR_BOLETOS: TcxDBCurrencyEdit
                Left = 715
                Top = 20
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'BDB_VALOR_BOLETOS'
                DataBinding.DataSource = DMBorderoBoleto.dsTB_BORDERO_BOLETO
                ParentFont = False
                Properties.DisplayFormat = ',0.00'
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clBlue
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.TextColor = clBlack
                Style.IsFontAssigned = True
                TabOrder = 3
                Width = 109
              end
              object dbedtBDB_VALOR_TOTAL: TcxDBCurrencyEdit
                Left = 945
                Top = 20
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'BDB_VALOR_TOTAL'
                DataBinding.DataSource = DMBorderoBoleto.dsTB_BORDERO_BOLETO
                ParentFont = False
                Properties.DisplayFormat = ',0.00'
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clBlue
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.TextColor = clBlack
                Style.IsFontAssigned = True
                TabOrder = 4
                Width = 109
              end
              object dbedtBDB_VALOR_DESCONTO2: TcxDBCurrencyEdit
                Left = 830
                Top = 20
                Anchors = [akTop, akRight]
                DataBinding.DataField = 'BDB_VALOR_DESCONTO'
                DataBinding.DataSource = DMBorderoBoleto.dsTB_BORDERO_BOLETO
                ParentFont = False
                Properties.DisplayFormat = ',0.00'
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.TextColor = clRed
                Style.IsFontAssigned = True
                StyleDisabled.TextStyle = [fsBold]
                TabOrder = 5
                Width = 109
              end
            end
            object cxgrdBoleto: TcxGrid
              Left = 2
              Top = 15
              Width = 1064
              Height = 334
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              object cxgrdbtblvwBoletos: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                DataController.DataModeController.SmartRefresh = True
                DataController.DataSource = DMBorderoBoleto.dsLISTA_BORDERO_BOLETO_ITEM
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'BOL_ID'
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'BOL_VALOR_DOCUMENTO'
                  end>
                DataController.Summary.SummaryGroups = <>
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
                object cxgrdbclmnBoletosBDBB_SEQUENCIAL: TcxGridDBColumn
                  DataBinding.FieldName = 'BDBB_SEQUENCIAL'
                  Width = 48
                end
                object cxgrdbclmnBoletosBOL_STATUS: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_STATUS'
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
                      Description = 'CANCELADO'
                      ImageIndex = 2
                      Value = 'C'
                    end
                    item
                      Description = 'ENVIADO'
                      ImageIndex = 4
                      Value = 'E'
                    end
                    item
                      Description = 'ANTECIPADO'
                      ImageIndex = 6
                      Value = 'T'
                    end>
                  Properties.ShowDescriptions = False
                  Width = 48
                end
                object cxgrdbclmnBoletosBDBB_BOLETO: TcxGridDBColumn
                  DataBinding.FieldName = 'BDBB_BOLETO'
                  Width = 81
                end
                object cxgrdbclmnBoletosREC_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'REC_ID'
                  Width = 80
                end
                object cxgrdbclmnBoletosBOL_DT_DOCUMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_DT_DOCUMENTO'
                  Width = 98
                end
                object cxgrdbclmnBoletosBOL_DT_VENCIMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_DT_VENCIMENTO'
                  Width = 86
                end
                object cxgrdbclmnBoletosBOL_DOCUMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_DOCUMENTO'
                  Width = 90
                end
                object cxgrdbclmnBoletosBOL_VALOR_DOCUMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_VALOR_DOCUMENTO'
                  Styles.Content = cxstylCor3
                  Width = 99
                end
                object cxgrdbclmnBoletosREC_CLIENTE: TcxGridDBColumn
                  DataBinding.FieldName = 'REC_CLIENTE'
                end
                object cxgrdbclmnBoletosBOL_SACADO_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_SACADO_NOME'
                  Width = 244
                end
                object cxgrdbclmnBoletosBOL_SACADO_CNPJ_CPF: TcxGridDBColumn
                  DataBinding.FieldName = 'BOL_SACADO_CNPJ_CPF'
                  Width = 94
                end
              end
              object cxgrdlvlCadastroLevel1: TcxGridLevel
                GridView = cxgrdbtblvwBoletos
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 816
    Top = 312
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 912
    Top = 312
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 1008
    Top = 312
    PixelsPerInch = 96
  end
end
