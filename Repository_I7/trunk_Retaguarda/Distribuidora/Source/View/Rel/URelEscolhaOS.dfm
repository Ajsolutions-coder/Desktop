inherited frmRelEscolhaOS: TfrmRelEscolhaOS
  Caption = 'Op'#231#227'o impress'#227'o OS'
  ClientHeight = 175
  ClientWidth = 268
  ExplicitWidth = 274
  ExplicitHeight = 204
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 129
    Width = 268
    ExplicitTop = 129
    ExplicitWidth = 268
    inherited btnFechar: TBitBtn
      Left = 135
      ExplicitLeft = 135
    end
    inherited btnCancelar: TBitBtn
      Left = 10
      ExplicitLeft = 10
    end
    inherited btnConfirmar: TBitBtn
      Left = 135
      ExplicitLeft = 135
    end
  end
  inherited pnlDados: TPanel
    Width = 268
    Height = 129
    ExplicitWidth = 268
    ExplicitHeight = 129
    inherited pgcManutencao: TPageControl
      Width = 264
      Height = 125
      ExplicitWidth = 264
      ExplicitHeight = 125
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 256
        ExplicitHeight = 97
        inherited pnlDadosPrincipais: TPanel
          Width = 256
          Height = 97
          ExplicitWidth = 256
          ExplicitHeight = 97
          object grp1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 246
            Height = 87
            Align = alClient
            Caption = '| Op'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object rbAnalitica: TRadioButton
              Left = 24
              Top = 56
              Width = 113
              Height = 20
              Caption = '[F3] - Anal'#237'tica '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
            end
            object rbSintetica: TRadioButton
              Left = 24
              Top = 24
              Width = 113
              Height = 20
              Caption = '[F2] - Sint'#233'tica '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 240
    Top = 368
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 80
    Top = 320
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
