inherited frmManImprimirSaldoRealizado: TfrmManImprimirSaldoRealizado
  Caption = 'Imprimir Saldo Conta Realizado'
  ClientHeight = 198
  ClientWidth = 269
  ExplicitWidth = 275
  ExplicitHeight = 227
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 152
    Width = 269
    inherited btnFechar: TBitBtn
      Left = 136
    end
    inherited btnCancelar: TBitBtn
      Left = 11
    end
    inherited btnConfirmar: TBitBtn
      Left = 136
    end
  end
  inherited pnlDados: TPanel
    Width = 269
    Height = 152
    inherited pgcManutencao: TPageControl
      Width = 265
      Height = 148
      inherited tsDadosPrincipais: TTabSheet
        inherited pnlDadosPrincipais: TPanel
          Width = 257
          Height = 120
          object grpOpcao: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 247
            Height = 110
            Align = alClient
            Caption = '| Op'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitLeft = 40
            ExplicitTop = 8
            ExplicitWidth = 185
            ExplicitHeight = 105
            object rbSintetico: TRadioButton
              Left = 28
              Top = 37
              Width = 113
              Height = 17
              Caption = 'Sint'#233'tico'
              Checked = True
              TabOrder = 0
              TabStop = True
            end
            object rbAnalitico: TRadioButton
              Left = 28
              Top = 68
              Width = 113
              Height = 17
              Caption = 'Anal'#237'tico'
              TabOrder = 1
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 144
    Top = 391
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 144
    Top = 439
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 144
    Top = 495
    PixelsPerInch = 96
  end
end
