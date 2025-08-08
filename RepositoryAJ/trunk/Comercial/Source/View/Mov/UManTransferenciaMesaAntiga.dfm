inherited frmManTransferenciaMesaAntiga: TfrmManTransferenciaMesaAntiga
  Caption = 'Manuten'#231#227'o Transfer'#234'ncia de Comanda'
  ClientHeight = 227
  ExplicitWidth = 639
  ExplicitHeight = 256
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 172
    Height = 55
    ExplicitTop = 172
    ExplicitHeight = 55
    inherited btnFechar: TBitBtn
      Top = 72
      ExplicitTop = 72
    end
    inherited btnCancelar: TBitBtn
      Left = 387
      Top = 2
      Height = 51
      Align = alRight
      ExplicitLeft = 387
      ExplicitTop = 2
      ExplicitHeight = 51
    end
    inherited btnConfirmar: TBitBtn
      Left = 509
      Top = 2
      Height = 51
      Align = alRight
      ExplicitLeft = 509
      ExplicitTop = 2
      ExplicitHeight = 51
    end
  end
  inherited pnlDados: TPanel
    Height = 172
    ExplicitHeight = 172
    inherited pgcManutencao: TPageControl
      Height = 168
      ExplicitHeight = 168
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 140
        inherited pnlDadosPrincipais: TPanel
          Height = 140
          ExplicitHeight = 140
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 617
            Height = 136
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            ParentBackground = False
            ShowCaption = False
            TabOrder = 0
            object grpOrigem: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 5
              Width = 297
              Height = 126
              Align = alLeft
              Caption = '| Comanda Origem |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object edtMesaOrigem: TcxTextEdit
                Left = 10
                Top = 30
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.UseLeftAlignmentOnEditing = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -67
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                OnKeyDown = edtMesaOrigemKeyDown
                Width = 277
              end
            end
            object grpDestino: TGroupBox
              AlignWithMargins = True
              Left = 315
              Top = 5
              Width = 297
              Height = 126
              Align = alRight
              Caption = '| Comanda Destino |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object edtMesaDestino: TcxTextEdit
                Left = 10
                Top = 30
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.UseLeftAlignmentOnEditing = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -67
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                OnKeyDown = edtMesaDestinoKeyDown
                Width = 277
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    EnterAsTab = False
    Left = 256
    Top = 384
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 152
    Top = 384
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 56
    Top = 384
    PixelsPerInch = 96
  end
end
