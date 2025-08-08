inherited frmManQtdeConferencia: TfrmManQtdeConferencia
  Caption = 'Manuten'#231#227'o de Confer'#234'ncia Pedido Tablet'
  ClientHeight = 235
  ExplicitWidth = 639
  ExplicitHeight = 264
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 189
  end
  inherited pnlDados: TPanel
    Height = 189
    inherited pgcManutencao: TPageControl
      Height = 185
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Height = 157
          object Panel1: TPanel
            Left = 2
            Top = 2
            Width = 617
            Height = 153
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            ParentBackground = False
            ShowCaption = False
            TabOrder = 0
            ExplicitLeft = -1
            ExplicitTop = 4
            ExplicitHeight = 358
            object pnlFoto: TPanel
              Left = 2
              Top = 2
              Width = 613
              Height = 149
              Align = alClient
              TabOrder = 0
              ExplicitWidth = 295
              ExplicitHeight = 251
              object lblDescricao: TLabel
                AlignWithMargins = True
                Left = 4
                Top = 4
                Width = 525
                Height = 141
                Align = alClient
                Alignment = taCenter
                Color = clWindow
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -21
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Transparent = False
                Layout = tlCenter
                ExplicitWidth = 6
                ExplicitHeight = 25
              end
              object pnlBotoes: TPanel
                Left = 532
                Top = 1
                Width = 80
                Height = 147
                Align = alRight
                TabOrder = 0
                ExplicitLeft = 1
                ExplicitHeight = 159
                object btnDiminui5: TBitBtn
                  Left = 1
                  Top = 1
                  Width = 78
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
                  ExplicitWidth = 609
                end
                object btnDiminui3: TBitBtn
                  Left = 1
                  Top = 49
                  Width = 78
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
                  ExplicitWidth = 609
                end
                object btnDiminui1: TBitBtn
                  Left = 1
                  Top = 97
                  Width = 78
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
                  ExplicitWidth = 609
                end
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 216
    Top = 392
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 144
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 384
    PixelsPerInch = 96
  end
end
