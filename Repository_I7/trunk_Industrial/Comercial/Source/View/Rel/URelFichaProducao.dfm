inherited FrmRelFichaProducao: TFrmRelFichaProducao
  Caption = 'FrmRelFichaProducao'
  ClientHeight = 202
  ClientWidth = 269
  ExplicitWidth = 275
  ExplicitHeight = 231
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 156
    Width = 269
    inherited btnCancelar: TBitBtn
      Left = 8
    end
    inherited btnConfirmar: TBitBtn
      Left = 136
      OnClick = btnConfirmarClick
    end
  end
  inherited pnlDados: TPanel
    Width = 269
    Height = 156
    inherited pgcManutencao: TPageControl
      Width = 265
      Height = 152
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 620
        ExplicitHeight = 345
        inherited pnlFiltros: TPanel
          Width = 257
          Height = 124
          object rgFicha: TcxRadioGroup
            Left = 36
            Top = 20
            Caption = 'Tipos de Ficha de Produ'#231#227'o'
            Properties.Columns = 2
            Properties.Items = <
              item
                Caption = 'Modelo 01'
              end
              item
                Caption = 'Modelo 02'
              end>
            TabOrder = 0
            Height = 81
            Width = 186
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 620
        ExplicitHeight = 345
        inherited pnlConfRDPrint: TPanel
          Width = 257
          Height = 124
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    Left = 56
    Top = 168
  end
end
