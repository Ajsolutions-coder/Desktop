inherited frmManRelPedidoCompra: TfrmManRelPedidoCompra
  Caption = 'Listagem Pedido de Compra'
  ClientHeight = 212
  ClientWidth = 265
  ExplicitWidth = 271
  ExplicitHeight = 241
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 166
    Width = 265
    ExplicitTop = 166
    ExplicitWidth = 298
    inherited btnFechar: TBitBtn
      Left = 133
      ExplicitLeft = 166
    end
    inherited btnConfirmar: TBitBtn
      Left = 133
      ExplicitLeft = 166
    end
    inherited btnCancelar: TBitBtn
      Left = 8
      ExplicitLeft = 41
    end
  end
  inherited pnlDados: TPanel
    Width = 265
    Height = 166
    ExplicitWidth = 298
    ExplicitHeight = 166
    inherited pgcManutencao: TPageControl
      Width = 261
      Height = 162
      ParentFont = False
      ExplicitWidth = 294
      ExplicitHeight = 162
      inherited tsDadosPrincipais: TTabSheet
        ParentFont = False
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 286
        ExplicitHeight = 134
        inherited pnlDadosPrincipais: TPanel
          Width = 253
          Height = 134
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentFont = False
          ExplicitWidth = 286
          ExplicitHeight = 134
          object pnl1: TPanel
            Left = 5
            Top = 5
            Width = 243
            Height = 124
            Align = alClient
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            ExplicitWidth = 276
            object grpEstoque: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 229
              Height = 110
              Align = alClient
              Caption = '|Op'#231#245'es de Impress'#227'o|'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Padding.Left = 3
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 262
              object cxrdgrpOpcoesImpressao: TcxRadioGroup
                Left = 5
                Top = 18
                Align = alClient
                Alignment = alCenterCenter
                ParentFont = False
                Properties.Items = <
                  item
                    Caption = 'Normal'
                  end
                  item
                    Caption = 'Confer'#234'ncia'
                  end
                  item
                    Caption = 'Listagem'
                  end>
                Properties.OnChange = cxrdgrpOpcoesImpressaoPropertiesChange
                ItemIndex = 0
                Style.BorderStyle = ebsNone
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.TextColor = clNavy
                Style.TextStyle = []
                Style.IsFontAssigned = True
                TabOrder = 0
                ExplicitWidth = 252
                Height = 87
                Width = 219
              end
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
