inherited FrmRelPedidoVendaEtqZebra: TFrmRelPedidoVendaEtqZebra
  Caption = 'Etiquetas de Pedidos de Venda'
  ClientHeight = 194
  ClientWidth = 293
  ExplicitWidth = 309
  ExplicitHeight = 233
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 134
    Width = 293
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
    Width = 293
    Height = 134
    ExplicitWidth = 297
    ExplicitHeight = 149
    inherited pgcManutencao: TPageControl
      Width = 293
      Height = 131
      ExplicitWidth = 293
      ExplicitHeight = 145
      inherited tsFiltros: TTabSheet
        ExplicitWidth = 285
        ExplicitHeight = 103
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
        ExplicitWidth = 285
        ExplicitHeight = 103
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
end
