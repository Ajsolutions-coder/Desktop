inherited frmRelFxCaixaPorData: TfrmRelFxCaixaPorData
  Caption = 'Relat'#243'rio fechamento de caixa'
  ClientHeight = 178
  ClientWidth = 272
  ExplicitWidth = 288
  ExplicitHeight = 217
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 118
    Width = 272
    ExplicitTop = 106
    ExplicitWidth = 272
    inherited btnCancelar: TBitBtn
      Left = 26
      DoubleBuffered = True
      ExplicitLeft = 26
      ExplicitTop = 2
      ExplicitHeight = 56
    end
    inherited btnConfirmar: TBitBtn
      Left = 148
      DoubleBuffered = True
      OnClick = btnConfirmarClick
      ExplicitLeft = 148
      ExplicitTop = 2
      ExplicitHeight = 56
    end
  end
  inherited pnlDados: TPanel
    Width = 272
    Height = 118
    ExplicitWidth = 272
    ExplicitHeight = 106
    inherited pgcManutencao: TPageControl
      Width = 268
      Height = 114
      ExplicitWidth = 268
      ExplicitHeight = 102
      inherited tsFiltros: TTabSheet
        ExplicitWidth = 260
        ExplicitHeight = 86
        inherited pnlFiltros: TPanel
          Width = 260
          Height = 86
          ExplicitWidth = 260
          ExplicitHeight = 74
          object pnl2: TPanel
            Left = 2
            Top = 2
            Width = 256
            Height = 82
            Align = alClient
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            ExplicitHeight = 70
            object grpPeriodo: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 242
              Height = 68
              Align = alClient
              Caption = '| Informe a data |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 0
              ExplicitHeight = 56
              object edtDataInicial: TJvDateEdit
                Left = 70
                Top = 31
                Width = 102
                Height = 21
                CheckOnExit = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 0
              end
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitWidth = 260
        ExplicitHeight = 86
        inherited pnlConfRDPrint: TPanel
          Width = 260
          Height = 86
          ExplicitWidth = 260
          ExplicitHeight = 86
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
