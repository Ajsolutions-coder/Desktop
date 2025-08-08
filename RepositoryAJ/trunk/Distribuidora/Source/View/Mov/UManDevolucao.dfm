inherited frmManDevolucao: TfrmManDevolucao
  Caption = 'Manuten'#231#227'o de Devolu'#231#227'o'
  ClientHeight = 663
  ClientWidth = 1261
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
              TabOrder = 1
              object lbl13: TLabel
                Left = 809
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
                Left = 674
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
                Left = 944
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
                Left = 1079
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
                Left = 809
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
                Left = 674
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
                Left = 944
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
                Left = 1079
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
              Align = alClient
              Caption = '| Itens Devolvidos |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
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
                  object cxgrdbtblvwItensDEVI_PRODUTO: TcxGridDBColumn
                    DataBinding.FieldName = 'DEVI_PRODUTO'
                    Width = 70
                  end
                  object cxgrdbclmnItensPRD_COD_BARRAS: TcxGridDBColumn
                    DataBinding.FieldName = 'PRD_COD_BARRAS'
                    Width = 70
                  end
                  object cxgrdbtblvwItensPRD_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRD_DESCRICAO'
                    Width = 246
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
                    Width = 75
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
              TabOrder = 2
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
                      object cxgrdbclmnPEVI_SEQUENCIA: TcxGridDBColumn
                        DataBinding.FieldName = 'PEVI_SEQUENCIA'
                        Visible = False
                      end
                      object cxGridDBTableView1PEVI_PRODUTO: TcxGridDBColumn
                        DataBinding.FieldName = 'PEVI_PRODUTO'
                        Width = 70
                      end
                      object cxgrdbclmnPRD_COD_BARRAS: TcxGridDBColumn
                        DataBinding.FieldName = 'PRD_COD_BARRAS'
                        Width = 70
                      end
                      object cxGridDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                        DataBinding.FieldName = 'PRD_DESCRICAO'
                        Width = 235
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
                      object cxGridDBTableView1PEVI_VALOR_TOTAL: TcxGridDBColumn
                        DataBinding.FieldName = 'PEVI_VALOR_TOTAL'
                        Width = 76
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
            object pnlControle: TPanel
              Left = 597
              Top = 0
              Width = 38
              Height = 426
              Align = alLeft
              BevelOuter = bvNone
              Caption = 'pnlControle'
              ShowCaption = False
              TabOrder = 3
              DesignSize = (
                38
                426)
              object btnIncluir: TBitBtn
                Left = 4
                Top = 164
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
                  'PEDIDO'
                  'CLIENTE')
                ParentFont = False
                TabOrder = 3
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'O'
                  'P'
                  'C')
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
                Width = 316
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
              object tsCliente: TTabSheet
                Caption = 'Cliente'
                ImageIndex = 2
                object Panel3: TPanel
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
                  object Label14: TLabel
                    Left = 10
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
                  object Label15: TLabel
                    Left = 86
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
                  object dbedtDEV_CLIENTE: TJvDBComboEdit
                    Left = 10
                    Top = 31
                    Width = 70
                    Height = 21
                    DataField = 'DEV_CLIENTE'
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
                    OnButtonClick = dbedtDEV_CLIENTEButtonClick
                    OnExit = dbedtDEV_CLIENTEExit
                    OnKeyDown = dbedtDEV_CLIENTEKeyDown
                  end
                  object edtNomeCliente1: TcxTextEdit
                    Left = 86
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
                    TabOrder = 1
                    Width = 544
                  end
                end
              end
            end
          end
        end
      end
      object tsPedidos: TTabSheet
        Caption = 'Pedidos Devolvidos'
        ImageIndex = 2
        object pnlPedidos: TPanel
          Left = 0
          Top = 0
          Width = 1249
          Height = 585
          Align = alClient
          ParentBackground = False
          TabOrder = 0
          object cxgrdCadastro: TcxGrid
            Left = 1
            Top = 1
            Width = 1247
            Height = 545
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = DMDevolucao.dsLISTA_PEDIDO_VENDA
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'PEV_ID'
                  Column = cxgrdbclmnCadastroDBTableView1PEV_ID
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PEV_VALOR_TOTAL'
                  Column = cxgrdbclmnCadastroDBTableView1PEV_VALOR_TOTAL
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'PEV_SALDO_FLEX'
                  Column = cxgrdbclmnCadastroDBTableView1PEV_SALDO_FLEX
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracImmediately
              OptionsCustomize.ColumnsQuickCustomization = True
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
              object cxgrdbclmnCadastroDBTableView1PEV_STATUS: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_STATUS'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Alignment.Horz = taCenter
                Properties.Images = DMBase.ilCirculosStatus
                Properties.Items = <
                  item
                    Description = 'ABERTO'
                    ImageIndex = 0
                    Value = 'A'
                  end
                  item
                    Description = 'FATURADO'
                    ImageIndex = 1
                    Value = 'F'
                  end
                  item
                    Description = 'CANCELADO'
                    ImageIndex = 2
                    Value = 'C'
                  end
                  item
                    Description = 'EM CARGA'
                    ImageIndex = 3
                    Value = 'G'
                  end
                  item
                    Description = 'OR'#199'AMENTO'
                    ImageIndex = 4
                    Value = 'O'
                  end
                  item
                    Description = 'BLOQUEADO'
                    ImageIndex = 7
                    Value = 'B'
                  end>
                Properties.ShowDescriptions = False
                Width = 44
              end
              object cxgrdbclmnCadastroDBTableView1PEV_ID: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_ID'
                Width = 72
              end
              object cxgrdbclmnCadastroDBTableView1PEV_DT_EMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_DT_EMISSAO'
                Width = 77
              end
              object cxgrdbclmnCadastroDBTableView1PEV_DT_ENTREGA: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_DT_ENTREGA'
                Width = 77
              end
              object cxgrdbclmnCadastroDBTableView1PEV_DT_CANCELAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_DT_CANCELAMENTO'
                Visible = False
                Width = 94
              end
              object cxgrdbclmnCadastroDBTableView1NOP_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'NOP_DESCRICAO'
                Width = 110
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VALOR_TOTAL'
                Styles.Content = cxstylCor3
                Width = 78
              end
              object cxgrdbclmnCadastroDBTableView1PEV_CLIENTE: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_CLIENTE'
              end
              object cxgrdbclmnCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                Width = 275
              end
              object cxgrdbclmnCadastroDBTableView1CID_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'CID_NOME'
                Visible = False
                Width = 173
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VENDEDOR: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VENDEDOR'
                Width = 56
              end
              object cxgrdbclmnCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'VDR_RSOCIAL_NOME'
                Width = 165
              end
              object cxgrdbclmnCadastroDBTableView1PEV_NOTA_FISCAL: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_NOTA_FISCAL'
                Visible = False
                Width = 67
              end
              object cxgrdbclmnCadastroDBTableView1NF_NUMERO: TcxGridDBColumn
                DataBinding.FieldName = 'NF_NUMERO'
                Width = 79
              end
              object cxgrdbclmnCadastroDBTableView1PEV_DT_FATURAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_DT_FATURAMENTO'
                Visible = False
                Width = 91
              end
              object cxgrdbclmnCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'FPG_DESCRICAO'
                Width = 108
              end
              object cxgrdbclmnCadastroDBTableView1PEV_DT_LANCAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_DT_LANCAMENTO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_USUARIO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_USUARIO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_AJUSTE: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_AJUSTE'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_SUB_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_SUB_TOTAL'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_SALDO_FLEX: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_SALDO_FLEX'
                Visible = False
                Styles.Content = cxstylCor3
                Width = 93
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VALOR_DESCONTO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VALOR_DESCONTO'
                Visible = False
                Styles.Content = cxstylCor3
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VALOR_ACRESCIMO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VALOR_ACRESCIMO'
                Visible = False
                Styles.Content = cxstylCor3
              end
              object cxgrdbclmnCadastroDBTableView1PEV_DESP_ACESSORIA: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_DESP_ACESSORIA'
                Visible = False
                Styles.Content = cxstylCor3
              end
              object cxgrdbclmnCadastroDBTableView1PEV_FORMA_PAGAMENTO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_FORMA_PAGAMENTO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VALOR_COMISSAO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VALOR_COMISSAO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_COD_PED_CLIENTE: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_COD_PED_CLIENTE'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_COD_PED_VENDEDOR: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_COD_PED_VENDEDOR'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_NATUREZA_OPERACAO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_NATUREZA_OPERACAO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_PEDIDO_TABLET: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_PEDIDO_TABLET'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_CAIXA: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_CAIXA'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_CARGA: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_CARGA'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1REG_ID: TcxGridDBColumn
                DataBinding.FieldName = 'REG_ID'
                Visible = False
                Width = 46
              end
              object cxgrdbclmnCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'REG_DESCRICAO'
                Visible = False
                Width = 180
              end
              object cxgrdbclmnCadastroDBTableView1PEV_PESO_BRUTO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_PESO_BRUTO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_PESO_LIQUIDO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_PESO_LIQUIDO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VOLUME: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VOLUME'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_METRAGEM_CUBICA: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_METRAGEM_CUBICA'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_TIPO_ACRESCIMO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_TIPO_ACRESCIMO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_ACRESCIMO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_ACRESCIMO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_TIPO_FRETE: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_TIPO_FRETE'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_SUPERVISOR: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_SUPERVISOR'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1SUP_RSOCIAL_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'SUP_RSOCIAL_NOME'
                Visible = False
                Width = 224
              end
              object cxgrdbclmnCadastroDBTableView1PEV_TRANSPORTADOR: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_TRANSPORTADOR'
                Visible = False
                Width = 93
              end
              object cxgrdbclmnCadastroDBTableView1PEV_DESTACAR_TRANSP: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_DESTACAR_TRANSP'
                Visible = False
                Width = 98
              end
              object cxgrdbclmnCadastroDBTableView1PEV_LIMITE_CREDITO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_LIMITE_CREDITO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_LIMITE_DISPONIVEL: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_LIMITE_DISPONIVEL'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_LIMITE_UTILIZADO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_LIMITE_UTILIZADO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VALOR_COMISSAO_SUPERVISOR: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VALOR_COMISSAO_SUPERVISOR'
                Visible = False
                Styles.Content = cxstylCor3
              end
              object cxgrdbclmnCadastroDBTableView1PEV_DT_SAIDA: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_DT_SAIDA'
              end
              object cxgrdbclmnCadastroDBTableView1PEV_TOTAL_NOTA: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_TOTAL_NOTA'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_RECEPCAO_PEDIDO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_RECEPCAO_PEDIDO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VALOR_RECEBER_AVISTA: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VALOR_RECEBER_AVISTA'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VALOR_RECEBER_APRAZO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VALOR_RECEBER_APRAZO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VALOR_RECEBIDO_DINHEIRO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VALOR_RECEBIDO_DINHEIRO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VALOR_RECEBIDO_CARTAO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VALOR_RECEBIDO_CARTAO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VALOR_RECEBIDO_CHEQUE: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VALOR_RECEBIDO_CHEQUE'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VALOR_RECEBIDO_CREDITO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VALOR_RECEBIDO_CREDITO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VALOR_TOTAL_RECEBIDO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VALOR_TOTAL_RECEBIDO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VALOR_IMPOSTO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VALOR_IMPOSTO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_TABELA_PRECO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_TABELA_PRECO'
                Visible = False
                Width = 68
              end
              object cxgrdbclmnCadastroDBTableView1PEV_ACRESC_DESC_NF: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_ACRESC_DESC_NF'
                Visible = False
                Width = 85
              end
              object cxgrdbclmnCadastroDBTableView1PEV_TIPO_DESCONTO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_TIPO_DESCONTO'
                Visible = False
                Width = 86
              end
              object cxgrdbclmnCadastroDBTableView1PEV_DESCONTO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_DESCONTO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VALOR_DESC_RAT: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VALOR_DESC_RAT'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_PLACA: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_PLACA'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_PLACA_UF: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_PLACA_UF'
                Visible = False
                Width = 97
              end
              object cxgrdbclmnCadastroDBTableView1PEV_RNTRC: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_RNTRC'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_CARGA_ORDEM: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_CARGA_ORDEM'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_USUARIO_LIBERACAO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_USUARIO_LIBERACAO'
                Visible = False
                Width = 149
              end
              object cxgrdbclmnCadastroDBTableView1PEV_DT_LIBERACAO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_DT_LIBERACAO'
                Visible = False
                Width = 146
              end
              object cxgrdbclmnCadastroDBTableView1PEV_VALOR_CUSTO_MEDIO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_VALOR_CUSTO_MEDIO'
                Visible = False
              end
              object cxgrdbclmnCadastroDBTableView1PEV_OBSERVACAO: TcxGridDBColumn
                DataBinding.FieldName = 'PEV_OBSERVACAO'
                Visible = False
                Width = 182
              end
              object cxgrdbclmnItensDBTableViewInventarioDBTableView1CadastroDBTableView1CLIR_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'CLIR_DESCRICAO'
                Visible = False
              end
              object cxgrdbclmnItensDBTableView1COL_APELIDO: TcxGridDBColumn
                DataBinding.FieldName = 'COL_APELIDO'
              end
            end
            object cxgrdlvlCadastroLevel1: TcxGridLevel
              GridView = cxgrdbtblvwCadastroDBTableView1
            end
          end
          object pnlControlesItens1: TPanel
            Left = 1
            Top = 546
            Width = 1247
            Height = 38
            Align = alBottom
            Caption = 'pnlControlesItens'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            ShowCaption = False
            TabOrder = 1
            object btnExcluirItem: TBitBtn
              Left = 4
              Top = 4
              Width = 127
              Height = 30
              Align = alLeft
              Caption = 'Excluir [F10]'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                B60D0000424DB60D000000000000360000002800000030000000180000000100
                180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAA6BF0
                B477F0BA7FF0B77BEFB276F0AD6EEEAC6DEFAF6FEEAC6DFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FF9292929999999C9C9C9B9B9B989898959595939393959595939393FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFF6CE97FAE2B1FAE2B1F8D7A3F4CA92F0BC81EFB073EFAF
                6FF2B77AF3C086F4C58BF2BF84EFAF72EEAC6DFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9CBCBCBCBCBCBC5C5C5BCBCBC
                B2B2B2AAAAAA9595959B9B9BA0A0A0A3A3A39F9F9F969696939393FF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFAE2B1FFFCD4FEF7CEFB
                E5B6F8D7A3F3C991F7BF86F4B175F0AD6EFFBF8BFFCC9FFFD9ADFFE2B4FBE5B6
                F3C187EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5
                B5DBDBDBD8D8D8CECECEC5C5C5BBBBBBB8B8B8ADADAD959595A7A7A7B0B0B0B6
                B6B6B8B8B8B8B8B8A1A1A1939393FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFCF2C6FFFFD8FEF3C9FBE5B5F8D7A3F8CB95D0C284E2C18AF4C0
                8F7EAD5558A54182B763E9E1B4FFF7CFFFF6CAF2BC82EEAC6DFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFBFBFBFDDDDDDD6D6D6CDCDCDC5C5C5BFBFBF
                A5A5A5B1B1B1B0B0B09595958F8F8F9B9B9BB5B5B5C3C3C3C1C1C19E9E9E9393
                93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFF6D09AFFFFD9FEF7CEFA
                E5B6F7D7A4FFCE9CA4BB6F3199283C9C2D007B000079000078001F931BD3E5B4
                FFFFE0F8DAA9EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAAAA
                AADDDDDDD8D8D8CDCDCDC5C5C5C4C4C4B3B3B39797978888886060605F5F5F5E
                5E5E818181B4B4B4CACACAB1B1B1939393FF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFEEAB6CEEA969F4CA92FEF2C6FCEFC2F7DAA6FFCB97BAC07B018002007B
                00017F010481030D890B00760033A02EFBFCE0FAD4A0EEAC6DFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FF939393919191A6A6A6D5D5D5D3D3D3C6C6C6C2C2C2
                B8B8B86E6E6E6060606363636767677272725D5D5D898989C9C9C9AEAEAE9393
                93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAB6CEEAA6BEDA667EFB476F6
                D39EFAE2B1FFDEB0C9CE91068305007B000A8609B1DAABEBF6E9EEAC6D028103
                99C174FEB781EEAC6DEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9393939292
                92909090989898ACACACCBCBCBCDCDCDC0C0C07676766060606E6E6EB1B1B1CA
                CACAA8A8A8666666858585A2A2A2939393939393FF00FFFF00FFFF00FFFF00FF
                FF00FFEEAD6FEFAF72EEAD6FEEAA6BEEA969EFAF6FF8BD86D3CC930281030078
                000079006DBD6AFBFEFAFFFFFF7DC5794A9A2FFAB57EEEAA6BEEAC6DFF00FFFF
                00FFFF00FFFF00FFFF00FF949494969696949494929292919191959595A2A2A2
                C1C1C17272725E5E5E5F5F5F9E9E9ED3D3D3D6D6D68989895252529F9F9F9292
                92939393FF00FFFF00FFFF00FFFF00FFFF00FFF2B57AF3B780F2B67EF2B57BF2
                B278F0B176F4AD72E3BC8745A74145A9424FAF4C67B760E7F3E2FFFFFFFFFFFF
                B1CC95E5B174EEAA6BEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9B9B9B9E9E
                9E9C9C9C9B9B9B9A9A9A989898989898C2C2C2A2A2A29090909393939A9A9AC6
                C6C6D6D6D6D6D6D6989898939393929292939393FF00FFFF00FFFF00FFFF00FF
                EEAC6DF6C08CF7C190F7C08EF6BF8BF6BD89F4BC87F7BB84E2C693FAF6EDFFFF
                FFFFFFFFEEF4E9CAE6C5C0E2BCB1DCADC7D3A3F3B67DEEAB6CEEAC6DFF00FFFF
                00FFFF00FFFF00FF939393A4A4A4A6A6A6A5A5A5A4A4A4A3A3A3A1A1A1A1A1A1
                A0A0A0CDCDCDD6D6D6D6D6D6CECECEC3C3C3C1C1C1BBBBBBB7B7B79C9C9C9393
                93939393FF00FFFF00FFFF00FFFF00FFF2B278FBCBA1FBCBA1FBC99EFAC99CFA
                C699F8C598FFC698CBC48B62B65BFFFFFFFFFFFFA3D59E0D880C038003007B00
                429D30FEC295F0B073F0B073FF00FFFF00FFFF00FFFF00FF9A9A9AAFAFAFAFAF
                AFAEAEAEACACACABABABAAAAAAADADADB4B4B4A8A8A8D6D6D6D6D6D6B6B6B672
                72726666666060608B8B8BABABAB979797979797FF00FFFF00FFFF00FFFF00FF
                F4C08BFED8B2FCD4ADFCD3ABFCD0A9FCD0A9FCD0A9FFCEA6F7D5B221921A66BA
                63FFFFFFFFFFFF83C67E007B00007B00379C2CFECCA4F4B57DF4B57DFF00FFFF
                00FFFF00FFFF00FFA3A3A3B7B7B7B5B5B5B4B4B4B3B3B3B3B3B3B3B3B3B3B3B3
                C2C2C2818181ABABABD6D6D6D6D6D6ABABAB606060606060898989B1B1B19D9D
                9D9D9D9DFF00FFFF00FFFF00FFFF00FFFAD1A3FFE2BCFEDEB7FEDDB6FEDCB5FE
                DAB4FED9B2FED7AFFFDEC28BBF7200790038A13462B75E1F951E017E01007B00
                2F9927FCD5B4F8BD8AF8BD8AEEAC6DFF00FFFF00FFFF00FFAFAFAFBCBCBCB9B9
                B9B9B9B9B8B8B8B8B8B8B7B7B7B6B6B6C6C6C6AEAEAE5F5F5F8D8D8D9F9F9F82
                8282636363606060878787B7B7B7A4A4A4A4A4A4939393FF00FFFF00FFEFB274
                FEE7BFFEEDC5FEEAC2FEE9C0FEE7BFFEE5BDFEE5BDFEE3BBFFE2BCFBE9CB39A0
                31007300007600007B00007B000A8709269721F8DDBCFCC99AFCC99AEEAC6DFF
                00FFFF00FF979797BCBCBCBFBFBFBEBEBEBDBDBDBCBCBCBCBCBCBCBCBCBBBBBB
                BCBCBCC0C0C08C8C8C5C5C5C5D5D5D6060606060606F6F6F848484B9B9B9ADAD
                ADADADAD939393FF00FFFF00FFF3BF84FFF7CFFFF7CFFFF6CCFFF2CAFFF2C9FF
                F0C7FFEFC7FFEEC6FEEDC4FFEDCAE9E9C252AD48138B110986083FA436CADEB1
                7EBF6CEEE2BAFFD7ABFFD7ABEEAC6DFF00FFFF00FFA0A0A0C3C3C3C3C3C3C2C2
                C2C1C1C1C1C1C1C0C0C0C0C0C0C0C0C0BEBEBEC1C1C1C3C3C39696967777776E
                6E6E8E8E8EBEBEBEA4A4A4B4B4B4B5B5B5B5B5B5939393FF00FFFF00FFF6D09A
                FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFF8D1FFF8D0FFF8D0FFF7CFFFF6CCFFF8
                D1FFF8DAF0F0CCEAEEC6FFF3D4FFF2D0FFF2D0FCEDC7FCE6BBFCE6BBEEAC6DFF
                00FFFF00FFAAAAAAC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C4C4C4C4C4C4C4C4C4
                C3C3C3C2C2C2C4C4C4CECECEC8C8C8C6C6C6CCCCCCC4C4C4C4C4C4BFBFBFBABA
                BABABABA939393FF00FFFF00FFFAE2B1FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FF
                FBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFED5FFFFD9FFFFDCFFFFD9FFFFD9FFFCD4
                FFF8D0FFF7CFFEF3C9FEF3C9F2B77AFF00FFFF00FFB5B5B5C7C7C7C5C5C5C5C5
                C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6C7C7C7C8C8C8C7
                C7C7C7C7C7C5C5C5C4C4C4C3C3C3C0C0C0C0C0C09B9B9BFF00FFFF00FFFBEABD
                FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFCD4FFFED5FFFFD9FFFFD9FCF2
                C6F7D499F4C481F4C481F6D095FBE6B6FFF6CCFFFFD8FFFED5FFFED5F3C086FF
                00FFFF00FFBBBBBBC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6
                C7C7C7C7C7C7BFBFBFAAAAAA9F9F9F9F9F9FA8A8A8B8B8B8C2C2C2C7C7C7C6C6
                C6C6C6C6A0A0A0FF00FFFF00FFF4CA92FEFBD3FFFFD9FFFFD8FFFED5FFFCD4FF
                FBD3FEF7CEFBEBBBF8D9A1F3C07EEEA75CEB9D4EEB9D4EEB9D4EEBA159EFAF6F
                F8C188FCD9A7FFF2C9FFF2C9F3C991FF00FFFF00FFA6A6A6C4C4C4C7C7C7C7C7
                C7C6C6C6C5C5C5C5C5C5C2C2C2BABABAAEAEAE9D9D9D8B8B8B83838383838383
                8383898989959595A3A3A3B2B2B2C1C1C1C1C1C1A5A5A5FF00FFFF00FFFF00FF
                F0BA7FF6CE97F4CB95F4C68FF3C28AF2BD83EFB274EEA965EDA45CEDA058EDA1
                55EDA154EDA154EDA359EEAA69F3B579F8BD86FABC84FBC48CF7BF86F8BD86FF
                00FFFF00FFFF00FF9C9C9CA9A9A9A7A7A7A5A5A5A2A2A29F9F9F9797978F8F8F
                8B8B8B8989898787878787878787878989899191919B9B9BA2A2A2A2A2A2A6A6
                A6A2A2A2A2A2A2FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEDA355EEA762F0B073F8BC83
                FAC089FAC088FABF87FABF87F8BD86FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8787878E
                8E8E979797A1A1A1A4A4A4A4A4A4A3A3A3A3A3A3A2A2A2FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFF4B67AFAC088FAC088FAC088FAC088FAC088FAC089FF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9C9C9CA4A4A4A4A4A4A4A4A4A4A4
                A4A4A4A4A4A4A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FAC088FAC088FAC088FAC088FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFA4A4A4A4A4A4A4A4A4A4A4A4FF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              Spacing = 2
              TabOrder = 0
              OnClick = btnExcluirItemClick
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
    inherited btnFechar: TBitBtn
      AlignWithMargins = True
      Left = 1134
      Top = 5
      Height = 36
      Align = alRight
      ExplicitLeft = 1134
      ExplicitTop = 5
      ExplicitHeight = 36
    end
    inherited btnCancelar: TBitBtn
      AlignWithMargins = True
      Left = 878
      Top = 5
      Height = 36
      Align = alRight
      ExplicitLeft = 878
      ExplicitTop = 5
      ExplicitHeight = 36
    end
    inherited btnConfirmar: TBitBtn
      AlignWithMargins = True
      Left = 1006
      Top = 5
      Height = 36
      Align = alRight
      ExplicitLeft = 1006
      ExplicitTop = 5
      ExplicitHeight = 36
    end
    object btnIncluirAvulsto: TBitBtn
      AlignWithMargins = True
      Left = 722
      Top = 5
      Width = 150
      Height = 36
      Align = alRight
      Caption = 'Prod. Avulso [F9]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        F6060000424DF606000000000000360000002800000018000000180000000100
        180000000000C0060000F30E0000F30E00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FF0094C300669000669000669000669000669000
        6690006690006690006690006690006690006690006690006690006690FF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0094C31FA2DC6DC6EF67C4
        ED61C1EC5BBEEC55BCEB4EB9E947B6E840B3E639B0E533AEE433AEE433AEE400
        8DBB00628B00658FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0094C3
        7ACCF174C9F06DC6EF67C4ED61C1EC5BBEEC55BCEB4EB9E947B6E840B3E63DB2
        E636AFE433AEE430A9DE005C84006993006690FF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FF0094C381CFF37ACCF174C9F06DC6EF67C4ED61C1EC5BBEEC58BDEB
        51BAEA4AB7E844B5E73DB2E636AFE433AEE400618900608900739F006690FF00
        FFFF00FFFF00FFFF00FFFF00FF0094C387D1F481CFF37ACCF174C9F071C8EF6A
        C5EE64C2ED5EC0EC58BDEB51BAEA4AB7E844B5E73DB2E636AFE400658E005E87
        00709B007CA8006690FF00FFFF00FFFF00FFFF00FF0094C38AD2F48AD2F484D0
        F37DCDF277CAF171C8EF6AC5EE64C2ED5EC0EC58BDEB51BAEA4AB7E844B5E73D
        B2E60066900067900068910080AD0084B1006690FF00FFFF00FFFF00FF0094C3
        8AD2F48AD2F48AD2F484D0F37DCDF277CAF171C8EF6AC5EE64C2ED5EC0EC58BD
        EB51BAEA4AB7E844B5E70066900076A1006089007EAA0086B5006690006690FF
        00FFFF00FF0094C38AD2F48AD2F48AD2F48AD2F484D0F37DCDF277CAF171C8EF
        6AC5EE64C2ED5EC0EC58BDEB51BAEA4AB7E8006690007FAC00689100729D0066
        90008FBF006690FF00FFFF00FF0094C38AD2F48AD2F48AD2F48AD2F48AD2F484
        D0F37DCDF277CAF171C8EF6AC5EE64C2ED5EC0EC58BDEB51BAEA0066900084B1
        007BA8005F87008DBD0093C3006690FF00FFFF00FF0094C38AD2F48AD2F48AD2
        F48AD2F48AD2F48AD2F484D0F37DCDF277CAF171C8EF6AC5EE64C2ED5EC0EC58
        BDEB0066900086B5008AB90066900093C30096C7006690FF00FFFF00FF0094C3
        8AD2F48AD2F48AD2F48AD2F48AD2F48AD2F48AD2F484D0F37DCDF277CAF171C8
        EF6AC5EE64C2ED5EC0EC006690008AB9008FBF0066900096C70098C8006690FF
        00FFFF00FF0094C38AD2F48AD2F48AD2F48AD2F48AD2F48AD2F48AD2F48AD2F4
        84D0F37DCDF277CAF174C9F06DC6EF67C4ED006690008FBF0093C30066900098
        C80098C8006690FF00FFFF00FF0094C31FA2DC8AD2F48AD2F48AD2F48AD2F48A
        D2F48AD2F48AD2F48AD2F487D1F481CFF37ACCF174C9F01FA2DC0066900093C3
        0096C70066900098C80098C8006690FF00FFFF00FF0094C30094C30094C30094
        C30094C30094C30094C30094C30094C30094C30094C30094C30094C30094C300
        94C30066900096C70098C80066900098C80098C8006690FF00FFFF00FF0094C3
        8AD2F433AEE433AEE433AEE433AEE433AEE433AEE433AEE433AEE433AEE433AE
        E458BDEB51BAEA4AB7E844B5E70066900098C80066900098C80098C8006690FF
        00FFFF00FFFF00FF0094C38AD2F4FFFFFFFFFFFFE4AE88E4AE88E4AE88E4AE88
        E4AE88FFFFFFFFFFFF0080AE58BDEB51BAEA4AB7E844B5E70066900066900098
        C80098C8006690FF00FFFF00FFFF00FFFF00FF0094C38AD2F4FFFFFFFFFFFFE4
        AE88E4AE88E4AE88E4AE88E4AE88FFFFFFFFFFFF0080AE58BDEB51BAEA4AB7E8
        44B5E70066900098C80098C8006690FF00FFFF00FFFF00FFFF00FFFF00FF0094
        C38AD2F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF33
        AEE430C86000900000900044B5E70066900098C8006690FF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FF0094C38AD2F433AEE433AEE433AEE433AEE433AEE433AE
        E433AEE433AEE433AEE45EC0EC60F89030C86000900044B5E7006690006690FF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0094C333AEE48AD2F48AD2F4
        8AD2F484D0F37DCDF277CAF171C8EF6AC5EE64C2ED5EC0EC58BDEB51BAEA4AB7
        E833AEE4006690FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00
        94C3006690006690006690006690006690006690006690006690006690006690
        006690006690006690006690006690FF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
      ParentFont = False
      TabOrder = 3
      OnClick = btnIncluirAvulstoClick
    end
    object btnExcluirAvulso: TBitBtn
      AlignWithMargins = True
      Left = 566
      Top = 5
      Width = 150
      Height = 36
      Align = alRight
      Caption = 'Excluir Avulso [F10]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        B60D0000424DB60D000000000000360000002800000030000000180000000100
        180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAA6BF0
        B477F0BA7FF0B77BEFB276F0AD6EEEAC6DEFAF6FEEAC6DFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FF9292929999999C9C9C9B9B9B989898959595939393959595939393FF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFF6CE97FAE2B1FAE2B1F8D7A3F4CA92F0BC81EFB073EFAF
        6FF2B77AF3C086F4C58BF2BF84EFAF72EEAC6DFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9CBCBCBCBCBCBC5C5C5BCBCBC
        B2B2B2AAAAAA9595959B9B9BA0A0A0A3A3A39F9F9F969696939393FF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFAE2B1FFFCD4FEF7CEFB
        E5B6F8D7A3F3C991F7BF86F4B175F0AD6EFFBF8BFFCC9FFFD9ADFFE2B4FBE5B6
        F3C187EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB5B5
        B5DBDBDBD8D8D8CECECEC5C5C5BBBBBBB8B8B8ADADAD959595A7A7A7B0B0B0B6
        B6B6B8B8B8B8B8B8A1A1A1939393FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFCF2C6FFFFD8FEF3C9FBE5B5F8D7A3F8CB95D0C284E2C18AF4C0
        8F7EAD5558A54182B763E9E1B4FFF7CFFFF6CAF2BC82EEAC6DFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFBFBFBFDDDDDDD6D6D6CDCDCDC5C5C5BFBFBF
        A5A5A5B1B1B1B0B0B09595958F8F8F9B9B9BB5B5B5C3C3C3C1C1C19E9E9E9393
        93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFF6D09AFFFFD9FEF7CEFA
        E5B6F7D7A4FFCE9CA4BB6F3199283C9C2D007B000079000078001F931BD3E5B4
        FFFFE0F8DAA9EEAC6DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAAAA
        AADDDDDDD8D8D8CDCDCDC5C5C5C4C4C4B3B3B39797978888886060605F5F5F5E
        5E5E818181B4B4B4CACACAB1B1B1939393FF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFEEAB6CEEA969F4CA92FEF2C6FCEFC2F7DAA6FFCB97BAC07B018002007B
        00017F010481030D890B00760033A02EFBFCE0FAD4A0EEAC6DFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FF939393919191A6A6A6D5D5D5D3D3D3C6C6C6C2C2C2
        B8B8B86E6E6E6060606363636767677272725D5D5D898989C9C9C9AEAEAE9393
        93FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEEAB6CEEAA6BEDA667EFB476F6
        D39EFAE2B1FFDEB0C9CE91068305007B000A8609B1DAABEBF6E9EEAC6D028103
        99C174FEB781EEAC6DEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9393939292
        92909090989898ACACACCBCBCBCDCDCDC0C0C07676766060606E6E6EB1B1B1CA
        CACAA8A8A8666666858585A2A2A2939393939393FF00FFFF00FFFF00FFFF00FF
        FF00FFEEAD6FEFAF72EEAD6FEEAA6BEEA969EFAF6FF8BD86D3CC930281030078
        000079006DBD6AFBFEFAFFFFFF7DC5794A9A2FFAB57EEEAA6BEEAC6DFF00FFFF
        00FFFF00FFFF00FFFF00FF949494969696949494929292919191959595A2A2A2
        C1C1C17272725E5E5E5F5F5F9E9E9ED3D3D3D6D6D68989895252529F9F9F9292
        92939393FF00FFFF00FFFF00FFFF00FFFF00FFF2B57AF3B780F2B67EF2B57BF2
        B278F0B176F4AD72E3BC8745A74145A9424FAF4C67B760E7F3E2FFFFFFFFFFFF
        B1CC95E5B174EEAA6BEEAC6DFF00FFFF00FFFF00FFFF00FFFF00FF9B9B9B9E9E
        9E9C9C9C9B9B9B9A9A9A989898989898C2C2C2A2A2A29090909393939A9A9AC6
        C6C6D6D6D6D6D6D6989898939393929292939393FF00FFFF00FFFF00FFFF00FF
        EEAC6DF6C08CF7C190F7C08EF6BF8BF6BD89F4BC87F7BB84E2C693FAF6EDFFFF
        FFFFFFFFEEF4E9CAE6C5C0E2BCB1DCADC7D3A3F3B67DEEAB6CEEAC6DFF00FFFF
        00FFFF00FFFF00FF939393A4A4A4A6A6A6A5A5A5A4A4A4A3A3A3A1A1A1A1A1A1
        A0A0A0CDCDCDD6D6D6D6D6D6CECECEC3C3C3C1C1C1BBBBBBB7B7B79C9C9C9393
        93939393FF00FFFF00FFFF00FFFF00FFF2B278FBCBA1FBCBA1FBC99EFAC99CFA
        C699F8C598FFC698CBC48B62B65BFFFFFFFFFFFFA3D59E0D880C038003007B00
        429D30FEC295F0B073F0B073FF00FFFF00FFFF00FFFF00FF9A9A9AAFAFAFAFAF
        AFAEAEAEACACACABABABAAAAAAADADADB4B4B4A8A8A8D6D6D6D6D6D6B6B6B672
        72726666666060608B8B8BABABAB979797979797FF00FFFF00FFFF00FFFF00FF
        F4C08BFED8B2FCD4ADFCD3ABFCD0A9FCD0A9FCD0A9FFCEA6F7D5B221921A66BA
        63FFFFFFFFFFFF83C67E007B00007B00379C2CFECCA4F4B57DF4B57DFF00FFFF
        00FFFF00FFFF00FFA3A3A3B7B7B7B5B5B5B4B4B4B3B3B3B3B3B3B3B3B3B3B3B3
        C2C2C2818181ABABABD6D6D6D6D6D6ABABAB606060606060898989B1B1B19D9D
        9D9D9D9DFF00FFFF00FFFF00FFFF00FFFAD1A3FFE2BCFEDEB7FEDDB6FEDCB5FE
        DAB4FED9B2FED7AFFFDEC28BBF7200790038A13462B75E1F951E017E01007B00
        2F9927FCD5B4F8BD8AF8BD8AEEAC6DFF00FFFF00FFFF00FFAFAFAFBCBCBCB9B9
        B9B9B9B9B8B8B8B8B8B8B7B7B7B6B6B6C6C6C6AEAEAE5F5F5F8D8D8D9F9F9F82
        8282636363606060878787B7B7B7A4A4A4A4A4A4939393FF00FFFF00FFEFB274
        FEE7BFFEEDC5FEEAC2FEE9C0FEE7BFFEE5BDFEE5BDFEE3BBFFE2BCFBE9CB39A0
        31007300007600007B00007B000A8709269721F8DDBCFCC99AFCC99AEEAC6DFF
        00FFFF00FF979797BCBCBCBFBFBFBEBEBEBDBDBDBCBCBCBCBCBCBCBCBCBBBBBB
        BCBCBCC0C0C08C8C8C5C5C5C5D5D5D6060606060606F6F6F848484B9B9B9ADAD
        ADADADAD939393FF00FFFF00FFF3BF84FFF7CFFFF7CFFFF6CCFFF2CAFFF2C9FF
        F0C7FFEFC7FFEEC6FEEDC4FFEDCAE9E9C252AD48138B110986083FA436CADEB1
        7EBF6CEEE2BAFFD7ABFFD7ABEEAC6DFF00FFFF00FFA0A0A0C3C3C3C3C3C3C2C2
        C2C1C1C1C1C1C1C0C0C0C0C0C0C0C0C0BEBEBEC1C1C1C3C3C39696967777776E
        6E6E8E8E8EBEBEBEA4A4A4B4B4B4B5B5B5B5B5B5939393FF00FFFF00FFF6D09A
        FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFF8D1FFF8D0FFF8D0FFF7CFFFF6CCFFF8
        D1FFF8DAF0F0CCEAEEC6FFF3D4FFF2D0FFF2D0FCEDC7FCE6BBFCE6BBEEAC6DFF
        00FFFF00FFAAAAAAC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C4C4C4C4C4C4C4C4C4
        C3C3C3C2C2C2C4C4C4CECECEC8C8C8C6C6C6CCCCCCC4C4C4C4C4C4BFBFBFBABA
        BABABABA939393FF00FFFF00FFFAE2B1FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FF
        FBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFED5FFFFD9FFFFDCFFFFD9FFFFD9FFFCD4
        FFF8D0FFF7CFFEF3C9FEF3C9F2B77AFF00FFFF00FFB5B5B5C7C7C7C5C5C5C5C5
        C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6C7C7C7C8C8C8C7
        C7C7C7C7C7C5C5C5C4C4C4C3C3C3C0C0C0C0C0C09B9B9BFF00FFFF00FFFBEABD
        FFFFD9FFFBD3FFFBD3FFFBD3FFFBD3FFFCD4FFFCD4FFFED5FFFFD9FFFFD9FCF2
        C6F7D499F4C481F4C481F6D095FBE6B6FFF6CCFFFFD8FFFED5FFFED5F3C086FF
        00FFFF00FFBBBBBBC7C7C7C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C6C6C6
        C7C7C7C7C7C7BFBFBFAAAAAA9F9F9F9F9F9FA8A8A8B8B8B8C2C2C2C7C7C7C6C6
        C6C6C6C6A0A0A0FF00FFFF00FFF4CA92FEFBD3FFFFD9FFFFD8FFFED5FFFCD4FF
        FBD3FEF7CEFBEBBBF8D9A1F3C07EEEA75CEB9D4EEB9D4EEB9D4EEBA159EFAF6F
        F8C188FCD9A7FFF2C9FFF2C9F3C991FF00FFFF00FFA6A6A6C4C4C4C7C7C7C7C7
        C7C6C6C6C5C5C5C5C5C5C2C2C2BABABAAEAEAE9D9D9D8B8B8B83838383838383
        8383898989959595A3A3A3B2B2B2C1C1C1C1C1C1A5A5A5FF00FFFF00FFFF00FF
        F0BA7FF6CE97F4CB95F4C68FF3C28AF2BD83EFB274EEA965EDA45CEDA058EDA1
        55EDA154EDA154EDA359EEAA69F3B579F8BD86FABC84FBC48CF7BF86F8BD86FF
        00FFFF00FFFF00FF9C9C9CA9A9A9A7A7A7A5A5A5A2A2A29F9F9F9797978F8F8F
        8B8B8B8989898787878787878787878989899191919B9B9BA2A2A2A2A2A2A6A6
        A6A2A2A2A2A2A2FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFEDA355EEA762F0B073F8BC83
        FAC089FAC088FABF87FABF87F8BD86FF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF8787878E
        8E8E979797A1A1A1A4A4A4A4A4A4A3A3A3A3A3A3A2A2A2FF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFF4B67AFAC088FAC088FAC088FAC088FAC088FAC089FF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9C9C9CA4A4A4A4A4A4A4A4A4A4A4
        A4A4A4A4A4A4A4FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FAC088FAC088FAC088FAC088FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFA4A4A4A4A4A4A4A4A4A4A4A4FF00FFFF00FF}
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 4
      OnClick = btnExcluirAvulsoClick
    end
    object btnSelecionar: TBitBtn
      Left = 402
      Top = 2
      Width = 161
      Height = 42
      Align = alRight
      Caption = 'Sel. Pedidos [F8]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        B60D0000424DB60D000000000000360000002800000030000000180000000100
        180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
        FF00FF92635DA46769A46769A46769A46769A46769A46769A46769A46769A467
        69A46769A46769A46769A46769A46769A46769A46769A46769A46769FF00FFFF
        00FFFF00FFFF00FFFF00FF8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C
        8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C8C
        8C8C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF92635DFEDCB6FEDCB6FEDCB6FE
        D7ADFED7ADFED4A6FED4A6FED4A6FED09EFED09EFED09EFED09EFECB96FECB96
        FECB96FECB96FECB969F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
        E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E1D5D5D5D5D5D5D5D5D5D5
        D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
        FF00FF92635DFEE0BDFEDCB6FEDCB6FEDCB6FED7ADFED7ADFED7ADFED4A6FED4
        A6FED09EFED09EFED09EFED09EFED09EFECB96FECB96FECB969F6F60FF00FFFF
        00FFFF00FFFF00FFFF00FF939393E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5
        D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5D5
        D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF936560FEE1C1FEE0BDFEE0BDFE
        DCB6FEDCB6FED7ADFED7ADFED4A6FED4A6FED4A6FED4A6008100FED09EFED09E
        FECB96FED09EFECB969F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
        E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E18C
        8C8CD5D5D5D5D5D5D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
        FF00FF92635DFEE1C1FEE1C1FEE0BDFEE0BDFEDCB6FEDCB6FED8AEFED8AEFED7
        ADFED4A6008100008100008100FED09EFED09EFECB96FECB969F6F60FF00FFFF
        00FFFF00FFFF00FFFF00FF939393E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5D5D5
        E1E1E1D5D5D5D5D5D5D5D5D58C8C8C8C8C8C8C8C8CD5D5D5D5D5D5D5D5D5D5D5
        D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF936560FEE6CDFEE1C1D58127D5
        8127D58127D58127D58127D58127FED7AD008100327725648E43008100548437
        FED09EFED09EFED09E9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF939393E1E1
        E1E1E1E19A9A9A9393939A9A9A9A9A9A9A9A9A9A9A9AE1E1E18C8C8CA2A2A2B9
        B9B98C8C8CB0B0B0D5D5D5D5D5D5D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
        FF00FF936560FEE9CFFEE6CDFEE1C1FEE1C1FEE0BDFEE0BDFEE0BDFEDCB6FEDC
        B6008100F6D3A7FED7ADAFB174008100008100FED09EFED09E9F6F60FF00FFFF
        00FFFF00FFFF00FFFF00FF939393E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1
        E1E1E1E1E1E1E1E1E18C8C8CD5D5D5E1E1E1AEAEAE8C8C8C8C8C8CD5D5D5D5D5
        D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FF9F6F60FEEAD4FEEAD4FEE6CDFE
        E6CDFEE1C1FEE1C1FEE0BDFEE0BDFEDCB6FEDCB6FED8AEFED7ADFED7ADEECE9E
        008100008100FED09E9F6F60FF00FFFF00FFFF00FFFF00FFFF00FF9A9A9AE9E9
        E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5
        D5D5E1E1E1D5D5D58C8C8C8C8C8CD5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
        FF00FF9F6F60FFEBD8FEEAD4FEE9CFFEE6CDFEE6CDFEE1C1FEE1C1FEE0BDFEDE
        BCFEDCB6FED8AEFEDCB6FED7ADFED7ADFED7ADFED4A6FED09E9F6F60FF00FFFF
        00FFFF00FFFF00FFFF00FF9A9A9AE9E9E9E9E9E9E1E1E1E9E9E9E1E1E1E1E1E1
        E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1D5D5D5E1E1E1D5D5D5E1E1E1D5D5
        D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFA17265FFEBD8FFEBD8FEEAD4FE
        EAD4FEE6CDFEE6CDFEE1C1FEE6CDFEDEBCFEDEBCFEDEBC008100FEDCB6FED7AD
        FED7ADFED7ADFED4A69F6F60FF00FFFF00FFFF00FFFF00FFFF00FF9A9A9AE9E9
        E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E18C
        8C8CD5D5D5E1E1E1D5D5D5D5D5D5E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
        FF00FFA17265FEF2E5FFEBD8FFEBD8FEEAD4FEEAD4FEE6CDFEE6CDFEE1C1FEE1
        C1FEE1C1008100008100008100FEDCB6FED7ADFED7ADFED7AD9F6F60FF00FFFF
        00FFFF00FFFF00FFFF00FF9A9A9AE9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E9E9E9
        E1E1E1E1E1E1E1E1E1E1E1E18C8C8C8C8C8C8C8C8CE1E1E1E1E1E1D5D5D5D5D5
        D58C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFAC7969FEF2E5FEF2E5D58127D5
        8127D58127D58127D58127D58127FEE6CD008100327A2964934C00810054893E
        FED8AEFEDCB6FED7AD9F6F60FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
        F1E9E9E99A9A9A9A9A9A9A9A9A9A9A9AA2A2A29A9A9AE1E1E18C8C8CA2A2A2B9
        B9B9939393B0B0B0E1E1E1E1E1E1D5D5D58C8C8CFF00FFFF00FFFF00FFFF00FF
        FF00FFB17E6BFEF4EAFEF2E5FEF2E5FEEFE0FFEBD8FFEBD8FEEAD4FEEAD4FEE6
        CD008100F6E0C0FEE1C1AFBA84008100008100FED8AEFEDCB6A07063FF00FFFF
        00FFFF00FFFF00FFFF00FFA2A2A2E9E9E9F1F1F1F1F1F1E9E9E9E9E9E9E9E9E9
        E9E9E9E9E9E9E1E1E1939393E1E1E1E1E1E1E1E1E18C8C8C8C8C8CD5D5D5E1E1
        E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFB6816CFEF4EAFEF4EAFEF2E5FE
        F2E5FEF2E5FFEBD8FFEBD8FEEAD4FEEAD4FEE6CDFEE6CDFEE1C1FEE1C1EED9B5
        008100008100FEDCB69F6F60FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
        F1F1F1F1E9E9E9F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E9
        E9E9E1E1E1E1E1E18C8C8C8C8C8CE1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
        FF00FFBB846EFFF8EFFFF8EFFEF4EAFEF2E5FEF2E5FEF2E5FFEBD8FEEFE0FEEA
        D4FEEAD4FEE9CFFEE6CDFEE6CDFEE1C1FEE1C1FEE0BDFEE0BD896A63FF00FFFF
        00FFFF00FFFF00FFFF00FFAEAEAEE9E9E9F1F1F1F1F1F1E9E9E9F1F1F1E9E9E9
        E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1E1
        E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFC0896FFFF8EFFFF8EFFFF8EFFF
        F8EFFEF2E5FEF2E5FEF2E5FEEFE0FFEBD8FEEAD4FEEAD4008100FEE6CDFEE6CD
        FEE1C1FEE1C1FEE1C1806762FF00FFFF00FFFF00FFFF00FFFF00FFA2A2A2F1F1
        F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9E993
        9393E1E1E1E1E1E1E1E1E1E1E1E1E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
        FF00FFC58C70FEFDFAFFF8EFFFF8EFFFF8EFFFF8EFFEF2E5FEF2E5FEF2E5FEEF
        E0FEEFE0008100008100008100FEE6CDFEE6CDFEE6CDFEE1C1846964FF00FFFF
        00FFFF00FFFF00FFFF00FFAEAEAEF1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9
        F1F1F1F1F1F1E9E9E9E9E9E98C8C8C8C8C8C939393E9E9E9E1E1E1E1E1E1E1E1
        E18C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFCB9173FEFDFAFEFDFAD58127D5
        8127D58127D58127D58127D58127FEF2E5008100327A29649956008100548F47
        FEE6CDFEE6CDFEE1C19F6F60FF00FFFF00FFFF00FFFF00FFFF00FFAEAEAEF1F1
        F1F1F1F19A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9A9AF1F1F1939393AEAEAEC4
        C4C48C8C8CB9B9B9E9E9E9E9E9E9E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
        FF00FFCB9173FEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8EFFFF8EFFEF4EAFEF2
        E5008100F7EEDAFFEBD8AFC497008100008100FEE6CDFEE6CDA46769FF00FFFF
        00FFFF00FFFF00FFFF00FFB0B0B0F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1
        F1F1F1F1F1F1E9E9E98C8C8CE1E1E1E9E9E9E9E9E99393938C8C8CE1E1E1E1E1
        E1939393FF00FFFF00FFFF00FFFF00FFFF00FFD49875FEFDFAFEFDFAFEFDFAFE
        FDFAFEFDFAFFF8EFFFF8EFFFF8EFFEF4EAFEF4EAFEF2E5FEF2E5FEF2E5EFE6CF
        008100008100FEE9CF846964FF00FFFF00FFFF00FFFF00FFFF00FFB0B0B0F1F1
        F1F1F1F1F4F4F4F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9F1F1F1F1
        F1F1E9E9E9E1E1E18C8C8C939393E1E1E18C8C8CFF00FFFF00FFFF00FFFF00FF
        FF00FFD49875FEFDFAFEFDFAFEFDFAFEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8
        EFFEF4EAFEF4EAFEF2E5FEF2E5FEEFE0FFEBD8FFEBD8FEEAD4846964FF00FFFF
        00FFFF00FFFF00FFFF00FFB0B0B0F1F1F1F4F4F4F4F4F4F4F4F4F1F1F1F1F1F1
        F1F1F1F1F1F1F1F1F1F1F1F1E9E9E9F1F1F1E9E9E9E9E9E9E9E9E9E9E9E9E9E9
        E98C8C8CFF00FFFF00FFFF00FFFF00FFFF00FFD49875FEFDFAFEFDFAFEFDFAFE
        FDFAFEFDFAFEFDFAFEFDFAFEFDFAFFF8EFFFF8EFFFF8EFFEF4EAFEF2E5FEF2E5
        FEF2E5FEEFE0FFEBD8846964FF00FFFF00FFFF00FFFF00FFFF00FFB0B0B0F1F1
        F1F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1F1
        F1F1F1F1F1F1F1F1E9E9E9E9E9E9E9E9E98C8C8CFF00FFFF00FFFF00FFFF00FF
        FF00FFCF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E
        68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68CF8E68846964FF00FFFF
        00FFFF00FFFF00FFFF00FFAEAEAEB0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0
        B0B0B0AEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE
        AE9A9A9AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
      NumGlyphs = 2
      ParentFont = False
      Spacing = 2
      TabOrder = 5
      OnClick = btnSelecionarClick
      ExplicitLeft = 399
      ExplicitTop = 0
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
