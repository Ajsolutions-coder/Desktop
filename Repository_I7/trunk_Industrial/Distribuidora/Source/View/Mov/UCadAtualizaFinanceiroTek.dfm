inherited frmAtualizaFinanceiroTek: TfrmAtualizaFinanceiroTek
  Caption = 'Atualizar Financeiro'
  ClientHeight = 419
  ExplicitWidth = 639
  ExplicitHeight = 448
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 373
    ExplicitTop = 373
  end
  inherited pnlDados: TPanel
    Height = 373
    ExplicitHeight = 373
    inherited pgcManutencao: TPageControl
      Height = 369
      ExplicitHeight = 369
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 341
        inherited pnlDadosPrincipais: TPanel
          Height = 341
          ExplicitHeight = 341
          object Label1: TLabel
            Left = 16
            Top = 5
            Width = 71
            Height = 13
            Caption = 'Base de Dados'
          end
          object dbgrdRecebimentos: TDBGrid
            Left = 2
            Top = 64
            Width = 617
            Height = 275
            Align = alBottom
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Tahoma'
            TitleFont.Style = []
          end
          object edtCaminho: TEdit
            Left = 16
            Top = 24
            Width = 529
            Height = 21
            TabOrder = 1
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 256
    Top = 320
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 64
    Top = 320
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 168
    Top = 319
    PixelsPerInch = 96
  end
end
