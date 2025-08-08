inherited FrmConfEtiquetaMateriaPrima: TFrmConfEtiquetaMateriaPrima
  Caption = 'Configura'#231#227'o de Etiquetas'
  ClientHeight = 300
  ClientWidth = 709
  ExplicitWidth = 715
  ExplicitHeight = 329
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 254
    Width = 709
    ExplicitTop = 254
    ExplicitWidth = 709
    inherited btnFechar: TBitBtn
      Left = 576
      ExplicitLeft = 576
    end
    inherited btnCancelar: TBitBtn
      Left = 451
      ExplicitLeft = 451
    end
    inherited btnConfirmar: TBitBtn
      Left = 576
      ExplicitLeft = 576
    end
  end
  inherited pnlDados: TPanel
    Width = 709
    Height = 254
    ExplicitWidth = 709
    ExplicitHeight = 254
    inherited pgcManutencao: TPageControl
      Width = 705
      Height = 250
      ExplicitWidth = 705
      ExplicitHeight = 250
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 697
        ExplicitHeight = 222
        inherited pnlDadosPrincipais: TPanel
          Width = 697
          Height = 222
          ExplicitWidth = 697
          ExplicitHeight = 222
          object gpbGondolaImportacaoChipIIEstoque: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 687
            Height = 76
            Align = alTop
            Caption = '|Op'#231#245'es de Impress'#227'o|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 0
            object cxrdgrpOpcoesImpressao: TcxRadioGroup
              Left = 14
              Top = 21
              Alignment = alCenterCenter
              ParentFont = False
              Properties.Items = <
                item
                  Caption = 'Zebra'
                end
                item
                  Caption = 'Argox'
                end>
              ItemIndex = 0
              Style.BorderStyle = ebsNone
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clNavy
              Style.TextStyle = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 49
              Width = 109
            end
          end
          object gpbGondolaImportacaoChipII1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 84
            Width = 687
            Height = 133
            Align = alBottom
            Caption = '|Op'#231#245'es de G'#244'ndola|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 1
            object lbl1: TLabel
              Left = 8
              Top = 20
              Width = 59
              Height = 13
              Caption = 'Avan'#231'o Etq:'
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
              Left = 265
              Top = 21
              Width = 63
              Height = 13
              Caption = 'Tipo Etiqueta'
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
              Left = 135
              Top = 20
              Width = 102
              Height = 13
              Caption = 'Etiquetas em branco:'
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
              Left = 8
              Top = 70
              Width = 38
              Height = 13
              Caption = 'Modelo:'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 94
              Top = 74
              Width = 30
              Height = 13
              Caption = 'Porta:'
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
              Left = 370
              Top = 73
              Width = 74
              Height = 13
              Caption = 'DPI Impressora'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl7: TLabel
              Left = 454
              Top = 73
              Width = 62
              Height = 13
              Caption = 'Temperatura'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object edtAvanco: TEdit
              Left = 6
              Top = 36
              Width = 123
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              Text = '600'
            end
            object cbbTipoEtq: TJvComboBox
              Left = 265
              Top = 36
              Width = 369
              Height = 19
              Style = csOwnerDrawVariable
              CharCase = ecUpperCase
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 13
              ParentFont = False
              TabOrder = 1
              Text = 'SIMPLES '
              Items.Strings = (
                'SIMPLES '
                'SIMPLES 76X30'
                'SIMPLES 90X50'
                '3 COLUNAS'
                'BALAN'#199'A')
              ItemIndex = 0
            end
            object edtEtiquetasBranco: TEdit
              Left = 135
              Top = 36
              Width = 124
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              Text = '0'
            end
            object cbbModelo: TComboBox
              Left = 10
              Top = 89
              Width = 78
              Height = 22
              Style = csOwnerDrawFixed
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemIndex = 4
              ParentFont = False
              TabOrder = 3
              Text = 'etqEpl2'
              Items.Strings = (
                'etqNenhuma'
                'etqPpla'
                'etqPPlb'
                'etqZPLII'
                'etqEpl2')
            end
            object cbbPorta: TComboBox
              Left = 94
              Top = 89
              Width = 267
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 4
              Text = '\\localhost\ZEBRA'
              Items.Strings = (
                'LPT1'
                'LPT2'
                'LPT3'
                'COM1'
                'COM2'
                'COM3'
                '\\localhost\ZEBRA'
                '\\127.0.0.1\ARGOX')
            end
            object cbbDPI: TComboBox
              Left = 370
              Top = 89
              Width = 78
              Height = 22
              Style = csOwnerDrawFixed
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemIndex = 0
              ParentFont = False
              TabOrder = 5
              Text = 'dpi203'
              Items.Strings = (
                'dpi203'
                'dpi300'
                'dpi600')
            end
            object edtTemperatura: TEdit
              Left = 454
              Top = 89
              Width = 81
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 6
              Text = '10'
            end
            object chkMemoria: TCheckBox
              Left = 541
              Top = 90
              Width = 112
              Height = 19
              Caption = 'Limpar Mem'#243'ria'
              Checked = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              State = cbChecked
              TabOrder = 7
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 624
    Top = 32
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 624
    Top = 80
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 624
    Top = 136
    PixelsPerInch = 96
  end
end
