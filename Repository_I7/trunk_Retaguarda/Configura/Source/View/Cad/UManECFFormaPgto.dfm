inherited frmManECFFormaPgto: TfrmManECFFormaPgto
  Caption = 'Manuten'#231#227'o de Forma de Pgto do ECF'
  ClientHeight = 231
  ClientWidth = 350
  ExplicitWidth = 356
  ExplicitHeight = 260
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 185
    Width = 350
    ExplicitTop = 185
    ExplicitWidth = 350
    inherited btnFechar: TBitBtn
      Left = 218
      ExplicitLeft = 218
    end
    inherited btnCancelar: TBitBtn
      Left = 93
      ExplicitLeft = 93
    end
    inherited btnConfirmar: TBitBtn
      Left = 217
      ExplicitLeft = 217
    end
  end
  inherited pnlDados: TPanel
    Width = 350
    Height = 185
    ExplicitWidth = 350
    ExplicitHeight = 185
    inherited pgcManutencao: TPageControl
      Width = 346
      Height = 181
      ExplicitWidth = 346
      ExplicitHeight = 181
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 338
        ExplicitHeight = 153
        inherited pnlDadosPrincipais: TPanel
          Width = 338
          Height = 153
          ExplicitWidth = 338
          ExplicitHeight = 153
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
            Left = 172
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
            Left = 74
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
          object Label1: TLabel
            Left = 172
            Top = 62
            Width = 29
            Height = 13
            Caption = #205'ndice'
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
            Left = 236
            Top = 62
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
            Left = 250
            Top = 104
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
            Left = 10
            Top = 104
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
            Left = 171
            Top = 104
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
            Top = 62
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
            Left = 90
            Top = 104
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
          object dbedtECFF_ID: TcxDBTextEdit
            Left = 10
            Top = 36
            DataBinding.DataField = 'ECFF_ID'
            DataBinding.DataSource = DMECF.dsTB_ECF_FORMA_PGTO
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
            Width = 58
          end
          object dbedtECFF_DESCRICAO: TcxDBTextEdit
            Left = 170
            Top = 35
            DataBinding.DataField = 'ECFF_DESCRICAO'
            DataBinding.DataSource = DMECF.dsTB_ECF_FORMA_PGTO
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
            TabOrder = 2
            Width = 156
          end
          object dbcbbECFF_STATUS: TJvDBComboBox
            Left = 74
            Top = 36
            Width = 90
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'ECFF_STATUS'
            DataSource = DMECF.dsTB_ECF_FORMA_PGTO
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
          object dbedtECFF_INDICE: TcxDBTextEdit
            Left = 170
            Top = 78
            DataBinding.DataField = 'ECFF_INDICE'
            DataBinding.DataSource = DMECF.dsTB_ECF_FORMA_PGTO
            Enabled = False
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
            TabOrder = 4
            Width = 58
          end
          object dbcbbECFF_PADRAO: TJvDBComboBox
            Left = 234
            Top = 78
            Width = 92
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'ECFF_PADRAO'
            DataSource = DMECF.dsTB_ECF_FORMA_PGTO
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
          end
          object dbcbbECFF_TEF: TJvDBComboBox
            Left = 250
            Top = 120
            Width = 76
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'ECFF_TEF'
            DataSource = DMECF.dsTB_ECF_FORMA_PGTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'SIM'
              'N'#195'O')
            ParentFont = False
            TabOrder = 9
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
          object dbcbbECFF_PARCELAR: TJvDBComboBox
            Left = 10
            Top = 120
            Width = 74
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'ECFF_PARCELAR'
            DataSource = DMECF.dsTB_ECF_FORMA_PGTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'SIM'
              'N'#195'O')
            ParentFont = False
            TabOrder = 6
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'S'
              'N')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
            OnChange = dbcbbECFF_PARCELARChange
          end
          object dbcbbECFF_VINCULADO: TJvDBComboBox
            Left = 170
            Top = 120
            Width = 74
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'ECFF_VINCULADO'
            DataSource = DMECF.dsTB_ECF_FORMA_PGTO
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
          object dbcbbECFF_ESPECIE_MOEDA: TJvDBComboBox
            Left = 10
            Top = 78
            Width = 154
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'ECFF_ESPECIE_MOEDA'
            DataSource = DMECF.dsTB_ECF_FORMA_PGTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'INDEFINIDO'
              'DINHEIRO'
              'CHEQUE'
              'CART'#195'O'
              'PRAZO')
            ParentFont = False
            TabOrder = 3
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
          object dbedtECFF_MAX_PARCELAR: TJvDBCalcEdit
            Left = 90
            Top = 120
            Width = 74
            Height = 21
            Alignment = taCenter
            ShowButton = False
            TabOrder = 7
            DecimalPlacesAlwaysShown = False
            DataField = 'ECFF_MAX_PARCELAR'
            DataSource = DMECF.dsTB_ECF_FORMA_PGTO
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
