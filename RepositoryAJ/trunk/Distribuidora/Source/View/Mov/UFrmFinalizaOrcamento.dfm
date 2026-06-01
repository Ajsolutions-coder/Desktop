object FrmFinalizarOrcamento: TFrmFinalizarOrcamento
  Left = 0
  Top = 0
  BorderIcons = [biMaximize]
  BorderStyle = bsSingle
  Caption = 'Finalizar Venda'
  ClientHeight = 723
  ClientWidth = 1821
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnResize = FormResize
  OnShow = FormShow
  TextHeight = 13
  object pnlFinalizarCupom: TPanel
    Left = 0
    Top = 0
    Width = 1821
    Height = 723
    Align = alClient
    BevelOuter = bvNone
    Color = 16311004
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    ShowCaption = False
    TabOrder = 0
    StyleElements = [seFont, seBorder]
    object pnlPgtoMostra: TPanel
      Left = 0
      Top = 0
      Width = 1821
      Height = 723
      Align = alClient
      Color = 16311004
      Padding.Left = 3
      Padding.Top = 3
      Padding.Right = 3
      Padding.Bottom = 3
      ParentBackground = False
      TabOrder = 0
      StyleElements = [seFont, seBorder]
      object pnlFormaPagto: TPanel
        AlignWithMargins = True
        Left = 535
        Top = 7
        Width = 1279
        Height = 709
        Align = alClient
        BevelOuter = bvNone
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
        TabOrder = 0
        object lbl1: TLabel
          AlignWithMargins = True
          Left = 6
          Top = 6
          Width = 1267
          Height = 22
          Align = alTop
          Caption = 'Formas de pagamentos dispon'#237'veis'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
          ExplicitWidth = 331
        end
        object cxgrdFormasPgto: TcxGrid
          Left = 3
          Top = 31
          Width = 1273
          Height = 371
          Align = alClient
          BorderStyle = cxcbsNone
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          LookAndFeel.Kind = lfUltraFlat
          LookAndFeel.NativeStyle = False
          LookAndFeel.SkinName = 'TheAsphaltWorld'
          object cxgrdblytvwFormasPgto: TcxGridDBLayoutView
            OnKeyDown = cxgrdblytvwFormasPgtoKeyDown
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCellDblClick = cxgrdblytvwFormasPgtoCellDblClick
            OnEditKeyDown = cxgrdblytvwFormasPgtoEditKeyDown
            DataController.DataSource = DMOrcamento.dsLISTA_FORMA_PGTO
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.RecordScrollMode = rsmByPixel
            OptionsCustomize.GroupExpanding = True
            OptionsCustomize.ItemFiltering = False
            OptionsCustomize.RecordExpanding = True
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsSelection.HideSelection = True
            OptionsSelection.InvertSelect = False
            OptionsSelection.UnselectFocusedRecordOnExit = False
            OptionsView.NavigatorOffset = 10
            OptionsView.ScrollBars = ssVertical
            OptionsView.CenterRecords = False
            OptionsView.ItemPadding.AssignedValues = [lpavBottom, lpavLeft, lpavRight, lpavTop]
            OptionsView.ItemPadding.Bottom = 1
            OptionsView.ItemPadding.Left = 1
            OptionsView.ItemPadding.Right = 1
            OptionsView.ItemPadding.Top = 1
            OptionsView.MinValueWidth = 8
            OptionsView.RecordBorderWidth = 1
            OptionsView.RecordCaption.Visible = False
            OptionsView.RecordIndent = 0
            OptionsView.SeparatorWidth = 1
            OptionsView.ShowOnlyEntireRecords = False
            OptionsView.SingleRecordStretch = srsVertical
            OptionsView.ViewMode = lvvmMultiRow
            object cxgrdblytvwtmFormasPgtoFPG_IMAGEM: TcxGridDBLayoutViewItem
              DataBinding.FieldName = 'FPG_IMAGEM'
              PropertiesClassName = 'TcxImageProperties'
              Properties.FitMode = ifmStretch
              Properties.GraphicClassName = 'TdxPNGImage'
              Properties.GraphicTransparency = gtTransparent
              LayoutItem = cxgrdlytmFormasPgtoLayoutItem5
              Options.Editing = False
              Options.Filtering = False
              Options.FilteringWithFindPanel = False
              Options.Focusing = False
              Options.IgnoreTimeForFiltering = False
              Options.FilteringAddValueItems = False
              Options.FilteringFilteredItemsList = False
              Options.FilteringMRUItemsList = False
              Options.FilteringPopup = False
              Options.FilteringPopupMultiSelect = False
            end
            object cxgrdblytvwtmFormasPgtoFPG_DESCRICAO: TcxGridDBLayoutViewItem
              DataBinding.FieldName = 'FPG_DESCRICAO'
              PropertiesClassName = 'TcxLabelProperties'
              Properties.Alignment.Horz = taCenter
              Properties.Alignment.Vert = taVCenter
              Properties.WordWrap = True
              LayoutItem = cxgrdlytmFormasPgtoLayoutItem2
              Options.Editing = False
              Options.Filtering = False
              Options.FilteringWithFindPanel = False
              Options.Focusing = False
              Options.IgnoreTimeForFiltering = False
              Options.FilteringAddValueItems = False
              Options.FilteringFilteredItemsList = False
              Options.FilteringMRUItemsList = False
              Options.FilteringPopup = False
              Options.FilteringPopupMultiSelect = False
            end
            object cxgrdblytvwtmFormasPgtoFPG_ID: TcxGridDBLayoutViewItem
              DataBinding.FieldName = 'FPG_ID'
              Visible = False
              LayoutItem = cxgrdlytmFormasPgtoLayoutItem1
            end
            object dxLayoutGroup1: TdxLayoutGroup
              AlignHorz = ahLeft
              AlignVert = avTop
              CaptionOptions.Text = 'Template Layout'
              Hidden = True
              ShowBorder = False
              Index = -1
            end
            object cxgrdlytmFormasPgtoLayoutItem2: TcxGridLayoutItem
              Parent = dxLayoutGroup1
              AlignVert = avBottom
              SizeOptions.Height = 48
              SizeOptions.Width = 85
              CaptionOptions.Visible = False
              Index = 1
            end
            object cxgrdlytmFormasPgtoLayoutItem5: TcxGridLayoutItem
              Parent = dxLayoutGroup1
              AlignVert = avClient
              SizeOptions.Height = 72
              SizeOptions.Width = 128
              CaptionOptions.Visible = False
              Index = 0
            end
            object cxgrdlytmFormasPgtoLayoutItem1: TcxGridLayoutItem
              Index = -1
            end
          end
          object cxgrdlvl2: TcxGridLevel
            GridView = cxgrdblytvwFormasPgto
          end
        end
        object pnlPagmento: TPanel
          Left = 3
          Top = 402
          Width = 1273
          Height = 304
          Align = alBottom
          BevelOuter = bvNone
          Color = 16311004
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentBackground = False
          ParentFont = False
          ShowCaption = False
          TabOrder = 1
          StyleElements = [seFont, seBorder]
          object pnlRecebidos: TPanel
            AlignWithMargins = True
            Left = 6
            Top = 6
            Width = 1261
            Height = 292
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 0
            object lblRecebimentos: TLabel
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 1255
              Height = 22
              Align = alTop
              Caption = 'Recebimentos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -19
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              Transparent = True
              ExplicitWidth = 132
            end
            object cxgrdPagamentos: TcxGrid
              AlignWithMargins = True
              Left = 3
              Top = 31
              Width = 1255
              Height = 258
              Align = alClient
              BorderStyle = cxcbsNone
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              LookAndFeel.Kind = lfUltraFlat
              LookAndFeel.NativeStyle = False
              LookAndFeel.SkinName = 'TheAsphaltWorld'
              object cxgrdblytvwPgtoEfetuados: TcxGridDBLayoutView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = DMOrcamento.dsLISTA_ORCAMENTO_PARCELA
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                OptionsBehavior.RecordScrollMode = rsmByPixel
                OptionsCustomize.GroupExpanding = True
                OptionsCustomize.ItemFiltering = False
                OptionsCustomize.RecordExpanding = True
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsSelection.HideSelection = True
                OptionsSelection.InvertSelect = False
                OptionsSelection.UnselectFocusedRecordOnExit = False
                OptionsView.NavigatorOffset = 10
                OptionsView.ScrollBars = ssVertical
                OptionsView.CenterRecords = False
                OptionsView.ItemPadding.AssignedValues = [lpavBottom, lpavLeft, lpavRight, lpavTop]
                OptionsView.ItemPadding.Bottom = 1
                OptionsView.ItemPadding.Left = 1
                OptionsView.ItemPadding.Right = 1
                OptionsView.ItemPadding.Top = 1
                OptionsView.MinValueWidth = 8
                OptionsView.RecordBorderWidth = 1
                OptionsView.RecordCaption.Visible = False
                OptionsView.RecordIndent = 0
                OptionsView.SeparatorWidth = 1
                OptionsView.SingleRecordStretch = srsVertical
                OptionsView.ViewMode = lvvmMultiRow
                object cxgrdblytvwtmPgtoEfetuadosFPG_IMAGEM: TcxGridDBLayoutViewItem
                  Caption = 'Imagem'
                  DataBinding.FieldName = 'FPG_IMAGEM'
                  PropertiesClassName = 'TcxImageProperties'
                  Properties.FitMode = ifmStretch
                  Properties.GraphicClassName = 'TdxPNGImage'
                  Properties.ReadOnly = False
                  LayoutItem = cxgrdlytmPgtoEfetuadosLayoutItem11
                  Options.Editing = False
                  Options.Filtering = False
                  Options.FilteringWithFindPanel = False
                  Options.Focusing = False
                  Options.IgnoreTimeForFiltering = False
                  Options.FilteringAddValueItems = False
                  Options.FilteringFilteredItemsList = False
                  Options.FilteringMRUItemsList = False
                  Options.FilteringPopup = False
                  Options.FilteringPopupMultiSelect = False
                end
                object cxgrdblytvwtmPgtoEfetuadosORCP_PARCELA: TcxGridDBLayoutViewItem
                  Caption = 'Seq'
                  DataBinding.FieldName = 'ORCP_PARCELA'
                  PropertiesClassName = 'TcxLabelProperties'
                  Properties.Alignment.Horz = taLeftJustify
                  Properties.WordWrap = True
                  LayoutItem = cxgrdlytmPgtoEfetuadosLayoutItem3
                  Styles.Content = cxstyl
                end
                object cxgrdblytvwtmPgtoEfetuadosORCP_DESCRICAO: TcxGridDBLayoutViewItem
                  Caption = 'Descri'#231#227'o'
                  DataBinding.FieldName = 'ORCP_DESCRICAO'
                  PropertiesClassName = 'TcxLabelProperties'
                  LayoutItem = cxgrdlytmPgtoEfetuadosLayoutItem9
                  Styles.Content = cxstyl
                end
                object cxgrdblytvwtmPgtoEfetuadosORCP_VALOR: TcxGridDBLayoutViewItem
                  DataBinding.FieldName = 'ORCP_VALOR'
                  PropertiesClassName = 'TcxCalcEditProperties'
                  LayoutItem = cxgrdlytmPgtoEfetuadosLayoutItem5
                  Styles.Content = cxstyl
                end
                object dxlytgrp2: TdxLayoutGroup
                  AlignHorz = ahLeft
                  AlignVert = avTop
                  CaptionOptions.Text = 'Template Layout'
                  Hidden = True
                  ShowBorder = False
                  Index = -1
                end
                object cxgrdlytmPgtoEfetuadosLayoutItem3: TcxGridLayoutItem
                  Parent = dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup2
                  AlignHorz = ahLeft
                  AlignVert = avClient
                  SizeOptions.Height = 15
                  SizeOptions.Width = 124
                  CaptionOptions.Visible = False
                  Index = 0
                end
                object cxgrdlytmPgtoEfetuadosLayoutItem5: TcxGridLayoutItem
                  Parent = dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup2
                  AlignVert = avClient
                  SizeOptions.Height = 22
                  SizeOptions.Width = 124
                  CaptionOptions.Visible = False
                  Index = 1
                end
                object cxgrdlytmPgtoEfetuadosLayoutItem9: TcxGridLayoutItem
                  Parent = dxlytgrp2
                  AlignHorz = ahClient
                  AlignVert = avTop
                  SizeOptions.Height = 31
                  SizeOptions.Width = 73
                  CaptionOptions.Visible = False
                  Index = 1
                end
                object cxgrdlytmPgtoEfetuadosLayoutItem11: TcxGridLayoutItem
                  Parent = dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup1
                  AlignVert = avClient
                  SizeOptions.Height = 56
                  SizeOptions.Width = 95
                  CaptionOptions.AlignHorz = taCenter
                  CaptionOptions.Visible = False
                  Index = 0
                end
                object dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup1: TdxLayoutAutoCreatedGroup
                  Parent = dxlytgrp2
                  AlignHorz = ahClient
                  AlignVert = avTop
                  LayoutDirection = ldHorizontal
                  Index = 0
                end
                object dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup2: TdxLayoutAutoCreatedGroup
                  Parent = dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup1
                  AlignHorz = ahLeft
                  Index = 1
                end
              end
              object cxgrdlvl1: TcxGridLevel
                GridView = cxgrdblytvwPgtoEfetuados
              end
            end
          end
        end
      end
      object pnlResumo: TPanel
        AlignWithMargins = True
        Left = 7
        Top = 7
        Width = 522
        Height = 709
        Align = alLeft
        BevelOuter = bvNone
        Caption = 'pnlResumo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ShowCaption = False
        TabOrder = 1
        object pFooterItens: TPanel
          Left = 0
          Top = 0
          Width = 521
          Height = 709
          Align = alLeft
          BevelOuter = bvNone
          Color = 16311004
          ParentBackground = False
          TabOrder = 0
          StyleElements = [seFont, seBorder]
          DesignSize = (
            521
            709)
          object JvShape4: TJvShape
            AlignWithMargins = True
            Left = 3
            Top = 608
            Width = 515
            Height = 98
            Align = alBottom
            Brush.Color = 14286809
            Shape = stRoundRect
            ExplicitTop = 601
            ExplicitWidth = 624
          end
          object JvShape3: TJvShape
            AlignWithMargins = True
            Left = 3
            Top = 504
            Width = 515
            Height = 98
            Align = alBottom
            Shape = stRoundRect
            ExplicitLeft = 8
            ExplicitTop = 490
            ExplicitWidth = 624
          end
          object JvShape2: TJvShape
            AlignWithMargins = True
            Left = 3
            Top = 400
            Width = 515
            Height = 98
            Align = alBottom
            Shape = stRoundRect
            ExplicitLeft = 8
            ExplicitTop = 386
            ExplicitWidth = 624
          end
          object JvShape1: TJvShape
            AlignWithMargins = True
            Left = 3
            Top = 296
            Width = 515
            Height = 98
            Align = alBottom
            Shape = stRoundRect
            ExplicitTop = 282
            ExplicitWidth = 624
          end
          object lbl4: TLabel
            Left = 6
            Top = 314
            Width = 225
            Height = 32
            Anchors = [akLeft, akBottom]
            Caption = 'Valor Pagamento'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -27
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = True
          end
          object lbl5: TLabel
            Left = 13
            Top = 522
            Width = 191
            Height = 32
            Anchors = [akLeft, akBottom]
            Caption = 'Valor Restante'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -27
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = True
          end
          object lbl6: TLabel
            Left = 13
            Top = 626
            Width = 77
            Height = 32
            Anchors = [akLeft, akBottom]
            Caption = 'Troco'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -27
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = True
          end
          object lbl7: TLabel
            Left = 13
            Top = 418
            Width = 143
            Height = 32
            Anchors = [akLeft, akBottom]
            Caption = 'Valor Pago'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -27
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = True
          end
          object edtValorFPG: TJvCalcEdit
            Left = 257
            Top = 314
            Width = 256
            Height = 62
            BevelEdges = [beTop, beRight, beBottom]
            Flat = False
            ParentFlat = False
            ImeMode = imDisable
            AutoSize = False
            BorderStyle = bsNone
            CheckOnExit = True
            Color = clWhite
            DisplayFormat = ',0.00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -45
            Font.Name = 'Tahoma'
            Font.Style = []
            ImageKind = ikCustom
            Anchors = [akRight, akBottom]
            ParentFont = False
            ShowButton = False
            TabOrder = 0
            ZeroEmpty = False
            DisabledTextColor = clBlack
            DecimalPlacesAlwaysShown = True
            OnExit = edtValorFPGExit
            OnKeyDown = edtValorFPGKeyDown
          end
          object dbedtFC_TOTAL_PAGO: TcxDBCurrencyEdit
            Left = 221
            Top = 522
            Anchors = [akRight, akBottom]
            AutoSize = False
            DataBinding.DataField = 'FC_TOTAL_PAGO'
            DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taRightJustify
            Properties.DisplayFormat = ',0.00'
            Properties.EditFormat = ',0.00'
            Properties.ReadOnly = True
            Style.BorderColor = clWindow
            Style.Color = clWhite
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clNavy
            Style.Font.Height = -45
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.TextStyle = [fsBold]
            Style.IsFontAssigned = True
            StyleDisabled.BorderColor = clWhite
            StyleDisabled.Color = clWhite
            StyleDisabled.TextColor = clNavy
            TabOrder = 1
            Height = 62
            Width = 292
          end
          object dbedtFC_VALOR_FALTA: TcxDBCurrencyEdit
            Left = 221
            Top = 418
            Anchors = [akRight, akBottom]
            AutoSize = False
            DataBinding.DataField = 'FC_VALOR_FALTA'
            DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taRightJustify
            Properties.DisplayFormat = ',0.00'
            Properties.EditFormat = ',0.00'
            Properties.ReadOnly = True
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clNavy
            Style.Font.Height = -45
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.TextStyle = [fsBold]
            Style.IsFontAssigned = True
            StyleDisabled.BorderColor = clWhite
            StyleDisabled.Color = clWhite
            StyleDisabled.TextColor = clNavy
            TabOrder = 2
            Height = 62
            Width = 292
          end
          object dbedtFC_VALOR_TROCO: TcxDBCurrencyEdit
            Left = 221
            Top = 626
            Anchors = [akRight, akBottom]
            AutoSize = False
            DataBinding.DataField = 'FC_VALOR_TROCO'
            DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
            Enabled = False
            ParentFont = False
            Properties.Alignment.Horz = taRightJustify
            Properties.DisplayFormat = ',0.00'
            Properties.EditFormat = ',0.00'
            Properties.ReadOnly = True
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clNavy
            Style.Font.Height = -45
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.TextColor = clBlack
            Style.TextStyle = [fsBold]
            Style.IsFontAssigned = True
            StyleDisabled.BorderColor = 14286809
            StyleDisabled.Color = 14286809
            StyleDisabled.TextColor = clBlack
            TabOrder = 3
            Height = 62
            Width = 292
          end
          object grpTopo: TGroupBox
            AlignWithMargins = True
            Left = 3
            Top = 3
            Width = 515
            Height = 262
            Align = alTop
            Caption = '| Totalizadores |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -19
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            DesignSize = (
              515
              262)
            object jvshp4: TJvShape
              AlignWithMargins = True
              Left = 5
              Top = 190
              Width = 505
              Height = 65
              Align = alTop
              Shape = stRoundRect
              ExplicitLeft = 7
              ExplicitWidth = 614
            end
            object jvshp2: TJvShape
              AlignWithMargins = True
              Left = 5
              Top = 136
              Width = 505
              Height = 48
              Align = alTop
              Shape = stRoundRect
              ExplicitLeft = 17
              ExplicitTop = 187
              ExplicitWidth = 620
            end
            object jvshp1: TJvShape
              AlignWithMargins = True
              Left = 5
              Top = 28
              Width = 505
              Height = 48
              Align = alTop
              Shape = stRoundRect
              ExplicitTop = 19
              ExplicitWidth = 620
            end
            object jvshp3: TJvShape
              AlignWithMargins = True
              Left = 5
              Top = 82
              Width = 505
              Height = 48
              Align = alTop
              Shape = stRoundRect
              ExplicitTop = 72
              ExplicitWidth = 614
            end
            object lblFooterItensTitVolume: TLabel
              AlignWithMargins = True
              Left = 10
              Top = 34
              Width = 176
              Height = 35
              Alignment = taCenter
              Anchors = [akLeft, akRight, akBottom]
              AutoSize = False
              Caption = 'Volumes'
              Font.Charset = ANSI_CHARSET
              Font.Color = 9016219
              Font.Height = -29
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lblFooterItensTitAcrescimo: TLabel
              Left = 10
              Top = 142
              Width = 150
              Height = 35
              Anchors = [akLeft, akRight, akBottom]
              Caption = 'Acr'#233'scimo'
              Font.Charset = ANSI_CHARSET
              Font.Color = 9016219
              Font.Height = -29
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lblFooterItensTitValorTotal: TLabel
              Left = 10
              Top = 200
              Width = 176
              Height = 39
              Alignment = taCenter
              Anchors = [akLeft, akRight, akBottom]
              Caption = 'Valor Total'
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Height = -32
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lblFooterItensTitDesconto: TLabel
              Left = 10
              Top = 88
              Width = 136
              Height = 35
              Anchors = [akLeft, akRight, akBottom]
              Caption = 'Desconto'
              Font.Charset = ANSI_CHARSET
              Font.Color = 9016219
              Font.Height = -29
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object dblbl1: TcxDBLabel
              Left = 286
              Top = 34
              Anchors = [akTop, akRight, akBottom]
              DataBinding.DataField = 'ORC_NR_ITENS'
              DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -29
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Transparent = True
              Height = 35
              Width = 213
            end
            object cxDBLabel1: TcxDBLabel
              Left = 286
              Top = 88
              Anchors = [akTop, akRight, akBottom]
              DataBinding.DataField = 'FC_TOTAL_DESCONTO'
              DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -29
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 1
              Transparent = True
              Height = 35
              Width = 213
            end
            object cxDBLabel2: TcxDBLabel
              Left = 286
              Top = 142
              Anchors = [akTop, akRight, akBottom]
              DataBinding.DataField = 'FC_TOTAL_ACRESC'
              DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -29
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 2
              Transparent = True
              Height = 35
              Width = 213
            end
            object cxDBLabel3: TcxDBLabel
              Left = 254
              Top = 200
              Anchors = [akTop, akRight, akBottom]
              DataBinding.DataField = 'ORC_VALOR_TOTAL'
              DataBinding.DataSource = DMOrcamento.dsTB_ORCAMENTO
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -37
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 3
              Transparent = True
              Height = 45
              Width = 245
            end
          end
        end
      end
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 1136
    Top = 728
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 15395562
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 8404992
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clGray
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clWhite
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clWindow
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle4: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clGradientInactiveCaption
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle5: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle6: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -21
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object cxstyl2: TcxStyle
    end
  end
  object cxstylrpstry: TcxStyleRepository
    PixelsPerInch = 96
    object cxstyl: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
    end
  end
end
