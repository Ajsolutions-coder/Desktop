inherited FrmManOrcamentoChequeRecebido: TFrmManOrcamentoChequeRecebido
  Caption = 'Manuten'#231#227'o de Cheques Recebidos'
  ClientHeight = 487
  ClientWidth = 883
  ExplicitWidth = 889
  ExplicitHeight = 516
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 441
    Width = 883
    ExplicitTop = 441
    ExplicitWidth = 883
    inherited btnFechar: TBitBtn
      Left = 751
      ExplicitLeft = 751
    end
    inherited btnCancelar: TBitBtn
      Left = 622
      ExplicitLeft = 622
    end
    inherited btnConfirmar: TBitBtn
      Left = 750
      ExplicitLeft = 750
    end
  end
  inherited pnlDados: TPanel
    Width = 883
    Height = 441
    ExplicitWidth = 883
    ExplicitHeight = 441
    inherited pgcManutencao: TPageControl
      Width = 879
      Height = 437
      ExplicitWidth = 879
      ExplicitHeight = 437
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 871
        ExplicitHeight = 409
        inherited pnlDadosPrincipais: TPanel
          Width = 871
          Height = 409
          ExplicitWidth = 871
          ExplicitHeight = 409
          object Label1: TLabel
            Left = 10
            Top = 14
            Width = 95
            Height = 19
            Caption = 'Valor Cheque'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label3: TLabel
            Left = 734
            Top = 74
            Width = 115
            Height = 19
            Caption = 'N'#250'mero Cheque'
            FocusControl = dbedtCHR_NUMERO_CHEQUE
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label6: TLabel
            Left = 183
            Top = 74
            Width = 95
            Height = 19
            Caption = 'Data Emiss'#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label4: TLabel
            Left = 10
            Top = 74
            Width = 120
            Height = 19
            Caption = 'Data Vencimento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label5: TLabel
            Left = 482
            Top = 74
            Width = 56
            Height = 19
            Caption = 'Ag'#234'ncia'
            FocusControl = dbedtCHR_NUMERO_AGENCIA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label7: TLabel
            Left = 608
            Top = 74
            Width = 41
            Height = 19
            Caption = 'Conta'
            FocusControl = dbedtCHR_NUMERO_CONTA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label8: TLabel
            Left = 10
            Top = 194
            Width = 48
            Height = 19
            Caption = 'Cliente'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label9: TLabel
            Left = 356
            Top = 74
            Width = 42
            Height = 19
            Caption = 'Banco'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label16: TLabel
            Left = 344
            Top = 134
            Width = 62
            Height = 19
            Caption = 'Emitente'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label18: TLabel
            Left = 136
            Top = 134
            Width = 80
            Height = 19
            Caption = 'CNPJ / CPF'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label12: TLabel
            Left = 10
            Top = 134
            Width = 99
            Height = 19
            Caption = 'Tipo Emitente'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label27: TLabel
            Left = 183
            Top = 14
            Width = 41
            Height = 19
            Caption = 'CMC7'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label33: TLabel
            Left = 136
            Top = 194
            Width = 146
            Height = 19
            Caption = 'Nome / Raz'#227'o Social'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label11: TLabel
            Left = 734
            Top = 14
            Width = 39
            Height = 19
            Caption = 'Prazo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtCHR_VALOR_CHEQUE: TJvDBCalcEdit
            Left = 10
            Top = 36
            Width = 167
            Height = 27
            Alignment = taCenter
            CheckOnExit = True
            DisplayFormat = ',0.00'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            ShowButton = False
            TabOrder = 0
            DisabledTextColor = clBlack
            DecimalPlacesAlwaysShown = True
            DataField = 'CHR_VALOR_CHEQUE'
            DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
          end
          object dbedtCHR_NUMERO_CHEQUE: TcxDBTextEdit
            Left = 734
            Top = 96
            DataBinding.DataField = 'CHR_NUMERO_CHEQUE'
            DataBinding.DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -16
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 8
            Width = 120
          end
          object dbedtCHR_DT_EMISSAO: TJvDBDateEdit
            Left = 183
            Top = 96
            Width = 167
            Height = 27
            Alignment = taCenter
            DataField = 'CHR_DT_EMISSAO'
            DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
            CheckOnExit = True
            DefaultToday = True
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowNullDate = False
            TabOrder = 4
            DisabledTextColor = clBlack
          end
          object dbedtCHR_DT_VENCIMENTO: TJvDBDateEdit
            Left = 10
            Top = 96
            Width = 167
            Height = 27
            Alignment = taCenter
            DataField = 'CHR_DT_VENCIMENTO'
            DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
            CheckOnExit = True
            DefaultToday = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowNullDate = False
            TabOrder = 3
          end
          object dbedtCHR_NUMERO_AGENCIA: TcxDBTextEdit
            Left = 482
            Top = 96
            DataBinding.DataField = 'CHR_NUMERO_AGENCIA'
            DataBinding.DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Properties.OnChange = dbedtCHR_NUMERO_AGENCIAPropertiesChange
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -16
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 6
            Width = 120
          end
          object dbedtCHR_NUMERO_CONTA: TcxDBTextEdit
            Left = 608
            Top = 96
            DataBinding.DataField = 'CHR_NUMERO_CONTA'
            DataBinding.DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            Properties.OnChange = dbedtCHR_NUMERO_CONTAPropertiesChange
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -16
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 7
            Width = 120
          end
          object dbcbbCHR_BANCO: TcxDBLookupComboBox
            Left = 356
            Top = 96
            DataBinding.DataField = 'CHR_BANCO'
            DataBinding.DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Properties.ImmediatePost = True
            Properties.KeyFieldNames = 'BCO_CODIGO_BANCO'
            Properties.ListColumns = <
              item
                FieldName = 'BCO_CODIGO_BANCO'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = DMBanco.dsLISTA_BANCO
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -16
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 5
            Width = 120
          end
          object dbcbbCHR_TIPO_CHEQUE: TJvDBComboBox
            Left = 10
            Top = 156
            Width = 120
            Height = 28
            Style = csOwnerDrawFixed
            DataField = 'CHR_TIPO_CHEQUE'
            DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 22
            Items.Strings = (
              'PR'#211'PRIO'
              'TERCEIRO')
            ParentFont = False
            TabOrder = 9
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
          object grpObservacao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 256
            Width = 861
            Height = 148
            Align = alBottom
            Caption = '| Observa'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 14
            object dbmmoCHR_OBSERVACAO: TcxDBMemo
              AlignWithMargins = True
              Left = 5
              Top = 18
              Align = alClient
              DataBinding.DataField = 'CHR_OBSERVACAO'
              DataBinding.DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -16
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 125
              Width = 851
            end
          end
          object edtEMT_RSOCIAL_NOME: TcxTextEdit
            Left = 344
            Top = 156
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -16
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 11
            Width = 510
          end
          object edtEMT_CNPJ_CPF: TcxTextEdit
            Left = 136
            Top = 156
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -16
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 10
            OnEnter = edtEMT_CNPJ_CPFEnter
            OnExit = edtEMT_CNPJ_CPFExit
            OnKeyPress = edtEMT_CNPJ_CPFKeyPress
            Width = 202
          end
          object dbedtCHR_CMC7: TcxDBTextEdit
            Left = 183
            Top = 36
            DataBinding.DataField = 'CHR_CMC7'
            DataBinding.DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -16
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 1
            Width = 545
          end
          object dbedtCHR_CLIENTE: TJvDBComboEdit
            Left = 10
            Top = 216
            Width = 120
            Height = 27
            DataField = 'CHR_CLIENTE'
            DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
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
            TabOrder = 12
            OnButtonClick = dbedtCHR_CLIENTEButtonClick
            OnExit = dbedtCHR_CLIENTEExit
            OnKeyDown = dbedtCHR_CLIENTEKeyDown
          end
          object edtRazaoSocial: TcxTextEdit
            Left = 136
            Top = 216
            Enabled = False
            ParentFont = False
            Properties.AutoSelect = False
            Properties.HideSelection = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -16
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            TabOrder = 13
            Width = 718
          end
          object edtPrazo: TJvCalcEdit
            Left = 734
            Top = 36
            Width = 120
            Height = 27
            Alignment = taCenter
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowButton = False
            TabOrder = 2
            DecimalPlacesAlwaysShown = False
            OnExit = edtPrazoExit
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
