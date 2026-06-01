object FrmPDV: TFrmPDV
  Left = 0
  Top = 0
  Caption = 'PDV - AJ Solutions'
  ClientHeight = 660
  ClientWidth = 1200
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Arial'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyPress = FormKeyPress
  OnResize = FormResize
  TextHeight = 15
  object pnlMain: TPanel
    Left = 0
    Top = 0
    Width = 1200
    Height = 660
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 0
    object pnlDireito: TPanel
      Left = 940
      Top = 0
      Width = 260
      Height = 660
      Align = alRight
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 1
      object pnlImagem: TPanel
        Left = 0
        Top = 0
        Width = 260
        Height = 470
        Align = alClient
        BevelOuter = bvNone
        Color = clWhite
        ParentBackground = False
        TabOrder = 0
        object imgProduto: TImage
          Left = 0
          Top = 0
          Width = 260
          Height = 470
          Align = alClient
          Center = True
          Proportional = True
          Stretch = True
          ExplicitLeft = 10
          ExplicitTop = 10
          ExplicitWidth = 240
          ExplicitHeight = 340
        end
      end
      object pnlTotais: TPanel
        Left = 0
        Top = 470
        Width = 260
        Height = 190
        Align = alBottom
        BevelOuter = bvNone
        Color = clWhite
        ParentBackground = False
        TabOrder = 1
        object lblItensLabel: TLabel
          Left = 12
          Top = 8
          Width = 23
          Height = 14
          Caption = 'Itens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object lblItensValor: TLabel
          Left = 200
          Top = 8
          Width = 6
          Height = 14
          Caption = '0'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblSubtotalLabel: TLabel
          Left = 12
          Top = 28
          Width = 39
          Height = 14
          Caption = 'Subtotal'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object lblSubtotalValor: TLabel
          Left = 140
          Top = 28
          Width = 37
          Height = 14
          Caption = 'R$ 0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblDescontoLabel: TLabel
          Left = 12
          Top = 48
          Width = 46
          Height = 14
          Caption = 'Desconto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          Visible = False
        end
        object lblDescontoValor: TLabel
          Left = 140
          Top = 48
          Width = 37
          Height = 14
          Caption = 'R$ 0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 1144576
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Visible = False
        end
        object lblAcrescimoLabel: TLabel
          Left = 12
          Top = 68
          Width = 52
          Height = 14
          Caption = 'Acrescimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          Visible = False
        end
        object lblAcrescimoValor: TLabel
          Left = 140
          Top = 68
          Width = 37
          Height = 14
          Caption = 'R$ 0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 741253
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Visible = False
        end
        object pnlTotalDestaque: TPanel
          Left = 0
          Top = 100
          Width = 260
          Height = 90
          Align = alBottom
          BevelOuter = bvNone
          Color = clWhite
          ParentBackground = False
          TabOrder = 0
          object lblTotalLabel: TLabel
            Left = 12
            Top = 12
            Width = 31
            Height = 16
            Caption = 'Total'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblTotalValor: TLabel
            Left = 12
            Top = 30
            Width = 83
            Height = 29
            Caption = 'R$ 0,00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 8143884
            Font.Height = -24
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
        end
      end
    end
    object pnlEsquerdo: TPanel
      Left = 0
      Top = 0
      Width = 940
      Height = 660
      Align = alClient
      BevelOuter = bvNone
      Color = 16316149
      ParentBackground = False
      TabOrder = 0
      object pnlScan: TPanel
        Left = 0
        Top = 0
        Width = 940
        Height = 44
        Align = alTop
        BevelOuter = bvNone
        Color = clWhite
        ParentBackground = False
        TabOrder = 0
        DesignSize = (
          940
          44)
        object imgScanIcon: TImage
          Left = 8
          Top = 4
          Width = 36
          Height = 36
          Stretch = True
        end
        object lblScanHint: TLabel
          Left = 880
          Top = 14
          Width = 46
          Height = 13
          Caption = 'Enter / F2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -10
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object edtCodigoBarras: TEdit
          Left = 52
          Top = 7
          Width = 820
          Height = 24
          Anchors = [akLeft, akTop, akRight]
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -14
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          TextHint = 'Codigo de barras ou descricao do produto...'
          OnKeyDown = edtCodigoBarrasKeyDown
          OnKeyPress = edtCodigoBarrasKeyPress
        end
      end
      object pnlGrid: TPanel
        Left = 0
        Top = 44
        Width = 940
        Height = 526
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object grdItens: TcxGrid
          Left = 0
          Top = 0
          Width = 940
          Height = 526
          Align = alClient
          TabOrder = 0
          object grdItensView: TcxGridTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCustomDrawCell = grdItensViewCustomDrawCell
            OnFocusedRecordChanged = grdItensViewFocusedRecordChanged
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsData.Editing = False
            object colSeq: TcxGridColumn
              Caption = '#'
              Width = 40
            end
            object colCodProduto: TcxGridColumn
              Caption = 'Cod. Produto'
              Width = 110
            end
            object colDescricao: TcxGridColumn
              Caption = 'Descricao do Produto'
              Width = 220
            end
            object colUnidade: TcxGridColumn
              Caption = 'Un'
              HeaderAlignmentHorz = taCenter
              Width = 44
            end
            object colQuantidade: TcxGridColumn
              Caption = 'Qtd'
              HeaderAlignmentHorz = taRightJustify
              Width = 52
            end
            object colVlUnitario: TcxGridColumn
              Caption = 'Vl. Unit.'
              HeaderAlignmentHorz = taRightJustify
              Width = 76
            end
            object colDesconto: TcxGridColumn
              Caption = 'Desconto'
              HeaderAlignmentHorz = taRightJustify
              Width = 72
            end
            object colAcrescimo: TcxGridColumn
              Caption = 'Acrescimo'
              HeaderAlignmentHorz = taRightJustify
              Width = 72
            end
            object colVlTotal: TcxGridColumn
              Caption = 'Vl. Total'
              HeaderAlignmentHorz = taRightJustify
              Width = 80
            end
          end
          object grdItensLevel: TcxGridLevel
            GridView = grdItensView
          end
        end
      end
      object pnlRodape: TPanel
        Left = 0
        Top = 570
        Width = 940
        Height = 90
        Align = alBottom
        BevelOuter = bvNone
        Color = clWhite
        ParentBackground = False
        TabOrder = 2
        object pnlCliente: TPanel
          Left = 0
          Top = 0
          Width = 940
          Height = 32
          Align = alTop
          BevelOuter = bvNone
          Color = clWhite
          ParentBackground = False
          TabOrder = 0
          object imgClienteIcon: TImage
            Left = 8
            Top = 7
            Width = 18
            Height = 18
          end
          object lblClienteLabel: TLabel
            Left = 32
            Top = 9
            Width = 42
            Height = 14
            Caption = 'Cliente:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblClienteNome: TLabel
            Left = 82
            Top = 9
            Width = 115
            Height = 15
            Caption = '0 - Consumidor Final'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object btnIdentificarCliente: TButton
            Left = 820
            Top = 4
            Width = 100
            Height = 24
            Caption = 'Identificar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnClick = btnIdentificarClienteClick
          end
        end
        object pnlAcoes: TPanel
          Left = 0
          Top = 32
          Width = 940
          Height = 58
          Align = alClient
          BevelOuter = bvNone
          Color = clWhite
          ParentBackground = False
          TabOrder = 1
          object btnExcluirItem: TSpeedButton
            Left = 8
            Top = 6
            Width = 140
            Height = 46
            Caption = 'Excluir Item'#13#10'[F10]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 2960803
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
            OnClick = btnExcluirItemClick
          end
          object btnDesconto: TSpeedButton
            Left = 156
            Top = 6
            Width = 140
            Height = 46
            Caption = 'Desconto'#13#10'[F6]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
            OnClick = btnDescontoClick
          end
          object btnAcrescimo: TSpeedButton
            Left = 304
            Top = 6
            Width = 140
            Height = 46
            Caption = 'Acrescimo'#13#10'[F7]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
            OnClick = btnAcrescimoClick
          end
          object btnSangria: TSpeedButton
            Left = 452
            Top = 6
            Width = 140
            Height = 46
            Caption = 'Sangria'#13#10'[Ctrl+R]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
            OnClick = btnSangriaClick
          end
          object btnMaisOpcoes: TSpeedButton
            Left = 600
            Top = 6
            Width = 140
            Height = 46
            Caption = 'Mais Opcoes'#13#10'[Ctrl+A]'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
          end
        end
      end
    end
  end
  object qryItens: TFDQuery
    Left = 184
    Top = 440
  end
  object dsItens: TDataSource
    DataSet = qryItens
    Left = 84
    Top = 416
  end
  object qryProduto: TFDQuery
    Left = 184
    Top = 376
  end
end
