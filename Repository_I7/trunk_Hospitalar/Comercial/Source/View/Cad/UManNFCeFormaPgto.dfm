inherited frmManNFCeFormaPgto: TfrmManNFCeFormaPgto
  Caption = 'Manuten'#231#227'o de Forma de Pgto do ECF'
  ClientHeight = 198
  ClientWidth = 442
  ExplicitWidth = 448
  ExplicitHeight = 227
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 152
    Width = 442
    ExplicitTop = 152
    ExplicitWidth = 442
    inherited btnFechar: TBitBtn
      Left = 310
      ExplicitLeft = 310
    end
    inherited btnCancelar: TBitBtn
      Left = 185
      ExplicitLeft = 185
    end
    inherited btnConfirmar: TBitBtn
      Left = 309
      ExplicitLeft = 309
    end
  end
  inherited pnlDados: TPanel
    Width = 442
    Height = 152
    ExplicitWidth = 442
    ExplicitHeight = 152
    inherited pgcManutencao: TPageControl
      Width = 438
      Height = 148
      ExplicitWidth = 438
      ExplicitHeight = 148
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 430
        ExplicitHeight = 120
        inherited pnlDadosPrincipais: TPanel
          Width = 430
          Height = 120
          ExplicitWidth = 430
          ExplicitHeight = 120
          object lblCodigo: TLabel
            Left = 10
            Top = 20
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
          object lblDescricao: TLabel
            Left = 214
            Top = 20
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lblStatus: TLabel
            Left = 53
            Top = 20
            Width = 31
            Height = 13
            Caption = 'Status'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label2: TLabel
            Left = 149
            Top = 20
            Width = 34
            Height = 13
            Caption = 'Padr'#227'o'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label4: TLabel
            Left = 359
            Top = 63
            Width = 18
            Height = 13
            Caption = 'TEF'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label5: TLabel
            Left = 149
            Top = 63
            Width = 39
            Height = 13
            Caption = 'Parcelar'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label3: TLabel
            Left = 294
            Top = 63
            Width = 45
            Height = 13
            Caption = 'Vinculado'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl6: TLabel
            Left = 10
            Top = 63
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
          object Label6: TLabel
            Left = 214
            Top = 63
            Width = 67
            Height = 13
            Caption = 'Qtde Parcelas'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object dbedtNFCEF_ID: TcxDBTextEdit
            Left = 10
            Top = 36
            DataBinding.DataField = 'NFCEF_ID'
            DataBinding.DataSource = DMNFCeConfig.dsTB_NFCE_PGTO
            ParentFont = False
            Properties.Alignment.Horz = taCenter
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = True
            Style.BorderColor = clWindowFrame
            Style.Color = clInactiveBorder
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            Width = 37
          end
          object dbedtNFCEF_DESCRICAO: TcxDBTextEdit
            Left = 214
            Top = 36
            DataBinding.DataField = 'NFCEF_DESCRICAO'
            DataBinding.DataSource = DMNFCeConfig.dsTB_NFCE_PGTO
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            StyleDisabled.TextColor = clWindowText
            StyleFocused.BorderColor = clWindowFrame
            StyleFocused.BorderStyle = ebs3D
            TabOrder = 3
            Width = 204
          end
          object dbcbbNFCEF_STATUS: TJvDBComboBox
            Left = 53
            Top = 36
            Width = 90
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'NFCEF_STATUS'
            DataSource = DMNFCeConfig.dsTB_NFCE_PGTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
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
          object dbcbbNFCEF_PADRAO: TJvDBComboBox
            Left = 149
            Top = 36
            Width = 59
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'NFCEF_PADRAO'
            DataSource = DMNFCeConfig.dsTB_NFCE_PGTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'SIM'
              'N'#195'O')
            ParentFont = False
            TabOrder = 2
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
          object dbcbbNFCEF_TEF: TJvDBComboBox
            Left = 359
            Top = 79
            Width = 59
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'NFCEF_TEF'
            DataSource = DMNFCeConfig.dsTB_NFCE_PGTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'SIM'
              'N'#195'O')
            ParentFont = False
            TabOrder = 8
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
          object dbcbbNFCEF_PARCELAR: TJvDBComboBox
            Left = 149
            Top = 79
            Width = 59
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'NFCEF_PARCELAR'
            DataSource = DMNFCeConfig.dsTB_NFCE_PGTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'SIM'
              'N'#195'O')
            ParentFont = False
            TabOrder = 5
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'S'
              'N')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
            OnChange = dbcbbNFCEF_PARCELARChange
          end
          object dbcbbNFCEF_VINCULADO: TJvDBComboBox
            Left = 294
            Top = 79
            Width = 59
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'NFCEF_VINCULADO'
            DataSource = DMNFCeConfig.dsTB_NFCE_PGTO
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'SIM'
              'N'#195'O')
            ParentFont = False
            TabOrder = 7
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
          object dbcbbNFCEF_ESPECIE_MOEDA: TJvDBComboBox
            Left = 10
            Top = 79
            Width = 133
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'NFCEF_ESPECIE_MOEDA'
            DataSource = DMNFCeConfig.dsTB_NFCE_PGTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'DINHEIRO'
              'CHEQUE'
              'CART'#195'O CR'#201'DITO'
              'CART'#195'O D'#201'BITO'
              'PRAZO')
            ParentFont = False
            TabOrder = 4
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'IN'
              'DN'
              'CH'
              'CC'
              'PZ')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtNFCEF_MAX_PARCELAR: TJvDBCalcEdit
            Left = 214
            Top = 79
            Width = 74
            Height = 21
            Alignment = taCenter
            ShowButton = False
            TabOrder = 6
            DecimalPlacesAlwaysShown = False
            DataField = 'NFCEF_MAX_PARCELAR'
            DataSource = DMNFCeConfig.dsTB_NFCE_PGTO
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 224
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
