object FrmPesquisar: TFrmPesquisar
  Left = 0
  Top = 0
  BorderIcons = []
  Caption = 'Sistema - Pesquisar '
  ClientHeight = 559
  ClientWidth = 776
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
    Top = 521
    Width = 776
    Height = 38
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 522
    ExplicitWidth = 780
    DesignSize = (
      776
      38)
    object btnConfirmar: TBitBtn
      Left = 632
      Top = 3
      Width = 122
      Height = 30
      Anchors = [akTop, akRight]
      Caption = 'Confirmar [F12]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 0
      OnClick = btnConfirmarClick
      ExplicitLeft = 640
    end
    object btnCancelar: TBitBtn
      Left = 509
      Top = 3
      Width = 122
      Height = 30
      Anchors = [akTop, akRight]
      Caption = 'Cancelar [ESC]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333000033338833333333333333333F333333333333
        0000333911833333983333333388F333333F3333000033391118333911833333
        38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
        911118111118333338F3338F833338F3000033333911111111833333338F3338
        3333F8330000333333911111183333333338F333333F83330000333333311111
        8333333333338F3333383333000033333339111183333333333338F333833333
        00003333339111118333333333333833338F3333000033333911181118333333
        33338333338F333300003333911183911183333333383338F338F33300003333
        9118333911183333338F33838F338F33000033333913333391113333338FF833
        38F338F300003333333333333919333333388333338FFF830000333333333333
        3333333333333333333888330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 1
      OnClick = btnCancelarClick
      ExplicitLeft = 517
    end
  end
  object pnlResultado: TPanel
    Left = 0
    Top = 0
    Width = 776
    Height = 521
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
    ExplicitWidth = 780
    ExplicitHeight = 522
    object grpResultado: TGroupBox
      Left = 5
      Top = 79
      Width = 770
      Height = 438
      Align = alClient
      BiDiMode = bdLeftToRight
      Caption = '| Resultados da Busca|'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Padding.Left = 3
      Padding.Right = 3
      Padding.Bottom = 3
      ParentBackground = False
      ParentBiDiMode = False
      ParentColor = False
      ParentFont = False
      TabOrder = 1
      object cxgrdPesquisa: TcxGrid
        Left = 5
        Top = 21
        Width = 760
        Height = 388
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        ExplicitHeight = 391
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
      object pgbStatus: TcxProgressBar
        Left = 5
        Top = 409
        Align = alBottom
        ParentFont = False
        Position = 100.000000000000000000
        Properties.AnimationSpeed = 2
        Properties.BarStyle = cxbsAnimation
        Properties.BeginColor = 6750054
        Properties.EndColor = clHighlight
        Properties.OverloadBeginColor = clHighlight
        Properties.OverloadEndColor = clHighlight
        Properties.PeakColor = clHighlight
        Properties.PeakValue = 100.000000000000000000
        Properties.ShowTextStyle = cxtsText
        Properties.SolidTextColor = True
        Properties.Text = 'Aguarde... Pesquisando registros. Isso pode demorar um pouco.'
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clBlack
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.LookAndFeel.NativeStyle = True
        Style.IsFontAssigned = True
        StyleDisabled.LookAndFeel.NativeStyle = True
        StyleFocused.LookAndFeel.NativeStyle = True
        StyleHot.LookAndFeel.NativeStyle = True
        TabOrder = 1
        Visible = False
        ExplicitTop = 412
        Width = 760
      end
    end
    object grpFiltro: TGroupBox
      Left = 5
      Top = 5
      Width = 770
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
      DesignSize = (
        766
        74)
      object lbllb2: TLabel
        Left = 10
        Top = 21
        Width = 288
        Height = 13
        Caption = 'Texto a ser pesquisado (Tecle [ENTER] para filtrar.)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbllb1: TLabel
        Left = 549
        Top = 68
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
        Text = 'DIGITE AQUI PARA PESQUISAR'
        OnKeyDown = edtFiltroKeyDown
        ExplicitWidth = 751
        Width = 747
      end
      object chkTodaParte: TcxCheckBox
        Left = 684
        Top = 68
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
        ExplicitLeft = 688
      end
      object cbbFiltro: TcxComboBox
        Left = 520
        Top = 65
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
