inherited FrmManOrcamentoAjustaPrecoVendaItem: TFrmManOrcamentoAjustaPrecoVendaItem
  Caption = 'Ajustar Pre'#231'o de Venda Item'
  ClientHeight = 341
  ClientWidth = 550
  ExplicitWidth = 562
  ExplicitHeight = 379
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 281
    Width = 550
    ExplicitTop = 193
    ExplicitWidth = 533
    inherited btnCancelar: TcxButton
      Left = 245
      LookAndFeel.SkinName = ''
      ExplicitLeft = 228
    end
    inherited btnConfirmar: TcxButton
      Left = 346
      LookAndFeel.SkinName = ''
      ExplicitLeft = 329
    end
    inherited btnFechar: TcxButton
      Left = 447
      LookAndFeel.SkinName = ''
      ExplicitLeft = 430
    end
  end
  inherited pnlDados: TPanel
    Width = 550
    Height = 281
    ExplicitWidth = 533
    ExplicitHeight = 193
    inherited pgcManutencao: TPageControl
      Width = 546
      Height = 277
      ParentFont = False
      ExplicitWidth = 529
      ExplicitHeight = 189
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 538
        ExplicitHeight = 249
        inherited pnlDadosPrincipais: TPanel
          Width = 538
          Height = 249
          ExplicitWidth = 521
          ExplicitHeight = 161
          object jvshp1: TJvShape
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 528
            Height = 65
            Align = alTop
            Shape = stRoundRect
            ExplicitLeft = 0
            ExplicitTop = 0
            ExplicitWidth = 515
          end
          object lblProduto: TLabel
            Left = 13
            Top = 15
            Width = 500
            Height = 44
            Alignment = taCenter
            AutoSize = False
            Caption = 'Produto'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -19
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            WordWrap = True
            StyleElements = [seClient, seBorder]
          end
          object jvshp2: TJvShape
            Left = 5
            Top = 76
            Width = 261
            Height = 65
            Shape = stRoundRect
          end
          object lblTitPrecoCusto: TLabel
            Left = 70
            Top = 82
            Width = 130
            Height = 19
            Alignment = taCenter
            Caption = 'Preco de Custo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Layout = tlCenter
          end
          object JvShape1: TJvShape
            Left = 272
            Top = 76
            Width = 261
            Height = 65
            Shape = stRoundRect
          end
          object lbl2: TLabel
            Left = 339
            Top = 82
            Width = 127
            Height = 19
            Alignment = taCenter
            Caption = 'Preco de Venda'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Layout = tlCenter
          end
          object lblPrecoCusto: TLabel
            Left = 70
            Top = 107
            Width = 130
            Height = 24
            Alignment = taCenter
            AutoSize = False
            Caption = 'Preco'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -21
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Layout = tlCenter
          end
          object lblPreco: TLabel
            Left = 339
            Top = 107
            Width = 127
            Height = 24
            Alignment = taCenter
            AutoSize = False
            Caption = 'Preco'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGreen
            Font.Height = -21
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            Layout = tlCenter
            StyleElements = [seClient, seBorder]
          end
          object JvShape2: TJvShape
            Left = 5
            Top = 147
            Width = 527
            Height = 94
            Shape = stRoundRect
          end
          object edtValor: TJvCalcEdit
            Left = 22
            Top = 154
            Width = 492
            Height = 77
            BevelEdges = [beTop, beRight, beBottom]
            Flat = False
            ParentFlat = False
            ImeMode = imDisable
            Alignment = taCenter
            AutoSize = False
            BorderStyle = bsNone
            CheckOnExit = True
            Color = clWhite
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -64
            Font.Name = 'Tahoma'
            Font.Style = []
            ImageKind = ikCustom
            Anchors = [akRight, akBottom]
            ParentFont = False
            ShowButton = False
            TabOrder = 0
            ZeroEmpty = False
            DisabledTextColor = clBlack
            DecimalPlacesAlwaysShown = True
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 88
    Top = 328
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 184
    Top = 328
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 280
    Top = 328
    PixelsPerInch = 96
  end
end
