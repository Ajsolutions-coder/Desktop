inherited frmCadAliquotas: TfrmCadAliquotas
  Caption = 'Cadastro de Al'#237'quota'
  ClientHeight = 164
  ClientWidth = 267
  ExplicitWidth = 273
  ExplicitHeight = 193
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 118
    Width = 267
    ExplicitTop = 118
    ExplicitWidth = 267
    inherited btnFechar: TBitBtn
      Left = 134
      ExplicitLeft = 134
    end
    inherited btnCancelar: TBitBtn
      Left = 9
      ExplicitLeft = 9
    end
    inherited btnConfirmar: TBitBtn
      Left = 134
      ExplicitLeft = 134
    end
  end
  inherited pnlDados: TPanel
    Width = 267
    Height = 118
    ExplicitWidth = 267
    ExplicitHeight = 118
    inherited pgcManutencao: TPageControl
      Width = 263
      Height = 114
      ExplicitWidth = 263
      ExplicitHeight = 114
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 255
        ExplicitHeight = 86
        inherited pnlDadosPrincipais: TPanel
          Width = 255
          Height = 86
          ExplicitWidth = 255
          ExplicitHeight = 86
          object grp1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 76
            Height = 76
            Align = alLeft
            Caption = '| Tipo |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object rbIcms: TcxRadioButton
              Left = 14
              Top = 29
              Width = 58
              Height = 17
              Caption = 'ICMS'
              Checked = True
              TabOrder = 1
              TabStop = True
            end
            object rbIss: TcxRadioButton
              Left = 14
              Top = 49
              Width = 58
              Height = 17
              Caption = 'ISS'
              TabOrder = 0
            end
          end
          object grp2: TGroupBox
            AlignWithMargins = True
            Left = 87
            Top = 5
            Width = 163
            Height = 76
            Align = alClient
            Caption = '| Aliquota |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitLeft = 32
            ExplicitTop = -8
            ExplicitWidth = 185
            ExplicitHeight = 105
            object edtValor: TJvCalcEdit
              Left = 46
              Top = 37
              Width = 70
              Height = 21
              DisplayFormat = ',0.00'
              TabOrder = 0
              DecimalPlacesAlwaysShown = False
              OnKeyDown = edtValorKeyDown
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 195
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
