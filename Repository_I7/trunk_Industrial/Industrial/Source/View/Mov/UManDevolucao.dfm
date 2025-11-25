inherited frmManDevolucao: TfrmManDevolucao
  Caption = 'Manuten'#231#227'o de Devolu'#231#227'o'
  ClientHeight = 663
  ClientWidth = 1261
  ExplicitTop = -152
  ExplicitWidth = 1267
  ExplicitHeight = 692
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel [0]
    Width = 1261
    Height = 617
    ExplicitWidth = 1261
    ExplicitHeight = 617
    inherited pgcManutencao: TPageControl
      Width = 1257
      Height = 613
      ExplicitWidth = 1257
      ExplicitHeight = 613
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 1249
        ExplicitHeight = 585
        inherited pnlDadosPrincipais: TPanel
          Width = 1249
          Height = 585
          ExplicitWidth = 1249
          ExplicitHeight = 585
          object pnlItens: TPanel
            Left = 2
            Top = 105
            Width = 1245
            Height = 478
            Margins.Top = 0
            Align = alClient
            BevelOuter = bvNone
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentBackground = False
            ParentFont = False
            ShowCaption = False
            TabOrder = 1
            object pnlControlesItens: TPanel
              Left = 0
              Top = 426
              Width = 1245
              Height = 52
              Align = alBottom
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Caption = 'pnlControlesItens'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowCaption = False
              TabOrder = 2
              object lbl13: TLabel
                Left = 833
                Top = 3
                Width = 91
                Height = 13
                Caption = 'Total Devolu'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label1: TLabel
                Left = 698
                Top = 3
                Width = 70
                Height = 13
                Caption = 'Total Pedido'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label8: TLabel
                Left = 968
                Top = 3
                Width = 86
                Height = 13
                Caption = 'Total Comiss'#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object Label10: TLabel
                Left = 1103
                Top = 3
                Width = 57
                Height = 13
                Caption = 'Saldo Flex'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object dbedtDEV_TOTAL_DEVOLUCAO: TcxDBCurrencyEdit
                Left = 833
                Top = 19
                DataBinding.DataField = 'DEV_TOTAL_DEVOLUCAO'
                DataBinding.DataSource = DMDevolucao.dsTB_DEVOLUCAO
                ParentFont = False
                Properties.DisplayFormat = ',0.00'
                Properties.ReadOnly = True
                Style.BorderColor = clWindowFrame
                Style.BorderStyle = ebsFlat
                Style.Color = clCream
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clBlue
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.HotTrack = True
                Style.Shadow = False
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 129
              end
              object edtTotalPedido: TcxCurrencyEdit
                Left = 698
                Top = 19
                ParentFont = False
                Properties.Alignment.Horz = taRightJustify
                Properties.DisplayFormat = ',0.00;-,0.00'
                Properties.ReadOnly = True
                Style.Color = clCream
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clBlue
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.TextColor = clBlue
                Style.TextStyle = [fsBold]
                Style.IsFontAssigned = True
                StyleDisabled.Color = clCream
                StyleDisabled.TextColor = clBlue
                TabOrder = 1
                Width = 129
              end
              object dbedtDEV_VALOR_COMISSAO: TcxDBCurrencyEdit
                Left = 968
                Top = 19
                DataBinding.DataField = 'DEV_VALOR_COMISSAO'
                DataBinding.DataSource = DMDevolucao.dsTB_DEVOLUCAO
                ParentFont = False
                Properties.DisplayFormat = ',0.00'
                Properties.ReadOnly = True
                Style.BorderColor = clWindowFrame
                Style.BorderStyle = ebsFlat
                Style.Color = clCream
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clBlue
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.HotTrack = True
                Style.Shadow = False
                Style.IsFontAssigned = True
                TabOrder = 2
                Width = 129
              end
              object dbedtDEV_SALDO_FLEX: TcxDBCurrencyEdit
                Left = 1103
                Top = 19
                DataBinding.DataField = 'DEV_SALDO_FLEX'
                DataBinding.DataSource = DMDevolucao.dsTB_DEVOLUCAO
                ParentFont = False
                Properties.DisplayFormat = ',0.00'
                Properties.ReadOnly = True
                Properties.OnEditValueChanged = dbedtDEV_SALDO_FLEXPropertiesEditValueChanged
                Style.BorderColor = clWindowFrame
                Style.BorderStyle = ebsFlat
                Style.Color = clCream
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clBlue
                Style.Font.Height = -16
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.HotTrack = True
                Style.Shadow = False
                Style.IsFontAssigned = True
                TabOrder = 3
                Width = 129
              end
            end
            object grpItensDevolvidos: TGroupBox
              AlignWithMargins = True
              Left = 638
              Top = 3
              Width = 604
              Height = 420
              Align = alRight
              Caption = '| Itens Devolvidos |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object cxgrdItensDevolvidos: TcxGrid
                AlignWithMargins = True
                Left = 5
                Top = 23
                Width = 594
                Height = 392
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = '3'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object cxgrdbtblvwItens: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  DataController.DataSource = DMDevolucao.dsLISTA_DEVOLUCAO_ITEM
                  DataController.Summary.DefaultGroupSummaryItems = <
                    item
                      Format = ',0.00'
                    end>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'NFI_SEQUENCIA'
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'NFI_VALOR_TOTAL'
                    end
                    item
                      Kind = skSum
                    end
                    item
                      Kind = skSum
                    end
                    item
                      Kind = skSum
                    end
                    item
                      Kind = skCount
                    end
                    item
                      Kind = skSum
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'PEVI_DESC_RATEADO'
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'PEVI_ACRESC_RATEADO'
                    end
                    item
                      Kind = skSum
                    end
                    item
                      Kind = skCount
                    end>
                  DataController.Summary.SummaryGroups = <>
                  FilterRow.Visible = True
                  OptionsData.CancelOnExit = False
                  OptionsData.Deleting = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Editing = False
                  OptionsData.Inserting = False
                  OptionsSelection.CellSelect = False
                  OptionsView.Footer = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  Styles.Selection = cxstylCorSel
                  object cxgrdbtblvwItensDEVI_CODIGO: TcxGridDBColumn
                    DataBinding.FieldName = 'DEVI_CODIGO'
                    Width = 86
                  end
                  object cxgrdbtblvwItensDEVI_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'DEVI_DESCRICAO'
                    Width = 235
                  end
                  object cxgrdbtblvwItensDEVI_UN_VENDA: TcxGridDBColumn
                    DataBinding.FieldName = 'DEVI_UN_VENDA'
                    Width = 29
                  end
                  object cxgrdbtblvwItensDEVI_QUANTIDADE: TcxGridDBColumn
                    DataBinding.FieldName = 'DEVI_QUANTIDADE'
                    Width = 66
                  end
                  object cxgrdbtblvwItensDEVI_VALOR_UNITARIO: TcxGridDBColumn
                    DataBinding.FieldName = 'DEVI_VALOR_UNITARIO'
                    Width = 80
                  end
                  object cxgrdbtblvwItensDEVI_VALOR_TOTAL: TcxGridDBColumn
                    DataBinding.FieldName = 'DEVI_VALOR_TOTAL'
                    Width = 79
                  end
                  object cxgrdbtblvwItensDEVI_COMISSAO: TcxGridDBColumn
                    DataBinding.FieldName = 'DEVI_COMISSAO'
                    Width = 54
                  end
                  object cxgrdbtblvwItensDEVI_VALOR_COMISSAO: TcxGridDBColumn
                    DataBinding.FieldName = 'DEVI_VALOR_COMISSAO'
                    Width = 78
                  end
                  object cxgrdbtblvwItensDEVI_QTDE_ESTOQUE: TcxGridDBColumn
                    Caption = 'Qtde Mov. Estoque'
                    DataBinding.FieldName = 'DEVI_QTDE_ESTOQUE'
                  end
                end
                object cxgrdlvl1: TcxGridLevel
                  GridView = cxgrdbtblvwItens
                end
              end
            end
            object pnlControle: TPanel
              Left = 597
              Top = 0
              Width = 38
              Height = 426
              Align = alRight
              BevelOuter = bvNone
              Caption = 'pnlControle'
              ShowCaption = False
              TabOrder = 0
              DesignSize = (
                38
                426)
              object btnIncluir: TBitBtn
                Left = 4
                Top = 159
                Width = 31
                Height = 30
                Hint = 'F2 para incluir Item '#224' Devolu'#231#227'o'
                Anchors = [akLeft, akBottom]
                Caption = '>>'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                NumGlyphs = 2
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Spacing = 2
                TabOrder = 0
                OnClick = btnIncluirClick
              end
              object btnExcluir: TBitBtn
                Left = 4
                Top = 204
                Width = 31
                Height = 30
                Hint = 'F10 para excluir Item da Devolu'#231#227'o'
                Anchors = [akLeft, akBottom]
                Caption = '<<'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                NumGlyphs = 2
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Spacing = 2
                TabOrder = 1
                OnClick = btnExcluirClick
              end
            end
            object pgcItensVenda: TPageControl
              Left = 0
              Top = 0
              Width = 597
              Height = 426
              ActivePage = tsItensPedido
              Align = alLeft
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              object tsItensPedido: TTabSheet
                Caption = 'Itens do Pedido'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = False
                object Panel1: TPanel
                  Left = 0
                  Top = 0
                  Width = 589
                  Height = 395
                  Align = alClient
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Ctl3D = True
                  ParentBackground = False
                  ParentCtl3D = False
                  TabOrder = 0
                  object cxgrdItensPedido: TcxGrid
                    Left = 2
                    Top = 2
                    Width = 585
                    Height = 391
                    Align = alClient
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = '3'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    object cxGridDBTableView1: TcxGridDBTableView
                      Navigator.Buttons.CustomButtons = <>
                      DataController.DataSource = DMDevolucao.dsPESQUISA_PEDIDO_VENDA_ITEM
                      DataController.Summary.DefaultGroupSummaryItems = <
                        item
                          Format = ',0.00'
                        end>
                      DataController.Summary.FooterSummaryItems = <
                        item
                          Format = ',0'
                          Kind = skCount
                          FieldName = 'NFI_SEQUENCIA'
                        end
                        item
                          Format = ',0.00'
                          Kind = skSum
                          FieldName = 'NFI_VALOR_TOTAL'
                        end
                        item
                          Kind = skSum
                        end
                        item
                          Kind = skSum
                        end
                        item
                          Kind = skSum
                        end
                        item
                          Kind = skCount
                        end
                        item
                          Kind = skSum
                        end
                        item
                          Format = ',0.00'
                          Kind = skSum
                          FieldName = 'PEVI_DESC_RATEADO'
                        end
                        item
                          Format = ',0.00'
                          Kind = skSum
                          FieldName = 'PEVI_ACRESC_RATEADO'
                        end
                        item
                          Kind = skSum
                        end
                        item
                          Kind = skCount
                        end>
                      DataController.Summary.SummaryGroups = <>
                      FilterRow.Visible = True
                      OptionsData.CancelOnExit = False
                      OptionsData.Deleting = False
                      OptionsData.DeletingConfirmation = False
                      OptionsData.Editing = False
                      OptionsData.Inserting = False
                      OptionsSelection.CellSelect = False
                      OptionsView.Footer = True
                      OptionsView.GroupByBox = False
                      OptionsView.Indicator = True
                      Styles.Content = cxstylCor1
                      Styles.ContentEven = cxstylCor2
                      object cxGridDBTableView1PEVI_CODIGO: TcxGridDBColumn
                        DataBinding.FieldName = 'PEVI_CODIGO'
                        Width = 88
                      end
                      object cxGridDBTableView1PEVI_DESCRICAO: TcxGridDBColumn
                        DataBinding.FieldName = 'PEVI_DESCRICAO'
                        Width = 222
                      end
                      object cxGridDBTableView1PEVI_UN_VENDA: TcxGridDBColumn
                        DataBinding.FieldName = 'PEVI_UN_VENDA'
                        Width = 33
                      end
                      object cxGridDBTableView1PEVI_QUANTIDADE: TcxGridDBColumn
                        DataBinding.FieldName = 'PEVI_QUANTIDADE'
                        Width = 65
                      end
                      object cxGridDBTableView1PEVI_VALOR_UNITARIO: TcxGridDBColumn
                        DataBinding.FieldName = 'PEVI_VALOR_UNITARIO'
                        Width = 70
                      end
                      object cxGridDBTableView1PEVI_TOTAL_GERAL: TcxGridDBColumn
                        DataBinding.FieldName = 'PEVI_TOTAL_GERAL'
                        Width = 81
                      end
                    end
                    object cxGridLevel1: TcxGridLevel
                      GridView = cxGridDBTableView1
                    end
                  end
                end
              end
              object tsItensOrcamento: TTabSheet
                Caption = 'Itens do Or'#231'amento'
                ImageIndex = 1
                object Panel2: TPanel
                  Left = 0
                  Top = 0
                  Width = 589
                  Height = 395
                  Align = alClient
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Ctl3D = True
                  ParentBackground = False
                  ParentCtl3D = False
                  TabOrder = 0
                  object cxGridItensOrcamento: TcxGrid
                    Left = 2
                    Top = 2
                    Width = 585
                    Height = 391
                    Align = alClient
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = '3'
                    Font.Style = []
                    ParentFont = False
                    TabOrder = 0
                    object cxGridDBTableView2: TcxGridDBTableView
                      Navigator.Buttons.CustomButtons = <>
                      DataController.DataSource = DMDevolucao.dsPESQUISA_ORCAMENTO_ITEM
                      DataController.Summary.DefaultGroupSummaryItems = <
                        item
                          Format = ',0.00'
                        end>
                      DataController.Summary.FooterSummaryItems = <
                        item
                          Format = ',0'
                          Kind = skCount
                          FieldName = 'NFI_SEQUENCIA'
                        end
                        item
                          Format = ',0.00'
                          Kind = skSum
                          FieldName = 'NFI_VALOR_TOTAL'
                        end
                        item
                          Kind = skSum
                        end
                        item
                          Kind = skSum
                        end
                        item
                          Kind = skSum
                        end
                        item
                          Kind = skCount
                        end
                        item
                          Kind = skSum
                        end
                        item
                          Format = ',0.00'
                          Kind = skSum
                          FieldName = 'PEVI_DESC_RATEADO'
                        end
                        item
                          Format = ',0.00'
                          Kind = skSum
                          FieldName = 'PEVI_ACRESC_RATEADO'
                        end
                        item
                          Kind = skSum
                        end
                        item
                          Kind = skCount
                        end>
                      DataController.Summary.SummaryGroups = <>
                      FilterRow.Visible = True
                      OptionsData.CancelOnExit = False
                      OptionsData.Deleting = False
                      OptionsData.DeletingConfirmation = False
                      OptionsData.Editing = False
                      OptionsData.Inserting = False
                      OptionsSelection.CellSelect = False
                      OptionsView.Footer = True
                      OptionsView.GroupByBox = False
                      OptionsView.Indicator = True
                      Styles.Content = cxstylCor1
                      Styles.ContentEven = cxstylCor2
                      Styles.Selection = cxstylCorSel
                      object cxGridDBTableView2ORCI_PRODUTO: TcxGridDBColumn
                        Caption = 'Produto'
                        DataBinding.FieldName = 'ORCI_PRODUTO'
                        Width = 66
                      end
                      object cxGridDBTableView2PRD_DESCRICAO: TcxGridDBColumn
                        Caption = 'Descri'#231#227'o Produto'
                        DataBinding.FieldName = 'PRD_DESCRICAO'
                        Width = 251
                      end
                      object cxGridDBTableView2ORCI_UNIDADE: TcxGridDBColumn
                        Caption = 'Unid.'
                        DataBinding.FieldName = 'ORCI_UNIDADE'
                        Width = 30
                      end
                      object cxGridDBTableView2ORCI_QUANTIDADE: TcxGridDBColumn
                        Caption = 'Quantidade'
                        DataBinding.FieldName = 'ORCI_QUANTIDADE'
                        Width = 61
                      end
                      object cxGridDBTableView2ORCI_VALOR_UNITARIO: TcxGridDBColumn
                        Caption = 'Vlr Unit'#225'rio'#13#10
                        DataBinding.FieldName = 'ORCI_VALOR_UNITARIO'
                        Width = 69
                      end
                      object cxGridDBTableView2ORCI_VALOR_TOTAL: TcxGridDBColumn
                        Caption = 'Valor Total'
                        DataBinding.FieldName = 'ORCI_VALOR_TOTAL'
                        Width = 66
                      end
                    end
                    object cxGridLevel2: TcxGridLevel
                      GridView = cxGridDBTableView2
                    end
                  end
                end
              end
            end
          end
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1245
            Height = 103
            Margins.Bottom = 0
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            object grpCabecalho: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 591
              Height = 97
              Align = alClient
              Caption = '| Dados da Devolu'#231#227'o |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              DesignSize = (
                591
                97)
              object lbl12: TLabel
                Left = 78
                Top = 12
                Width = 31
                Height = 13
                Caption = 'Status'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl20: TLabel
                Left = 10
                Top = 13
                Width = 38
                Height = 13
                Caption = 'C'#243'digo'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lbl5: TLabel
                Left = 244
                Top = 12
                Width = 64
                Height = 13
                Caption = 'Data Emiss'#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label4: TLabel
                Left = 449
                Top = 55
                Width = 65
                Height = 13
                Caption = 'Gerar Cr'#233'dito'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label2: TLabel
                Left = 378
                Top = 13
                Width = 106
                Height = 13
                Caption = 'Origem da Devolu'#231#227'o:'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label9: TLabel
                Left = 10
                Top = 55
                Width = 32
                Height = 13
                Caption = 'Motivo'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label12: TLabel
                Left = 125
                Top = 55
                Width = 81
                Height = 13
                Caption = 'Descri'#231#227'o Motivo'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object btnIncluirMotivo: TSpeedButton
                Left = 73
                Top = 71
                Width = 25
                Height = 21
                Hint = 'Incluir Tabela de Pre'#231'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  36060000424D3606000000000000360000002800000020000000100000000100
                  18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                  6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
                  0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                  DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
                  76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
                  1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
                  99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
                  76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
                  A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
                  DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
                  08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
                  0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                  DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                  6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                OnClick = btnIncluirMotivoClick
              end
              object btnAlterarMotivo: TSpeedButton
                Left = 99
                Top = 71
                Width = 25
                Height = 21
                Hint = 'Editar Tabela de Pre'#231'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Glyph.Data = {
                  36060000424D3606000000000000360000002800000020000000100000000100
                  18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                  A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                  69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                  9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                  F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                  69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                  BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                  F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                  69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                  A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                  F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                  69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                  7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                  F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                  67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                  81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                  FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                  5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                  ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                  FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                  54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                  C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                  FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                  4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                  CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                  FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                  3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                  8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                  FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                  423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                  D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                  FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                  9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                  F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                  F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                  FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                  DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                  FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                  BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                  F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                  D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                  FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                  B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
                NumGlyphs = 2
                ParentFont = False
                OnClick = btnAlterarMotivoClick
              end
              object dbcbbDEV_STATUS: TJvDBComboBox
                Left = 78
                Top = 29
                Width = 160
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'DEV_STATUS'
                DataSource = DMDevolucao.dsTB_DEVOLUCAO
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'NORMAL'
                  'CANCELADO')
                ParentFont = False
                TabOrder = 1
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'N'
                  'C')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtDEV_ID: TcxDBTextEdit
                Left = 10
                Top = 29
                DataBinding.DataField = 'DEV_ID'
                DataBinding.DataSource = DMDevolucao.dsTB_DEVOLUCAO
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.CharCase = ecUpperCase
                Properties.ReadOnly = True
                Style.Color = clInactiveBorder
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = [fsBold]
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 62
              end
              object dbedtDEV_DT_EMISSAO: TJvDBDateEdit
                Left = 244
                Top = 28
                Width = 128
                Height = 21
                DataField = 'DEV_DT_EMISSAO'
                DataSource = DMDevolucao.dsTB_DEVOLUCAO
                CheckOnExit = True
                DefaultToday = True
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowNullDate = False
                TabOrder = 2
                DisabledTextColor = clWindowText
              end
              object dbcbbDEV_GERAR_CREDITO: TJvDBComboBox
                Left = 449
                Top = 71
                Width = 134
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'DEV_GERAR_CREDITO'
                DataSource = DMDevolucao.dsTB_DEVOLUCAO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'SIM'
                  'N'#195'O')
                ParentFont = False
                TabOrder = 6
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'S'
                  'N')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbcbbOrigem: TJvDBComboBox
                Left = 378
                Top = 28
                Width = 205
                Height = 21
                Style = csOwnerDrawFixed
                DataField = 'DEV_ORIGEM'
                DataSource = DMDevolucao.dsTB_DEVOLUCAO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  'OR'#199'AMENTO'
                  'PEDIDO')
                ParentFont = False
                TabOrder = 3
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'O'
                  'P')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
                OnChange = dbcbbOrigemChange
              end
              object dbedtDEV_MOTIVO: TJvDBComboEdit
                Left = 10
                Top = 71
                Width = 62
                Height = 21
                DataField = 'DEV_MOTIVO'
                DataSource = DMDevolucao.dsTB_DEVOLUCAO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Glyph.Data = {
                  36030000424D3603000000000000360000002800000010000000100000000100
                  18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                  BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                  2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                  00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                  B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                  EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                  FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                  C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                  FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                  E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                  C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                  C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                  DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                  86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
                ParentFont = False
                TabOrder = 4
                OnButtonClick = dbedtDEV_MOTIVOButtonClick
                OnExit = dbedtDEV_MOTIVOExit
                OnKeyDown = dbedtDEV_MOTIVOKeyDown
              end
              object edtDescricaoMotivo: TcxTextEdit
                Left = 125
                Top = 71
                Anchors = [akLeft, akTop, akRight]
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 5
                Width = 318
              end
            end
            object pgcDadosPedidoOrcamento: TPageControl
              Left = 597
              Top = 0
              Width = 648
              Height = 103
              ActivePage = tsPedido
              Align = alRight
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object tsPedido: TTabSheet
                Caption = 'Pedido'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = False
                object pnlDadosPedido: TPanel
                  Left = 0
                  Top = 0
                  Width = 640
                  Height = 75
                  Align = alClient
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Ctl3D = True
                  ParentBackground = False
                  ParentCtl3D = False
                  TabOrder = 0
                  DesignSize = (
                    640
                    75)
                  object lbl9: TLabel
                    Left = 10
                    Top = 15
                    Width = 33
                    Height = 13
                    Caption = 'C'#243'digo'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl4: TLabel
                    Left = 96
                    Top = 15
                    Width = 64
                    Height = 13
                    Caption = 'Data Emiss'#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl17: TLabel
                    Left = 203
                    Top = 15
                    Width = 33
                    Height = 13
                    Caption = 'Cliente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl3: TLabel
                    Left = 279
                    Top = 15
                    Width = 97
                    Height = 13
                    Caption = 'Nome / Raz'#227'o Social'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtDEV_PEDIDO: TJvDBComboEdit
                    Left = 10
                    Top = 31
                    Width = 80
                    Height = 21
                    DataField = 'DEV_PEDIDO'
                    DataSource = DMDevolucao.dsTB_DEVOLUCAO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      36030000424D3603000000000000360000002800000010000000100000000100
                      18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                      BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                      2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                      00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                      B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                      EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                      FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                      C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                      FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                      E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                      C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                      C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                      DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                      86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
                    ParentFont = False
                    TabOrder = 0
                    OnButtonClick = dbedtDEV_PEDIDOButtonClick
                    OnExit = dbedtDEV_PEDIDOExit
                    OnKeyDown = dbedtDEV_PEDIDOKeyDown
                  end
                  object dbedtPDV_DT_EMISSAO: TJvDBDateEdit
                    Left = 96
                    Top = 31
                    Width = 101
                    Height = 21
                    CheckOnExit = True
                    DefaultToday = True
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ShowNullDate = False
                    TabOrder = 1
                    DisabledTextColor = clWindowText
                  end
                  object dbcbbDEV_CLIENTE: TJvDBComboEdit
                    Left = 203
                    Top = 31
                    Width = 70
                    Height = 21
                    DataField = 'DEV_CLIENTE'
                    DataSource = DMDevolucao.dsTB_DEVOLUCAO
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      36030000424D3603000000000000360000002800000010000000100000000100
                      18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                      BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                      2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                      00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                      B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                      EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                      FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                      C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                      FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                      E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                      C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                      C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                      DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                      86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
                    ParentFont = False
                    TabOrder = 2
                  end
                  object edtNomeCliente: TcxTextEdit
                    Left = 279
                    Top = 31
                    Anchors = [akLeft, akTop, akRight]
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 3
                    Width = 352
                  end
                end
              end
              object tsOrcamento: TTabSheet
                Caption = 'Or'#231'amento'
                ImageIndex = 1
                object pnlDadosOrcamento: TPanel
                  Left = 0
                  Top = 0
                  Width = 640
                  Height = 75
                  Align = alClient
                  BevelInner = bvRaised
                  BevelOuter = bvLowered
                  Ctl3D = True
                  ParentBackground = False
                  ParentCtl3D = False
                  TabOrder = 0
                  DesignSize = (
                    640
                    75)
                  object Label5: TLabel
                    Left = 12
                    Top = 15
                    Width = 33
                    Height = 13
                    Caption = 'C'#243'digo'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label3: TLabel
                    Left = 96
                    Top = 15
                    Width = 64
                    Height = 13
                    Caption = 'Data Emiss'#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label7: TLabel
                    Left = 203
                    Top = 15
                    Width = 33
                    Height = 13
                    Caption = 'Cliente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label6: TLabel
                    Left = 279
                    Top = 15
                    Width = 97
                    Height = 13
                    Caption = 'Nome / Raz'#227'o Social'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtDEV_ORCAMENTO: TJvDBComboEdit
                    Left = 10
                    Top = 31
                    Width = 80
                    Height = 21
                    DataField = 'DEV_ORCAMENTO'
                    DataSource = DMDevolucao.dsTB_DEVOLUCAO
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      36030000424D3603000000000000360000002800000010000000100000000100
                      18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                      BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                      2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                      00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                      B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                      EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                      FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                      C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                      FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                      E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                      C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                      C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                      DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                      86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
                    ParentFont = False
                    TabOrder = 0
                    OnButtonClick = dbedtDEV_ORCAMENTOButtonClick
                    OnExit = dbedtDEV_ORCAMENTOExit
                    OnKeyDown = dbedtDEV_ORCAMENTOKeyDown
                  end
                  object dbedtORC_DT_EMISSAO: TJvDBDateEdit
                    Left = 96
                    Top = 31
                    Width = 101
                    Height = 21
                    CheckOnExit = True
                    DefaultToday = True
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ShowNullDate = False
                    TabOrder = 1
                    DisabledTextColor = clWindowText
                  end
                  object dbcbbORC_CLIENTE: TJvDBComboEdit
                    Left = 203
                    Top = 31
                    Width = 70
                    Height = 21
                    DataField = 'DEV_CLIENTE'
                    DataSource = DMDevolucao.dsTB_DEVOLUCAO
                    Enabled = False
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    Glyph.Data = {
                      36030000424D3603000000000000360000002800000010000000100000000100
                      18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                      BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                      2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                      00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                      FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                      00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                      FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                      B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                      EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                      FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                      C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                      FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                      E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                      C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                      C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                      DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                      FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                      86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                      00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
                    ParentFont = False
                    TabOrder = 2
                  end
                  object edtNomeClienteOrc: TcxTextEdit
                    Left = 279
                    Top = 31
                    Anchors = [akLeft, akTop, akRight]
                    Enabled = False
                    ParentFont = False
                    Properties.AutoSelect = False
                    Properties.HideSelection = False
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.Color = clWindow
                    StyleDisabled.TextColor = clBackground
                    TabOrder = 3
                    Width = 347
                  end
                end
              end
            end
          end
        end
      end
      object tsObservacao: TTabSheet
        Caption = 'Observa'#231#245'es'
        ImageIndex = 1
        object pnlObservacao: TPanel
          Left = 0
          Top = 0
          Width = 1249
          Height = 585
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlObservacao'
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object dbmmoDEV_OBSERVACAO: TcxDBMemo
            AlignWithMargins = True
            Left = 5
            Top = 5
            Align = alClient
            DataBinding.DataField = 'DEV_OBSERVACAO'
            DataBinding.DataSource = DMDevolucao.dsTB_DEVOLUCAO
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 0
            Height = 575
            Width = 1239
          end
        end
      end
    end
  end
  inherited pnlControles: TPanel [1]
    Top = 617
    Width = 1261
    ExplicitTop = 617
    ExplicitWidth = 1261
    DesignSize = (
      1261
      46)
    inherited btnFechar: TBitBtn
      Left = 1129
      ExplicitLeft = 1129
    end
    inherited btnCancelar: TBitBtn
      Left = 1003
      ExplicitLeft = 1003
    end
    inherited btnConfirmar: TBitBtn
      Left = 1129
      ExplicitLeft = 1129
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 264
    Top = 628
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 88
    Top = 628
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 176
    Top = 628
    PixelsPerInch = 96
  end
end
