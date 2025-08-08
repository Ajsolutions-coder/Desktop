inherited FrmRelPadrao1: TFrmRelPadrao1
  Caption = 'FrmRelPadrao1'
  ClientHeight = 520
  ClientWidth = 774
  ExplicitWidth = 780
  ExplicitHeight = 549
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 474
    Width = 774
    inherited btnCancelar: TBitBtn
      Left = 513
    end
    inherited btnConfirmar: TBitBtn
      Left = 641
    end
  end
  inherited pnlDados: TPanel
    Width = 774
    Height = 474
    inherited pgcManutencao: TPageControl
      Width = 770
      Height = 470
      inherited tsFiltros: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 620
        ExplicitHeight = 345
        inherited pnlFiltros: TPanel
          Width = 762
          Height = 442
          object cxgrdCadastro: TcxGrid
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 610
            Height = 97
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
              DataController.DataSource = dsVenda
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'BOL_ID'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BOL_VALOR_DOCUMENTO'
                end
                item
                  Kind = skCount
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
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
              object cxgrdbclmnCadastroDBTableView1venda_data: TcxGridDBColumn
                DataBinding.FieldName = 'venda_data'
              end
              object cxgrdbclmnCadastroDBTableView1venda_id: TcxGridDBColumn
                DataBinding.FieldName = 'venda_id'
              end
            end
            object cxgrdlvlCadastroLevel1: TcxGridLevel
              GridView = cxgrdbtblvwCadastroDBTableView1
            end
          end
          object cxgrdCadastro1: TcxGrid
            AlignWithMargins = True
            Left = 5
            Top = 108
            Width = 610
            Height = 97
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object cxgrdbtblvwCadastroDBTableView11: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = dsProd
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'BOL_ID'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BOL_VALOR_DOCUMENTO'
                end
                item
                  Kind = skCount
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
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
              object cxgrdbclmn: TcxGridDBColumn
                DataBinding.FieldName = 'venda_data'
              end
              object cxgrdbclmn1: TcxGridDBColumn
                DataBinding.FieldName = 'venda_id'
              end
              object cxgrdbclmnCadastroDBTableView11prod_venda_id: TcxGridDBColumn
                DataBinding.FieldName = 'prod_venda_id'
              end
              object cxgrdbclmnCadastroDBTableView11prod_codigo: TcxGridDBColumn
                DataBinding.FieldName = 'prod_codigo'
              end
              object cxgrdbclmnCadastroDBTableView11prod_descricao: TcxGridDBColumn
                DataBinding.FieldName = 'prod_descricao'
              end
            end
            object cxgrdlvlCadastroLevel11: TcxGridLevel
              GridView = cxgrdbtblvwCadastroDBTableView11
            end
          end
          object cxGrid1: TcxGrid
            AlignWithMargins = True
            Left = 5
            Top = 211
            Width = 610
            Height = 97
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            object cxGridDBTableView1: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = dsRec
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'BOL_ID'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BOL_VALOR_DOCUMENTO'
                end
                item
                  Kind = skCount
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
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
              object cxGridDBColumn1: TcxGridDBColumn
                DataBinding.FieldName = 'venda_data'
              end
              object cxGridDBColumn2: TcxGridDBColumn
                DataBinding.FieldName = 'venda_id'
              end
              object cxGridDBColumn3: TcxGridDBColumn
                DataBinding.FieldName = 'prod_venda_id'
              end
              object cxGridDBColumn4: TcxGridDBColumn
                DataBinding.FieldName = 'prod_codigo'
              end
              object cxGridDBColumn5: TcxGridDBColumn
                DataBinding.FieldName = 'prod_descricao'
              end
            end
            object cxGridLevel1: TcxGridLevel
              GridView = cxGridDBTableView1
            end
          end
          object cxgrdCadastro11: TcxGrid
            AlignWithMargins = True
            Left = 5
            Top = 314
            Width = 610
            Height = 97
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            object cxgrdbtblvwCadastroDBTableView111: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = dsPag
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  FieldName = 'BOL_ID'
                end
                item
                  Format = ',0.00'
                  Kind = skSum
                  FieldName = 'BOL_VALOR_DOCUMENTO'
                end
                item
                  Kind = skCount
                end>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Clique aqui para definir filtro'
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
              object cxgrdbclmn2: TcxGridDBColumn
                DataBinding.FieldName = 'venda_data'
              end
              object cxgrdbclmn3: TcxGridDBColumn
                DataBinding.FieldName = 'venda_id'
              end
              object cxgrdbclmn4: TcxGridDBColumn
                DataBinding.FieldName = 'prod_venda_id'
              end
              object cxgrdbclmn5: TcxGridDBColumn
                DataBinding.FieldName = 'prod_codigo'
              end
              object cxgrdbclmn6: TcxGridDBColumn
                DataBinding.FieldName = 'prod_descricao'
              end
            end
            object cxgrdlvlCadastroLevel111: TcxGridLevel
              GridView = cxgrdbtblvwCadastroDBTableView111
            end
          end
        end
      end
      inherited tsConfRDPrint: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 620
        ExplicitHeight = 345
        inherited pnlConfRDPrint: TPanel
          Width = 762
          Height = 442
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 234
    Top = 476
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 34
    Top = 464
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 120
    Top = 470
    PixelsPerInch = 96
  end
  inherited RDprint: TRDprint
    Left = 681
    Top = 491
  end
  object fdmVenda: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 721
    Top = 41
    object fdqryVendavenda_data: TDateField
      FieldName = 'venda_data'
    end
    object fdqryVendavenda_id: TIntegerField
      FieldName = 'venda_id'
    end
  end
  object dsVenda: TDataSource
    DataSet = fdmVenda
    Left = 651
    Top = 42
  end
  object fdmpro: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 718
    Top = 162
    object fdqry_venda_id: TIntegerField
      FieldName = 'prod_venda_id'
    end
    object fdqry_codigo: TIntegerField
      FieldName = 'prod_codigo'
    end
    object fdqry_descricao: TStringField
      FieldName = 'prod_descricao'
      Size = 100
    end
  end
  object dsProd: TDataSource
    DataSet = fdmpro
    Left = 647
    Top = 163
  end
  object dsRec: TDataSource
    DataSet = fdmRec
    Left = 648
    Top = 268
  end
  object fdmRec: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 719
    Top = 267
  end
  object dsPag: TDataSource
    DataSet = fdmPag
    Left = 643
    Top = 379
  end
  object fdmPag: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 714
    Top = 378
    object fdqry2: TIntegerField
      FieldName = 'prod_venda_id'
    end
    object fdqry3: TIntegerField
      FieldName = 'prod_codigo'
    end
    object fdqry_descricao2: TStringField
      FieldName = 'prod_descricao'
      Size = 100
    end
  end
end
