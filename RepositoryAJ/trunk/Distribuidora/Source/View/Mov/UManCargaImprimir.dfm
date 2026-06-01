inherited FrmManCargaImprimir: TFrmManCargaImprimir
  Caption = 'Impress'#227'o de Carga'
  ClientHeight = 256
  ClientWidth = 333
  ExplicitWidth = 349
  ExplicitHeight = 295
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 196
    Width = 333
    ExplicitTop = 179
    ExplicitWidth = 333
    inherited btnCancelar: TcxButton
      Left = 28
      LookAndFeel.SkinName = ''
      ExplicitLeft = 28
    end
    inherited btnConfirmar: TcxButton
      Left = 129
      LookAndFeel.SkinName = ''
      ExplicitLeft = 129
    end
    inherited btnFechar: TcxButton
      Left = 230
      LookAndFeel.SkinName = ''
      ExplicitLeft = 230
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 333
    Height = 196
    ParentFont = False
    ExplicitWidth = 333
    ExplicitHeight = 179
    inherited pgcManutencao: TPageControl
      Width = 329
      Height = 192
      ExplicitWidth = 329
      ExplicitHeight = 175
      inherited tsDadosPrincipais: TTabSheet
        TabVisible = False
        ExplicitTop = 6
        ExplicitWidth = 321
        ExplicitHeight = 182
        inherited pnlDadosPrincipais: TPanel
          Width = 321
          Height = 182
          ExplicitWidth = 321
          ExplicitHeight = 165
          object grp2: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 311
            Height = 172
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
            ExplicitHeight = 155
            object rdgrpOpcoes: TcxRadioGroup
              AlignWithMargins = True
              Left = 8
              Top = 18
              Align = alClient
              Alignment = alCenterCenter
              ParentFont = False
              Properties.Items = <
                item
                  Caption = '&1 - Romaneio de Carga'
                end
                item
                  Caption = '&2 - Romaneio de Carregamento'
                end
                item
                  Caption = '&3 - Pedidos da Carga'
                end
                item
                  Caption = '&4 - Acerto de Carga'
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
              ExplicitHeight = 129
              Height = 146
              Width = 295
              object chkValorTotal: TcxCheckBox
                Left = 141
                Top = 11
                Caption = 'Valor Total'
                Style.TextColor = clNavy
                TabOrder = 3
              end
              object chkItens: TcxCheckBox
                Left = 236
                Top = 11
                Caption = 'Itens'
                Style.TextColor = clNavy
                TabOrder = 0
              end
              object edtAjuste: TJvCalcEdit
                Left = 226
                Top = 78
                Width = 61
                Height = 21
                TabOrder = 1
                DecimalPlacesAlwaysShown = False
              end
              object chkAjuste: TcxCheckBox
                Left = 139
                Top = 78
                Caption = 'Filtrar Ajuste'
                Style.TextColor = clNavy
                TabOrder = 2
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
