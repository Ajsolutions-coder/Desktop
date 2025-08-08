inherited frmManBalcaoQtdeTouch: TfrmManBalcaoQtdeTouch
  Caption = 'PDV Touch - Manuten'#231#227'o de Quantidade'
  ClientHeight = 381
  ClientWidth = 489
  ExplicitWidth = 495
  ExplicitHeight = 410
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 326
    Width = 489
    Height = 55
    ExplicitTop = 326
    ExplicitWidth = 489
    ExplicitHeight = 55
    inherited btnFechar: TBitBtn
      Left = 357
      Top = 63
      Enabled = False
      Visible = False
      ExplicitLeft = 357
      ExplicitTop = 63
    end
    inherited btnConfirmar: TBitBtn
      Left = 365
      Top = 2
      Height = 51
      Align = alRight
      Layout = blGlyphTop
      Spacing = 2
      ExplicitLeft = 356
      ExplicitTop = 61
    end
    inherited btnCancelar: TBitBtn
      Left = 365
      Top = 73
      Height = 51
      Caption = 'Sair [ESC]'
      Enabled = False
      TabStop = False
      Visible = False
      OnClick = nil
      ExplicitLeft = 365
      ExplicitTop = 73
      ExplicitHeight = 51
    end
  end
  inherited pnlDados: TPanel
    Width = 489
    Height = 326
    ExplicitWidth = 489
    ExplicitHeight = 326
    inherited pgcManutencao: TPageControl
      Width = 485
      Height = 322
      ExplicitWidth = 485
      ExplicitHeight = 322
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 477
        ExplicitHeight = 294
        inherited pnlDadosPrincipais: TPanel
          Width = 477
          Height = 294
          ExplicitWidth = 477
          ExplicitHeight = 294
          object pnlFoto: TPanel
            Left = 2
            Top = 2
            Width = 387
            Height = 290
            Align = alLeft
            TabOrder = 0
            object imgFoto: TImage
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 379
              Height = 210
              Align = alClient
              Center = True
              Stretch = True
              OnClick = imgFotoClick
              ExplicitLeft = 152
              ExplicitTop = 80
              ExplicitWidth = 105
              ExplicitHeight = 105
            end
            object pnlDescricao: TPanel
              Left = 1
              Top = 217
              Width = 385
              Height = 72
              Align = alBottom
              TabOrder = 0
              object lblDescricao: TLabel
                Left = 1
                Top = 1
                Width = 383
                Height = 70
                Align = alClient
                Alignment = taCenter
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                Layout = tlCenter
                ExplicitWidth = 4
                ExplicitHeight = 16
              end
            end
          end
          object pnlBotoes: TPanel
            Left = 389
            Top = 2
            Width = 86
            Height = 290
            Align = alClient
            TabOrder = 1
            object btnDiminui5: TBitBtn
              Left = 1
              Top = 1
              Width = 84
              Height = 48
              Align = alTop
              Caption = '-5'
              Font.Charset = ANSI_CHARSET
              Font.Color = clRed
              Font.Height = -37
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              OnClick = btnDiminui5Click
            end
            object btnDiminui3: TBitBtn
              Left = 1
              Top = 49
              Width = 84
              Height = 48
              Align = alTop
              Caption = '-3'
              Font.Charset = ANSI_CHARSET
              Font.Color = clRed
              Font.Height = -37
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              OnClick = btnDiminui3Click
            end
            object btnDiminui1: TBitBtn
              Left = 1
              Top = 97
              Width = 84
              Height = 48
              Align = alTop
              Caption = '-1'
              Font.Charset = ANSI_CHARSET
              Font.Color = clRed
              Font.Height = -37
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              OnClick = btnDiminui1Click
            end
            object btnAumenta1: TBitBtn
              Left = 1
              Top = 145
              Width = 84
              Height = 48
              Align = alTop
              Caption = '+1'
              Font.Charset = ANSI_CHARSET
              Font.Color = clGreen
              Font.Height = -37
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              NumGlyphs = 2
              ParentFont = False
              Spacing = 0
              TabOrder = 3
              OnClick = btnAumenta1Click
            end
            object btnAumenta3: TBitBtn
              Left = 1
              Top = 193
              Width = 84
              Height = 48
              Align = alTop
              Caption = '+3'
              Font.Charset = ANSI_CHARSET
              Font.Color = clGreen
              Font.Height = -37
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              NumGlyphs = 2
              ParentFont = False
              Spacing = 0
              TabOrder = 4
              OnClick = btnAumenta3Click
            end
            object btnAumenta5: TBitBtn
              Left = 1
              Top = 241
              Width = 84
              Height = 48
              Align = alTop
              Caption = '+5'
              Font.Charset = ANSI_CHARSET
              Font.Color = clGreen
              Font.Height = -37
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              Spacing = 0
              TabOrder = 5
              OnClick = btnAumenta5Click
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 232
    Top = 384
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 168
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 383
    PixelsPerInch = 96
  end
end
