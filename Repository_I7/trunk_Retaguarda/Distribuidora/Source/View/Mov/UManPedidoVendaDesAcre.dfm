inherited frmManPedidoVendaDesAcre: TfrmManPedidoVendaDesAcre
  Caption = 'Pedido de Venda - Desconto'
  ClientHeight = 199
  ClientWidth = 351
  ExplicitWidth = 365
  ExplicitHeight = 234
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 139
    Width = 351
    ExplicitTop = 126
    ExplicitWidth = 349
    inherited btnCancelar: TcxButton
      Left = 46
      LookAndFeel.SkinName = ''
      ExplicitLeft = 44
    end
    inherited btnConfirmar: TcxButton
      Left = 248
      LookAndFeel.SkinName = ''
      ExplicitLeft = 246
    end
    inherited btnFechar: TcxButton
      Left = 147
      LookAndFeel.SkinName = ''
      ExplicitLeft = 145
    end
  end
  inherited pnlDados: TPanel
    Width = 351
    Height = 139
    ExplicitWidth = 349
    ExplicitHeight = 126
    inherited pgcManutencao: TPageControl
      Width = 347
      Height = 135
      ExplicitWidth = 345
      ExplicitHeight = 122
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 339
        ExplicitHeight = 107
        inherited pnlDadosPrincipais: TPanel
          Width = 339
          Height = 107
          ExplicitWidth = 337
          ExplicitHeight = 94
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
            ExplicitWidth = 333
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
              ExplicitLeft = 157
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
