inherited frmManEnviarNFeGondola: TfrmManEnviarNFeGondola
  Caption = 'Enviar NF-e para G'#244'ndola'
  ClientHeight = 615
  ClientWidth = 1220
  ExplicitWidth = 1232
  ExplicitHeight = 653
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 555
    Width = 1220
    ExplicitTop = 554
    ExplicitWidth = 1216
    inherited btnCancelar: TcxButton
      Left = 1016
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1012
    end
    inherited btnConfirmar: TcxButton
      Left = 915
      LookAndFeel.SkinName = ''
      ExplicitLeft = 911
    end
    inherited btnFechar: TcxButton
      Left = 1117
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1113
    end
  end
  inherited pnlDados: TPanel
    Width = 1220
    Height = 555
    ExplicitWidth = 1216
    ExplicitHeight = 554
    inherited pgcManutencao: TPageControl
      Width = 1216
      Height = 551
      ExplicitWidth = 1212
      ExplicitHeight = 550
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1208
        ExplicitHeight = 523
        inherited pnlDadosPrincipais: TPanel
          Width = 1208
          Height = 523
          ExplicitWidth = 1204
          ExplicitHeight = 522
          object pnlTopo: TPanel
            Left = 2
            Top = 2
            Width = 1204
            Height = 87
            Align = alTop
            TabOrder = 0
            ExplicitWidth = 1200
            object rdgrpTipo: TRadioGroup
              AlignWithMargins = True
              Left = 4
              Top = 4
              Width = 185
              Height = 79
              Align = alLeft
              Caption = '| Escolha o Tipo |'
              ItemIndex = 0
              Items.Strings = (
                'Enviar com Qtde 1 (uma)'
                'Enviar com Qtde Vendida')
              TabOrder = 0
              OnClick = rdgrpTipoClick
            end
          end
          object cxgrdItensNotaFiscal: TcxGrid
            Left = 2
            Top = 89
            Width = 1204
            Height = 432
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '3'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 1200
            ExplicitHeight = 431
            object cxgrdbtblvwItens: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = DMNotaFiscalEmitida.dsLISTA_NOTA_FISCAL_ITEM
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'NFI_SEQUENCIA'
                  Column = cxgrdbclmnItensNFI_SEQUENCIA
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.Visible = True
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.CancelOnExit = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsSelection.MultiSelect = True
              OptionsSelection.CellMultiSelect = True
              OptionsSelection.CheckBoxVisibility = [cbvDataRow, cbvGroupRow, cbvColumnHeader]
              OptionsSelection.InvertSelect = False
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbclmnItensNFI_SEQUENCIA: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_SEQUENCIA'
                Options.Editing = False
                Width = 38
              end
              object cxgrdbclmnNFI_QTDE_GONDOLA: TcxGridDBColumn
                Caption = 'Qtde G'#244'ndola'
                DataBinding.FieldName = 'NFI_QTDE_GONDOLA'
                PropertiesClassName = 'TcxCalcEditProperties'
                Properties.DisplayFormat = '0'
                Properties.ImmediatePost = True
                Width = 81
              end
              object cxgrdbclmnItensNFI_PRODUTO: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_PRODUTO'
                Options.Editing = False
                Width = 76
              end
              object cxgrdbclmnItensNFI_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_DESCRICAO'
                Options.Editing = False
                Width = 617
              end
              object cxgrdbclmnItensNFI_CFOP: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_CFOP'
                Options.Editing = False
                Width = 45
              end
              object cxgrdbclmnItensNFI_UNIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_UNIDADE'
                Options.Editing = False
                Width = 26
              end
              object cxgrdbclmnItensNFI_QUANTIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_QUANTIDADE'
                Options.Editing = False
                Width = 80
              end
              object cxgrdbclmnItensNFI_VALOR_UNITARIO: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_VALOR_UNITARIO'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 76
              end
              object cxgrdbclmnItensNFI_VALOR_TOTAL: TcxGridDBColumn
                DataBinding.FieldName = 'NFI_VALOR_TOTAL'
                Options.Editing = False
                Styles.Content = cxstylCor3
                Width = 104
              end
              object cxgrdbclmnItensPRD_ID: TcxGridDBColumn
                Caption = 'C'#243'd. Produto'
                DataBinding.FieldName = 'PRD_ID'
                Visible = False
              end
              object cxgrdbclmnItensPRD_DESCRICAO: TcxGridDBColumn
                DataBinding.FieldName = 'PRD_DESCRICAO'
                Visible = False
              end
              object cxgrdbclmnItensPRD_UN_VENDA: TcxGridDBColumn
                Caption = 'Unid. Prod.'
                DataBinding.FieldName = 'PRD_UN_VENDA'
                Visible = False
              end
              object cxgrdbclmnItensPRD_PRECO_VENDA: TcxGridDBColumn
                Caption = 'Pre'#231'o Venda'
                DataBinding.FieldName = 'PRD_PRECO_VENDA'
                Visible = False
              end
              object cxgrdbclmnItensNF_PEDIDO_VENDA: TcxGridDBColumn
                Caption = 'Pedido Venda'
                DataBinding.FieldName = 'NF_PEDIDO_VENDA'
                Visible = False
              end
              object cxgrdbclmnItensNFI_NOTA_FISCAL: TcxGridDBColumn
                Caption = 'Id. NF-e'
                DataBinding.FieldName = 'NFI_NOTA_FISCAL'
                Visible = False
              end
            end
            object cxgrdlvl1: TcxGridLevel
              GridView = cxgrdbtblvwItens
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 432
    Top = 600
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 432
    Top = 648
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 432
    Top = 704
    PixelsPerInch = 96
  end
end
