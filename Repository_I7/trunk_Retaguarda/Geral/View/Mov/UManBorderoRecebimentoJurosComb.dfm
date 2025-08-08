inherited FrmManBorderoRecebimentoJurosComb: TFrmManBorderoRecebimentoJurosComb
  Caption = 'Juros Combinado'
  ClientHeight = 164
  ClientWidth = 606
  ExplicitWidth = 612
  ExplicitHeight = 193
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 118
    Width = 606
    inherited btnFechar: TBitBtn
      Left = 473
    end
    inherited btnCancelar: TBitBtn
      Left = 348
    end
    inherited btnConfirmar: TBitBtn
      Left = 473
    end
  end
  inherited pnlDados: TPanel
    Width = 606
    Height = 118
    inherited pgcManutencao: TPageControl
      Width = 602
      Height = 114
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 594
          Height = 86
          object grpValor: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 169
            Height = 76
            Align = alLeft
            Caption = '| Digite o Valor |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitLeft = 159
            ExplicitTop = 7
            ExplicitHeight = 93
            object edtValor: TJvCalcEdit
              Left = 10
              Top = 28
              Width = 150
              Height = 33
              Flat = False
              ParentFlat = False
              Alignment = taCenter
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -21
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowButton = False
              TabOrder = 0
              DecimalPlacesAlwaysShown = True
            end
          end
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 180
            Top = 5
            Width = 409
            Height = 76
            Align = alClient
            Caption = '| Observa'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitLeft = 420
            ExplicitTop = 10
            ExplicitWidth = 169
            ExplicitHeight = 105
            object mmoObservacao: TcxMemo
              AlignWithMargins = True
              Left = 5
              Top = 18
              Align = alClient
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              ExplicitLeft = 112
              ExplicitTop = 8
              ExplicitWidth = 185
              ExplicitHeight = 89
              Height = 53
              Width = 399
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 168
    Top = 192
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
