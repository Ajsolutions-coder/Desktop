inherited FrmManChequeRecebido: TFrmManChequeRecebido
  Caption = 'Manuten'#231#227'o de Cheques Recebidos'
  ClientHeight = 463
  ClientWidth = 878
  OnClose = FormClose
  ExplicitWidth = 884
  ExplicitHeight = 492
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 417
    Width = 878
    Padding.Left = 3
    Padding.Top = 3
    Padding.Right = 3
    Padding.Bottom = 3
    ExplicitTop = 417
    ExplicitWidth = 878
    object lbl6: TLabel [0]
      Left = 16
      Top = 15
      Width = 144
      Height = 16
      Caption = '[Ctrl+F12]: Menu Fiscal'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = True
    end
    inherited btnFechar: TBitBtn
      Left = 751
      Top = 5
      Height = 36
      ExplicitLeft = 751
      ExplicitTop = 5
      ExplicitHeight = 36
    end
    inherited btnConfirmar: TBitBtn
      Left = 751
      Top = 5
      Height = 36
      ExplicitLeft = 751
      ExplicitTop = 5
      ExplicitHeight = 36
    end
    inherited btnCancelar: TBitBtn
      Left = 627
      Top = 5
      Height = 36
      ExplicitLeft = 627
      ExplicitTop = 5
      ExplicitHeight = 36
    end
  end
  inherited pnlDados: TPanel
    Width = 878
    Height = 417
    ExplicitWidth = 878
    ExplicitHeight = 417
    inherited pgcManutencao: TPageControl
      Width = 874
      Height = 413
      ParentFont = False
      OnChange = pgcManutencaoChange
      ExplicitWidth = 874
      ExplicitHeight = 413
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 866
        ExplicitHeight = 385
        inherited pnlDadosPrincipais: TPanel
          Width = 866
          Height = 385
          ParentFont = False
          ExplicitWidth = 866
          ExplicitHeight = 385
          object Label1: TLabel
            Left = 687
            Top = 74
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
          object Label2: TLabel
            Left = 924
            Top = 335
            Width = 33
            Height = 13
            Caption = 'C'#243'digo'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            Visible = False
          end
          object Label3: TLabel
            Left = 561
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
          object Label21: TLabel
            Left = 935
            Top = 331
            Width = 31
            Height = 13
            Caption = 'Status'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            Visible = False
          end
          object Label22: TLabel
            Left = 1038
            Top = 331
            Width = 41
            Height = 13
            Caption = 'Situa'#231#227'o'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            Visible = False
          end
          object Label6: TLabel
            Left = 10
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
            Left = 687
            Top = 14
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
            Left = 309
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
            Left = 435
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
            Left = 183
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
          object Label17: TLabel
            Left = 924
            Top = 338
            Width = 151
            Height = 19
            Caption = 'Data e Hora Cadastro'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            Visible = False
          end
          object dbtxtCHR_DT_LANCAMENTO: TDBText
            Left = 924
            Top = 354
            Width = 373
            Height = 21
            Color = clWhite
            DataField = 'CHR_DT_LANCAMENTO'
            DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Transparent = False
            Visible = False
          end
          object Label10: TLabel
            Left = 1069
            Top = 330
            Width = 86
            Height = 13
            Caption = 'Data Vcto Original'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            Visible = False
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
            Left = 10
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
            Left = 561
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
            Left = 687
            Top = 96
            Width = 167
            Height = 27
            Alignment = taCenter
            CheckOnExit = True
            Color = clYellow
            DisplayFormat = ',0.00'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            ShowButton = False
            TabOrder = 8
            DisabledTextColor = clBlack
            DecimalPlacesAlwaysShown = True
            DataField = 'CHR_VALOR_CHEQUE'
            DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
          end
          object dbedtCHR_ID: TcxDBTextEdit
            Left = 924
            Top = 350
            DataBinding.DataField = 'CHR_ID'
            DataBinding.DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
            Enabled = False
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
            TabOrder = 18
            Visible = False
            Width = 108
          end
          object dbedtCHR_NUMERO_CHEQUE: TcxDBTextEdit
            Left = 561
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
            TabOrder = 7
            Width = 120
          end
          object dbcbbCHR_STATUS: TJvDBComboBox
            Left = 935
            Top = 346
            Width = 97
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'CHR_STATUS'
            DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'ABERTO'
              'BAIXADO'
              'CANCELADO')
            ParentFont = False
            TabOrder = 15
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'AB'
              'BX'
              'CN')
            Visible = False
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbcbbCHR_SITUACAO: TJvDBComboBox
            Left = 1038
            Top = 346
            Width = 120
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'CHR_SITUACAO'
            DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'RECEBIDO'
              'DEPOSITADO'
              'DEVOLVIDO'
              '2 DEVOLU'#199#213'ES'
              'INADIPLENTE'
              'CANCELADO')
            ParentFont = False
            TabOrder = 16
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'CR'
              'CD'
              'C1'
              'C2'
              'CI'
              'CC')
            Visible = False
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtCHR_DT_EMISSAO: TJvDBDateEdit
            Left = 10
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
            TabOrder = 3
            DisabledTextColor = clBlack
          end
          object dbedtCHR_DT_VENCIMENTO: TJvDBDateEdit
            Left = 687
            Top = 36
            Width = 167
            Height = 27
            Alignment = taCenter
            DataField = 'CHR_DT_VENCIMENTO'
            DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
            CheckOnExit = True
            Color = clYellow
            DefaultToday = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            ShowNullDate = False
            TabOrder = 2
            OnExit = dbedtCHR_DT_VENCIMENTOExit
          end
          object dbedtCHR_NUMERO_AGENCIA: TcxDBTextEdit
            Left = 309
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
            TabOrder = 5
            Width = 120
          end
          object dbedtCHR_NUMERO_CONTA: TcxDBTextEdit
            Left = 435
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
            TabOrder = 6
            Width = 120
          end
          object dbcbbCHR_BANCO: TcxDBLookupComboBox
            Left = 183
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
            Properties.OnChange = dbcbbCHR_BANCOPropertiesChange
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -16
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 4
            Width = 120
          end
          object dbedtCHR_VENCIMENTO_ORIGINAL: TJvDBDateEdit
            Left = 1069
            Top = 346
            Width = 97
            Height = 21
            DataField = 'CHR_VENCIMENTO_ORIGINAL'
            DataSource = DMChequeRecebido.dsTB_CHEQUE_RECEBIDO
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
            TabOrder = 17
            Visible = False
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
            Left = 2
            Top = 255
            Width = 862
            Height = 128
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
              Left = 2
              Top = 15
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
              Height = 111
              Width = 858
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
            Left = 10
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
            TabOrder = 0
            OnExit = dbedtCHR_CMC7Exit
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
            Left = 561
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
            TabOrder = 1
            DecimalPlacesAlwaysShown = False
            OnExit = edtPrazoExit
          end
        end
      end
      object tsAuditoria: TTabSheet
        Caption = 'Auditoria'
        ImageIndex = 3
        object pnlAuditoria: TPanel
          Left = 0
          Top = 0
          Width = 866
          Height = 385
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
            Top = 324
            Width = 856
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
            TabOrder = 0
            object grpLegenda: TGroupBox
              Left = 5
              Top = 2
              Width = 846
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
                Left = 461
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
                Left = 368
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
                Left = 185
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
                Left = 276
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
              object lbl5: TLabel
                Left = 169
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
                Left = 255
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
                Left = 351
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
                Left = 430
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
            Width = 856
            Height = 319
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
                Width = 149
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
            object cxGridLevel1: TcxGridLevel
              GridView = cxgrdbtblvw1
              object cxgrdlvlCadastroLevel2: TcxGridLevel
                GridView = cxgrdbtblvwCadastroDBTableView2
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 392
    Top = 489
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 200
    Top = 489
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 304
    Top = 489
    PixelsPerInch = 96
  end
  object ACBrCMC71: TACBrCMC7
    Left = 472
    Top = 489
  end
end
