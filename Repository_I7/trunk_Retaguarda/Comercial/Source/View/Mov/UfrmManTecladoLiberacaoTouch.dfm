inherited frmManTecladoLiberacaoTouch: TfrmManTecladoLiberacaoTouch
  Caption = 'Libera'#231#227'o Touch'
  ClientHeight = 521
  ClientWidth = 489
  Position = poMainFormCenter
  ExplicitWidth = 495
  ExplicitHeight = 550
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Align = alNone
    Enabled = False
    Visible = False
  end
  inherited pnlDados: TPanel
    Width = 489
    Height = 521
    ExplicitWidth = 489
    ExplicitHeight = 521
    inherited pgcManutencao: TPageControl
      Width = 485
      Height = 517
      ExplicitWidth = 485
      ExplicitHeight = 517
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 477
        ExplicitHeight = 489
        inherited pnlDadosPrincipais: TPanel
          Width = 477
          Height = 489
          ExplicitWidth = 477
          ExplicitHeight = 489
          object pnl1: TPanel
            Left = 2
            Top = 2
            Width = 474
            Height = 485
            Align = alLeft
            TabOrder = 0
            object pnl5: TPanel
              Left = 1
              Top = 105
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
              Top = 200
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
              Top = 295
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
              Top = 390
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
              end
            end
            object pnl6: TPanel
              Left = 1
              Top = 1
              Width = 472
              Height = 104
              Align = alTop
              ParentBackground = False
              TabOrder = 4
              object lbl1: TLabel
                Left = 1
                Top = 1
                Width = 470
                Height = 18
                Align = alTop
                Caption = 'Digite a senha:'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -15
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                ExplicitWidth = 111
              end
              object btnIncluir: TBitBtn
                AlignWithMargins = True
                Left = 316
                Top = 22
                Width = 152
                Height = 78
                Align = alRight
                Caption = 'Enter'
                Font.Charset = ANSI_CHARSET
                Font.Color = clNavy
                Font.Height = -48
                Font.Name = 'Arial Narrow'
                Font.Style = []
                Layout = blGlyphTop
                NumGlyphs = 2
                ParentFont = False
                Spacing = 0
                TabOrder = 0
                OnClick = btnIncluirClick
              end
              object edtSenha: TEdit
                AlignWithMargins = True
                Left = 4
                Top = 22
                Width = 306
                Height = 78
                Align = alClient
                Alignment = taCenter
                CharCase = ecUpperCase
                Enabled = False
                Font.Charset = ANSI_CHARSET
                Font.Color = clBlue
                Font.Height = -48
                Font.Name = 'Microsoft Sans Serif'
                Font.Style = [fsBold]
                ParentFont = False
                PasswordChar = '*'
                TabOrder = 1
                ExplicitHeight = 63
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
    Top = 527
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 96
    Top = 575
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 96
    Top = 544
    PixelsPerInch = 96
  end
end
