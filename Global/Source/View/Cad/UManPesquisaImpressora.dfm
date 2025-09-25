inherited FrmManPesquisaImpressora: TFrmManPesquisaImpressora
  Caption = 'Pesquisar Impressoras'
  ClientWidth = 654
  OnDestroy = FormDestroy
  ExplicitWidth = 666
  ExplicitHeight = 475
  TextHeight = 13
  inherited pnlControles: TPanel
    Width = 654
    ExplicitTop = 376
    ExplicitWidth = 650
    inherited btnCancelar: TcxButton
      Left = 349
      LookAndFeel.SkinName = ''
      ExplicitLeft = 345
    end
    inherited btnConfirmar: TcxButton
      Left = 450
      LookAndFeel.SkinName = ''
      ExplicitLeft = 446
      ExplicitTop = 2
    end
    inherited btnFechar: TcxButton
      Left = 551
      LookAndFeel.SkinName = ''
      ExplicitLeft = 547
    end
  end
  inherited pnlDados: TPanel
    Width = 654
    ExplicitWidth = 650
    ExplicitHeight = 376
    inherited pgcManutencao: TPageControl
      Width = 650
      Height = 373
      ExplicitWidth = 646
      ExplicitHeight = 372
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 642
        ExplicitHeight = 345
        inherited pnlDadosPrincipais: TPanel
          Width = 642
          Height = 345
          ExplicitWidth = 638
          ExplicitHeight = 344
          object grpResultado: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 76
            Width = 632
            Height = 264
            Margins.Top = 0
            Align = alClient
            BiDiMode = bdLeftToRight
            Caption = '| Resultados da Pesquisa|'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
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
            ExplicitTop = 49
            ExplicitWidth = 628
            ExplicitHeight = 290
            object cxgrdPesquisa: TcxGrid
              Left = 5
              Top = 15
              Width = 622
              Height = 244
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 618
              ExplicitHeight = 270
              object cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                FindPanel.ApplyInputDelay = 500
                FindPanel.ClearFindFilterTextOnClose = False
                FindPanel.InfoText = 'Digite para pesquisar'
                FindPanel.ShowClearButton = False
                FindPanel.ShowCloseButton = False
                FindPanel.ShowFindButton = False
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataModeController.SmartRefresh = True
                DataController.DataSource = dsImpressoras
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Digite aqui para pesquisar'
                FilterRow.ApplyChanges = fracDelayed
                OptionsCustomize.ColumnsQuickCustomization = True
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
                  Width = 427
                end
                object cxgrdbtblvwGridDBPesquisaIMP_LOCAL: TcxGridDBColumn
                  DataBinding.FieldName = 'IMP_LOCAL'
                  Width = 160
                end
              end
              object cxgrdlvlGridLevelPesquisa: TcxGridLevel
                GridView = cxgrdbtblvwGridDBPesquisa
              end
            end
          end
          object grpFiltro: TGroupBox
            Left = 2
            Top = 2
            Width = 638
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
            ExplicitLeft = 4
            ExplicitTop = 10
            DesignSize = (
              638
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
            object edtPesquisa: TcxTextEdit
              Left = 10
              Top = 38
              Anchors = [akLeft, akTop, akRight]
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.OnChange = edtPesquisaPropertiesChange
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -13
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Text = 'DIGITE AQUI PARA PESQUISAR'
              Width = 618
            end
            object chkTodaParte: TcxCheckBox
              Left = 680
              Top = 68
              Anchors = [akTop, akRight]
              Caption = 'Toda Parte'
              ParentFont = False
              Properties.Alignment = taLeftJustify
              Properties.FullFocusRect = True
              State = cbsChecked
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleFocused.BorderColor = clWindowFrame
              StyleFocused.Color = clBtnFace
              StyleFocused.TextStyle = []
              StyleHot.TextStyle = []
              TabOrder = 2
              Visible = False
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
              Width = 161
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  object dsImpressoras: TDataSource
    DataSet = fdmtbImpressoras
    Left = 168
    Top = 232
  end
  object fdmtbImpressoras: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 168
    Top = 176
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
end
