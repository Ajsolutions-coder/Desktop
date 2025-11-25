inherited FrmManCargaImprimir: TFrmManCargaImprimir
  Caption = 'Impress'#227'o de Carga'
  ClientHeight = 239
  ClientWidth = 333
  ExplicitWidth = 339
  ExplicitHeight = 268
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 193
    Width = 333
    ExplicitTop = 193
    ExplicitWidth = 333
    inherited btnFechar: TBitBtn
      Left = 204
      Top = 9
      ExplicitLeft = 204
      ExplicitTop = 9
    end
    inherited btnCancelar: TBitBtn
      Left = 76
      ExplicitLeft = 76
    end
    inherited btnConfirmar: TBitBtn
      Left = 204
      ExplicitLeft = 204
    end
  end
  inherited pnlDados: TPanel
    Width = 333
    Height = 193
    ParentFont = False
    ExplicitWidth = 333
    ExplicitHeight = 193
    inherited pgcManutencao: TPageControl
      Width = 329
      Height = 189
      ActivePage = nil
      ExplicitWidth = 329
      ExplicitHeight = 189
      inherited tsDadosPrincipais: TTabSheet
        TabVisible = False
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 321
        ExplicitHeight = 179
        inherited pnlDadosPrincipais: TPanel
          Width = 321
          Height = 179
          ExplicitWidth = 321
          ExplicitHeight = 179
          object grp2: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 311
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
            object rdgrpOpcoes: TcxRadioGroup
              AlignWithMargins = True
              Left = 8
              Top = 18
              Align = alClient
              Alignment = alCenterCenter
              ParentFont = False
              Properties.Items = <
                item
                  Caption = '&1 - Romaneio de Carregamento'
                end
                item
                  Caption = '&2 - Resumo dos Itens'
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
              ExplicitLeft = 10
              ExplicitTop = 20
              Height = 143
              Width = 295
              object edtAjuste: TJvCalcEdit
                Left = 226
                Top = 78
                Width = 61
                Height = 21
                TabOrder = 4
                DecimalPlacesAlwaysShown = False
              end
              object chkAjuste: TcxCheckBox
                Left = 139
                Top = 78
                Caption = 'Filtrar Ajuste'
                Style.TextColor = clNavy
                TabOrder = 5
                Width = 85
              end
              object chkSemGrade: TcxCheckBox
                Left = 139
                Top = 43
                Caption = 'Sem Grade'
                Style.TextColor = clNavy
                TabOrder = 2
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
