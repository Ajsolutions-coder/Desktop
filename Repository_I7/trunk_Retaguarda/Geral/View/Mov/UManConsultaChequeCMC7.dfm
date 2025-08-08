inherited frmManConsultaChequeCMC7: TfrmManConsultaChequeCMC7
  Caption = 'Consultar Cheques por CMC7'
  ClientHeight = 417
  ClientWidth = 716
  OnClose = FormClose
  ExplicitWidth = 722
  ExplicitHeight = 446
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 371
    Width = 716
    ExplicitTop = 371
    ExplicitWidth = 716
    inherited btnFechar: TBitBtn
      Left = 584
      ExplicitLeft = 584
    end
    inherited btnConfirmar: TBitBtn
      Left = 585
      ExplicitLeft = 585
    end
    inherited btnCancelar: TBitBtn
      Left = 459
      ExplicitLeft = 459
    end
  end
  inherited pnlDados: TPanel
    Width = 716
    Height = 371
    ExplicitWidth = 716
    ExplicitHeight = 371
    inherited pgcManutencao: TPageControl
      Width = 712
      Height = 367
      ExplicitWidth = 712
      ExplicitHeight = 367
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 704
        ExplicitHeight = 339
        inherited pnlDadosPrincipais: TPanel
          Width = 704
          Height = 339
          ExplicitWidth = 704
          ExplicitHeight = 339
          object pnlFiltro: TPanel
            Left = 2
            Top = 2
            Width = 700
            Height = 72
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpFiltroCMC7: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 686
              Height = 58
              Align = alClient
              Caption = '| Informe o CMC7 |'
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
              object edtFiltraCMC7: TcxTextEdit
                Left = 10
                Top = 28
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 0
                OnExit = edtFiltraCMC7Exit
                Width = 665
              end
            end
          end
          object pnlDadosCheque: TPanel
            Left = 2
            Top = 74
            Width = 700
            Height = 263
            Align = alClient
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 1
            object GroupBox1: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 686
              Height = 249
              Align = alClient
              Caption = '| Dados do Cheque |'
              Enabled = False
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
              object lbl1: TLabel
                Left = 10
                Top = 161
                Width = 64
                Height = 13
                Caption = 'Valor Cheque'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 10
                Top = 30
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
              object lbl3: TLabel
                Left = 555
                Top = 74
                Width = 77
                Height = 13
                Caption = 'N'#250'mero Cheque'
                FocusControl = edtCHR_NUMERO_CHEQUE
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl4: TLabel
                Left = 123
                Top = 30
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
              object lbl5: TLabel
                Left = 264
                Top = 30
                Width = 41
                Height = 13
                Caption = 'Situa'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl6: TLabel
                Left = 191
                Top = 161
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
              object lbl7: TLabel
                Left = 367
                Top = 161
                Width = 81
                Height = 13
                Caption = 'Data Vencimento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl8: TLabel
                Left = 316
                Top = 74
                Width = 38
                Height = 13
                Caption = 'Ag'#234'ncia'
                FocusControl = edtCHR_NUMERO_AGENCIA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl9: TLabel
                Left = 434
                Top = 74
                Width = 29
                Height = 13
                Caption = 'Conta'
                FocusControl = edtCHR_NUMERO_CONTA
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl10: TLabel
                Left = 10
                Top = 203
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
              object lbl11: TLabel
                Left = 10
                Top = 74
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
              object lbl12: TLabel
                Left = 547
                Top = 161
                Width = 120
                Height = 13
                Caption = 'Data Vencimento Original'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl13: TLabel
                Left = 146
                Top = 119
                Width = 42
                Height = 13
                Caption = 'Emitente'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl14: TLabel
                Left = 506
                Top = 119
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
              object lbl15: TLabel
                Left = 10
                Top = 119
                Width = 65
                Height = 13
                Caption = 'Tipo Emitente'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl16: TLabel
                Left = 405
                Top = 30
                Width = 28
                Height = 13
                Caption = 'CMC7'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl17: TLabel
                Left = 99
                Top = 203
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
              object edtCHR_VALOR_CHEQUE: TJvDBCalcEdit
                Left = 10
                Top = 177
                Width = 129
                Height = 21
                CheckOnExit = True
                DisplayFormat = ',0.00'
                TabOrder = 0
                DecimalPlacesAlwaysShown = True
                DataField = 'CHR_VALOR_CHEQUE'
                DataSource = DMChequeRecebido.dsPESQUISA_CMC7
              end
              object edtCHR_ID: TcxDBTextEdit
                Left = 10
                Top = 45
                DataBinding.DataField = 'CHR_ID'
                DataBinding.DataSource = DMChequeRecebido.dsPESQUISA_CMC7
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
                Width = 108
              end
              object edtCHR_NUMERO_CHEQUE: TcxDBTextEdit
                Left = 555
                Top = 90
                DataBinding.DataField = 'CHR_NUMERO_CHEQUE'
                DataBinding.DataSource = DMChequeRecebido.dsPESQUISA_CMC7
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 2
                Width = 119
              end
              object cbbCHR_STATUS: TJvDBComboBox
                Left = 123
                Top = 45
                Width = 133
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'CHR_STATUS'
                DataSource = DMChequeRecebido.dsPESQUISA_CMC7
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Items.Strings = (
                  'ABERTO'
                  'BAIXADO'
                  'CANCELADO')
                ParentFont = False
                TabOrder = 3
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'AB'
                  'BX'
                  'CN')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object cbbCHR_SITUACAO: TJvDBComboBox
                Left = 264
                Top = 45
                Width = 133
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'CHR_SITUACAO'
                DataSource = DMChequeRecebido.dsPESQUISA_CMC7
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Items.Strings = (
                  'RECEBIDO'
                  'DEPOSITADO'
                  'DEVOLVIDO'
                  '2 DEVOLU'#199#213'ES'
                  'INADIPLENTE'
                  'CANCELADO')
                ParentFont = False
                TabOrder = 4
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'CR'
                  'CD'
                  'C1'
                  'C2'
                  'CI'
                  'CC')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object edtCHR_DT_EMISSAO: TJvDBDateEdit
                Left = 189
                Top = 177
                Width = 129
                Height = 21
                DataField = 'CHR_DT_EMISSAO'
                DataSource = DMChequeRecebido.dsPESQUISA_CMC7
                CheckOnExit = True
                DefaultToday = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ShowNullDate = False
                TabOrder = 5
              end
              object edtCHR_DT_VENCIMENTO: TJvDBDateEdit
                Left = 367
                Top = 177
                Width = 129
                Height = 21
                DataField = 'CHR_DT_VENCIMENTO'
                DataSource = DMChequeRecebido.dsPESQUISA_CMC7
                CheckOnExit = True
                DefaultToday = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ShowNullDate = False
                TabOrder = 6
              end
              object edtCHR_NUMERO_AGENCIA: TcxDBTextEdit
                Left = 316
                Top = 90
                DataBinding.DataField = 'CHR_NUMERO_AGENCIA'
                DataBinding.DataSource = DMChequeRecebido.dsPESQUISA_CMC7
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 7
                Width = 108
              end
              object edtCHR_NUMERO_CONTA: TcxDBTextEdit
                Left = 434
                Top = 90
                DataBinding.DataField = 'CHR_NUMERO_CONTA'
                DataBinding.DataSource = DMChequeRecebido.dsPESQUISA_CMC7
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = False
                TabOrder = 8
                Width = 113
              end
              object cbbCHR_BANCO: TcxDBLookupComboBox
                Left = 10
                Top = 90
                DataBinding.DataField = 'CHR_BANCO'
                DataBinding.DataSource = DMChequeRecebido.dsPESQUISA_CMC7
                Properties.CharCase = ecUpperCase
                Properties.ImmediatePost = True
                Properties.KeyFieldNames = 'BCO_CODIGO_BANCO'
                Properties.ListColumns = <
                  item
                    FieldName = 'BCO_CODIGO_BANCO'
                  end
                  item
                    FieldName = 'BCO_NOME_BANCO'
                  end>
                Properties.ListOptions.ShowHeader = False
                Properties.ListSource = DMBanco.dsLISTA_BANCO
                TabOrder = 9
                Width = 300
              end
              object edtCHR_VENCIMENTO_ORIGINAL: TJvDBDateEdit
                Left = 546
                Top = 177
                Width = 129
                Height = 21
                DataField = 'CHR_VENCIMENTO_ORIGINAL'
                DataSource = DMChequeRecebido.dsPESQUISA_CMC7
                CheckOnExit = True
                DefaultToday = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ShowNullDate = False
                TabOrder = 10
              end
              object cbbCHR_TIPO_CHEQUE: TJvDBComboBox
                Left = 10
                Top = 135
                Width = 129
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'CHR_TIPO_CHEQUE'
                DataSource = DMChequeRecebido.dsPESQUISA_CMC7
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Items.Strings = (
                  'PR'#211'PRIO'
                  'TERCEIRO')
                ParentFont = False
                TabOrder = 11
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'P'
                  'T')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object edtEMT_RSOCIAL_NOME: TcxTextEdit
                Left = 146
                Top = 135
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 12
                Width = 353
              end
              object edtEMT_CNPJ_CPF: TcxTextEdit
                Left = 506
                Top = 135
                Properties.CharCase = ecUpperCase
                TabOrder = 13
                Width = 169
              end
              object edtCHR_CMC7: TcxDBTextEdit
                Left = 404
                Top = 45
                DataBinding.DataField = 'CHR_CMC7'
                DataBinding.DataSource = DMChequeRecebido.dsPESQUISA_CMC7
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 14
                Width = 271
              end
              object dbedtCHR_CLIENTE: TJvDBComboEdit
                Left = 9
                Top = 218
                Width = 84
                Height = 21
                DataField = 'CHR_CLIENTE'
                DataSource = DMChequeRecebido.dsPESQUISA_CMC7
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
                TabOrder = 15
              end
              object edtRazaoSocial: TcxTextEdit
                Left = 99
                Top = 218
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 16
                Width = 576
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 224
    Top = 459
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 453
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 453
    PixelsPerInch = 96
  end
end
