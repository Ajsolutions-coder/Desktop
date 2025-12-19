inherited FrmManTecladoTouch: TFrmManTecladoTouch
  Caption = 'Teclado Touch'
  ClientHeight = 630
  ClientWidth = 486
  ExplicitWidth = 498
  ExplicitHeight = 668
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 486
    Height = 630
    ExplicitWidth = 482
    ExplicitHeight = 629
    inherited pgcManutencao: TPageControl
      Width = 482
      Height = 590
      ActivePage = tsDadosPrincipais
      ExplicitWidth = 478
      ExplicitHeight = 589
      inherited tsDadosPrincipais: TTabSheet
        ExplicitTop = 25
        ExplicitWidth = 474
        ExplicitHeight = 561
        inherited pnlDadosPrincipais: TPanel
          Width = 474
          Height = 561
          ExplicitWidth = 474
          ExplicitHeight = 561
          object btnIncluir: TBitBtn
            AlignWithMargins = True
            Left = 5
            Top = 476
            Width = 464
            Height = 80
            Align = alBottom
            Caption = 'Enter'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -64
            Font.Name = 'Arial Narrow'
            Font.Style = []
            Layout = blGlyphTop
            NumGlyphs = 2
            ParentFont = False
            Spacing = 0
            TabOrder = 0
          end
          object pnl8: TPanel
            Left = 2
            Top = 2
            Width = 470
            Height = 97
            Align = alTop
            TabOrder = 1
            object edtComanda: TJvCalcEdit
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 462
              Height = 89
              Align = alClient
              Alignment = taCenter
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -67
              Font.Name = 'Tahoma'
              Font.Style = []
              MaxValue = 999.000000000000000000
              ParentFont = False
              ShowButton = False
              TabOrder = 0
              DecimalPlacesAlwaysShown = False
            end
          end
          object pnl5: TPanel
            Left = 2
            Top = 99
            Width = 470
            Height = 95
            Align = alTop
            TabOrder = 2
            object btnNum7: TBitBtn
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 150
              Height = 87
              Align = alLeft
              Caption = '7'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -96
              Font.Name = 'Arial Narrow'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
            end
            object btnNum8: TBitBtn
              AlignWithMargins = True
              Left = 160
              Top = 4
              Width = 150
              Height = 87
              Align = alLeft
              Caption = '8'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -96
              Font.Name = 'Arial Narrow'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
            end
            object btnNum9: TBitBtn
              AlignWithMargins = True
              Left = 316
              Top = 4
              Width = 150
              Height = 87
              Align = alLeft
              Caption = '9'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -96
              Font.Name = 'Arial Narrow'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
            end
          end
          object pnl2: TPanel
            Left = 2
            Top = 194
            Width = 470
            Height = 95
            Align = alTop
            TabOrder = 3
            object btnNum4: TBitBtn
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 150
              Height = 87
              Align = alLeft
              Caption = '4'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -96
              Font.Name = 'Arial Narrow'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
            end
            object btnNum5: TBitBtn
              AlignWithMargins = True
              Left = 160
              Top = 4
              Width = 150
              Height = 87
              Align = alLeft
              Caption = '5'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -96
              Font.Name = 'Arial Narrow'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
            end
            object btnNum6: TBitBtn
              AlignWithMargins = True
              Left = 316
              Top = 4
              Width = 150
              Height = 87
              Align = alLeft
              Caption = '6'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -96
              Font.Name = 'Arial Narrow'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
            end
          end
          object pnl3: TPanel
            Left = 2
            Top = 289
            Width = 470
            Height = 95
            Align = alTop
            TabOrder = 4
            object btnNum1: TBitBtn
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 150
              Height = 87
              Align = alLeft
              Caption = '1'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -96
              Font.Name = 'Arial Narrow'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
            end
            object btnNum2: TBitBtn
              AlignWithMargins = True
              Left = 160
              Top = 4
              Width = 150
              Height = 87
              Align = alLeft
              Caption = '2'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -96
              Font.Name = 'Arial Narrow'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
            end
            object btnNum3: TBitBtn
              AlignWithMargins = True
              Left = 316
              Top = 4
              Width = 150
              Height = 87
              Align = alLeft
              Caption = '3'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -96
              Font.Name = 'Arial Narrow'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
            end
          end
          object pnl4: TPanel
            Left = 2
            Top = 384
            Width = 470
            Height = 95
            Align = alTop
            TabOrder = 5
            object btnNum0: TBitBtn
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 150
              Height = 87
              Align = alLeft
              Caption = '0'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -96
              Font.Name = 'Arial Narrow'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
            end
            object btnDelete: TBitBtn
              AlignWithMargins = True
              Left = 160
              Top = 4
              Width = 150
              Height = 87
              Align = alLeft
              Caption = 'Delete'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -48
              Font.Name = 'Arial Narrow'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
            end
            object btnSair: TBitBtn
              AlignWithMargins = True
              Left = 316
              Top = 4
              Width = 150
              Height = 87
              Align = alLeft
              Caption = 'Sair'
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -48
              Font.Name = 'Arial Narrow'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
            end
          end
        end
      end
      inherited tsCamposPersonalizados: TTabSheet
        ExplicitTop = 25
        ExplicitWidth = 474
        ExplicitHeight = 561
      end
      inherited tsFotosPadrao: TTabSheet
        ExplicitTop = 25
        ExplicitWidth = 474
        ExplicitHeight = 561
        inherited pnlFotosPadrao: TPanel
          Width = 474
          Height = 561
          ExplicitWidth = 470
          ExplicitHeight = 560
          inherited pnlControleFotoPadrao: TPanel
            Top = 523
            Width = 470
            ExplicitTop = 522
            ExplicitWidth = 466
          end
          inherited pnlFotosPadrao1: TPanel
            Width = 470
            Height = 521
            ExplicitWidth = 466
            ExplicitHeight = 520
            inherited edtPesquisaFotoPadrao: TcxTextEdit
              ExplicitWidth = 462
              Width = 466
            end
            inherited cxgrdFotosPadrao: TcxGrid
              Width = 460
              Height = 496
              ExplicitWidth = 456
              ExplicitHeight = 495
            end
          end
        end
      end
    end
    inherited pnlControles: TPanel
      Top = 592
      Width = 482
      ExplicitTop = 591
      ExplicitWidth = 478
      inherited btnCancelar: TcxButton
        Left = -17
        LookAndFeel.SkinName = ''
        ExplicitLeft = -21
      end
      inherited btnSalvar: TcxButton
        Left = 107
        LookAndFeel.SkinName = ''
        ExplicitLeft = 103
      end
      inherited btnConfirmar: TcxButton
        Left = 231
        LookAndFeel.SkinName = ''
        ExplicitLeft = 227
      end
      inherited btnFechar: TcxButton
        Left = 355
        LookAndFeel.SkinName = ''
        ExplicitLeft = 351
      end
      inherited btnProximo: TcxButton
        Left = -141
        LookAndFeel.SkinName = ''
        ExplicitLeft = -145
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxlytlkndflstCamposPersonalizados: TdxLayoutLookAndFeelList
    inherited dxlytstndrdlkndflCamposPersonalizados: TdxLayoutStandardLookAndFeel
      PixelsPerInch = 96
    end
  end
end
