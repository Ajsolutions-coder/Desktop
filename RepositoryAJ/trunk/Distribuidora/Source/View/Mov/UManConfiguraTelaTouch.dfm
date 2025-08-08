inherited frmManConfiguraTelaTouch: TfrmManConfiguraTelaTouch
  Caption = 'Configura Tela Touch'
  ClientHeight = 567
  ClientWidth = 371
  ExplicitWidth = 377
  ExplicitHeight = 596
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 521
    Width = 371
    ExplicitTop = 172
    ExplicitWidth = 364
    inherited btnFechar: TBitBtn
      Left = 238
      ExplicitLeft = 231
    end
    inherited btnCancelar: TBitBtn
      Left = 113
      ExplicitLeft = 106
    end
    inherited btnConfirmar: TBitBtn
      Left = 238
      ExplicitLeft = 231
    end
  end
  inherited pnlDados: TPanel
    Width = 371
    Height = 521
    ExplicitWidth = 364
    ExplicitHeight = 172
    inherited pgcManutencao: TPageControl
      Width = 367
      Height = 517
      ExplicitWidth = 360
      ExplicitHeight = 449
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 352
        ExplicitHeight = 140
        inherited pnlDadosPrincipais: TPanel
          Width = 359
          Height = 489
          ExplicitWidth = 352
          ExplicitHeight = 140
          object grpPrincipal: TGroupBox
            Left = 2
            Top = 2
            Width = 355
            Height = 160
            Align = alTop
            Caption = '| Tela Mapa Mesa |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -21
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object grpNumero: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 30
              Width = 167
              Height = 125
              Align = alLeft
              Caption = '| Quantidade Coluna |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitLeft = -22
              ExplicitTop = 7
              ExplicitHeight = 140
              object edtColuna: TcxTextEdit
                Left = 10
                Top = 28
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.UseLeftAlignmentOnEditing = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -67
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 147
              end
            end
            object grp1: TGroupBox
              AlignWithMargins = True
              Left = 178
              Top = 30
              Width = 167
              Height = 125
              Align = alLeft
              Caption = '| Quantidade Linha |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              ExplicitLeft = 5
              ExplicitHeight = 140
              object edtLinha: TcxTextEdit
                Left = 10
                Top = 28
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.UseLeftAlignmentOnEditing = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -67
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 147
              end
            end
          end
          object grpPrincipal1: TGroupBox
            Left = 2
            Top = 162
            Width = 355
            Height = 160
            Align = alTop
            Caption = '| Tela Balc'#227'o Touch Categoria|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -21
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object grpNumero1: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 30
              Width = 167
              Height = 125
              Align = alLeft
              Caption = '| Quantidade Coluna |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitLeft = 13
              ExplicitTop = 35
              object edtColunaCategoria: TcxTextEdit
                Left = 10
                Top = 28
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.UseLeftAlignmentOnEditing = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -67
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 147
              end
            end
            object grp11: TGroupBox
              AlignWithMargins = True
              Left = 178
              Top = 30
              Width = 167
              Height = 125
              Align = alLeft
              Caption = '| Quantidade Linha |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              ExplicitLeft = 186
              ExplicitTop = 35
              object edtLinhaCategoria: TcxTextEdit
                Left = 10
                Top = 28
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.UseLeftAlignmentOnEditing = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -67
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 147
              end
            end
          end
          object grpPrincipal11: TGroupBox
            Left = 2
            Top = 322
            Width = 355
            Height = 160
            Align = alTop
            Caption = '| Tela Balc'#227'o Touch Produto|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -21
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object grpNumero11: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 30
              Width = 167
              Height = 125
              Align = alLeft
              Caption = '| Quantidade Coluna |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitHeight = 140
              object edtColunaProduto: TcxTextEdit
                Left = 10
                Top = 28
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.UseLeftAlignmentOnEditing = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -67
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 147
              end
            end
            object grp111: TGroupBox
              AlignWithMargins = True
              Left = 178
              Top = 30
              Width = 167
              Height = 125
              Align = alLeft
              Caption = '| Quantidade Linha |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              ExplicitHeight = 140
              object edtLinhaProduto: TcxTextEdit
                Left = 10
                Top = 28
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.UseLeftAlignmentOnEditing = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -67
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 147
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 304
    Top = 600
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 280
    Top = 600
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 288
    Top = 640
    PixelsPerInch = 96
  end
end
