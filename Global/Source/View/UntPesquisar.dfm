object FrmPesquisar: TFrmPesquisar
  Left = 0
  Top = 0
  BorderIcons = []
  Caption = 'Sistema - Pesquisar '
  ClientHeight = 557
  ClientWidth = 782
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 13
  object pnlControles: TPanel
    Left = 0
    Top = 497
    Width = 782
    Height = 60
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 496
    ExplicitWidth = 778
    object btnCancelar: TcxButton
      Left = 579
      Top = 1
      Width = 101
      Height = 58
      Align = alRight
      Caption = 'Cancelar [ESC]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 58
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnCancelarClick
      ExplicitLeft = 575
    end
    object btnConfirmar: TcxButton
      Left = 680
      Top = 1
      Width = 101
      Height = 58
      Align = alRight
      Caption = 'Confirmar [F12]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 63
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnConfirmarClick
      ExplicitLeft = 676
    end
  end
  object pnlResultado: TPanel
    Left = 0
    Top = 0
    Width = 782
    Height = 497
    Align = alClient
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Caption = 'Resultados da Busca'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    Padding.Left = 3
    Padding.Top = 3
    Padding.Right = 3
    Padding.Bottom = 3
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 778
    ExplicitHeight = 496
    object grpFiltro: TGroupBox
      Left = 5
      Top = 5
      Width = 772
      Height = 74
      Align = alTop
      Caption = '| Filtros |'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      ExplicitWidth = 768
      DesignSize = (
        772
        74)
      object lbllb2: TLabel
        Left = 10
        Top = 21
        Width = 82
        Height = 13
        Caption = 'Valor Pesquisa'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbllb1: TLabel
        Left = 503
        Top = 21
        Width = 93
        Height = 13
        Caption = 'Escolha o campo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object edtFiltro: TcxTextEdit
        Left = 10
        Top = 38
        Anchors = [akLeft, akTop, akRight]
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Properties.OnChange = edtFiltroPropertiesChange
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        OnKeyDown = edtFiltroKeyDown
        OnKeyUp = edtFiltroKeyUp
        ExplicitWidth = 747
        Width = 751
      end
      object chkTodaParte: TcxCheckBox
        Left = 688
        Top = 38
        Anchors = [akTop, akRight]
        Caption = 'Toda Parte'
        ParentFont = False
        Properties.Alignment = taLeftJustify
        Properties.FullFocusRect = True
        Properties.OnChange = chkTodaPartePropertiesChange
        State = cbsChecked
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.BorderColor = clWindowFrame
        StyleFocused.Color = clBtnFace
        StyleFocused.TextStyle = []
        StyleHot.TextStyle = []
        TabOrder = 2
        Visible = False
        ExplicitLeft = 684
      end
      object cbbFiltro: TcxComboBox
        Left = 503
        Top = 38
        ParentFont = False
        Properties.DropDownListStyle = lsEditFixedList
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.ButtonTransparency = ebtNone
        Style.IsFontAssigned = True
        StyleDisabled.Color = clWhite
        TabOrder = 1
        Visible = False
        OnExit = cbbFiltroExit
        Width = 161
      end
    end
    object cxgrdPesquisa: TcxGrid
      Left = 5
      Top = 79
      Width = 772
      Height = 413
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      ExplicitWidth = 768
      ExplicitHeight = 412
      object cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        FilterBox.Visible = fvNever
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellDblClick = cxgrdbtblvwGridDBPesquisaCellDblClick
        DataController.DataModeController.SmartRefresh = True
        DataController.DataSource = dsPesquisa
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
        Styles.Selection = cxstylCorSel
        OnColumnHeaderClick = cxgrdbtblvwGridDBPesquisaColumnHeaderClick
      end
      object cxgrdlvlGridLevelPesquisa: TcxGridLevel
        GridView = cxgrdbtblvwGridDBPesquisa
      end
    end
  end
  object dsPesquisa: TDataSource
    Left = 64
    Top = 184
  end
  object ACBrEnterTab: TACBrEnterTab
    EnterAsTab = True
    Left = 152
    Top = 184
  end
  object cxstylrpstryCores: TcxStyleRepository
    Left = 360
    Top = 161
    PixelsPerInch = 96
    object cxstylCor1: TcxStyle
      AssignedValues = [svColor]
      Color = clWindow
    end
    object cxstylCor2: TcxStyle
      AssignedValues = [svColor]
      Color = clGradientInactiveCaption
    end
    object cxstylCor3: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clCream
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object cxstylCorSel: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 11468799
      TextColor = clBlack
    end
  end
end
