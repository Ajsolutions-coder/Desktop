inherited FrmManFormaPagto: TFrmManFormaPagto
  Caption = 'Manuten'#231#227'o de Forma de Pagamento'
  ClientHeight = 346
  ClientWidth = 1085
  ExplicitWidth = 1097
  ExplicitHeight = 384
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 286
    Width = 1085
    ExplicitTop = 386
    ExplicitWidth = 986
    inherited btnCancelar: TcxButton
      Left = 780
      LookAndFeel.SkinName = ''
      ExplicitLeft = 681
    end
    inherited btnConfirmar: TcxButton
      Left = 881
      LookAndFeel.SkinName = ''
      ExplicitLeft = 782
    end
    inherited btnFechar: TcxButton
      Left = 982
      LookAndFeel.SkinName = ''
      ExplicitLeft = 883
    end
  end
  inherited pnlDados: TPanel
    Width = 1085
    Height = 286
    ExplicitWidth = 986
    ExplicitHeight = 386
    inherited pgcManutencao: TPageControl
      Width = 1081
      Height = 282
      ExplicitWidth = 982
      ExplicitHeight = 382
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1073
        ExplicitHeight = 254
        inherited pnlDadosPrincipais: TPanel
          Width = 1073
          Height = 254
          ExplicitWidth = 974
          ExplicitHeight = 354
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 793
            Height = 250
            Align = alLeft
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object Label1: TLabel
              Left = 10
              Top = 8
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
            object Label5: TLabel
              Left = 165
              Top = 8
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              FocusControl = dbedtFPG_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label21: TLabel
              Left = 79
              Top = 8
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
            object lbl6: TLabel
              Left = 689
              Top = 8
              Width = 71
              Height = 13
              Caption = 'Esp'#233'cie moeda'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtFPG_ID: TcxDBTextEdit
              Left = 10
              Top = 24
              DataBinding.DataField = 'FPG_ID'
              DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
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
              Width = 63
            end
            object dbedtFPG_DESCRICAO: TcxDBTextEdit
              Left = 165
              Top = 24
              DataBinding.DataField = 'FPG_DESCRICAO'
              DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = False
              TabOrder = 2
              Width = 518
            end
            object dbcbbFPG_STATUS: TJvDBComboBox
              Left = 79
              Top = 24
              Width = 80
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'FPG_STATUS'
              DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'ATIVO'
                'INATIVO')
              ParentFont = False
              TabOrder = 1
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'A'
                'I')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object grpAcrescDesc: TGroupBox
              Left = 10
              Top = 51
              Width = 192
              Height = 68
              Caption = '| Acr'#233'scimo / Desconto |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 4
              object lbl2: TLabel
                Left = 11
                Top = 22
                Width = 60
                Height = 13
                Caption = 'Acr'#233's / Desc'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl3: TLabel
                Left = 112
                Top = 22
                Width = 46
                Height = 13
                Caption = 'Valor (%)'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbFPG_ACRES_DESC: TJvDBComboBox
                Left = 11
                Top = 38
                Width = 95
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'FPG_ACRES_DESC'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'DESCONTO'
                  'ACR'#201'SCIMO')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'D'
                  'A')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtFPG_VALOR_ACRES_DESC: TJvDBCalcEdit
                Left = 112
                Top = 38
                Width = 70
                Height = 21
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                DecimalPlacesAlwaysShown = False
                DataField = 'FPG_VALOR_ACRES_DESC'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              end
            end
            object grpParcelas: TGroupBox
              AlignWithMargins = True
              Left = 485
              Top = 54
              Width = 300
              Height = 65
              Caption = '| Parcelas |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 6
              object lbl1: TLabel
                Left = 70
                Top = 19
                Width = 67
                Height = 13
                Caption = 'Qtde Parcelas'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl4: TLabel
                Left = 143
                Top = 19
                Width = 66
                Height = 13
                Caption = 'Intervalo dias'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl5: TLabel
                Left = 8
                Top = 19
                Width = 38
                Height = 13
                Caption = 'Entrada'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object btnGerarParcelas: TBitBtn
                Left = 217
                Top = 15
                Width = 81
                Height = 48
                Align = alRight
                Caption = 'Gerar Parcelas'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Glyph.Data = {
                  36040000424D3604000000000000360000002800000010000000100000000100
                  2000000000000004000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000051543
                  30BC1D5D42FF1D5D42FF15422FBD000000050000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000061E65
                  48FF63DBB3FF2FCB95FF1B5F43FF000000070000000000000000000000010000
                  00050000000A0000000D0000000F00000011000000130000001300000015216E
                  4FFF6EDEBAFF36D09CFF1E6649FF0000000D00000007000000050000000B1122
                  386522416DB3284F86D53060A1FA6A8CBCFF387D72FE237556FF237152FF2475
                  56FF41D5A4FF40D2A4FF216E50FF1F6448FF1E6246FF154531BC274A76B86295
                  C5FF9CC0DFFFC7DCEEFFA1E3F8FF9BDFF2FF298663FF88E8CBFF4EDAADFF4CDA
                  ACFF4BD9ACFF48D9AAFF47D7ABFF46D6AAFF45D6A6FF216F50FF3C72B1FFB9EA
                  F9FFD3F0FBFFEBF9FFFFA4E6FAFF9BDFF2FF2C8E6BFF90EBD0FF8EEACFFF8DEA
                  CFFF8BE9CDFF52DEB3FF51DCB2FF86E7C9FF83E7C9FF247757FF3F75B3FFB9EA
                  F9FFD3F0FBFFEBF9FFFFA4E6FAFF97DFF3FF47A28FFF2E926EFF2E906DFF2D8E
                  6BFF92EBD3FF59E0B8FF2A8764FF298362FF288260FF1D5E46C0437AB6FFB9EA
                  F9FFD3F0FBFFEBF9FFFFA4E6FAFF79D8F2FF83CBEBFF7EAEDDFF7AA8D9FF2F95
                  71FF9BEED7FF5FE4BEFF2D8F6CFF000000080000000400000003467EB9FFB9EA
                  F9FFD3F0FBFFEBF9FFFFA4E6FAFF6ED5F1FF5ABCE7FF438BD2FF7CAADBFF329B
                  77FF9EF0DAFF9DEFDAFF2F9572FF0000000400000000000000004883BCFFB9EA
                  F9FFD3F0FBFFEBF9FFFFA4E6FAFF6ED5F1FF5ABCE7FF438BD2FF77A7DCFF4BAA
                  98FF34A07BFF339E78FF257358BF0000000200000000000000004C86C0FFB9EA
                  F9FFD3F0FBFFEBF9FFFFA4E6FAFF6ED5F1FF5ABCE7FF438BD2FF4E8ED3FF82C0
                  EBFF7A9EC8FF0000000B000000020000000000000000000000004F8BC2FFB9EA
                  F9FFD3F0FBFFEBF9FFFFA4E6FAFF6ED5F1FF5ABCE7FF438BD2FF3F84CFFF58AC
                  E6FF4077B4FF0000000800000000000000000000000000000000518EC4FFC8EF
                  FBFFE9FAFFFFE5F9FFFFDDF7FFFFD6F4FEFFCBF0FCFFABD9F4FF8FC7EDFF76C0
                  EDFF437BB7FF00000007000000000000000000000000000000005493C7FFE8FA
                  FFFFE5F9FFFFDFF7FFFFD8F4FEFFCFF2FEFFC6EEFEFFBDEBFDFFB3E8FCFFABE5
                  FBFF4780BAFF0000000600000000000000000000000000000000406E93BD82B3
                  DAFFA2CAE6FFB0D6EDFFBAE1F3FFC8EFFEFFABDAF2FF95CBEAFF82BCE1FF67A2
                  D1FF38638EC30000000400000000000000000000000000000000000000031B2F
                  3E5330536F913C688CB44579A5D45491C6FF4377A2D4386388B52C4D6B92182A
                  3B54000000040000000100000000000000000000000000000000}
                Layout = blGlyphTop
                ParentFont = False
                Spacing = 0
                TabOrder = 3
                OnClick = btnGerarParcelasClick
                ExplicitLeft = 272
              end
              object edtIntervaloDias: TJvCalcEdit
                Left = 143
                Top = 35
                Width = 66
                Height = 21
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
                DecimalPlacesAlwaysShown = False
              end
              object dbcbbFPG_ENTRADA: TJvDBComboBox
                Left = 6
                Top = 35
                Width = 58
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'FPG_ENTRADA'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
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
                TabOrder = 0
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
              object dbedtFPG_NR_PARCELAS: TJvDBCalcEdit
                Left = 70
                Top = 35
                Width = 67
                Height = 21
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                DecimalPlacesAlwaysShown = False
                DataField = 'FPG_NR_PARCELAS'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              end
            end
            object dbcbbFPG_ESPECIE_MOEDA: TJvDBComboBox
              Left = 689
              Top = 24
              Width = 96
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'FPG_ESPECIE_MOEDA'
              DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'INDEFINIDO'
                'ALIMENTACAO'
                'BOLETO'
                'CARTAO CRE'
                'CARTAO DEB '
                'CHEQUE'
                'DINHEIRO'
                'FATURA'
                'PIX'
                'PIX SAQUE'
                'PRAZO')
              ParentFont = False
              TabOrder = 3
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'IN'
                'AL'
                'BL'
                'CC'
                'CD'
                'CH'
                'DN'
                'FT'
                'PX'
                'PS'
                'PZ'
                '')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object gpbDespesaAcessoria: TGroupBox
              AlignWithMargins = True
              Left = 208
              Top = 51
              Width = 271
              Height = 68
              Caption = '| Despesas Acess'#243'rias |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 5
              object lbl7: TLabel
                Left = 94
                Top = 21
                Width = 68
                Height = 13
                Caption = 'Valor Despesa'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl8: TLabel
                Left = 175
                Top = 21
                Width = 86
                Height = 13
                Caption = 'Valor M'#225'x. Pedido'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl9: TLabel
                Left = 8
                Top = 22
                Width = 82
                Height = 13
                Caption = 'Aplicar no pedido'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbFPG_APLICAR_DESPESA: TJvDBComboBox
                Left = 6
                Top = 38
                Width = 82
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'FPG_APLICAR_DESPESA'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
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
                TabOrder = 0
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
              object dbedtFPG_VALOR_DESPESA: TJvDBCalcEdit
                Left = 94
                Top = 37
                Width = 75
                Height = 21
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                DecimalPlacesAlwaysShown = False
                DataField = 'FPG_VALOR_DESPESA'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              end
              object dbedtFPG_VALOR_PEDIDO_DESPESA: TJvDBCalcEdit
                Left = 175
                Top = 37
                Width = 86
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
                DataField = 'FPG_VALOR_PEDIDO_DESPESA'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
              end
            end
            object GroupBox6: TGroupBox
              AlignWithMargins = True
              Left = 10
              Top = 125
              Width = 775
              Height = 51
              Caption = '| Plano de Contas |'
              DoubleBuffered = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentDoubleBuffered = False
              ParentFont = False
              TabOrder = 7
              object edtDescPlanoContas: TcxTextEdit
                Left = 180
                Top = 25
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 2
                Width = 588
              end
              object dbedtFPG_PLANO_CONTAS: TJvDBComboEdit
                Left = 10
                Top = 23
                Width = 66
                Height = 21
                DataField = 'FPG_PLANO_CONTAS'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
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
                TabOrder = 0
                OnButtonClick = dbedtFPG_PLANO_CONTASButtonClick
                OnExit = dbedtFPG_PLANO_CONTASExit
              end
              object edtCodPlanoContas: TcxTextEdit
                Left = 82
                Top = 23
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                StyleDisabled.TextStyle = [fsBold]
                TabOrder = 1
                Width = 92
              end
            end
            object GroupBox2: TGroupBox
              AlignWithMargins = True
              Left = 10
              Top = 182
              Width = 775
              Height = 61
              Caption = '| Conta Banc'#225'ria |'
              DoubleBuffered = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentDoubleBuffered = False
              ParentFont = False
              TabOrder = 8
              object lbl10: TLabel
                Left = 108
                Top = 18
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
              object Label7: TLabel
                Left = 203
                Top = 18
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
              object Label8: TLabel
                Left = 272
                Top = 18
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
              object Label9: TLabel
                Left = 11
                Top = 18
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
              object dbedtFPG_NUMERO_CONTA: TJvDBComboEdit
                Left = 11
                Top = 34
                Width = 91
                Height = 21
                DataField = 'FPG_NUMERO_CONTA'
                DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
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
                TabOrder = 0
                OnButtonClick = dbedtFPG_NUMERO_CONTAButtonClick
              end
              object edtNomeBanco: TcxTextEdit
                Left = 272
                Top = 34
                Enabled = False
                Properties.AutoSelect = False
                Properties.CharCase = ecUpperCase
                Properties.HideSelection = False
                StyleDisabled.TextColor = clBackground
                TabOrder = 1
                Width = 496
              end
              object dbedtFPG_BANCO_AGENCIA: TcxDBTextEdit
                Left = 108
                Top = 34
                DataBinding.DataField = 'FPG_BANCO_AGENCIA'
                DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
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
                TabOrder = 2
                Width = 90
              end
              object dbedtFPG_BANCO: TcxDBTextEdit
                Left = 203
                Top = 34
                DataBinding.DataField = 'FPG_BANCO'
                DataBinding.DataSource = DMFormaPagto.dsTB_FORMA_PAGTO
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
                TabOrder = 3
                Width = 63
              end
            end
          end
          object cxgrdFormaPagto: TcxGrid
            Left = 799
            Top = 2
            Width = 272
            Height = 250
            Align = alRight
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ExplicitLeft = 700
            ExplicitHeight = 350
            object cxgrdFormaPagtoDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              OnEditValueChanged = cxgrdFormaPagtoDBTableView1EditValueChanged
              DataController.DataSource = DMFormaPagto.dsLISTA_FORMA_PAGTO_PARCELAS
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
                  FieldName = 'VALOR_ABERTO'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'VALOR_DOCUMENTO'
                end>
              DataController.Summary.SummaryGroups = <>
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdFormaPagtoDBTableView1FPGP_SEQUENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'FPGP_SEQUENCIA'
                Options.Editing = False
                Width = 63
              end
              object cxgrdFormaPagtoDBTableView1FPGP_PRAZO_DIAS: TcxGridDBColumn
                DataBinding.FieldName = 'FPGP_PRAZO_DIAS'
                Styles.Content = cxstylCor1
                Width = 78
              end
              object cxgrdFormaPagtoDBTableView1FPGP_ESPECIE_MOEDA: TcxGridDBColumn
                DataBinding.FieldName = 'FPGP_ESPECIE_MOEDA'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Alignment.Horz = taCenter
                Properties.Items = <
                  item
                    Description = 'INDEFINIDO'
                    Value = 'IN'
                  end
                  item
                    Description = 'DINHEIRO'
                    Value = 'DN'
                  end
                  item
                    Description = 'CHEQUE'
                    Value = 'CH'
                  end
                  item
                    Description = 'CART'#195'O'
                    Value = 'CC'
                  end
                  item
                    Description = 'BOLETO'
                    Value = 'BL'
                  end
                  item
                    Description = 'PRAZO'
                    Value = 'PZ'
                  end
                  item
                    Description = 'PIX'
                    Value = 'PX'
                  end
                  item
                    Description = 'ALIMENTA'#199#195'O'
                    Value = 'AL'
                  end>
                Properties.PopupAlignment = taCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 96
              end
            end
            object cxgrdFormaPagtoLevel1: TcxGridLevel
              GridView = cxgrdFormaPagtoDBTableView1
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 320
    Top = 448
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 464
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 160
    Top = 448
    PixelsPerInch = 96
  end
end
