inherited frmManECFAliquota: TfrmManECFAliquota
  Caption = 'Manuten'#231#227'o de Al'#237'quota do ECF'
  ClientHeight = 246
  ClientWidth = 546
  ExplicitWidth = 552
  ExplicitHeight = 275
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 200
    Width = 546
    ExplicitTop = 200
    ExplicitWidth = 546
    inherited btnFechar: TBitBtn
      Left = 414
      ExplicitLeft = 414
    end
    inherited btnCancelar: TBitBtn
      Left = 288
      ExplicitLeft = 288
    end
    inherited btnConfirmar: TBitBtn
      Left = 413
      ExplicitLeft = 413
    end
  end
  inherited pnlDados: TPanel
    Width = 546
    Height = 200
    ExplicitWidth = 546
    ExplicitHeight = 200
    inherited pgcManutencao: TPageControl
      Width = 542
      Height = 196
      ExplicitWidth = 542
      ExplicitHeight = 196
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 534
        ExplicitHeight = 168
        inherited pnlDadosPrincipais: TPanel
          Width = 534
          Height = 168
          ExplicitWidth = 534
          ExplicitHeight = 168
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
          object lbl11: TLabel
            Left = 10
            Top = 62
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
          object Label1: TLabel
            Left = 10
            Top = 108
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
          object lbl18: TLabel
            Left = 440
            Top = 108
            Width = 39
            Height = 13
            Caption = 'Al'#237'quota'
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
            Left = 74
            Top = 108
            Width = 77
            Height = 13
            Caption = 'Tipo da Al'#237'quota'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object dbedtECFA_ID: TcxDBTextEdit
            Left = 10
            Top = 36
            DataBinding.DataField = 'ECFA_ID'
            DataBinding.DataSource = DMECFAliquota.dsTB_ECF_ALIQUOTA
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
          object dbedtECFA_DESCRICAO: TcxDBTextEdit
            Left = 170
            Top = 36
            DataBinding.DataField = 'ECFA_DESCRICAO'
            DataBinding.DataSource = DMECFAliquota.dsTB_ECF_ALIQUOTA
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
            Width = 352
          end
          object dbcbbECFA_STATUS: TJvDBComboBox
            Left = 74
            Top = 36
            Width = 90
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'ECFA_STATUS'
            DataSource = DMECFAliquota.dsTB_ECF_ALIQUOTA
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
          object dbcbbECFA_ICMS_CST: TJvDBComboBox
            Left = 10
            Top = 78
            Width = 512
            Height = 22
            Style = csOwnerDrawVariable
            DataField = 'ECFA_ICMS_CST'
            DataSource = DMECFAliquota.dsTB_ECF_ALIQUOTA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '2'
            Font.Style = []
            Items.Strings = (
              '00 - TRIBUTADA INTEGRALMENTE '
              '10 - TRIBUTADA E COM COBRAN'#199'A DO ICMS POR ST TRIBUT'#193'RIA '
              '20 - COM REDU'#199#195'O DE BASE DE C'#193'LCULO '
              '30 - ISENTA OU N'#195'O TRIBUTADA E COM COBRAN'#199'A DO ICMS POR ST '
              '40 - ISENTA '
              '41 - N'#195'O TRIBUTADA '
              '50 - SUSPENS'#195'O '
              '51 - DIFERIMENTO '
              '60 - ICMS COBRADO ANTERIORMENTE POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA '
              '70 - COM REDU'#199#195'O DE BASE DE C'#193'LCULO E COBRAN'#199'A DO ICMS POR ST '
              '90 - OUTRAS  ')
            ParentFont = False
            TabOrder = 3
            UpdateFieldImmediatelly = True
            Values.Strings = (
              '00'
              '10'
              '20'
              '30'
              '40'
              '41'
              '50'
              '51'
              '60'
              '70'
              '90')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtECFA_INDICE: TcxDBTextEdit
            Left = 10
            Top = 124
            DataBinding.DataField = 'ECFA_INDICE'
            DataBinding.DataSource = DMECFAliquota.dsTB_ECF_ALIQUOTA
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
          object dbedtECFA_ICMS_ISS: TJvDBCalcEdit
            Left = 440
            Top = 124
            Width = 82
            Height = 21
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 6
            DecimalPlacesAlwaysShown = True
            DataField = 'ECFA_ICMS_ISS'
            DataSource = DMECFAliquota.dsTB_ECF_ALIQUOTA
          end
          object dbcbbECFA_TIPO_ALIQUOTA1: TJvDBComboBox
            Left = 74
            Top = 124
            Width = 360
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'ECFA_TIPO_ALIQUOTA'
            DataSource = DMECFAliquota.dsTB_ECF_ALIQUOTA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'TRIBUTADO ICMS'
              'ISENTO ICMS'
              'N'#195'O INCID'#202'NCIA ICMS'
              'SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
              'TRIBUTADO ISSQN'
              'ISENTO ISSQN'
              'N'#195'O INCID'#202'NCIA ISSQN'
              'SUBSTITUI'#199#195'O TRIBUT'#193'RIA ISSQN')
            ParentFont = False
            TabOrder = 5
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'TT'
              'II'
              'NN'
              'FF'
              'SS'
              'IS'
              'NS'
              'FS')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 224
    Top = 408
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
