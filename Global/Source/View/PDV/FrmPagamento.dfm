object FrmPagamento: TFrmPagamento
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Finalizacao de Pagamento'
  ClientHeight = 660
  ClientWidth = 1100
  Color = 16316149
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Arial'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object pnlMain: TPanel
    Left = 0
    Top = 0
    Width = 1100
    Height = 660
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 0
    object pnlHeader: TPanel
      Left = 0
      Top = 0
      Width = 1100
      Height = 38
      Align = alTop
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object lblTitulo: TLabel
        Left = 12
        Top = 10
        Width = 182
        Height = 16
        Caption = 'Finalizacao de Pagamento'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -14
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblVendaNum: TLabel
        Left = 240
        Top = 12
        Width = 49
        Height = 14
        Caption = 'Venda #0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 2576394
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblNFCeExpresso: TLabel
        Left = 340
        Top = 12
        Width = 79
        Height = 12
        Caption = 'NFC-e Expresso'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8143884
        Font.Height = -10
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object lblOperador: TLabel
        Left = 900
        Top = 12
        Width = 42
        Height = 14
        Caption = 'Caixa 03'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlDireito: TPanel
      Left = 810
      Top = 38
      Width = 290
      Height = 622
      Align = alRight
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 1
      object pnlResumoLabel: TPanel
        Left = 0
        Top = 0
        Width = 290
        Height = 28
        Align = alTop
        BevelOuter = bvNone
        Color = clWhite
        ParentBackground = False
        TabOrder = 0
        object lblResumoLabel: TLabel
          Left = 12
          Top = 8
          Width = 98
          Height = 14
          Caption = 'Resumo da venda'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object lstItens: TListBox
        Left = 0
        Top = 28
        Width = 290
        Height = 280
        Align = alTop
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ItemHeight = 14
        ParentFont = False
        TabOrder = 1
      end
      object pnlTotais: TPanel
        Left = 0
        Top = 308
        Width = 290
        Height = 220
        Align = alTop
        BevelOuter = bvNone
        Color = clWhite
        ParentBackground = False
        TabOrder = 2
        object lblSubtotalLabel: TLabel
          Left = 12
          Top = 8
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
          Left = 190
          Top = 8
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
          Top = 28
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
          Left = 190
          Top = 28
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
          Top = 48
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
          Left = 190
          Top = 48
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
          Top = 80
          Width = 290
          Height = 140
          Align = alBottom
          BevelOuter = bvNone
          Color = clWhite
          ParentBackground = False
          TabOrder = 0
          object lblTotalLabel: TLabel
            Left = 12
            Top = 8
            Width = 33
            Height = 16
            Caption = 'Total'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -14
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblTotalValor: TLabel
            Left = 12
            Top = 28
            Width = 76
            Height = 26
            Caption = 'R$ 0,00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 8143884
            Font.Height = -22
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblPagoLabel: TLabel
            Left = 12
            Top = 68
            Width = 29
            Height = 15
            Caption = 'Pago'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
          end
          object lblPagoValor: TLabel
            Left = 180
            Top = 68
            Width = 45
            Height = 16
            Caption = 'R$ 0,00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 7697693
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblFaltaTrocoLabel: TLabel
            Left = 12
            Top = 90
            Width = 27
            Height = 15
            Caption = 'Falta'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
          end
          object lblFaltaTrocoValor: TLabel
            Left = 180
            Top = 90
            Width = 45
            Height = 16
            Caption = 'R$ 0,00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 2960803
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
        end
      end
      object pnlBotoes: TPanel
        Left = 0
        Top = 528
        Width = 290
        Height = 94
        Align = alBottom
        BevelOuter = bvNone
        Color = clWhite
        ParentBackground = False
        TabOrder = 3
        object btnConfirmar: TButton
          Left = 10
          Top = 8
          Width = 270
          Height = 40
          Caption = 'Confirmar pagamento'
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -14
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = btnConfirmarClick
        end
        object btnVoltar: TButton
          Left = 10
          Top = 54
          Width = 270
          Height = 30
          Caption = 'Voltar ao PDV'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnClick = btnVoltarClick
        end
      end
    end
    object pnlEsquerdo: TPanel
      Left = 0
      Top = 38
      Width = 810
      Height = 622
      Align = alClient
      BevelOuter = bvNone
      Color = 16316149
      ParentBackground = False
      TabOrder = 2
      object pnlFormasLabel: TPanel
        Left = 0
        Top = 0
        Width = 810
        Height = 28
        Align = alTop
        BevelOuter = bvNone
        Color = 16316149
        ParentBackground = False
        TabOrder = 0
        object lblFormasLabel: TLabel
          Left = 12
          Top = 8
          Width = 318
          Height = 14
          Caption = 'Formas de pagamento '#226#8364#8221' conforme cadastro do sistema'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object pnlFormas: TFlowPanel
        Left = 0
        Top = 28
        Width = 810
        Height = 100
        Align = alTop
        AutoSize = True
        BevelOuter = bvNone
        Color = 16316149
        ParentBackground = False
        TabOrder = 1
      end
      object pnlPagLabel: TPanel
        Left = 0
        Top = 128
        Width = 810
        Height = 28
        Align = alTop
        BevelOuter = bvNone
        Color = 16316149
        ParentBackground = False
        TabOrder = 2
        object lblPagLabel: TLabel
          Left = 12
          Top = 8
          Width = 136
          Height = 14
          Caption = 'Pagamentos informados'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object grdPagamentos: TcxGrid
        Left = 0
        Top = 156
        Width = 810
        Height = 220
        Align = alTop
        TabOrder = 3
        object grdPagView: TcxGridTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsData.Editing = False
          object colPagForma: TcxGridColumn
            Caption = 'Forma'
            Width = 140
          end
          object colPagTpag: TcxGridColumn
            Caption = 'tPag NF-e'
            Width = 90
          end
          object colPagVlRecebido: TcxGridColumn
            Caption = 'Vl. Recebido'
            HeaderAlignmentHorz = taRightJustify
            Width = 100
          end
          object colPagAcrescDesc: TcxGridColumn
            Caption = 'Acr./Desc.'
            HeaderAlignmentHorz = taRightJustify
            Width = 80
          end
          object colPagParcelas: TcxGridColumn
            Caption = 'Parcelas'
            HeaderAlignmentHorz = taRightJustify
            Width = 65
          end
          object colPagTotal: TcxGridColumn
            Caption = 'Total'
            HeaderAlignmentHorz = taRightJustify
            Width = 90
          end
          object colPagAcao: TcxGridColumn
            Width = 30
          end
        end
        object grdPagLevel: TcxGridLevel
          GridView = grdPagView
        end
      end
      object pnlTrocoArea: TPanel
        Left = 0
        Top = 376
        Width = 810
        Height = 120
        Align = alTop
        BevelOuter = bvNone
        Color = 16316149
        ParentBackground = False
        TabOrder = 4
        Visible = False
        object lblTrocoTitulo: TLabel
          Left = 12
          Top = 6
          Width = 116
          Height = 14
          Caption = 'Conferencia de troco'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object pnlTrocoDados: TPanel
          Left = 8
          Top = 24
          Width = 794
          Height = 80
          BevelOuter = bvNone
          Color = clWhite
          ParentBackground = False
          TabOrder = 0
          object lblTotalVendaLabel: TLabel
            Left = 12
            Top = 12
            Width = 78
            Height = 14
            Caption = 'Total da venda'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblTotalVendaValor: TLabel
            Left = 12
            Top = 30
            Width = 51
            Height = 18
            Caption = 'R$ 0,00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -15
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblRecebidoLabel: TLabel
            Left = 220
            Top = 12
            Width = 78
            Height = 14
            Caption = 'Total recebido'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblRecebidoValor: TLabel
            Left = 220
            Top = 30
            Width = 51
            Height = 18
            Caption = 'R$ 0,00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 7697693
            Font.Height = -15
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblTrocoLabel: TLabel
            Left = 440
            Top = 12
            Width = 31
            Height = 14
            Caption = 'Troco'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblTrocoValor: TLabel
            Left = 440
            Top = 30
            Width = 51
            Height = 18
            Caption = 'R$ 0,00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 7697693
            Font.Height = -15
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblNFCeHint: TLabel
            Left = 440
            Top = 52
            Width = 148
            Height = 12
            Caption = 'vTroco - XML NFC-e (NT 2016.002)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 8947848
            Font.Height = -9
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
          end
        end
      end
    end
  end
  object qryFormas: TFDQuery
    Left = 40
    Top = 620
  end
  object qryItens: TFDQuery
    Left = 100
    Top = 620
  end
  object qryGravaPag: TFDQuery
    Left = 160
    Top = 620
  end
end
