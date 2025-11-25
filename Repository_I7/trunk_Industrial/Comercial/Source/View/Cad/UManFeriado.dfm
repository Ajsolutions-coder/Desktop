inherited frmManFeriado: TfrmManFeriado
  Caption = 'Manuten'#231#227'o de Feriados'
  ClientHeight = 193
  ClientWidth = 401
  ExplicitWidth = 407
  ExplicitHeight = 222
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 147
    Width = 401
    ExplicitTop = 147
    ExplicitWidth = 401
    inherited btnFechar: TBitBtn
      Left = 269
      ExplicitLeft = 269
    end
    inherited btnCancelar: TBitBtn
      Left = 140
      ExplicitLeft = 140
    end
    inherited btnConfirmar: TBitBtn
      Left = 268
      ExplicitLeft = 268
    end
  end
  inherited pnlDados: TPanel
    Width = 401
    Height = 147
    ExplicitWidth = 401
    ExplicitHeight = 147
    inherited pgcManutencao: TPageControl
      Width = 397
      Height = 143
      ExplicitWidth = 397
      ExplicitHeight = 143
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 389
        ExplicitHeight = 115
        inherited pnlDadosPrincipais: TPanel
          Width = 389
          Height = 115
          ExplicitWidth = 389
          ExplicitHeight = 115
          object lbl1: TLabel
            Left = 10
            Top = 19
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
          object lbl2: TLabel
            Left = 72
            Top = 19
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
            FocusControl = dbedtFER_DESCRICAO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl20: TLabel
            Left = 72
            Top = 68
            Width = 15
            Height = 13
            Caption = 'Dia'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl3: TLabel
            Left = 116
            Top = 68
            Width = 19
            Height = 13
            Caption = 'M'#234's'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl4: TLabel
            Left = 160
            Top = 68
            Width = 19
            Height = 13
            Caption = 'Ano'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object lbl28: TLabel
            Left = 10
            Top = 68
            Width = 35
            Height = 13
            Caption = 'Repetir'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl5: TLabel
            Left = 218
            Top = 68
            Width = 20
            Height = 13
            Caption = 'Tipo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbedtFER_ID: TcxDBTextEdit
            Left = 10
            Top = 35
            DataBinding.DataField = 'FER_ID'
            DataBinding.DataSource = DMFeriado.dsTB_FERIADOS
            ParentFont = False
            Properties.Alignment.Horz = taCenter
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
            Width = 56
          end
          object dbedtFER_DESCRICAO: TcxDBTextEdit
            Left = 72
            Top = 35
            DataBinding.DataField = 'FER_DESCRICAO'
            DataBinding.DataSource = DMFeriado.dsTB_FERIADOS
            Properties.CharCase = ecUpperCase
            Properties.ReadOnly = False
            TabOrder = 1
            Width = 305
          end
          object dbedtFER_DIA: TJvDBCalcEdit
            Left = 72
            Top = 84
            Width = 38
            Height = 21
            Flat = False
            ParentFlat = False
            Alignment = taCenter
            DecimalPlaces = 0
            DisplayFormat = ',0'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowButton = False
            TabOrder = 3
            DecimalPlacesAlwaysShown = True
            DataField = 'FER_DIA'
            DataSource = DMFeriado.dsTB_FERIADOS
          end
          object dbedtFER_MES: TJvDBCalcEdit
            Left = 116
            Top = 84
            Width = 38
            Height = 21
            Flat = False
            ParentFlat = False
            Alignment = taCenter
            DecimalPlaces = 0
            DisplayFormat = ',0'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowButton = False
            TabOrder = 4
            DecimalPlacesAlwaysShown = True
            DataField = 'FER_MES'
            DataSource = DMFeriado.dsTB_FERIADOS
          end
          object dbedtFER_ANO: TJvDBCalcEdit
            Left = 160
            Top = 84
            Width = 52
            Height = 21
            Flat = False
            ParentFlat = False
            Alignment = taCenter
            DecimalPlaces = 0
            DisplayFormat = ',0'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowButton = False
            TabOrder = 5
            DecimalPlacesAlwaysShown = True
            DataField = 'FER_ANO'
            DataSource = DMFeriado.dsTB_FERIADOS
          end
          object dbcbbFER_REPETIR_ANOS: TJvDBComboBox
            Left = 10
            Top = 84
            Width = 56
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'FER_REPETIR_ANOS'
            DataSource = DMFeriado.dsTB_FERIADOS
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
            OnExit = dbcbbFER_REPETIR_ANOSExit
          end
          object dbcbbFER_TIPO: TJvDBComboBox
            Left = 218
            Top = 84
            Width = 159
            Height = 21
            Style = csOwnerDrawFixed
            DataField = 'FER_TIPO'
            DataSource = DMFeriado.dsTB_FERIADOS
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'ESTADUAL'
              'FACULTATIVO'
              'MUNICIPAL'
              'NACIONAL')
            ParentFont = False
            TabOrder = 6
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'E'
              'F'
              'M'
              'N')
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
    Left = 248
    Top = 440
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 248
    Top = 488
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 248
    Top = 544
    PixelsPerInch = 96
  end
end
