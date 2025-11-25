inherited FrmManEtiqEnvasamento: TFrmManEtiqEnvasamento
  Caption = 'Eitquetas Envasamento'
  ClientHeight = 259
  ClientWidth = 895
  ExplicitWidth = 901
  ExplicitHeight = 288
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 213
    Width = 895
    ExplicitTop = 213
    ExplicitWidth = 895
    inherited btnFechar: TBitBtn
      Left = 762
      ExplicitLeft = 762
    end
    inherited btnCancelar: TBitBtn
      Left = 637
      ExplicitLeft = 637
    end
    inherited btnConfirmar: TBitBtn
      Left = 762
      ExplicitLeft = 762
    end
  end
  inherited pnlDados: TPanel
    Width = 895
    Height = 213
    ExplicitWidth = 895
    ExplicitHeight = 213
    inherited pgcManutencao: TPageControl
      Width = 891
      Height = 209
      ActivePage = tsEnvasamento
      ExplicitWidth = 891
      ExplicitHeight = 209
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 883
        ExplicitHeight = 181
        inherited pnlDadosPrincipais: TPanel
          Width = 883
          Height = 181
          ExplicitWidth = 883
          ExplicitHeight = 181
        end
      end
      object tsEnvasamento: TTabSheet
        Caption = 'Configura'#231#227'o G'#244'ndola'
        ImageIndex = 1
        object grpGondola: TGroupBox
          AlignWithMargins = True
          Left = 3
          Top = 3
          Width = 877
          Height = 175
          Align = alClient
          Caption = '|Impressora de G'#244'ndola|'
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
          object lbl1: TLabel
            Left = 10
            Top = 114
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
          object lbl2: TLabel
            Left = 94
            Top = 114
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
          object lbl3: TLabel
            Left = 578
            Top = 114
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
          object lbl4: TLabel
            Left = 662
            Top = 114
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
          object cbbModelo: TComboBox
            Left = 10
            Top = 129
            Width = 78
            Height = 22
            Style = csOwnerDrawFixed
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemIndex = 1
            ParentFont = False
            TabOrder = 0
            Text = 'etqPpla'
            Items.Strings = (
              'etqNenhuma'
              'etqPpla'
              'etqPPlb'
              'etqZPLII'
              'etqEpl2')
          end
          object cbbPorta: TComboBox
            Left = 94
            Top = 133
            Width = 443
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            Text = '\\localhost\Zebra'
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
          object chkMemoria: TCheckBox
            Left = 749
            Top = 129
            Width = 112
            Height = 19
            Caption = 'Limpar Mem'#243'ria'
            Ctl3D = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentCtl3D = False
            ParentFont = False
            TabOrder = 2
          end
          object cbbDPI: TComboBox
            Left = 578
            Top = 129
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
            TabOrder = 3
            Text = 'dpi203'
            Items.Strings = (
              'dpi203'
              'dpi300'
              'dpi600')
          end
          object edtTemperatura: TEdit
            Left = 662
            Top = 129
            Width = 81
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            Text = '10'
          end
          object grpGondolaImportacaoChipIIEstoque: TGroupBox
            AlignWithMargins = True
            Left = 6
            Top = 29
            Width = 156
            Height = 76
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
            TabOrder = 5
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
          object grpGondolaImportacaoChipII1: TGroupBox
            AlignWithMargins = True
            Left = 189
            Top = 29
            Width = 674
            Height = 76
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
            TabOrder = 6
            object lbl5: TLabel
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
            object lbl6: TLabel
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
            object lbl7: TLabel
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
              Text = '0'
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
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 40
    Top = 192
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 144
    Top = 184
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 248
    Top = 186
    PixelsPerInch = 96
  end
end
