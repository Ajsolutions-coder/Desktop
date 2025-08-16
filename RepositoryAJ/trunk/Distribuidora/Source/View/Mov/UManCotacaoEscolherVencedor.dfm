inherited FrmManCotacaoEscolherVencedor: TFrmManCotacaoEscolherVencedor
  Caption = 'Escolher Vencedores'
  ClientHeight = 296
  ClientWidth = 261
  ExplicitWidth = 277
  ExplicitHeight = 335
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 236
    Width = 261
    ExplicitTop = 175
    ExplicitWidth = 261
    inherited btnCancelar: TcxButton
      Left = -40
      LookAndFeel.SkinName = ''
      ExplicitLeft = -44
    end
    inherited btnConfirmar: TcxButton
      Left = 162
      LookAndFeel.SkinName = ''
      ExplicitLeft = 158
      ExplicitTop = 2
    end
    inherited btnFechar: TcxButton
      Left = 61
      LookAndFeel.SkinName = ''
      ExplicitLeft = 57
    end
  end
  inherited pnlDados: TPanel
    Width = 261
    Height = 236
    ExplicitWidth = 261
    ExplicitHeight = 175
    inherited pgcManutencao: TPageControl
      Width = 261
      Height = 233
      ExplicitWidth = 257
      ExplicitHeight = 171
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 253
        ExplicitHeight = 205
        inherited pnlDadosPrincipais: TPanel
          Width = 253
          Height = 205
          ExplicitWidth = 249
          ExplicitHeight = 143
          object grp1: TGroupBox
            Left = 2
            Top = 2
            Width = 249
            Height = 146
            Align = alClient
            Caption = '| Op'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 245
            ExplicitHeight = 84
            object rdgrpOpcoes: TcxRadioGroup
              AlignWithMargins = True
              Left = 5
              Top = 15
              Margins.Top = 0
              Align = alClient
              Alignment = alCenterCenter
              ParentFont = False
              Properties.Items = <
                item
                  Caption = '&1 - Melhor Pre'#231'o'
                  Value = '1'
                end
                item
                  Caption = '&2 - Melhor Data  Entrega'
                  Value = '2'
                end
                item
                  Caption = '&3 - Melhor Prazo Pagamento'
                  Value = '3'
                end
                item
                  Caption = '&4 - Fornecedor Selecionado'
                  Value = '4'
                end
                item
                  Caption = '5 - Melhor Pontua'#231#227'o'
                  Value = '5'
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
              Height = 125
              Width = 235
            end
          end
          object GroupBox1: TGroupBox
            Left = 2
            Top = 147
            Width = 245
            Height = 55
            Align = alBottom
            Caption = '| Quais Produtos |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitTop = 86
            object rdgrpTodos: TcxRadioGroup
              AlignWithMargins = True
              Left = 5
              Top = 15
              Margins.Top = 0
              Align = alClient
              Alignment = alCenterCenter
              ParentFont = False
              Properties.Columns = 2
              Properties.Items = <
                item
                  Caption = 'Todos'
                  Value = 'T'
                end
                item
                  Caption = 'Sem escolhas'
                  Value = 'S'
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
              Height = 35
              Width = 235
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
