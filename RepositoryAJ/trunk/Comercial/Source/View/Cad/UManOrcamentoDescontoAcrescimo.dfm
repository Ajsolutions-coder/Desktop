inherited frmManOrcamentoDescontoAcrescimo: TfrmManOrcamentoDescontoAcrescimo
  Caption = ''
  ClientHeight = 388
  ClientWidth = 621
  ExplicitWidth = 633
  ExplicitHeight = 426
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 328
    Width = 621
    ExplicitTop = 371
    ExplicitWidth = 621
    inherited btnCancelar: TcxButton
      Left = 238
      Width = 140
      LookAndFeel.SkinName = ''
      ExplicitLeft = 234
      ExplicitWidth = 140
    end
    inherited btnConfirmar: TcxButton
      Left = 479
      Width = 140
      LookAndFeel.SkinName = ''
      ExplicitLeft = 485
      ExplicitTop = 4
      ExplicitWidth = 140
    end
    inherited btnFechar: TcxButton
      Left = 378
      LookAndFeel.SkinName = ''
      ExplicitLeft = 374
    end
  end
  inherited pnlDados: TPanel
    Width = 621
    Height = 328
    ExplicitWidth = 617
    ExplicitHeight = 346
    inherited pgcManutencao: TPageControl
      Width = 617
      Height = 324
      ExplicitTop = 0
      ExplicitWidth = 617
      ExplicitHeight = 343
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 609
        ExplicitHeight = 296
        inherited pnlDadosPrincipais: TPanel
          Width = 609
          Height = 296
          BevelInner = bvNone
          BevelOuter = bvNone
          ExplicitWidth = 605
          ExplicitHeight = 314
          object jvshp1: TJvShape
            AlignWithMargins = True
            Left = 3
            Top = 3
            Width = 603
            Height = 65
            Align = alTop
            Brush.Color = 16311004
            Shape = stRoundRect
            ExplicitLeft = 1
          end
          object lblDescricao: TLabel
            Left = 10
            Top = 14
            Width = 590
            Height = 43
            Alignment = taCenter
            Anchors = [akTop, akRight]
            AutoSize = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -21
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Layout = tlCenter
          end
          object jvshp3: TJvShape
            AlignWithMargins = True
            Left = 3
            Top = 217
            Width = 603
            Height = 76
            Align = alBottom
            Shape = stRoundRect
            ExplicitLeft = 0
            ExplicitTop = 312
            ExplicitWidth = 609
          end
          object pnlTipo: TPanel
            Left = 0
            Top = 71
            Width = 609
            Height = 160
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            ExplicitWidth = 605
            object jvshp2: TJvShape
              AlignWithMargins = True
              Left = 1
              Top = 1
              Width = 605
              Height = 157
              Shape = stRoundRect
            end
            object rgTipo: TcxRadioGroup
              AlignWithMargins = True
              Left = 15
              Top = 5
              Margins.Left = 15
              Margins.Top = 5
              Margins.Bottom = 5
              Align = alLeft
              Alignment = alCenterCenter
              ParentBackground = False
              ParentColor = False
              ParentFont = False
              Properties.Items = <
                item
                  Caption = '[F2] - Valor '
                end
                item
                  Caption = '[F3] - Percentual'
                end
                item
                  Caption = '[F4] - Total'
                end>
              ItemIndex = 0
              Style.BorderColor = clWhite
              Style.BorderStyle = ebsNone
              Style.Color = clWhite
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -21
              Style.Font.Name = 'Arial'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Height = 150
              Width = 561
            end
          end
          object edtValor: TJvCalcEdit
            Left = 33
            Top = 223
            Width = 543
            Height = 66
            Alignment = taCenter
            BorderStyle = bsNone
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -48
            Font.Name = 'Tahoma'
            Font.Style = []
            Anchors = [akBottom]
            ParentFont = False
            ShowButton = False
            TabOrder = 1
            DecimalPlacesAlwaysShown = True
            OnChange = edtValorChange
            OnKeyDown = edtValorKeyDown
            ExplicitTop = 241
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 256
    Top = 448
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 24
    Top = 456
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 80
    Top = 464
    PixelsPerInch = 96
  end
end
