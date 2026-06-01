inherited FrmManBorderoPagamento: TFrmManBorderoPagamento
  Caption = 'Manuten'#231#227'o de Border'#244' de Pagamento'
  ClientHeight = 621
  ClientWidth = 1193
  ExplicitWidth = 1209
  ExplicitHeight = 660
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 561
    Width = 1193
    ExplicitTop = 561
    ExplicitWidth = 1193
    inherited btnCancelar: TcxButton
      Left = 888
      LookAndFeel.SkinName = ''
      ExplicitLeft = 888
    end
    inherited btnConfirmar: TcxButton
      Left = 989
      LookAndFeel.SkinName = ''
      ExplicitLeft = 989
    end
    inherited btnFechar: TcxButton
      Left = 1090
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1090
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 1193
    Height = 561
    ExplicitWidth = 1193
    ExplicitHeight = 561
    inherited pgcManutencao: TcxPageControl
      Width = 1189
      Height = 557
      ParentFont = False
      ExplicitTop = 2
      ExplicitWidth = 1189
      ExplicitHeight = 557
      ClientRectBottom = 557
      ClientRectRight = 1189
      inherited tsDadosPrincipais: TcxTabSheet
        ParentFont = False
        ParentShowHint = False
        ExplicitTop = 24
        ExplicitWidth = 1189
        ExplicitHeight = 533
        inherited pnlDadosPrincipais: TPanel
          Width = 1189
          Height = 533
          ExplicitTop = 0
          ExplicitWidth = 1189
          ExplicitHeight = 533
          object pnlTotais: TPanel
            Left = 2
            Top = 447
            Width = 1185
            Height = 84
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
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            ShowCaption = False
            TabOrder = 2
            object grpPagar: TGroupBox
              AlignWithMargins = True
              Left = 8
              Top = 8
              Width = 223
              Height = 68
              Align = alLeft
              Caption = '| Pagar em |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object Label7: TLabel
                Left = 9
                Top = 22
                Width = 47
                Height = 13
                Caption = 'Dinheiro'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label8: TLabel
                Left = 115
                Top = 22
                Width = 38
                Height = 13
                Caption = 'Cart'#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object dbedtBDP_VALOR_PAGO_DINHEIRO: TJvDBCalcEdit
                Left = 9
                Top = 38
                Width = 100
                Height = 21
                CheckOnExit = True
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
                OnExit = dbedtBDP_VALOR_PAGO_DINHEIROExit
                DataField = 'BDP_VALOR_PAGO_DINHEIRO'
                DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
              end
              object dbedtBDP_VALOR_PAGO_CARTAO: TJvDBCalcEdit
                Left = 115
                Top = 38
                Width = 100
                Height = 21
                CheckOnExit = True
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
                OnExit = dbedtBDP_VALOR_PAGO_CARTAOExit
                DataField = 'BDP_VALOR_PAGO_CARTAO'
                DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
              end
            end
            object grpTotalizadores: TGroupBox
              AlignWithMargins = True
              Left = 237
              Top = 8
              Width = 940
              Height = 68
              Align = alClient
              Caption = '| Totalizadores |'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object Label2: TLabel
                Left = 241
                Top = 22
                Width = 73
                Height = 13
                Caption = 'Valor Cr'#233'dito'
                FocusControl = dbedtFC_VALOR_CREDITO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label4: TLabel
                Left = 356
                Top = 22
                Width = 91
                Height = 13
                Caption = 'Valor Acr'#233'scimo'
                FocusControl = dbedtFC_VALOR_JUROS
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label5: TLabel
                Left = 11
                Top = 22
                Width = 80
                Height = 13
                Caption = 'Valor Cheques'
                FocusControl = FC_TOTAL_PAGARFC_TOTAL_CHEQUE
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label9: TLabel
                Left = 586
                Top = 22
                Width = 75
                Height = 13
                Caption = 'Valor '#224' Pagar'
                FocusControl = FC_TOTAL_PAGARFC_TOTAL_PAGAR
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label10: TLabel
                Left = 701
                Top = 22
                Width = 60
                Height = 13
                Caption = 'Total Pago'
                FocusControl = dbedtFC_TOTAL_DIFERENCA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label11: TLabel
                Left = 815
                Top = 22
                Width = 54
                Height = 13
                Caption = 'Diferen'#231'a'
                FocusControl = FC_TOTAL_PAGARFC_TOTAL_PAGO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lbl1: TLabel
                Left = 126
                Top = 22
                Width = 79
                Height = 13
                Caption = 'Mov. Banc'#225'ria'
                FocusControl = dbedtFC_VALOR_MOV_BANCARIA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label20: TLabel
                Left = 471
                Top = 22
                Width = 85
                Height = 13
                Caption = 'Valor Desconto'
                FocusControl = dbedtFC_TOTAL_DESCONTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object dbedtFC_VALOR_CREDITO: TcxDBCurrencyEdit
                Left = 241
                Top = 38
                DataBinding.DataField = 'FC_VALOR_CREDITO'
                DataBinding.DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                ParentFont = False
                Properties.DisplayFormat = ',0.00'
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clOlive
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 3
                Width = 109
              end
              object dbedtFC_VALOR_JUROS: TcxDBCurrencyEdit
                Left = 356
                Top = 38
                DataBinding.DataField = 'FC_VALOR_JUROS'
                DataBinding.DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                ParentFont = False
                Properties.DisplayFormat = ',0.00'
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clMaroon
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 1
                Width = 109
              end
              object FC_TOTAL_PAGARFC_TOTAL_CHEQUE: TcxDBCurrencyEdit
                Left = 11
                Top = 38
                DataBinding.DataField = 'FC_TOTAL_CHEQUE'
                DataBinding.DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                ParentFont = False
                Properties.DisplayFormat = ',0.00'
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 109
              end
              object FC_TOTAL_PAGARFC_TOTAL_PAGAR: TcxDBCurrencyEdit
                Left = 586
                Top = 38
                DataBinding.DataField = 'FC_TOTAL_PAGAR'
                DataBinding.DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                ParentFont = False
                Properties.DisplayFormat = ',0.00'
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clGreen
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 2
                Width = 109
              end
              object dbedtFC_TOTAL_DIFERENCA: TcxDBCurrencyEdit
                Left = 816
                Top = 38
                DataBinding.DataField = 'FC_TOTAL_DIFERENCA'
                DataBinding.DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                ParentFont = False
                Properties.DisplayFormat = ',0.00'
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 5
                Width = 109
              end
              object FC_TOTAL_PAGARFC_TOTAL_PAGO: TcxDBCurrencyEdit
                Left = 701
                Top = 38
                DataBinding.DataField = 'FC_TOTAL_PAGO'
                DataBinding.DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                ParentFont = False
                Properties.DisplayFormat = ',0.00'
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clBlue
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 4
                Width = 109
              end
              object dbedtFC_VALOR_MOV_BANCARIA: TcxDBCurrencyEdit
                Left = 126
                Top = 38
                DataBinding.DataField = 'FC_VALOR_MOV_BANCARIA'
                DataBinding.DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                ParentFont = False
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.TextColor = clBlack
                Style.IsFontAssigned = True
                TabOrder = 6
                Width = 109
              end
              object dbedtFC_TOTAL_DESCONTO: TcxDBCurrencyEdit
                Left = 471
                Top = 38
                DataBinding.DataField = 'FC_TOTAL_DESCONTO'
                DataBinding.DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                ParentFont = False
                Properties.ReadOnly = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clRed
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 7
                Width = 109
              end
            end
          end
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1185
            Height = 51
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlCabecalho'
            ShowCaption = False
            TabOrder = 0
            DesignSize = (
              1185
              51)
            object Label3: TLabel
              Left = 363
              Top = 7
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
            object Label1: TLabel
              Left = 15
              Top = 7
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
            object Label6: TLabel
              Left = 138
              Top = 7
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
            object Label21: TLabel
              Left = 259
              Top = 7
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
            object Label19: TLabel
              Left = 469
              Top = 7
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
            object lbl12: TLabel
              Left = 858
              Top = 7
              Width = 91
              Height = 13
              Caption = 'Descri'#231#227'o do Caixa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl17: TLabel
              Left = 787
              Top = 7
              Width = 27
              Height = 13
              Caption = 'Caixa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtBDP_ID: TcxDBTextEdit
              Left = 15
              Top = 22
              DataBinding.DataField = 'BDP_ID'
              DataBinding.DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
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
              Width = 117
            end
            object dbedtBDP_DT_EMISSAO: TJvDBDateEdit
              Left = 138
              Top = 22
              Width = 115
              Height = 21
              DataField = 'BDP_DT_EMISSAO'
              DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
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
              OnExit = dbedtBDP_DT_EMISSAOExit
              DisabledTextColor = clWindowText
            end
            object dbcbbBDP_STATUS: TJvDBComboBox
              Left = 259
              Top = 22
              Width = 98
              Height = 22
              Style = csOwnerDrawFixed
              DataField = 'BDP_STATUS'
              DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'ATIVO'
                'CANCELADO')
              ParentFont = False
              TabOrder = 2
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
            object dbedtBDP_FORNECEDOR: TJvDBComboEdit
              Left = 363
              Top = 22
              Width = 100
              Height = 21
              DataField = 'BDP_FORNECEDOR'
              DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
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
              TabOrder = 3
              OnButtonClick = dbedtBDP_FORNECEDORButtonClick
              OnExit = dbedtBDP_FORNECEDORExit
              OnKeyDown = dbedtBDP_FORNECEDORKeyDown
            end
            object edtFor_Nome_RazaoSocial: TcxTextEdit
              Left = 469
              Top = 22
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 4
              Width = 312
            end
            object dbedtBDP_CAIXA: TJvDBComboEdit
              Left = 786
              Top = 22
              Width = 66
              Height = 21
              DataField = 'BDP_CAIXA'
              DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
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
              OnButtonClick = dbedtBDP_CAIXAButtonClick
              OnExit = dbedtBDP_CAIXAExit
            end
            object edtNomeCaixa: TcxTextEdit
              Left = 858
              Top = 22
              Anchors = [akLeft, akTop, akRight]
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 6
              Width = 309
            end
          end
          object pgcItens: TcxPageControl
            Left = 2
            Top = 53
            Width = 1185
            Height = 394
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            Properties.ActivePage = tsPagamentos
            Properties.CustomButtons.Buttons = <>
            ClientRectBottom = 394
            ClientRectRight = 1185
            ClientRectTop = 24
            object tsPagamentos: TcxTabSheet
              Caption = 'Pagamentos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              object Panel1: TPanel
                Left = 0
                Top = 0
                Width = 1185
                Height = 370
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
                object cxgrdPagamentos: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 1181
                  Height = 322
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  object cxgrdPagamentosDBTableView1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    ScrollbarAnnotations.CustomAnnotations = <>
                    DataController.DataSource = DMBorderoPagamento.dsLISTA_BORDERO_PAG_ITEM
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
                    object cxgrdPagamentosDBTableView1BPI_SEQUENCIAL: TcxGridDBColumn
                      DataBinding.FieldName = 'BPI_SEQUENCIAL'
                      Width = 45
                    end
                    object cxgrdPagamentosDBTableView1PAG_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilBorderoPagamento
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
                      Width = 45
                    end
                    object cxgrdPagamentosDBTableView1PAG_TIPO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_TIPO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilBorderoPagamento
                      Properties.Items = <
                        item
                          Description = 'DUPLICATA'
                          ImageIndex = 4
                          Value = 'DP'
                        end
                        item
                          Description = 'JUROS'
                          ImageIndex = 5
                          Value = 'JR'
                        end
                        item
                          Description = 'CR'#201'DITO'
                          ImageIndex = 6
                          Value = 'CR'
                        end>
                      Properties.PopupAlignment = taCenter
                      Properties.ShowDescriptions = False
                      Width = 45
                    end
                    object cxgrdPagamentosDBTableView1BPI_PAGAMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'BPI_PAGAMENTO'
                      Width = 66
                    end
                    object cxgrdPagamentosDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_DT_EMISSAO'
                      Width = 80
                    end
                    object cxgrdPagamentosDBTableView1PAG_DT_VENCIMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_DT_VENCIMENTO'
                      Width = 89
                    end
                    object cxgrdPagamentosDBTableView1PAG_DOCUMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_DOCUMENTO'
                      Width = 120
                    end
                    object cxgrdPagamentosDBTableView1PAG_PARCELA: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_PARCELA'
                      Width = 52
                    end
                    object cxgrdPagamentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'VALOR_DOCUMENTO'
                      Styles.Content = cxstylCor3
                      Width = 95
                    end
                    object cxgrdPagamentosDBTableView1PAG_VALOR_DESCONTO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_VALOR_DESCONTO'
                      Width = 103
                    end
                    object cxgrdPagamentosDBTableView1PAG_VALOR_ACRESCIMO: TcxGridDBColumn
                      DataBinding.FieldName = 'PAG_VALOR_ACRESCIMO'
                      Width = 101
                    end
                    object cxgrdPagamentosDBTableView1BPI_VALOR_ABERTO: TcxGridDBColumn
                      DataBinding.FieldName = 'BPI_VALOR_ABERTO'
                      Styles.Content = cxstylCor3
                      Width = 95
                    end
                    object cxgrdPagamentosDBTableView1BPI_VALOR_PAGO: TcxGridDBColumn
                      DataBinding.FieldName = 'BPI_VALOR_PAGO'
                      Styles.Content = cxstylCor3
                      Width = 95
                    end
                  end
                  object cxgrdPagamentosLevel1: TcxGridLevel
                    GridView = cxgrdPagamentosDBTableView1
                  end
                end
                object pnlControleRecebimentos: TPanel
                  Left = 2
                  Top = 324
                  Width = 1181
                  Height = 44
                  Align = alBottom
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Caption = 'pnlControleRecebimentos'
                  ShowCaption = False
                  TabOrder = 1
                  DesignSize = (
                    1181
                    44)
                  object Label13: TLabel
                    Left = 1058
                    Top = 5
                    Width = 101
                    Height = 13
                    Anchors = [akTop, akRight]
                    AutoSize = False
                    Caption = 'Qtde Pagamentos'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 932
                  end
                  object Label12: TLabel
                    Left = 828
                    Top = 4
                    Width = 71
                    Height = 13
                    Anchors = [akTop, akRight]
                    AutoSize = False
                    Caption = 'Qtde Cr'#233'dito'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 702
                  end
                  object Label14: TLabel
                    Left = 943
                    Top = 4
                    Width = 61
                    Height = 13
                    Anchors = [akTop, akRight]
                    AutoSize = False
                    Caption = 'Qtde Juros'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 817
                  end
                  object dbtxtFC_QTDE_CREDITO: TDBText
                    Left = 828
                    Top = 20
                    Width = 109
                    Height = 17
                    Alignment = taRightJustify
                    Anchors = [akTop, akRight]
                    Color = clWindow
                    DataField = 'FC_QTDE_CREDITO'
                    DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clOlive
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    Transparent = False
                    ExplicitLeft = 702
                  end
                  object dbtxtFC_QTDE_JUROS: TDBText
                    Left = 943
                    Top = 20
                    Width = 109
                    Height = 17
                    Alignment = taRightJustify
                    Anchors = [akTop, akRight]
                    Color = clWindow
                    DataField = 'FC_QTDE_JUROS'
                    DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clMaroon
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    Transparent = False
                    ExplicitLeft = 817
                  end
                  object dbtxtBDP_QUANTIDADE_PAGAMENTO: TDBText
                    Left = 1058
                    Top = 21
                    Width = 109
                    Height = 17
                    Alignment = taRightJustify
                    Anchors = [akTop, akRight]
                    Color = clWindow
                    DataField = 'BDP_QUANTIDADE_PAGAMENTO'
                    DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clGreen
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    Transparent = False
                    ExplicitLeft = 932
                  end
                  object btnExcluirPagamento: TBitBtn
                    Left = 170
                    Top = 7
                    Width = 112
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
                    OnClick = btnExcluirPagamentoClick
                  end
                  object btnSelecionarPagamentos: TBitBtn
                    Left = 11
                    Top = 7
                    Width = 153
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Sel. Pagamentos [F8]'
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
                    TabOrder = 0
                    OnClick = btnSelecionarPagamentosClick
                  end
                end
              end
            end
            object tsChequeEmitido: TcxTabSheet
              Caption = 'Cheques Emitidos'
              ImageIndex = 1
              object Panel2: TPanel
                Left = 0
                Top = 0
                Width = 1185
                Height = 370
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
                object cxgrdChequesEmitidos: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 1181
                  Height = 322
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
                    DataController.DataSource = DMBorderoPagamento.dsLISTA_CHEQUE_EMITIDO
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
                    object cxGridDBTableView2CHE_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilBorderoPagamento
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
                          Description = 'COMPENSADO'
                          ImageIndex = 2
                          Value = 'CP'
                        end>
                      Properties.PopupAlignment = taCenter
                      Properties.ShowDescriptions = False
                      Width = 42
                    end
                    object cxGridDBTableView2CHE_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_ID'
                      Width = 63
                    end
                    object cxGridDBTableView2CHE_NUMERO_CHEQUE: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_NUMERO_CHEQUE'
                    end
                    object cxGridDBTableView2CHE_CONTA_BANCARIA: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_CONTA_BANCARIA'
                      Width = 76
                    end
                    object cxGridDBTableView2CHE_BANCO_AGENCIA: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_BANCO_AGENCIA'
                      Width = 76
                    end
                    object cxGridDBTableView2CHE_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_DT_EMISSAO'
                      Width = 68
                    end
                    object cxGridDBTableView2CHE_DT_VENCIMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_DT_VENCIMENTO'
                      Width = 78
                    end
                    object cxGridDBTableView2CHE_VALOR_CHEQUE: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_VALOR_CHEQUE'
                      Styles.Content = cxstylCor3
                      Width = 100
                    end
                    object cxGridDBTableView2CHE_BANCO: TcxGridDBColumn
                      DataBinding.FieldName = 'CHE_BANCO'
                      Width = 59
                    end
                    object cxGridDBTableView2BCO_NOME_BANCO: TcxGridDBColumn
                      DataBinding.FieldName = 'BCO_NOME_BANCO'
                      Width = 232
                    end
                  end
                  object cxGridLevel2: TcxGridLevel
                    GridView = cxGridDBTableView2
                  end
                end
                object Panel4: TPanel
                  Left = 2
                  Top = 324
                  Width = 1181
                  Height = 44
                  Align = alBottom
                  Caption = 'pnlControlesCheque'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 1
                  DesignSize = (
                    1181
                    44)
                  object Label16: TLabel
                    Left = 943
                    Top = 3
                    Width = 78
                    Height = 13
                    Anchors = [akTop, akRight]
                    AutoSize = False
                    Caption = 'Qtde Cheques'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 817
                  end
                  object dbtxtBDP_QTDE_CHEQUE_EMITIDO: TDBText
                    Left = 943
                    Top = 19
                    Width = 109
                    Height = 17
                    Alignment = taRightJustify
                    Anchors = [akTop, akRight]
                    Color = clWindow
                    DataField = 'BDP_QTDE_CHEQUE_EMITIDO'
                    DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    Transparent = False
                    ExplicitLeft = 817
                  end
                  object Label17: TLabel
                    Left = 1058
                    Top = 3
                    Width = 80
                    Height = 13
                    Anchors = [akTop, akRight]
                    AutoSize = False
                    Caption = 'Total Cheques'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 932
                  end
                  object dbtxtFC_VALOR_CHEQUE_EMI: TDBText
                    Left = 1058
                    Top = 19
                    Width = 109
                    Height = 17
                    Alignment = taRightJustify
                    Anchors = [akTop, akRight]
                    Color = clWindow
                    DataField = 'FC_VALOR_CHEQUE_EMI'
                    DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    Transparent = False
                    ExplicitLeft = 932
                  end
                  object btnIncluirChequeEmi: TBitBtn
                    Left = 128
                    Top = 7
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
                    OnClick = btnIncluirChequeEmiClick
                  end
                  object btnAlterarChequeEmi: TBitBtn
                    Left = 246
                    Top = 7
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
                    OnClick = btnAlterarChequeEmiClick
                  end
                  object btnExcluirChequeEmi: TBitBtn
                    Left = 364
                    Top = 7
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
                    OnClick = btnExcluirChequeEmiClick
                  end
                  object btnVisualizarChequeEmi: TBitBtn
                    Left = 10
                    Top = 7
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
                    TabOrder = 0
                    OnClick = btnVisualizarChequeEmiClick
                  end
                end
              end
            end
            object tsChequeRecebido: TcxTabSheet
              Caption = 'Cheques Recebidos'
              ImageIndex = 1
              object pnlChequeRecebidos: TPanel
                Left = 0
                Top = 0
                Width = 1185
                Height = 370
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
                object cxgrdChequesRecebidos: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 1181
                  Height = 322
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
                    DataController.DataSource = DMBorderoPagamento.dsLISTA_BORDERO_PAG_CHEQUE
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
                    object cxGridDBTableView1CHR_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilBorderoPagamento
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
                        end>
                      Properties.PopupAlignment = taCenter
                      Properties.ShowDescriptions = False
                      Width = 48
                    end
                    object cxGridDBTableView1CHR_SITUACAO: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_SITUACAO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilBorderoPagamento
                      Properties.Items = <
                        item
                          Description = 'RECEBIDO'
                          ImageIndex = 7
                          Value = 'CR'
                        end
                        item
                          Description = 'DEPOSITADO'
                          ImageIndex = 8
                          Value = 'CD'
                        end
                        item
                          Description = 'DEVOLVIDO'
                          ImageIndex = 9
                          Value = 'C1'
                        end
                        item
                          Description = '2'#186' DEVOLU'#199#195'O'
                          ImageIndex = 10
                          Value = 'C2'
                        end
                        item
                          Description = 'INADIPLENTE'
                          ImageIndex = 11
                          Value = 'CI'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 12
                          Value = 'CC'
                        end
                        item
                          Description = 'PASSADO'
                          ImageIndex = 13
                          Value = 'CP'
                        end>
                      Properties.PopupAlignment = taCenter
                      Properties.ShowDescriptions = False
                      Width = 52
                    end
                    object cxGridDBTableView1BPIC_CHEQUE_RECEBIDO: TcxGridDBColumn
                      DataBinding.FieldName = 'BPIC_CHEQUE_RECEBIDO'
                      Width = 54
                    end
                    object cxGridDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_NUMERO_CHEQUE'
                    end
                    object cxGridDBTableView1CHR_NUMERO_AGENCIA: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_NUMERO_AGENCIA'
                    end
                    object cxGridDBTableView1CHR_NUMERO_CONTA: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_NUMERO_CONTA'
                    end
                    object cxGridDBTableView1CHR_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_DT_EMISSAO'
                    end
                    object cxGridDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_DT_VENCIMENTO'
                    end
                    object cxGridDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_VALOR_CHEQUE'
                      Styles.Content = cxstylCor3
                      Width = 100
                    end
                    object cxGridDBTableView1CHR_BANCO: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_BANCO'
                    end
                    object cxGridDBTableView1BCO_NOME_BANCO: TcxGridDBColumn
                      DataBinding.FieldName = 'BCO_NOME_BANCO'
                      Width = 246
                    end
                    object cxGridDBTableView1CHR_CLIENTE: TcxGridDBColumn
                      DataBinding.FieldName = 'CHR_CLIENTE'
                    end
                    object cxGridDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                      Width = 297
                    end
                  end
                  object cxGridLevel1: TcxGridLevel
                    GridView = cxGridDBTableView1
                  end
                end
                object pnlControlesCheque: TPanel
                  Left = 2
                  Top = 324
                  Width = 1181
                  Height = 44
                  Align = alBottom
                  Caption = 'pnlControlesCheque'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ShowCaption = False
                  TabOrder = 1
                  DesignSize = (
                    1181
                    44)
                  object Label15: TLabel
                    Left = 943
                    Top = 4
                    Width = 78
                    Height = 13
                    Anchors = [akTop, akRight]
                    AutoSize = False
                    Caption = 'Qtde Cheques'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 817
                  end
                  object dbtxtBDP_QTDE_CHEQUE_REC: TDBText
                    Left = 943
                    Top = 20
                    Width = 109
                    Height = 17
                    Alignment = taRightJustify
                    Anchors = [akTop, akRight]
                    Color = clWindow
                    DataField = 'BDP_QTDE_CHEQUE_REC'
                    DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    Transparent = False
                    ExplicitLeft = 817
                  end
                  object Label18: TLabel
                    Left = 1058
                    Top = 4
                    Width = 80
                    Height = 13
                    Anchors = [akTop, akRight]
                    AutoSize = False
                    Caption = 'Total Cheques'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    ExplicitLeft = 932
                  end
                  object dbtxtFC_VALOR_CHEQUE_REC: TDBText
                    Left = 1058
                    Top = 20
                    Width = 109
                    Height = 17
                    Alignment = taRightJustify
                    Anchors = [akTop, akRight]
                    Color = clWindow
                    DataField = 'FC_VALOR_CHEQUE_REC'
                    DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                    Transparent = False
                    ExplicitLeft = 932
                  end
                  object btnExcluirChequeRec: TBitBtn
                    Left = 381
                    Top = 8
                    Width = 112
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
                    Left = 195
                    Top = 8
                    Width = 185
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Sel. Cheques Terceiros [F8]'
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
                    TabOrder = 0
                    OnClick = btnSelChequeRecClick
                  end
                  object btnSelChequeCMC7: TBitBtn
                    Left = 9
                    Top = 8
                    Width = 185
                    Height = 30
                    Anchors = [akLeft, akBottom]
                    Caption = 'Sel. Cheques CMC7 [F7]'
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
                    TabOrder = 2
                    OnClick = btnSelChequeCMC7Click
                  end
                end
              end
            end
            object tsTransfBancaria: TcxTabSheet
              Caption = 'Transfer'#234'ncias Banc'#225'rias'
              ImageIndex = 3
              object pnlTransfBancaria: TPanel
                Left = 0
                Top = 0
                Width = 1185
                Height = 370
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
                object pnl1: TPanel
                  Left = 2
                  Top = 324
                  Width = 1181
                  Height = 44
                  Align = alBottom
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
                  DesignSize = (
                    1181
                    44)
                  object btnIncluirContaMov: TBitBtn
                    Left = 120
                    Top = 7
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
                    OnClick = btnIncluirContaMovClick
                  end
                  object btnAlterarContaMov: TBitBtn
                    Left = 233
                    Top = 7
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
                    OnClick = btnAlterarContaMovClick
                  end
                  object btnExcluirContaMov: TBitBtn
                    Left = 346
                    Top = 7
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
                    OnClick = btnExcluirContaMovClick
                  end
                  object btnVisualizarContaMov: TBitBtn
                    Left = 7
                    Top = 7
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
                    TabOrder = 0
                    OnClick = btnVisualizarContaMovClick
                  end
                end
                object cxgrdMovBancaria: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 1181
                  Height = 322
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  object cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView
                    Navigator.Buttons.CustomButtons = <>
                    ScrollbarAnnotations.CustomAnnotations = <>
                    DataController.DataSource = DMBorderoPagamento.dsLISTA_CONTA_BANCARIA_MOV
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'CBCM_ID'
                        Column = cxgrdbclmnCadastroDBTableView1CBCM_STATUS
                      end
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'CBCM_VALOR'
                        Column = cxgrdbclmnCadastroDBTableView1CBCM_VALOR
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
                    OptionsView.Footer = True
                    OptionsView.GroupByBox = False
                    OptionsView.Indicator = True
                    Styles.Content = cxstylCor1
                    Styles.ContentEven = cxstylCor2
                    object cxgrdbclmnCadastroDBTableView1CBCM_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'CBCM_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = ilBorderoPagamento
                      Properties.Items = <
                        item
                          Description = 'AGENDADO'
                          ImageIndex = 0
                          Value = 'A'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 1
                          Value = 'C'
                        end
                        item
                          Description = 'COMPENSADO'
                          ImageIndex = 2
                          Value = 'P'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 42
                    end
                    object cxgrdbclmnCadastroDBTableView1CBCM_DEBITO_CREDITO: TcxGridDBColumn
                      DataBinding.FieldName = 'CBCM_DEBITO_CREDITO'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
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
                      Width = 73
                    end
                    object cxgrdbclmnCadastroDBTableView1CBCM_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'CBCM_DT_EMISSAO'
                      Width = 78
                    end
                    object cxgrdbclmnCadastroDBTableView1CBCM_DT_COMPENSADO: TcxGridDBColumn
                      DataBinding.FieldName = 'CBCM_DT_COMPENSADO'
                      Width = 96
                    end
                    object cxgrdbclmnCadastroDBTableView1CBCM_DT_AGENDADO: TcxGridDBColumn
                      DataBinding.FieldName = 'CBCM_DT_AGENDADO'
                      Width = 98
                    end
                    object cxgrdbclmnCadastroDBTableView1CBCM_VALOR: TcxGridDBColumn
                      DataBinding.FieldName = 'CBCM_VALOR'
                      Styles.Content = cxstylCor3
                      Width = 106
                    end
                    object cxgrdbclmnCadastroDBTableView1CBCM_HISTORICO: TcxGridDBColumn
                      DataBinding.FieldName = 'CBCM_HISTORICO'
                      Width = 528
                    end
                  end
                  object cxgrdMovBancariaLevel1: TcxGridLevel
                    GridView = cxgrdbtblvwCadastroDBTableView1
                  end
                end
              end
            end
            object tsMovimentoPlanoContas: TcxTabSheet
              Caption = 'Movimentos Plano de Contas'
              ImageIndex = 4
              object Panel3: TPanel
                Left = 0
                Top = 0
                Width = 1185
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
                object cxgrdCadastro: TcxGrid
                  Left = 2
                  Top = 2
                  Width = 1181
                  Height = 366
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
                    ScrollbarAnnotations.CustomAnnotations = <>
                    DataController.DataModeController.SmartRefresh = True
                    DataController.DataSource = DMBorderoPagamento.dsLISTA_MOVIMENTO_CONTA
                    DataController.Filter.Options = [fcoCaseInsensitive]
                    DataController.Summary.DefaultGroupSummaryItems = <>
                    DataController.Summary.FooterSummaryItems = <
                      item
                        Format = ',0.00'
                        Kind = skSum
                        FieldName = 'MOV_VALOR'
                        Column = cxgrdCadastroDBTableView1MOV_VALOR
                      end
                      item
                        Format = ',0'
                        Kind = skCount
                        FieldName = 'MOV_ID'
                        Column = cxgrdCadastroDBTableView1MOV_STATUS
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
                    object cxgrdCadastroDBTableView1MOV_STATUS: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_STATUS'
                      PropertiesClassName = 'TcxImageComboBoxProperties'
                      Properties.Images = DMBase.ilCirculosStatus
                      Properties.Items = <
                        item
                          Description = 'AGENDADO'
                          ImageIndex = 0
                          Value = 'A'
                        end
                        item
                          Description = 'COMPENSADO'
                          ImageIndex = 1
                          Value = 'P'
                        end
                        item
                          Description = 'CANCELADO'
                          ImageIndex = 2
                          Value = 'C'
                        end>
                      Properties.ShowDescriptions = False
                      Width = 46
                    end
                    object cxgrdCadastroDBTableView1MOV_DT_EMISSAO: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_DT_EMISSAO'
                      Width = 83
                    end
                    object cxgrdCadastroDBTableView1MOV_ID: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_ID'
                    end
                    object cxgrdCadastroDBTableView1MOV_HISTORICO: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_HISTORICO'
                      Width = 318
                    end
                    object cxgrdCadastroDBTableView1MOV_VALOR: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_VALOR'
                      Styles.Content = cxstylCor3
                      Width = 85
                    end
                    object cxgrdCadastroDBTableView1MOV_CONTA_DEBITO: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_CONTA_DEBITO'
                      Width = 79
                    end
                    object cxgrdCadastroDBTableView1PLC_CODIGO_DB: TcxGridDBColumn
                      DataBinding.FieldName = 'PLC_CODIGO_DB'
                      Width = 111
                    end
                    object cxgrdCadastroDBTableView1PLC_DESCRICAO_DB: TcxGridDBColumn
                      DataBinding.FieldName = 'PLC_DESCRICAO_DB'
                      Width = 164
                    end
                    object cxgrdCadastroDBTableView1MOV_CONTA_CREDITO: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_CONTA_CREDITO'
                      Width = 78
                    end
                    object cxgrdCadastroDBTableView1PLC_CODIGO_CR: TcxGridDBColumn
                      DataBinding.FieldName = 'PLC_CODIGO_CR'
                      Width = 107
                    end
                    object cxgrdCadastroDBTableView1PLC_DESCRICAO_CR: TcxGridDBColumn
                      DataBinding.FieldName = 'PLC_DESCRICAO_CR'
                      Width = 175
                    end
                    object cxgrdCadastroDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_DT_COMPENSADO'
                      Width = 95
                    end
                    object cxgrdCadastroDBTableView1MOV_DT_AGENDADO: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_DT_AGENDADO'
                      Width = 98
                    end
                    object cxgrdCadastroDBTableView1MOV_DT_LANCAMENTO: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_DT_LANCAMENTO'
                    end
                    object cxgrdCadastroDBTableView1MOV_USUARIO: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_USUARIO'
                    end
                    object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
                      DataBinding.FieldName = 'USU_NOME'
                      Width = 225
                    end
                    object cxgrdCadastroDBTableView1MOV_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_ORIGEM'
                      Width = 135
                    end
                    object cxgrdCadastroDBTableView1MOV_ID_ORIGEM: TcxGridDBColumn
                      DataBinding.FieldName = 'MOV_ID_ORIGEM'
                      Width = 74
                    end
                  end
                  object cxgrdCadastroLevel1: TcxGridLevel
                    GridView = cxgrdCadastroDBTableView1
                  end
                end
              end
            end
            object tsPlanoContas: TcxTabSheet
              Caption = 'Plano de Contas'
              ImageIndex = 5
              object pnl2: TPanel
                Left = 0
                Top = 0
                Width = 1185
                Height = 370
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlDadosContabilidade'
                Padding.Left = 3
                Padding.Right = 3
                Padding.Bottom = 3
                ShowCaption = False
                TabOrder = 0
                object grp1: TGroupBox
                  AlignWithMargins = True
                  Left = 8
                  Top = 5
                  Width = 1169
                  Height = 357
                  Align = alClient
                  Caption = '| Dados |'
                  DoubleBuffered = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentDoubleBuffered = False
                  ParentFont = False
                  TabOrder = 0
                  object lbl2: TLabel
                    Left = 10
                    Top = 63
                    Width = 42
                    Height = 13
                    Caption = 'Cheques'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl3: TLabel
                    Left = 174
                    Top = 62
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
                  object lbl4: TLabel
                    Left = 10
                    Top = 106
                    Width = 110
                    Height = 13
                    Caption = 'Transf'#234'rencia Banc'#225'ria'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl5: TLabel
                    Left = 174
                    Top = 104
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
                  object lbl6: TLabel
                    Left = 10
                    Top = 20
                    Width = 39
                    Height = 13
                    Caption = 'Dinheiro'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl7: TLabel
                    Left = 174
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
                  object lbl8: TLabel
                    Left = 10
                    Top = 149
                    Width = 33
                    Height = 13
                    Caption = 'Cart'#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl9: TLabel
                    Left = 174
                    Top = 149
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
                  object Label22: TLabel
                    Left = 10
                    Top = 192
                    Width = 67
                    Height = 13
                    Caption = 'Cart'#227'o D'#233'bito'
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label23: TLabel
                    Left = 174
                    Top = 192
                    Width = 46
                    Height = 13
                    Caption = 'Descri'#231#227'o'
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object edtDescContaCheque: TcxTextEdit
                    Left = 174
                    Top = 79
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 0
                    Width = 970
                  end
                  object dbedtBDP_PAG_PLANO_CONTAS_CHEQUE: TJvDBComboEdit
                    Left = 10
                    Top = 79
                    Width = 66
                    Height = 21
                    DataField = 'BDP_PAG_PLANO_CONTAS_CHEQUE'
                    DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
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
                    TabOrder = 4
                    OnButtonClick = dbedtBDP_PAG_PLANO_CONTAS_CHEQUEButtonClick
                    OnExit = dbedtBDP_PAG_PLANO_CONTAS_CHEQUEExit
                  end
                  object edtCodContaCheque: TcxTextEdit
                    Left = 79
                    Top = 79
                    Enabled = False
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    StyleDisabled.TextStyle = [fsBold]
                    TabOrder = 5
                    Width = 92
                  end
                  object edtDescContaTransf: TcxTextEdit
                    Left = 174
                    Top = 122
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 6
                    Width = 970
                  end
                  object dbedtBDP_PAG_PLANO_CONTAS_TRANSF: TJvDBComboEdit
                    Left = 10
                    Top = 122
                    Width = 66
                    Height = 21
                    DataField = 'BDP_PAG_PLANO_CONTAS_TRANSF'
                    DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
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
                    TabOrder = 7
                    OnButtonClick = dbedtBDP_PAG_PLANO_CONTAS_TRANSFButtonClick
                    OnExit = dbedtBDP_PAG_PLANO_CONTAS_TRANSFExit
                  end
                  object edtCodContaTransf: TcxTextEdit
                    Left = 79
                    Top = 122
                    Enabled = False
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    StyleDisabled.TextStyle = [fsBold]
                    TabOrder = 8
                    Width = 92
                  end
                  object edtDescContaDinheiro: TcxTextEdit
                    Left = 174
                    Top = 36
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 3
                    Width = 970
                  end
                  object dbedtBDP_PAG_PLANO_CONTAS_DINHEIRO: TJvDBComboEdit
                    Left = 10
                    Top = 36
                    Width = 66
                    Height = 21
                    DataField = 'BDP_PAG_PLANO_CONTAS_DINHEIRO'
                    DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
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
                    TabOrder = 1
                    OnButtonClick = dbedtBDP_PAG_PLANO_CONTAS_DINHEIROButtonClick
                    OnExit = dbedtBDP_PAG_PLANO_CONTAS_DINHEIROExit
                  end
                  object edtCodContaDinheiro: TcxTextEdit
                    Left = 79
                    Top = 36
                    Enabled = False
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    StyleDisabled.TextStyle = [fsBold]
                    TabOrder = 2
                    Width = 92
                  end
                  object edtDescContaCartao: TcxTextEdit
                    Left = 174
                    Top = 165
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 11
                    Width = 970
                  end
                  object dbedtBDP_PAG_PLANO_CONTAS_CARTAO: TJvDBComboEdit
                    Left = 10
                    Top = 165
                    Width = 66
                    Height = 21
                    DataField = 'BDP_PAG_PLANO_CONTAS_CARTAO'
                    DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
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
                    OnButtonClick = dbedtBDP_PAG_PLANO_CONTAS_CARTAOButtonClick
                    OnExit = dbedtBDP_PAG_PLANO_CONTAS_CARTAOExit
                  end
                  object edtCodContaCartao: TcxTextEdit
                    Left = 79
                    Top = 165
                    Enabled = False
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    StyleDisabled.TextStyle = [fsBold]
                    TabOrder = 10
                    Width = 92
                  end
                  object dbedtBDP_PAG_PLANO_CONTAS_CARTAO_DEB: TJvDBComboEdit
                    Left = 10
                    Top = 208
                    Width = 66
                    Height = 21
                    DataField = 'BDP_PAG_PLANO_CONTAS_CARTAO_DEB'
                    DataSource = DMBorderoPagamento.dsTB_BORDERO_PAG
                    Enabled = False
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
                  end
                  object cxTextEdit1: TcxTextEdit
                    Left = 79
                    Top = 208
                    Enabled = False
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    StyleDisabled.TextStyle = [fsBold]
                    TabOrder = 13
                    Width = 92
                  end
                  object cxTextEdit2: TcxTextEdit
                    Left = 174
                    Top = 208
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 14
                    Width = 970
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
    Left = 168
    Top = 536
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 40
    Top = 536
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 296
    Top = 544
    PixelsPerInch = 96
  end
  object ilBorderoPagamento: TImageList
    ColorDepth = cd32Bit
    Left = 384
    Top = 232
    Bitmap = {
      494C01010E001800040010001000FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000004000000001002000000000000040
      000000000000000000000000000000000000383838FF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF383838FF9E0707FF990000FF990000FF9900
      00FF990000FF990000FF990000FF990000FF990000FF990000FF990000FF9900
      00FF990000FF990000FF990000FF9E0707FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFDFD
      FEFF9B9CF1FFFFFFFFFFFFFFFEFFFEFEFEFFFEFEFEFFFFFFFEFFFFFFFFFF9B9C
      F2FFFDFDFEFFFFFFFEFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFAFAFEFFC0C0
      F9FF2E2FEDFFD8D9F8FFFFFFFFFFFEFEFEFFFEFEFEFFFFFFFFFFD8D9F9FF2E2F
      EEFFC0C0F8FFFAFAFEFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFF9D9EF1FF2829
      ECFF0000EEFF0000ECFF2728ECFFDFE0F9FFDFE0F9FF2728ECFF0000ECFF0000
      EEFF2828EDFF9D9EF2FFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFBF5A
      5AFF990000FF990000FF990000FFCC7A7AFFFFFFFFFFCC7A7AFF990000FFE5BF
      BFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFDCDC
      F8FF0000ECFF0000EFFF0000ECFF3030ECFF3030ECFF0000ECFF0000EFFF0000
      ECFFDCDCF9FFFFFFFFFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFDFAFAFFF9900
      00FFF9EFEFFFE5BFBFFFAC2A2AFF990000FFE5BFBFFFCC7A7AFF990000FFE5BF
      BFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFF2C2CECFF0000EDFF0000EFFF0000ECFF0000ECFF0000EFFF0000EDFF2C2C
      ECFFFFFFFFFFFFFFFFFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFCC7A7AFF9900
      00FFFFFFFFFFFFFFFFFFF9EFEFFFE5BFBFFFFFFFFFFFCC7A7AFF990000FFE5BF
      BFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFEFEFEFFFFFF
      FFFFDDDDF8FF3333EAFF0000EDFF0000EEFF0000EEFF0000EDFF3333EBFFDDDD
      F8FFFFFFFEFFFEFEFEFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFCC7A7AFF9900
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCC7A7AFF990000FFAC2A
      2AFFD28F8FFFF9EFEFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFEFEFEFFFFFF
      FFFFDDDDF8FF3333EBFF0000ECFF0000EEFF0000EEFF0000EDFF3333EBFFDDDD
      F8FFFFFFFEFFFEFEFEFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFE5BFBFFF9900
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCC7A7AFF990000FFAC2A
      2AFF990000FFAC2A2AFFF9EFEFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFF2C2CECFF0000EDFF0000EEFF0000ECFF0000ECFF0000EEFF0000EDFF2C2C
      ECFFFFFFFFFFFFFFFEFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFA51A
      1AFFECCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCC7A7AFF990000FFDFAF
      AFFFBF5A5AFF990000FFD28F8FFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFDDDD
      F9FF0000EBFF0000EFFF0000ECFF3030ECFF3030ECFF0000EDFF0000EFFF0000
      EBFFDCDCF9FFFFFFFFFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFDFAF
      AFFFAC2A2AFFF9EFEFFFF9EFEFFFCC7A7AFFECCFCFFFCC7A7AFF990000FFCC7A
      7AFFDFAFAFFF990000FFCC7A7AFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFF9D9EF1FF2A29
      EDFF0000EEFF0000ECFF2827ECFFDFDFF8FFDFDFF8FF2827ECFF0000ECFF0000
      EEFF2828EDFF9D9EF2FFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFFFFF
      FFFF990000FFA51A1AFFB94A4AFF990000FFCC7A7AFFCC7A7AFF990000FFB23A
      3AFF990000FF990000FFECCFCFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFAFAFEFFC0C0
      F8FF2E2EEEFFD8D8F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD8D8F9FF2E2E
      EEFFC0C0F8FFFAFAFEFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFE5BFBFFFF9EFEFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFEFFFDFD
      FEFF9A9BF0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9A9B
      F1FFFDFDFEFFFFFFFFFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002F2F2FFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2F2F2FFF990000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF990000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000383838FF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F
      2FFF2F2F2FFF2F2F2FFF2F2F2FFF383838FF9E0707FF990000FF990000FF9900
      00FF990000FF990000FF990000FF990000FF990000FF990000FF990000FF9900
      00FF990000FF990000FF990000FF9E0707FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FD0606FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0606FF0606FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0606FDFF3606CCFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF3606CCFF060606FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF060606FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFDCE
      CEFFFD3939FFFD7979FFFFFFFFFFFFFFFFFFFDDEDEFFFD7979FFFD7979FFFD79
      79FFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFF3939FDFF4949FDFFCECEFDFFFFFFFFFFFFFFFFFF7979FDFF7979FDFF7979
      FDFF7979FDFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFF5E39FDFF6C49FDFFD7CEFDFFFFFFFFFFE4DEFDFF9879FDFF9879FDFF9879
      FDFF9879FDFFCBBEFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF8E8E8EFF393939FF494949FFCECECEFFFFFFFFFFFFFFFFFF9E9E9EFF7979
      79FFBEBEBEFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFD09
      09FFFD4949FFFF0000FFFD7979FFFFFFFFFFFDBEBEFFFF0000FFFD1919FFFD29
      29FFFD2929FFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF7979
      FDFF4949FDFF0909FDFF0909FDFFFFFFFFFFFFFFFFFF7979FDFF5959FDFF0000
      FFFF7979FDFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF9879
      FDFF6C49FDFF3809FDFF3809FDFFFFFFFFFFE4DEFDFF2E00FFFF4519FDFF5E39
      FDFF5E39FDFFB09EFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF000000FF494949FF090909FF090909FFFFFFFFFFFFFFFFFF9E9E9EFF0000
      00FFBEBEBEFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD8E8EFFFF00
      00FFFFFFFFFFFD1919FFFD1919FFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFF0000FFFD5959FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF0909
      FDFFFFFFFFFF9E9EFDFF0000FFFF9E9EFDFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF3809
      FDFFFFFFFFFFB09EFDFF2E00FFFFB09EFDFFFFFFFFFF4519FDFF4519FDFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF191919FFFFFFFFFF9E9E9EFF000000FF9E9E9EFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD4949FFFF00
      00FFFFFFFFFFFDCECEFFFDCECEFFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFD1919FFFD1919FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFCECEFDFF0000
      FFFFFFFFFFFFFFFFFFFFBEBEFDFFFFFFFFFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFD7CEFDFF2E00
      FFFFFFFFFFFFFFFFFFFFCBBEFDFFFFFFFFFFFFFFFFFFD7CEFDFF2E00FFFF4519
      FDFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFCECE
      CEFF696969FFFFFFFFFFFFFFFFFFBEBEBEFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD3939FFFF00
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFD3939FFFF0000FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFCBBEFDFF2E00
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD7CEFDFF3809
      FDFFB09EFDFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFBEBE
      BEFF797979FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD3939FFFF00
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFD3939FFFF0000FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFCBBEFDFF2E00
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE4DE
      FDFF2E00FFFFE4DEFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFBEBE
      BEFF797979FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFD7979FFFF00
      00FFFFFFFFFFFD9E9EFFFD7979FFFFFFFFFFFDBEBEFFFF0000FFFD7979FFFFFF
      FFFFFF0000FFFD3939FFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF0000
      FFFFFFFFFFFFDEDEFDFF7979FDFFBEBEFDFFFFFFFFFFFFFFFFFFBEBEFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF2E00
      FFFFFFFFFFFFE4DEFDFF9879FDFFCBBEFDFFFFFFFFFFB09EFDFFE4DEFDFFFFFF
      FFFF2E00FFFF9879FDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF494949FFFFFFFFFFDEDEDEFF797979FFBEBEBEFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFDCECEFFFF00
      00FFFDCECEFFFF0000FFFD4949FFFFFFFFFFFDBEBEFFFF0000FFFD5959FFFD9E
      9EFFFF0000FFFDAEAEFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFF4949
      FDFFCECEFDFF4949FDFF0000FFFFCECEFDFFFFFFFFFFBEBEFDFF8E8EFDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFF6C49
      FDFFD7CEFDFF6C49FDFF2E00FFFFD7CEFDFFD7CEFDFF2E00FFFF7859FDFFFFFF
      FFFF2E00FFFFB09EFDFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFF000000FFCECECEFF494949FF000000FFCECECEFFFFFFFFFFFFFFFFFF0000
      00FFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFDBEBEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFBEBEFDFFDEDEFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFCBBEFDFFE4DEFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCBBE
      FDFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFBEBEBEFFDEDEDEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0000FF0000FDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FDFF2D00CAFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF2D00CAFF000000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFD0606FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD0000FFFD00
      00FFFD0000FFFD0000FFFD0000FFFD0606FF0606FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000FDFF0000
      FDFF0000FDFF0000FDFF0000FDFF0606FDFF3606CCFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00CAFF2D00
      CAFF2D00CAFF2D00CAFF2D00CAFF3606CCFF060606FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF060606FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF066606FF006000FF006000FF0060
      00FF006000FF006000FF006000FF006000FF006000FF006000FF006000FF0060
      00FF006000FF006000FF006000FF066606FFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFB9B9B9FF9C9C9CFFE0A769FFD78A
      39FFD78A39FFD78A39FFE7BA8EFFFFFFFFFFFFFFFFFFE0A769FFD78A39FFD78A
      39FFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFFFFF
      FFFF5959FDFFFFFFFFFFFFFFFFFF3939FDFF3939FDFFCECEFDFF7979FDFF3939
      FDFFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFBED8
      E3FF398AB0FF4993B7FF9EC3D7FFFFFFFFFFFFFFFFFF9EC3D7FF398AB0FF69A7
      C3FF398AB0FF398AB0FF658A9AFFB9B9B9FF006000FFFFFFFFFFFFFFFFFFCEE0
      CEFF398A39FF79B179FFFFFFFFFFFFFFFFFFFFFFFFFF79B179FF9EC39EFFFFFF
      FFFFAECDAEFF79B179FFDEEBDEFF006000FF8D8D8DFFBDBDBDFFD78A39FFCC61
      00FFCC6100FFCC6100FFCC6100FFD38029FFFFFFFFFFD78A39FFCC6100FFCC61
      00FFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF8D8D8DFFBDBDBDFFFFFFFFFFFFFF
      FFFF0000FFFF3939FDFFFFFFFFFF0000FFFF0000FFFFAEAEFDFF0909FDFF0000
      FFFFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF8D8D8DFFBDBDBDFF9EC3D7FF0061
      99FF006199FF006199FF006199FF599DBDFFFFFFFFFF79B1CAFF006199FF398A
      B0FF006199FF006199FFA5B1B7FF8D8D8DFF006000FFFFFFFFFFFFFFFFFF0968
      09FF499349FF006100FF79B179FFFFFFFFFFFFFFFFFF006100FF398A39FFFFFF
      FFFF096809FF197219FFFFFFFFFF006000FF464646FFFFFFFFFFD78A39FFCC61
      00FFD78A39FFCC6100FFCC6100FFCC6100FFE7BA8EFFD78A39FFCC6100FFCC61
      00FFF0D8BEFFFFFFFFFFFFFFFFFF464646FF464646FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF4949FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF464646FF464646FFFFFFFFFF09689DFF0061
      99FF69A7C3FF2980AAFF006199FF006199FFCEE0EAFF79B1CAFF006199FF398A
      B0FF006199FF4993B7FFFFFFFFFF464646FF006000FFFFFFFFFF8EBA8EFF0061
      00FFFFFFFFFF197219FF197219FFFFFFFFFFFFFFFFFF006100FF398A39FFFFFF
      FFFF006100FF9EC39EFFFFFFFFFF006000FF414141FFFFFFFFFFD78A39FFCC61
      00FFFFFFFFFFF0D8BEFFCC6100FFCC6100FFD78A39FFD78A39FFCC6100FFCC61
      00FFCC6100FFD38029FFFFFFFFFF414141FF414141FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF3939FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF414141FF414141FFBED8E3FF006199FF0061
      99FFFFFFFFFFFFFFFFFF006199FF006199FF79B1CAFF79B1CAFF006199FF398A
      B0FF006199FF599DBDFFFFFFFFFF414141FF006000FFFFFFFFFF499349FF0061
      00FFFFFFFFFFCEE0CEFFCEE0CEFFFFFFFFFFFFFFFFFF006100FF398A39FFDEEB
      DEFF298029FFFFFFFFFFFFFFFFFF006000FF414141FFFFFFFFFFD78A39FFCC61
      00FFFFFFFFFFFFFFFFFFCC6100FFCC6100FFD78A39FFD78A39FFCC6100FFCC61
      00FFCC6100FFCC6100FFE7BA8EFF414141FF414141FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF5959FDFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF414141FF414141FFBED8E3FF006199FF0061
      99FFFFFFFFFFFFFFFFFF398AB0FF79B1CAFFBED8E3FF79B1CAFF006199FF398A
      B0FF006199FF006199FFCEE0EAFF414141FF006000FFFFFFFFFF398A39FF0061
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF006100FF096809FF1972
      19FF599D59FFFFFFFFFFFFFFFFFF006000FF464646FFFFFFFFFFD78A39FFCC61
      00FFF0D8BEFFDA9349FFCC6100FFCC6100FFDD9D59FFD78A39FFCC6100FFCC61
      00FFCC6100FFCC6100FFE3B179FF464646FF464646FFFFFFFFFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF5959FDFF0909FDFF0000
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF464646FF464646FFFFFFFFFF09689DFF0061
      99FF69A7C3FF2980AAFF006199FF006199FFBED8E3FF79B1CAFF006199FF1972
      A3FF006199FF006199FFBED8E3FF464646FF006000FFFFFFFFFF398A39FF0061
      00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF006100FF298029FFBED8
      BEFF006100FF499349FFFFFFFFFF006000FF8D8D8DFFBDBDBDFFD78A39FFCC61
      00FFCC6100FFCC6100FFCC6100FFCD6809FFF7EBDEFFE3B179FFCC6100FFCC61
      00FFCC6100FFCC6100FFBFA78DFF8D8D8DFF8D8D8DFFBDBDBDFFFFFFFFFFFFFF
      FFFF0000FFFF0000FFFFFFFFFFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
      FFFFFFFFFFFFFFFFFFFFBDBDBDFF8D8D8DFF8D8D8DFFBDBDBDFF9EC3D7FF0061
      99FF006199FF006199FF006199FF599DBDFFFFFFFFFF79B1CAFF006199FF0061
      99FF006199FF09689DFFB1B7BAFF8D8D8DFF006000FFFFFFFFFF79B179FF0061
      00FFFFFFFFFF9EC39EFF79B179FFFFFFFFFFFFFFFFFF006100FF398A39FFFFFF
      FFFF398A39FF006100FFFFFFFFFF006000FFB9B9B9FF9C9C9CFFD78A39FFCC61
      00FFCC6100FFCD6809FFDA9349FFF3E0CEFFFFFFFFFFFFFFFFFFE3B179FFCD68
      09FFD07219FFEAC39EFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFFFFF
      FFFF3939FDFF3939FDFFFFFFFFFF3939FDFF3939FDFF3939FDFF3939FDFF8E8E
      FDFFFFFFFFFFFFFFFFFF9C9C9CFFB9B9B9FFB9B9B9FF9C9C9CFFFFFFFFFFCEE0
      EAFF398AB0FF4993B7FF9EC3D7FFFFFFFFFFFFFFFFFF9EC3D7FF398AB0FF398A
      B0FF599DBDFFCEE0EAFF9C9C9CFFB9B9B9FF006000FFFFFFFFFFCEE0CEFF0061
      00FFCEE0CEFF006100FF499349FFFFFFFFFFFFFFFFFF006100FF298029FFBED8
      BEFF006100FF398A39FFFFFFFFFF006000FFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFFFFFFFFFFE2E2E2FF7A7A7AFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFF7A7A7AFFE2E2E2FFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFBED8BEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF8181
      81FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF818181FFE2E2E2FFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEB
      EBFF9C9C9CFFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B8FF9C9C
      9CFFEBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFF006000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFB5B5B5FF909090FF414141FF414141FF414141FF414141FF909090FFB5B5
      B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF066606FF006000FF006000FF0060
      00FF006000FF006000FF006000FF006000FF006000FF006000FF006000FF0060
      00FF006000FF006000FF006000FF066606FF0000000000000000000000000000
      000000000000060606071718171A2526252D2526252D1718171A060606070000
      0000000000000000000000000000000000000000000000000000000000000000
      000100000000000000000B0B0B0C1C1C1C1D2222222318181819070707080000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000909090A222222234242424442424244222222230909090A0000
      0000000000000000000000000000000000000000000000000000000000000101
      0102000000000000000108080809131313141313131408080809000000010000
      0000020202030000000000000000000000000000000000000000000000000000
      000134393546485E48963E6B41CE3F7341E44B7A4CE4557B56CE516452963438
      3445000000010000000000000000000000000000000000000000000000000000
      00001717171858585F6863638AAB52529CD05050A2DB6464A0CD6F6F879F4C4C
      4F54070707080000000000000000000000000000000000000000000000000606
      0607535252568C7C77A9915B4DDD924D3CED9A594AED9F7468DD90827FA95352
      5256060606070000000000000000000000000000000000000000000000000000
      0000323232337777747BA4A487B4B2B27BCCB3B380CCA6A68CB47878747B3232
      323300000000000000000000000000000000000000000000000005050506495A
      4A81246727FC216924FF307232FF468449FF5E935FFF72A374FF6EA070FF4883
      4BFD485A49820505050600000000000000000000000000000000000000002727
      2728606094B903039BFF02029FFF1A1AA8FF3737B3FF5050BDFF5555BFFF3636
      B0FF6868889E11111112000000000000000000000000000000000D0D0D0E887A
      779B771400FF791400FF85240CFF933C28FFA15440FFAD6A5AFFAE6756FF943F
      2BFF887B789B0D0D0D0E00000000000000000000000000000000000000006565
      6366BABA2FF1BCBC00FFC0C00AFFC7C723FFCECE3DFFD4D452FFD2D24BFFC2C2
      4AF16565636600000000000000000000000000000000010101024A614A922268
      25FF216824FF206624FF2F7030FF428043FF538C56FF629764FF6B9D6DFF6397
      64FF3B7A3EFF48604A92010101020000000000000000000000001E1E1E1F4747
      9DD6000099FF000098FF05059DFF1B1BA6FF2F2FAEFF3F3FB4FF4848B6FF4040
      B5FF1F1FA8FF616194B70A0A0A0B0000000000000000060606078F7C77A97816
      00FF781600FF771400FF811F08FF8D331EFF984631FF9D523EFFA25746FFA155
      43FF8D3319FF8F7C78A90606060700000000000000000000000080807A84BABA
      00FFBBBB00FFBABA00FFC0C009FFC7C720FFCCCC33FFD2D244FFD5D54DFFD3D3
      40FFCACA16FF81817A84000000000000000000000000373D374B226623FF2166
      23FF236725FF206522FF266927FF3A7439FF478248FF4F864EFF4D854DFF4D85
      4DFF427B42FF296B2AFF373C374B00000000000000000404040565658DA80000
      98FF000098FF000099FF00009AFF0B0B9FFF1F1FA6FF2727A9FF2929A9FF2929
      AAFF1A1AA5FF06069DFF5E5E6A7300000000000000005D5B5A60781500FF7714
      00FF771500FF771300FF791600FF83260FFF8D3420FF903A27FF8F3A26FF9039
      26FF8A2F1AFF7A1801FF5D5B5A6000000000000000004C4C4C4DBFBF00FFC2C2
      00FFC3C300FFC5C500FFC8C800FFCECE12FFD3D323FFD5D52BFFD7D72AFFD8D8
      29FFD7D71CFFD2D201FF4C4C4C4D0000000005050506456845B8266A28FF256A
      28FF216723FF236826FF1F6723FF236B28FF2F7333FF34773AFF397A3DFF377A
      3CFF2B7332FF216D2AFF456B48B805050506000000003C3C3E4009099EFD0000
      99FF00009AFF00009AFF00009AFF00009AFF07079FFF0D0DA2FF0F0FA3FF0E0E
      A4FF0505A1FF00009CFF3434A2E41E1E1E1F1010101194695ECF801D04FF7A1B
      02FF771400FF791800FF781600FF7A1800FF832207FF87280CFF872B10FF8729
      0DFF831F02FF801C00FF986D5ECF1010101108080809B8B879CACCCC00FFCFCF
      00FFCFCF00FFD1D100FFD2D200FFD5D500FFD9D90DFFDBDB13FFDCDC12FFDEDE
      11FFDDDD05FFDDDD00FFBEBE79CA080808092F34303D287335F3338242FF3181
      3FFF1B732BFF1D752DFF1C7730FF217B34FF257D39FF25803BFF207C35FF1E7C
      35FF1C7C35FF1B7C35FF267E3CF32F35313D080808096767899D0909A6FF2424
      B0FF0707A4FF0000A1FF0000A4FF0000A3FF0000A5FF0000A5FF0000A6FF0000
      A7FF0000A8FF0000A8FF0000AAFF66667A8556555559852603FE943B18FF8F34
      10FF852200FF882700FF882600FF8B2700FF8A2900FF8B2C00FF8C2B00FF8C2D
      00FF8E2D00FF8F3000FF8F3400FE5755555958585759D4D402FEDCDC17FFDCDC
      0BFFDADA00FFDCDC00FFDDDD00FFDFDF00FFE0E000FFE1E100FFE3E300FFE5E5
      00FFE6E600FFE8E800FFE8E800FE585857594359497320883EFF459D5FFF3A98
      56FF118333FF16883AFF349854FF46A263FF46A265FF45A364FF339954FF198D
      40FF148D3FFF188F41FF189042FF445C4C73181818194545A9DB2222B8FF5959
      CBFF1212B4FF0000A9FF0808B2FF1D1DBAFF2020BBFF2020BBFF1111B8FF0000
      B1FF0000B2FF0000B4FF0000B3FF5555ACD1887E7797973B05FFA75928FFA14E
      17FF933300FF953600FF9F480DFFA7571EFFA75920FFA8591EFFA14C0DFF993F
      00FF9C4100FF9D4400FF9D4500FF8A8077979F9F87A4E2E204FFE8E832FFE8E8
      1DFFE4E400FFE7E700FFE9E906FFECEC16FFEEEE15FFEFEF14FFEFEF04FFEFEF
      00FFF1F100FFF4F400FFF4F400FFA2A287A444614F7A1D9649FF229B50FF1195
      44FF219B50FF31A45DFF4CB173FF6BBF8DFF71C293FF6CC190FF53B67AFF2BA7
      5BFF119B49FF139E4BFF15A04FFF4464527A1C1C1C1D2F2FB5EC1C1CC0FF1F1F
      C1FF0202B7FF0E0EBCFF2323C4FF4646CFFF5151D1FF5151D2FF3C3CCDFF1111
      C3FF0000BBFF0000BDFF0000BEFF3D3DB9E6928478A2A34E03FFA6520AFFA348
      00FFA75106FFAA590EFFB7702DFFC28A4BFFC48E51FFC58C4DFFBC7835FFAF5E
      0CFFA85100FFAB5600FFAC5700FF948678A2B3B384B9ECEC05FFEFEF15FFEFEF
      00FFF0F003FFF4F406FFF7F728FFF9F945FFFAFA48FFFBFB45FFFBFB2EFFFBFB
      08FFFBFB00FFFEFE00FFFEFE00FFB8B886B938463E4F15A153FA09A04AFF37B4
      6DFF8DD4AEFF86D2A8FF6CCA97FF8AD5ACFF9EDCBBFF8ED7B0FF64CA93FF38BB
      73FF1AB05FFF13B05CFF15B05DFA38473F4F131313145858AFCB0000BDFF0404
      BDFF6262DCFF9494E7FF5A5ADBFF6666DEFF8383E3FF7A7AE3FF5454DCFF2525
      D0FF0202C7FF0000C7FF0000C9FF6565A9BD6C696670AE5A00FFAC5700FFBC74
      23FFD3A667FFD2A262FFCE9C55FFD7AE72FFDDB886FFD9B177FFCF9A50FFC181
      22FFB96B03FFB96B03FFBA6B00FF6C6A66708C8C808EF7F700FFF8F800FFFAFA
      23FFFEFE70FFFEFE5CFFFFFF4DFFFFFF6FFFFFFF82FFFFFF74FFFFFF54FFFFFF
      2DFFFFFF13FFFFFF15FFFFFF19FF8E8E818E12131214289F62D138C37BFFA3E4
      C2FFAEE9CCFFC2F0D9FFC6F1DBFFC1EED9FFC6F2DBFFA9E9C9FF7ADCADFF54D4
      96FF30CC80FF13C46DFF2CAA6ED112131314020203036060757B0303CCFF7878
      E5FFD0D0F8FFD2D2F7FFCBCBF7FFB8B8F1FFBFBFF4FFA9A9F0FF7575E7FF4D4D
      E0FF2424D9FF0000D2FF0000D4FF51515A5C22222223B8843CE6C88B26FFE3C1
      8CFFE7CB9AFFEED7B0FFEED9B5FFEDD8B4FFF1DDBDFFE8CD9EFFDEB46AFFD49F
      40FFCD8D1DFFC78304FFBF913CE62222222335353435F6F621F6FFFF31FFFFFF
      9DFFFFFFB4FFFFFFC4FFFFFFBAFFFFFFB6FFFFFFC2FFFFFFABFFFFFF84FFFFFF
      60FFFFFF46FFFFFF37FFF6F64EF635353435000000003E63506E20D180FFAAED
      CFFFDFF6EBFFDAF8EAFFE4FCF1FFE0FAEFFFCDF5E3FFB5F3D5FF8EEBBFFF61E1
      A7FF28D788FF06D476FF3F65546E0000000000000000242424252626CDED9191
      EFFFFFFFFEFFE0E0FAFFE9E9FEFFEDEDFEFFE3E3FCFFCDCDF9FFA7A7F3FF7878
      EEFF3838E4FF0000DEFF5454B6C50808090900000000827C7287D3971DFFEED6
      A9FFF6ECD8FFF7ECD5FFFAF0DAFFF9EDD5FFF5E6C6FFF0D8A6FFE9C678FFE0B3
      51FFD89C1CFFD49200FF837E72870000000000000000A1A189A1FFFF4EFFFFFF
      C9FFFFFFD7FFFFFFE0FFFFFFEBFFFFFFE6FFFFFFDEFFFFFFCAFFFFFFA8FFFFFF
      8AFFFFFF62FFFFFF50FFA1A18FA100000000000000000D0D0D0E2BAB6CC72CE0
      90FFD7F9EAFFFFFFFFFFFEFCFDFFDBF8EBFFBFF5DDFFAAF3D1FF80EDBDFF3DE5
      9DFF06E284FF2BB578C70D0D0D0E0000000000000000000000005B5B70741010
      E3FFC5C5F9FFFFFFFFFFFCFCFFFFE1E1FCFFCFCFFAFFBFBFFAFFACACF6FF7272
      F1FF1616E9FF0000E8FF4141454600000000000000001919191AC29D52D9E3B0
      35FFFCF7EAFFFFFFFFFFFCF5ECFFF7E8C4FFF3DDA9FFEFD38FFFECC76BFFE6B5
      38FFE1A602FFC8A852D91919191A000000000000000025252425E8E86AE8FFFF
      84FFFFFFF4FFFFFFFFFFFFFFEEFFFFFFDDFFFFFFD0FFFFFFC3FFFFFFACFFFFFF
      8EFFFFFF6CFFE7E78CE7252524250000000000000000000000001A1D1C1E30AD
      6FBD25EE97FF8BF9CBFFCBFBE8FFC5FAE3FFA0F7D3FF71F6BFFF31F3A2FF05F1
      8DFF30B47CBD1A1D1C1E00000000000000000000000000000000070708086161
      93991515EEFF8D8DF8FFEFEFFEFFF0F0FCFFD1D1FBFFB2B2FAFF7676F6FF2020
      F4FF0000F2FF5D5D7072000000000000000000000000000000002D2D2D2EC6A5
      56D6EDBD31FFF7E199FFF9EDC9FFF8E5B4FFF5DA8DFFF2CE5EFFF0C12FFFEDB7
      05FFCBAF56D62D2D2D2E000000000000000000000000000000003F3F3E3FE6E6
      7FE6FFFF90FFFFFFD3FFFFFFE8FFFFFFDEFFFFFFCFFFFFFFBDFFFFFFA4FFFFFF
      8BFFE6E69EE63E3E3D3E00000000000000000000000000000000000000001011
      11123D6551682DC482C826F19BF527FDA7FF1FFCA4FF18F399F52AC585C83D66
      5568101211120000000000000000000000000000000000000000000000000606
      0707525260614646CCD32D2DF9FF4949FCFF4949FCFF2E2EFCFF0E0EFAFF5454
      BDC145454A4B0000000000000000000000000000000000000000000000001C1C
      1C1D7C776D7DD2B555DAF8C820FFFACE28FFF9CB1CFFF9C80BFFD4B850DA7C79
      6D7D1C1C1C1D0000000000000000000000000000000000000000000000002424
      232491918791E8E89EE8FFFFA1FFFFFFADFFFFFFA9FFFFFFA1FFE8E8A7E89191
      8A91242423240000000000000000000000000000000000000000000000000000
      0000000000000E0F0E0F31433B443F745D743F745D7431443C440E0F0E0F0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000001A1A1A1B5D5D74755656C7C73838E3E36161BBBB53535F5F0D0D
      0E0E000000000000000000000000000000000000000000000000000000000000
      0000020101021E1E1E1F64635E659892779A9993779B66645F66201F1F200202
      0102000000000000000000000000000000000000000000000000000000000000
      000004040304262625267B7B777BB0B09EB0B0B09EB07B7B777B262625260404
      030400000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000400000000100010000000000000200000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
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
      00000000000000000000000000000000F81FEC1FF81FE817E007F007E007F00F
      C003E003C003E0078001C0018001C00380018001800180010000800000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000080018000800180018001C00180018001C003C003C003C003
      E007E007E007E007F81FF80FF00FF00F00000000000000000000000000000000
      000000000000}
  end
end
