inherited FrmManOrcamentoTipoMovimento: TFrmManOrcamentoTipoMovimento
  Caption = 'Selecione o tipo do Movimento:'
  ClientHeight = 128
  ClientWidth = 333
  ExplicitWidth = 339
  ExplicitHeight = 157
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 82
    Width = 333
    ExplicitTop = 63
    ExplicitWidth = 336
    inherited btnFechar: TBitBtn
      Left = 201
      ExplicitLeft = 204
    end
    inherited btnConfirmar: TBitBtn
      Left = 200
      ExplicitLeft = 203
    end
    inherited btnCancelar: TBitBtn
      Left = 72
      ExplicitLeft = 75
    end
  end
  inherited pnlDados: TPanel
    Width = 333
    Height = 82
    ExplicitWidth = 336
    ExplicitHeight = 63
    inherited pgcManutencao: TPageControl
      Width = 329
      Height = 78
      ExplicitWidth = 433
      ExplicitHeight = 91
      inherited tsDadosPrincipais: TTabSheet
        ParentFont = False
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 324
        ExplicitHeight = 49
        inherited pnlDadosPrincipais: TPanel
          Width = 321
          Height = 50
          ExplicitWidth = 324
          ExplicitHeight = 49
          object cbbTipoMovimento: TComboBox
            Left = 2
            Top = 2
            Width = 317
            Height = 43
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -29
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemIndex = 0
            ParentFont = False
            TabOrder = 0
            Text = 'OR'#199'AMENTO'
            Items.Strings = (
              'OR'#199'AMENTO'
              'VENDA')
            ExplicitLeft = -4
            ExplicitTop = 38
            ExplicitWidth = 421
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 256
    Top = 280
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 160
    Top = 272
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
