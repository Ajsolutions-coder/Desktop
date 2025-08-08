inherited frmManOcorrencia: TfrmManOcorrencia
  Caption = 'Manuten'#231#227'o de Ocorr'#234'ncias'
  ClientHeight = 190
  ClientWidth = 446
  ExplicitWidth = 452
  ExplicitHeight = 219
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 144
    Width = 446
    ExplicitTop = 144
    ExplicitWidth = 446
    inherited btnFechar: TBitBtn
      Left = 314
      ExplicitLeft = 314
    end
    inherited btnConfirmar: TBitBtn
      Left = 313
      ExplicitLeft = 313
    end
    inherited btnCancelar: TBitBtn
      Left = 188
      ExplicitLeft = 188
    end
  end
  inherited pnlDados: TPanel
    Width = 446
    Height = 144
    ExplicitWidth = 446
    ExplicitHeight = 144
    inherited pgcManutencao: TPageControl
      Width = 442
      Height = 140
      ExplicitWidth = 442
      ExplicitHeight = 140
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 434
        ExplicitHeight = 112
        inherited pnlDadosPrincipais: TPanel
          Width = 434
          Height = 112
          ExplicitWidth = 434
          ExplicitHeight = 112
          object grpCliente: TGroupBox
            Left = 2
            Top = 2
            Width = 430
            Height = 107
            Align = alTop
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
            object lbl1: TLabel
              Left = 13
              Top = 18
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
            object lbl3: TLabel
              Left = 63
              Top = 18
              Width = 27
              Height = 13
              Caption = 'Nome'
              Color = clBtnFace
              FocusControl = dbedtOCO_DESCRICAO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl8: TLabel
              Left = 13
              Top = 60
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
            object lbl2: TLabel
              Left = 100
              Top = 60
              Width = 20
              Height = 13
              Caption = 'Tipo'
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
              Left = 227
              Top = 60
              Width = 26
              Height = 13
              Caption = 'Fator'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl44: TLabel
              Left = 311
              Top = 60
              Width = 24
              Height = 13
              Caption = 'Valor'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtOCO_DESCRICAO: TcxDBTextEdit
              Left = 63
              Top = 34
              DataBinding.DataField = 'OCO_DESCRICAO'
              DataBinding.DataSource = DMOcorrencia.dsTB_OCORRENCIA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.BorderStyle = ebs3D
              TabOrder = 1
              Width = 357
            end
            object dbedtOCO_ID: TcxDBTextEdit
              Left = 13
              Top = 34
              DataBinding.DataField = 'OCO_ID'
              DataBinding.DataSource = DMOcorrencia.dsTB_OCORRENCIA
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
              Width = 44
            end
            object dbcbbOCO_STATUS: TJvDBComboBox
              Left = 13
              Top = 76
              Width = 81
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'OCO_STATUS'
              DataSource = DMOcorrencia.dsTB_OCORRENCIA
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
              TabOrder = 2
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
            object dbcbbOCO_TIPO: TJvDBComboBox
              Left = 100
              Top = 76
              Width = 121
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'OCO_TIPO'
              DataSource = DMOcorrencia.dsTB_OCORRENCIA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'CR'#201'DITO'
                'D'#201'BITO')
              ParentFont = False
              TabOrder = 3
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'C'
                'D')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbOCO_FATOR: TJvDBComboBox
              Left = 227
              Top = 76
              Width = 78
              Height = 21
              Style = csOwnerDrawFixed
              DataField = 'OCO_FATOR'
              DataSource = DMOcorrencia.dsTB_OCORRENCIA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'R$'
                '%')
              ParentFont = False
              TabOrder = 4
              UpdateFieldImmediatelly = True
              Values.Strings = (
                'D'
                'P')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbedtOCO_VALOR: TJvDBCalcEdit
              Left = 311
              Top = 76
              Width = 109
              Height = 21
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 5
              DisabledTextColor = clDefault
              DisabledColor = clCream
              DecimalPlacesAlwaysShown = True
              DataField = 'OCO_VALOR'
              DataSource = DMOcorrencia.dsTB_OCORRENCIA
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 32
    Top = 473
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 104
    Top = 473
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 192
    Top = 473
    PixelsPerInch = 96
  end
end
