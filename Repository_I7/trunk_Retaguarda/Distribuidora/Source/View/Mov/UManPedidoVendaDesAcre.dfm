inherited frmManPedidoVendaDesAcre: TfrmManPedidoVendaDesAcre
  Caption = 'Pedido de Venda - Desconto'
  ClientHeight = 190
  ClientWidth = 351
  ExplicitWidth = 357
  ExplicitHeight = 219
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 144
    Width = 351
    ExplicitTop = 144
    ExplicitWidth = 351
    inherited btnFechar: TBitBtn
      Left = 219
      ExplicitLeft = 219
    end
    inherited btnCancelar: TBitBtn
      Left = 94
      ExplicitLeft = 94
    end
    inherited btnConfirmar: TBitBtn
      Left = 222
      Top = 6
      ExplicitLeft = 222
      ExplicitTop = 6
    end
  end
  inherited pnlDados: TPanel
    Width = 351
    Height = 144
    ExplicitWidth = 351
    ExplicitHeight = 144
    inherited pgcManutencao: TPageControl
      Width = 347
      Height = 140
      ExplicitWidth = 347
      ExplicitHeight = 140
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 339
        ExplicitHeight = 112
        inherited pnlDadosPrincipais: TPanel
          Width = 339
          Height = 112
          ExplicitWidth = 339
          ExplicitHeight = 112
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 335
            Height = 107
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            object grpEstoque: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 146
              Height = 93
              Align = alLeft
              Caption = '| Escolha o Desconto |'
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
              object cxrdgrpOpcoesDesconto: TcxRadioGroup
                AlignWithMargins = True
                Left = 8
                Top = 21
                Align = alClient
                Alignment = alCenterCenter
                ParentFont = False
                Properties.Items = <
                  item
                    Caption = '[F2] - R$'
                  end
                  item
                    Caption = '[F3] - %'
                  end
                  item
                    Caption = '[F4] - Valor Total'
                  end>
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
                Height = 64
                Width = 130
              end
            end
            object grpValor: TGroupBox
              AlignWithMargins = True
              Left = 159
              Top = 7
              Width = 169
              Height = 93
              Align = alRight
              Caption = '| Digite o Valor |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object edtValor: TJvCalcEdit
                Left = 10
                Top = 42
                Width = 150
                Height = 33
                Flat = False
                ParentFlat = False
                Alignment = taCenter
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -21
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 0
                DecimalPlacesAlwaysShown = True
                OnKeyDown = edtValorKeyDown
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 248
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
