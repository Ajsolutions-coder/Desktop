inherited frmManTecladoVendedorTouch: TfrmManTecladoVendedorTouch
  Caption = 'Teclado Vendedor'
  ClientHeight = 418
  ClientWidth = 723
  Position = poMainFormCenter
  ExplicitWidth = 729
  ExplicitHeight = 447
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Align = alNone
    Enabled = False
    Visible = False
  end
  inherited pnlDados: TPanel
    Width = 723
    Height = 418
    ExplicitWidth = 723
    ExplicitHeight = 418
    inherited pgcManutencao: TPageControl
      Width = 719
      Height = 414
      ExplicitWidth = 719
      ExplicitHeight = 414
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 711
        ExplicitHeight = 386
        inherited pnlDadosPrincipais: TPanel
          Width = 711
          Height = 386
          ExplicitWidth = 711
          ExplicitHeight = 386
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 474
            Height = 382
            Align = alLeft
            TabOrder = 0
            object pnl5: TPanel
              Left = 1
              Top = 1
              Width = 472
              Height = 95
              Align = alTop
              ParentBackground = False
              TabOrder = 0
              object btnNum7: TBitBtn
                AlignWithMargins = True
                Left = 4
                Top = 4
                Width = 150
                Height = 87
                Align = alLeft
                Caption = '7'
                Font.Charset = ANSI_CHARSET
                Font.Color = clNavy
                Font.Height = -96
                Font.Name = 'Arial Narrow'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                OnClick = btnNum7Click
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
                Font.Color = clNavy
                Font.Height = -96
                Font.Name = 'Arial Narrow'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                OnClick = btnNum8Click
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
                Font.Color = clNavy
                Font.Height = -96
                Font.Name = 'Arial Narrow'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
                OnClick = btnNum9Click
              end
            end
            object pnl2: TPanel
              Left = 1
              Top = 96
              Width = 472
              Height = 95
              Align = alTop
              ParentBackground = False
              TabOrder = 1
              object btnNum4: TBitBtn
                AlignWithMargins = True
                Left = 4
                Top = 4
                Width = 150
                Height = 87
                Align = alLeft
                Caption = '4'
                Font.Charset = ANSI_CHARSET
                Font.Color = clNavy
                Font.Height = -96
                Font.Name = 'Arial Narrow'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                OnClick = btnNum4Click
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
                Font.Color = clNavy
                Font.Height = -96
                Font.Name = 'Arial Narrow'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                OnClick = btnNum5Click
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
                Font.Color = clNavy
                Font.Height = -96
                Font.Name = 'Arial Narrow'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
                OnClick = btnNum6Click
              end
            end
            object pnl3: TPanel
              Left = 1
              Top = 191
              Width = 472
              Height = 95
              Align = alTop
              ParentBackground = False
              TabOrder = 2
              object btnNum1: TBitBtn
                AlignWithMargins = True
                Left = 4
                Top = 4
                Width = 150
                Height = 87
                Align = alLeft
                Caption = '1'
                Font.Charset = ANSI_CHARSET
                Font.Color = clNavy
                Font.Height = -96
                Font.Name = 'Arial Narrow'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                OnClick = btnNum1Click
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
                Font.Color = clNavy
                Font.Height = -96
                Font.Name = 'Arial Narrow'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                OnClick = btnNum2Click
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
                Font.Color = clNavy
                Font.Height = -96
                Font.Name = 'Arial Narrow'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
                OnClick = btnNum3Click
              end
            end
            object pnl4: TPanel
              Left = 1
              Top = 286
              Width = 472
              Height = 95
              Align = alTop
              ParentBackground = False
              TabOrder = 3
              object btnNum0: TBitBtn
                AlignWithMargins = True
                Left = 4
                Top = 4
                Width = 150
                Height = 87
                Align = alLeft
                Caption = '0'
                Font.Charset = ANSI_CHARSET
                Font.Color = clNavy
                Font.Height = -96
                Font.Name = 'Arial Narrow'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                OnClick = btnNum0Click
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
                Font.Color = clNavy
                Font.Height = -48
                Font.Name = 'Arial Narrow'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
                OnClick = btnSairClick
                ExplicitLeft = 160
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
                Font.Color = clNavy
                Font.Height = -48
                Font.Name = 'Arial Narrow'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                OnClick = btnDeleteClick
                ExplicitLeft = 168
                ExplicitTop = 8
              end
            end
          end
          object pnl9: TPanel
            Left = 476
            Top = 2
            Width = 233
            Height = 382
            Align = alClient
            TabOrder = 1
            object pnl6: TPanel
              Left = 1
              Top = 1
              Width = 231
              Height = 190
              Align = alTop
              Enabled = False
              ParentBackground = False
              TabOrder = 0
              object lbl1: TLabel
                Left = 1
                Top = 1
                Width = 229
                Height = 18
                Align = alTop
                Caption = 'N'#250'mero Gar'#231'om'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -15
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ExplicitWidth = 120
              end
              object edtVendedor: TJvCalcEdit
                AlignWithMargins = True
                Left = 4
                Top = 22
                Width = 223
                Height = 164
                Align = alClient
                Alignment = taCenter
                Color = clWhite
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -107
                Font.Name = 'Tahoma'
                Font.Style = []
                MaxValue = 999.000000000000000000
                ParentFont = False
                ShowButton = False
                TabOrder = 0
                DecimalPlacesAlwaysShown = False
                ExplicitHeight = 137
              end
            end
            object pnl7: TPanel
              Left = 1
              Top = 191
              Width = 231
              Height = 190
              Align = alTop
              ParentBackground = False
              TabOrder = 1
              object btnIncluir: TBitBtn
                AlignWithMargins = True
                Left = 4
                Top = 4
                Width = 223
                Height = 182
                Align = alClient
                Caption = 'Enter'
                Font.Charset = ANSI_CHARSET
                Font.Color = clNavy
                Font.Height = -64
                Font.Name = 'Arial Narrow'
                Font.Style = []
                Layout = blGlyphTop
                NumGlyphs = 2
                ParentFont = False
                Spacing = 0
                TabOrder = 0
                OnClick = btnIncluirClick
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    EnterAsTab = False
    Left = 96
    Top = 440
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 96
    Top = 488
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 96
    Top = 544
    PixelsPerInch = 96
  end
end
