inherited FrmManOrcamentoObservacaoItem: TFrmManOrcamentoObservacaoItem
  Caption = 'Observa'#231#245'es do Item'
  ClientHeight = 192
  ExplicitWidth = 639
  ExplicitHeight = 221
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 146
    ExplicitTop = 146
  end
  inherited pnlDados: TPanel
    Height = 146
    ExplicitHeight = 146
    inherited pgcManutencao: TPageControl
      Height = 142
      ExplicitHeight = 142
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 114
        inherited pnlDadosPrincipais: TPanel
          Height = 114
          ExplicitHeight = 114
          object mmoObsItem: TMemo
            Left = 2
            Top = 2
            Width = 617
            Height = 110
            Align = alClient
            CharCase = ecUpperCase
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            Lines.Strings = (
              'MMOOBSITEM')
            ParentFont = False
            TabOrder = 0
          end
        end
      end
    end
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 448
    Top = 272
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 328
    Top = 280
    PixelsPerInch = 96
  end
end
