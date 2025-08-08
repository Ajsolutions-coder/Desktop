object FrmTipoCanc: TFrmTipoCanc
  Left = 0
  Top = 0
  Caption = 'FrmTipoCanc'
  ClientHeight = 549
  ClientWidth = 852
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlPesquisa: TPanel
    Left = 0
    Top = 0
    Width = 852
    Height = 33
    Margins.Top = 0
    Margins.Bottom = 0
    Align = alTop
    BevelOuter = bvNone
    Caption = 'pnlPesquisa'
    Padding.Left = 3
    Padding.Top = 3
    Padding.Right = 3
    Padding.Bottom = 3
    ShowCaption = False
    TabOrder = 0
    object edtPesquisa: TcxTextEdit
      Left = 3
      Top = 3
      Align = alClient
      ParentFont = False
      Properties.CharCase = ecUpperCase
      Properties.LookupItemsSorted = True
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      TextHint = 'Digite valor para pesquisar (Ctrl + P)'
      ExplicitHeight = 39
      Width = 846
    end
  end
  object cxgrdCadastro: TcxGrid
    AlignWithMargins = True
    Left = 3
    Top = 33
    Width = 846
    Height = 516
    Margins.Top = 0
    Margins.Bottom = 0
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    LookAndFeel.NativeStyle = True
    LookAndFeel.ScrollbarMode = sbmHybrid
    LookAndFeel.SkinName = 'UserSkin'
    ExplicitLeft = -231
    ExplicitTop = -37
    ExplicitWidth = 1083
    ExplicitHeight = 586
    object cxgrdCadastroDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FindPanel.InfoText = 'Pesquisa R'#225'pida'
      FindPanel.Position = fppBottom
      FindPanel.ShowClearButton = False
      FindPanel.ShowCloseButton = False
      FindPanel.ShowFindButton = False
      DataController.DataSource = dsTipoCanc
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Filter.AutoDataSetFilter = True
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHiding = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.DataRowFixing = True
      OptionsCustomize.DataRowSizing = True
      OptionsCustomize.GroupRowSizing = True
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsSelection.MultiSelect = True
      OptionsSelection.CheckBoxPosition = cbpIndicator
      OptionsSelection.CheckBoxVisibility = [cbvDataRow, cbvGroupRow, cbvColumnHeader]
      OptionsSelection.ShowCheckBoxesDynamically = True
      OptionsView.NoDataToDisplayInfoText = 'N'#227'o existem dados a serem exibidos.'
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.GroupRowStyle = grsOffice11
      OptionsView.Indicator = True
      Preview.Visible = True
      object cxgrdCadastroDBTableView1descricao: TcxGridDBColumn
        DataBinding.FieldName = 'descricao'
        Width = 346
      end
      object cxgrdCadastroDBTableView1codigo: TcxGridDBColumn
        DataBinding.FieldName = 'codigo'
        Width = 83
      end
    end
    object cxgrdCadastroLevel1: TcxGridLevel
      GridView = cxgrdCadastroDBTableView1
    end
  end
  object fdmtbTipoCanc: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 608
    Top = 216
    object fdmtbTipoCancdescricao: TStringField
      DisplayWidth = 100
      FieldName = 'descricao'
      Size = 100
    end
    object fdmtbTipoCanccodigo: TIntegerField
      FieldName = 'codigo'
    end
  end
  object dsTipoCanc: TDataSource
    AutoEdit = False
    DataSet = fdmtbTipoCanc
    Left = 608
    Top = 272
  end
end
