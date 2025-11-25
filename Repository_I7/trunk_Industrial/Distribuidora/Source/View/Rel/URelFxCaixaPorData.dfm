inherited frmRelFxCaixaPorData: TfrmRelFxCaixaPorData
  Caption = 'Relat'#243'rio fechamento de caixa'
  ClientHeight = 166
  ClientWidth = 272
  ExplicitWidth = 278
  ExplicitHeight = 195
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 120
    Width = 272
    ExplicitTop = 120
    ExplicitWidth = 272
    inherited btnCancelar: TBitBtn
      Left = 11
      ExplicitLeft = 11
    end
    inherited btnConfirmar: TBitBtn
      Left = 139
      OnClick = btnConfirmarClick
      ExplicitLeft = 139
    end
  end
  inherited pnlDados: TPanel
    Width = 272
    Height = 120
    ExplicitWidth = 272
    ExplicitHeight = 120
    inherited pgcManutencao: TPageControl
      Width = 268
      Height = 116
      ExplicitWidth = 268
      ExplicitHeight = 116
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 260
        ExplicitHeight = 88
        inherited pnlFiltros: TPanel
          Width = 260
          Height = 88
          ExplicitWidth = 260
          ExplicitHeight = 88
          object pnl2: TPanel
            Left = 2
            Top = 2
            Width = 256
            Height = 84
            Align = alClient
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpPeriodo: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 242
              Height = 70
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
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 525
        ExplicitHeight = 163
        inherited pnlConfRDPrint: TPanel
          Width = 260
          Height = 88
          ExplicitWidth = 525
          ExplicitHeight = 163
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    Left = 136
    Top = 200
  end
end
