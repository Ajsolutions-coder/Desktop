inherited frmManReducaoZItem: TfrmManReducaoZItem
  Caption = 'Manuten'#231#227'o Redu'#231#227'o Z Impostos'
  ClientHeight = 189
  ClientWidth = 505
  ExplicitWidth = 511
  ExplicitHeight = 218
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 143
    Width = 505
    ExplicitTop = 143
    ExplicitWidth = 505
    inherited btnFechar: TBitBtn
      Left = 373
      ExplicitLeft = 373
    end
    inherited btnConfirmar: TBitBtn
      Left = 372
      ExplicitLeft = 372
    end
    inherited btnCancelar: TBitBtn
      Left = 246
      ExplicitLeft = 246
    end
  end
  inherited pnlDados: TPanel
    Width = 505
    Height = 143
    ExplicitWidth = 505
    ExplicitHeight = 143
    inherited pgcManutencao: TPageControl
      Width = 501
      Height = 139
      ExplicitWidth = 501
      ExplicitHeight = 139
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 493
        ExplicitHeight = 111
        inherited pnlDadosPrincipais: TPanel
          Width = 493
          Height = 111
          ExplicitWidth = 493
          ExplicitHeight = 111
          object lbl10: TLabel
            Left = 10
            Top = 20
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
          object Label1: TLabel
            Left = 10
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
          object Label2: TLabel
            Left = 327
            Top = 62
            Width = 39
            Height = 13
            Caption = 'Al'#237'quota'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label3: TLabel
            Left = 383
            Top = 62
            Width = 75
            Height = 13
            Caption = 'Base de C'#225'lculo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label4: TLabel
            Left = 273
            Top = 62
            Width = 29
            Height = 13
            Caption = #205'ndice'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object edtRDZI_ID: TcxDBTextEdit
            Left = 10
            Top = 36
            AutoSize = False
            DataBinding.DataField = 'RDZI_ID'
            DataBinding.DataSource = DMReducaoZ.dsTB_REDUCAO_Z_ITEM
            ParentFont = False
            Properties.Alignment.Horz = taRightJustify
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
            Height = 22
            Width = 79
          end
          object cbbRDZI_TIPO: TJvDBComboBox
            Left = 10
            Top = 78
            Width = 257
            Height = 22
            Style = csOwnerDrawFixed
            DataField = 'RDZI_TIPO'
            DataSource = DMReducaoZ.dsTB_REDUCAO_Z_ITEM
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'TRIBUTADO'
              'SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
              'ISENTO'
              'N'#195'O TRIBUTO')
            ParentFont = False
            TabOrder = 1
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'T'
              'Substituicao'
              'Isento'
              'Nao Tributado')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
            OnExit = cbbRDZI_TIPOExit
          end
          object edtRDZI_ALIQUOTA: TJvDBCalcEdit
            Left = 327
            Top = 78
            Width = 50
            Height = 21
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowButton = False
            TabOrder = 3
            DisabledTextColor = clDefault
            DecimalPlacesAlwaysShown = True
            DataField = 'RDZI_ALIQUOTA'
            DataSource = DMReducaoZ.dsTB_REDUCAO_Z_ITEM
          end
          object edtRDZI_TOTAL: TJvDBCalcEdit
            Left = 383
            Top = 78
            Width = 98
            Height = 21
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowButton = False
            TabOrder = 4
            DisabledTextColor = clDefault
            DecimalPlacesAlwaysShown = True
            DataField = 'RDZI_TOTAL'
            DataSource = DMReducaoZ.dsTB_REDUCAO_Z_ITEM
          end
          object dbedtRDZI_INDICE: TcxDBTextEdit
            Left = 273
            Top = 78
            DataBinding.DataField = 'RDZI_INDICE'
            DataBinding.DataSource = DMReducaoZ.dsTB_REDUCAO_Z_ITEM
            Properties.Alignment.Horz = taCenter
            TabOrder = 2
            Width = 48
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
