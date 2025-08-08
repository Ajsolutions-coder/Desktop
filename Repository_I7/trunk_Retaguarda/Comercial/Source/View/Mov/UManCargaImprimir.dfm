inherited FrmManCargaImprimir: TFrmManCargaImprimir
  Caption = 'Impress'#227'o de Carga'
  ClientHeight = 186
  ClientWidth = 345
  ExplicitWidth = 351
  ExplicitHeight = 215
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 140
    Width = 345
    ExplicitTop = 140
    ExplicitWidth = 345
    inherited btnFechar: TBitBtn
      Left = 213
      ExplicitLeft = 213
    end
    inherited btnConfirmar: TBitBtn
      Left = 212
      ExplicitLeft = 212
    end
    inherited btnCancelar: TBitBtn
      Left = 84
      ExplicitLeft = 84
    end
  end
  inherited pnlDados: TPanel
    Width = 345
    Height = 140
    ParentFont = False
    ExplicitWidth = 345
    ExplicitHeight = 140
    inherited pgcManutencao: TPageControl
      Width = 341
      Height = 136
      ActivePage = nil
      ExplicitWidth = 341
      ExplicitHeight = 136
      inherited tsDadosPrincipais: TTabSheet
        TabVisible = False
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 333
        ExplicitHeight = 126
        inherited pnlDadosPrincipais: TPanel
          Width = 333
          Height = 126
          ExplicitWidth = 333
          ExplicitHeight = 126
          object grp2: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 323
            Height = 116
            Align = alClient
            Caption = '| Op'#231#245'es de impress'#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 0
            object rdgrpOpcoes: TcxRadioGroup
              AlignWithMargins = True
              Left = 8
              Top = 18
              Align = alClient
              Alignment = alCenterCenter
              ParentFont = False
              Properties.Items = <
                item
                  Caption = 'Romaneio de Carga'
                end
                item
                  Caption = 'Romaneio de Carregamento'
                end
                item
                  Caption = 'Pedidos da Carga'
                end>
              ItemIndex = 0
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TextColor = clNavy
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 90
              Width = 307
              object chkValorTotal: TcxCheckBox
                Left = 141
                Top = 7
                Caption = 'Valor Total'
                Style.TextColor = clNavy
                TabOrder = 3
                Width = 77
              end
              object chkItens: TcxCheckBox
                Left = 236
                Top = 7
                Caption = 'Itens'
                Style.TextColor = clNavy
                TabOrder = 4
                Width = 55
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
