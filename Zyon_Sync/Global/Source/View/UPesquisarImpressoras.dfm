inherited FrmPesquisarImpressoras: TFrmPesquisarImpressoras
  Caption = 'Pesquisar Impressoras'
  ClientHeight = 464
  ClientWidth = 505
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 521
  ExplicitHeight = 503
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 418
    Width = 505
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 418
    ExplicitWidth = 505
    inherited btnFechar: TBitBtn
      Left = 373
      DoubleBuffered = True
      ExplicitLeft = 373
    end
    inherited btnCancelar: TBitBtn
      Left = 244
      DoubleBuffered = True
      ExplicitLeft = 244
    end
    inherited btnConfirmar: TBitBtn
      Left = 372
      DoubleBuffered = True
      ExplicitLeft = 372
    end
  end
  inherited pnlDados: TPanel
    Width = 505
    Height = 418
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 505
    ExplicitHeight = 418
    inherited pgcManutencao: TPageControl
      Width = 501
      Height = 414
      ExplicitWidth = 501
      ExplicitHeight = 414
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 493
        ExplicitHeight = 386
        inherited pnlDadosPrincipais: TPanel
          Width = 493
          Height = 386
          StyleElements = [seFont, seClient, seBorder]
          ExplicitLeft = -24
          ExplicitTop = 3
          ExplicitWidth = 549
          ExplicitHeight = 311
          object pnlTopo: TPanel
            Left = 2
            Top = 2
            Width = 489
            Height = 53
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlTopo'
            ShowCaption = False
            TabOrder = 0
            DesignSize = (
              489
              53)
            object lbllb2: TLabel
              Left = 8
              Top = 7
              Width = 46
              Height = 13
              Caption = 'Pesquisar'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtFiltro: TcxTextEdit
              Left = 8
              Top = 23
              Anchors = [akLeft, akTop, akRight]
              Properties.CharCase = ecUpperCase
              Properties.OnChange = edtFiltroPropertiesChange
              TabOrder = 0
              Width = 469
            end
          end
          object cxgrdPesquisa: TcxGrid
            Left = 2
            Top = 55
            Width = 489
            Height = 329
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ExplicitLeft = 4
            ExplicitTop = 14
            ExplicitWidth = 473
            ExplicitHeight = 306
            object cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              FilterBox.Visible = fvNever
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataModeController.SmartRefresh = True
              DataController.DataSource = dsImpressoras
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              FilterRow.InfoText = 'Digite aqui para pesquisar'
              FilterRow.Visible = True
              FilterRow.ApplyChanges = fracDelayed
              OptionsData.Deleting = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              Styles.Content = cxstylCor1
              Styles.ContentEven = cxstylCor2
              object cxgrdbtblvwGridDBPesquisaIMP_NOME: TcxGridDBColumn
                DataBinding.FieldName = 'IMP_NOME'
                Width = 319
              end
              object cxgrdbtblvwGridDBPesquisaIMP_LOCAL: TcxGridDBColumn
                DataBinding.FieldName = 'IMP_LOCAL'
                Width = 132
              end
            end
            object cxgrdlvlGridLevelPesquisa: TcxGridLevel
              GridView = cxgrdbtblvwGridDBPesquisa
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 112
    Top = 368
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 192
    Top = 368
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 368
    PixelsPerInch = 96
  end
  object fdmtbImpressoras: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 64
    Top = 288
    object fdmtbImpressorasIMP_NOME: TStringField
      DisplayLabel = 'Impressora'
      FieldName = 'IMP_NOME'
      Size = 200
    end
    object fdmtbImpressorasIMP_LOCAL: TStringField
      DisplayLabel = 'Local'
      FieldName = 'IMP_LOCAL'
    end
  end
  object dsImpressoras: TDataSource
    DataSet = fdmtbImpressoras
    Left = 240
    Top = 240
  end
end
