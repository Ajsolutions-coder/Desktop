inherited FrmRelPedidoVendaEtqZebra: TFrmRelPedidoVendaEtqZebra
  Caption = 'Etiquetas de Pedidos de Venda'
  ClientHeight = 195
  ClientWidth = 297
  ExplicitWidth = 303
  ExplicitHeight = 224
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 149
    Width = 297
    ExplicitTop = 149
    ExplicitWidth = 297
    inherited btnCancelar: TBitBtn
      Left = 27
      Top = 6
      ExplicitLeft = 27
      ExplicitTop = 6
    end
    inherited btnConfirmar: TBitBtn
      Left = 155
      OnClick = btnConfirmarClick
      ExplicitLeft = 155
    end
  end
  inherited pnlDados: TPanel
    Width = 297
    Height = 149
    ExplicitWidth = 297
    ExplicitHeight = 149
    inherited pgcManutencao: TPageControl
      Width = 293
      Height = 145
      ExplicitWidth = 293
      ExplicitHeight = 145
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 285
        ExplicitHeight = 117
        inherited pnlFiltros: TPanel
          Width = 285
          Height = 117
          ExplicitWidth = 285
          ExplicitHeight = 117
          object grpCodigoPedido: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 275
            Height = 107
            Align = alClient
            Caption = '| Pedido a ser Impresso |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object edtCodigo: TcxTextEdit
              Left = 83
              Top = 44
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 97
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 285
        ExplicitHeight = 117
        inherited pnlConfRDPrint: TPanel
          Width = 285
          Height = 117
          ExplicitWidth = 285
          ExplicitHeight = 117
          inherited chkRemalina: TCheckBox
            Top = 81
            Width = 165
            ExplicitTop = 81
            ExplicitWidth = 165
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    Left = 224
    Top = 48
  end
end
