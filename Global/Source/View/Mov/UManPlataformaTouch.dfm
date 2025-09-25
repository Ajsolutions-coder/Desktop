inherited frmManPlataformaTouch: TfrmManPlataformaTouch
  Caption = 'Escolha a Plataforma'
  ClientHeight = 306
  ExplicitWidth = 639
  ExplicitHeight = 335
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 260
    Enabled = False
    Visible = False
  end
  inherited pnlDados: TPanel
    Height = 260
    inherited pgcManutencao: TPageControl
      Height = 256
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Height = 228
          object pnlCategoria: TPanel
            Left = 2
            Top = 2
            Width = 617
            Height = 224
            Align = alTop
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentBackground = False
            ParentFont = False
            TabOrder = 0
            ExplicitLeft = 4
            ExplicitTop = 10
            object lbl3: TLabel
              Left = 1
              Top = 1
              Width = 615
              Height = 24
              Align = alTop
              Alignment = taCenter
              AutoSize = False
              Caption = 'Plataforma'
              Color = clYellow
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlue
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = False
              Layout = tlCenter
              ExplicitWidth = 738
            end
            object dbctrlgrdPlataforma: TDBCtrlGrid
              AlignWithMargins = True
              Left = 4
              Top = 28
              Width = 609
              Height = 192
              Align = alClient
              ColCount = 8
              Color = clBtnFace
              DataSource = DMOrcamento.dsLISTA_PLATAFORMA
              PanelBorder = gbNone
              PanelHeight = 96
              PanelWidth = 74
              ParentColor = False
              TabOrder = 0
              RowCount = 2
              SelectedColor = 13296895
              OnPaintPanel = dbctrlgrdPlataformaPaintPanel
              ExplicitWidth = 537
              object imgPlataforma: TImage
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 68
                Height = 67
                Align = alClient
                Center = True
                Stretch = True
                ExplicitWidth = 65
                ExplicitHeight = 73
              end
              object cxdblblDEL_NOME: TcxDBLabel
                AlignWithMargins = True
                Left = 3
                Top = 76
                Align = alBottom
                DataBinding.DataField = 'DEL_NOME'
                DataBinding.DataSource = DMOrcamento.dsLISTA_PLATAFORMA
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.Alignment.Vert = taVCenter
                Properties.WordWrap = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clNavy
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                ExplicitWidth = 53
                Height = 17
                Width = 68
                AnchorX = 37
                AnchorY = 85
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 256
    Top = 408
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 160
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 96
    Top = 424
    PixelsPerInch = 96
  end
end
