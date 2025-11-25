inherited FrmManCargaImprimir: TFrmManCargaImprimir
  Caption = 'Impress'#227'o de Carga'
  ClientHeight = 239
  ClientWidth = 396
  ExplicitWidth = 402
  ExplicitHeight = 268
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 193
    Width = 396
    ExplicitTop = 193
    ExplicitWidth = 333
    inherited btnFechar: TBitBtn
      Left = 264
      ExplicitLeft = 201
    end
    inherited btnCancelar: TBitBtn
      Left = 139
      ExplicitLeft = 76
    end
    inherited btnConfirmar: TBitBtn
      Left = 263
      ExplicitLeft = 200
    end
  end
  inherited pnlDados: TPanel
    Width = 396
    Height = 193
    ParentFont = False
    ExplicitWidth = 333
    ExplicitHeight = 193
    inherited pgcManutencao: TPageControl
      Width = 392
      Height = 189
      ExplicitWidth = 329
      ExplicitHeight = 189
      inherited tsDadosPrincipais: TTabSheet
        TabVisible = False
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 321
        ExplicitHeight = 179
        inherited pnlDadosPrincipais: TPanel
          Width = 384
          Height = 179
          ExplicitWidth = 321
          ExplicitHeight = 179
          object grp2: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 374
            Height = 169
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
            ExplicitWidth = 311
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
              ExplicitWidth = 295
              Height = 143
              Width = 358
              object chkValorTotal: TcxCheckBox
                Left = 141
                Top = 11
                Caption = 'Valor Total'
                Style.TextColor = clNavy
                TabOrder = 3
                Width = 77
              end
              object chkItens: TcxCheckBox
                Left = 236
                Top = 11
                Caption = 'Itens'
                Style.TextColor = clNavy
                TabOrder = 4
                Width = 55
              end
              object edtAjuste: TJvCalcEdit
                Left = 226
                Top = 78
                Width = 61
                Height = 21
                TabOrder = 5
                DecimalPlacesAlwaysShown = False
              end
              object chkAjuste: TcxCheckBox
                Left = 139
                Top = 78
                Caption = 'Filtrar Ajuste'
                Style.TextColor = clNavy
                TabOrder = 6
                Width = 85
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
