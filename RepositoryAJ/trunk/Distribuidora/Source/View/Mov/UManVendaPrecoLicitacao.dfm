inherited frmManVendaPrecoLicitacao: TfrmManVendaPrecoLicitacao
  Caption = 'Pre'#231'o Exclusivo Cliente'
  ClientHeight = 525
  ClientWidth = 1078
  ExplicitWidth = 1084
  ExplicitHeight = 554
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 479
    Width = 1078
    inherited btnFechar: TBitBtn
      Left = 832
      Top = 2
      Height = 42
      Align = alRight
      ExplicitLeft = 813
      ExplicitTop = 6
    end
    inherited btnCancelar: TBitBtn
      Left = 710
      Top = 2
      Height = 42
      Align = alRight
      ExplicitLeft = 652
      ExplicitTop = 6
    end
    inherited btnConfirmar: TBitBtn
      Left = 954
      Top = 2
      Height = 42
      Align = alRight
      ExplicitLeft = 941
      ExplicitTop = 4
    end
  end
  inherited pnlDados: TPanel
    Width = 1078
    Height = 479
    inherited pgcManutencao: TPageControl
      Width = 1074
      Height = 475
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 1066
          Height = 447
          object Panel1: TPanel
            Left = 2
            Top = 2
            Width = 1062
            Height = 443
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            ParentBackground = False
            ShowCaption = False
            TabOrder = 0
            ExplicitLeft = 4
            ExplicitTop = 4
            object cxgrdCadastro: TcxGrid
              Left = 2
              Top = 2
              Width = 1058
              Height = 439
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              ExplicitTop = 53
              ExplicitHeight = 388
              object cxgrdCadastroDBTableView1: TcxGridDBTableView
                OnKeyDown = cxgrdCadastroDBTableView1KeyDown
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = DMOrcamento.dsLISTA_PRC_LICITACAO
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'NCM_CODIGO'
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
                object cxgrdbclmnCadastroDBTableView1PRPL_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'PRPL_ID'
                  Width = 45
                end
                object cxgrdbclmnCadastroDBTableView1PRPL_PRODUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRPL_PRODUTO'
                end
                object cxgrdbclmnCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_DESCRICAO'
                  Width = 432
                end
                object cxgrdbclmnCadastroDBTableView1PRPL_IDENTIFICACAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRPL_IDENTIFICACAO'
                  Width = 165
                end
                object cxgrdbclmnCadastroDBTableView1PRPL_PRECO_VENDA: TcxGridDBColumn
                  DataBinding.FieldName = 'PRPL_PRECO_VENDA'
                  Styles.Content = cxstylCorSel
                end
                object cxgrdbclmnCadastroDBTableView1PRPL_DATA_INICIO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRPL_DATA_INICIO'
                  Width = 84
                end
                object cxgrdbclmnCadastroDBTableView1PRPL_DATA_TERMINO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRPL_DATA_TERMINO'
                  Styles.Content = cxstylCorSel
                  Width = 84
                end
              end
              object cxgrdCadastroLevel1: TcxGridLevel
                GridView = cxgrdCadastroDBTableView1
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 312
    Top = 488
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 248
    Top = 488
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 136
    Top = 488
    PixelsPerInch = 96
  end
end
