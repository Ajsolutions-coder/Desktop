inherited frmManCupomExpresso: TfrmManCupomExpresso
  BorderIcons = [biMaximize]
  Caption = 'Emiss'#227'o Cupom Expresso'
  ClientHeight = 615
  ClientWidth = 1132
  WindowState = wsMaximized
  OnClose = FormClose
  ExplicitWidth = 1148
  ExplicitHeight = 654
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 555
    Width = 1132
    ExplicitTop = 555
    ExplicitWidth = 1132
    inherited btnCancelar: TcxButton
      Left = 866
      Width = 132
      LookAndFeel.SkinName = ''
      ExplicitLeft = 866
      ExplicitWidth = 132
    end
    inherited btnConfirmar: TcxButton
      Left = 734
      Width = 132
      Caption = 'Gerar NFC-e [F12]'
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 109
      ExplicitLeft = 734
      ExplicitWidth = 132
    end
    inherited btnFechar: TcxButton
      Left = 998
      Width = 132
      LookAndFeel.SkinName = ''
      ExplicitLeft = 998
      ExplicitWidth = 132
    end
    inherited btn1: TBitBtn
      Left = 11
      Top = 62
      DoubleBuffered = True
      ExplicitLeft = 11
      ExplicitTop = 62
    end
    object btnGerarCupom: TcxButton
      Left = 134
      Top = 2
      Width = 132
      Height = 56
      Align = alLeft
      Caption = 'Escolher Itens [F6]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 71
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 4
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnGerarCupomClick
    end
    object btnAlterarProduto: TcxButton
      Left = 2
      Top = 2
      Width = 132
      Height = 56
      Align = alLeft
      Caption = 'Alterar Produto [F3]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 1
      OptionsImage.Images = DMBase.ilControles
      OptionsImage.Layout = blGlyphTop
      TabOrder = 5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnAlterarProdutoClick
    end
  end
  inherited pnlDados: TPanel
    Width = 1132
    Height = 555
    ExplicitWidth = 1132
    ExplicitHeight = 555
    inherited pgcManutencao: TcxPageControl
      Width = 1128
      Height = 551
      ExplicitTop = 2
      ExplicitWidth = 1128
      ExplicitHeight = 551
      ClientRectBottom = 551
      ClientRectRight = 1128
      inherited tsDadosPrincipais: TcxTabSheet
        ExplicitTop = 24
        ExplicitWidth = 1128
        ExplicitHeight = 527
        inherited pnlDadosPrincipais: TPanel
          Width = 1128
          Height = 527
          ExplicitTop = 0
          ExplicitWidth = 1128
          ExplicitHeight = 527
          object grpInformacoes: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 468
            Height = 517
            Align = alLeft
            Caption = '| Informe os valores |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitLeft = 7
            ExplicitTop = 6
            object lbl1: TLabel
              AlignWithMargins = True
              Left = 5
              Top = 122
              Width = 458
              Height = 22
              Align = alTop
              Caption = 'Escolha a Forma de Pagamento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -19
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              Transparent = True
              ExplicitWidth = 294
            end
            object pnlTopo: TPanel
              AlignWithMargins = True
              Left = 5
              Top = 18
              Width = 458
              Height = 98
              Align = alTop
              TabOrder = 0
              object pnlValores: TPanel
                Left = 207
                Top = 1
                Width = 250
                Height = 96
                Align = alClient
                BevelOuter = bvNone
                TabOrder = 1
                object lbl2: TLabel
                  Left = 0
                  Top = 0
                  Width = 250
                  Height = 29
                  Align = alTop
                  Caption = 'Valor R$'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -24
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  ExplicitWidth = 90
                end
                object edtValor: TcxCalcEdit
                  Left = 0
                  Top = 29
                  Align = alTop
                  EditValue = '0'
                  ParentFont = False
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = ',0.00;(-,0.00)'
                  Properties.Precision = 15
                  Properties.UseLeftAlignmentOnEditing = False
                  Properties.UseThousandSeparator = True
                  Style.BorderColor = clYellow
                  Style.BorderStyle = ebsOffice11
                  Style.Color = clYellow
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWhite
                  Style.Font.Height = -48
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.TextColor = clBlack
                  Style.ButtonTransparency = ebtNone
                  Style.PopupBorderStyle = epbsDefault
                  Style.IsFontAssigned = True
                  TabOrder = 0
                  Width = 250
                end
              end
              object grpOpcoes: TGroupBox
                AlignWithMargins = True
                Left = 4
                Top = 4
                Width = 200
                Height = 90
                Align = alLeft
                Caption = 'Gerar Por'
                TabOrder = 0
                object rdMaiorEstoque: TRadioButton
                  Left = 10
                  Top = 21
                  Width = 151
                  Height = 17
                  Caption = '[F7] - Maior Estoque'
                  TabOrder = 0
                end
                object rdPrecoAproximado: TRadioButton
                  Left = 10
                  Top = 41
                  Width = 185
                  Height = 17
                  Caption = '[F8] - Prc Venda Aproximado'
                  TabOrder = 1
                end
                object rdAleatorio: TRadioButton
                  Left = 10
                  Top = 61
                  Width = 113
                  Height = 17
                  Caption = '[F9] - Aleat'#243'rio'
                  Checked = True
                  TabOrder = 2
                  TabStop = True
                end
              end
            end
            object pnlFormaPagto: TPanel
              Left = 2
              Top = 147
              Width = 464
              Height = 368
              Align = alClient
              BevelOuter = bvNone
              TabOrder = 1
              ExplicitLeft = 144
              ExplicitTop = 240
              ExplicitWidth = 185
              ExplicitHeight = 41
              object cxgrdFormasPgto: TcxGrid
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 458
                Height = 362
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
                ExplicitLeft = 5
                ExplicitTop = 150
                object cxgrdblytvwFormasPgto: TcxGridDBLayoutView
                  OnKeyDown = cxgrdblytvwFormasPgtoKeyDown
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  OnCellClick = cxgrdblytvwFormasPgtoCellClick
                  OnCellDblClick = cxgrdblytvwFormasPgtoCellDblClick
                  DataController.DataSource = DMCupomExpresso.dsLISTA_FORMA_PGTO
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
                  object dxlytgrp1: TdxLayoutGroup
                    AlignHorz = ahLeft
                    AlignVert = avTop
                    CaptionOptions.Text = 'Template Layout'
                    Hidden = True
                    ShowBorder = False
                    Index = -1
                  end
                  object cxgrdlytmFormasPgtoLayoutItem2: TcxGridLayoutItem
                    Parent = dxlytgrp1
                    AlignVert = avBottom
                    SizeOptions.Height = 48
                    SizeOptions.Width = 85
                    CaptionOptions.Visible = False
                    Index = 1
                  end
                  object cxgrdlytmFormasPgtoLayoutItem5: TcxGridLayoutItem
                    Parent = dxlytgrp1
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
            end
          end
          object pnlItens: TPanel
            Left = 476
            Top = 2
            Width = 650
            Height = 523
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object grpItens: TGroupBox
              Left = 0
              Top = 58
              Width = 650
              Height = 465
              Align = alClient
              Caption = '| Itens do Cupom |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object gridItens: TcxGrid
                AlignWithMargins = True
                Left = 5
                Top = 18
                Width = 640
                Height = 442
                Align = alClient
                BevelInner = bvLowered
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -19
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                object gridItensDBTableView1: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  OnCustomDrawCell = gridItensDBTableView1CustomDrawCell
                  DataController.DataSource = DMCupomExpresso.dsLISTA_CUPOM_EXPRESSO
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'CE_SEQUENCIAL'
                      Column = gridItensDBTableView1ORCI_SEQUENCIAL
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'CE_QUANTIDADE'
                      Column = gridItensDBTableView1ORCI_QUANTIDADE
                    end
                    item
                      Format = ',0.00'
                      Kind = skSum
                      FieldName = 'CE_VALOR_TOTAL'
                      Column = gridItensDBTableView1ORCI_VALOR_TOTAL
                    end
                    item
                      Kind = skSum
                    end>
                  DataController.Summary.SummaryGroups = <>
                  OptionsCustomize.ColumnHiding = True
                  OptionsCustomize.ColumnsQuickCustomization = True
                  OptionsData.CancelOnExit = False
                  OptionsData.Deleting = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Editing = False
                  OptionsData.Inserting = False
                  OptionsSelection.CellSelect = False
                  OptionsView.NoDataToDisplayInfoText = 'N'#227'o h'#225' dados a serem exibidos.'
                  OptionsView.CellAutoHeight = True
                  OptionsView.Footer = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  Styles.Selection = cxstylCorSel
                  object gridItensDBTableView1ORCI_SEQUENCIAL: TcxGridDBColumn
                    Caption = 'Seq.'
                    DataBinding.FieldName = 'CE_SEQUENCIAL'
                    Width = 58
                  end
                  object gridItensDBTableView1ORCI_PRODUTO: TcxGridDBColumn
                    DataBinding.FieldName = 'CE_PRODUTO'
                    Width = 91
                  end
                  object gridItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'CE_DESCRICAO'
                    Width = 380
                  end
                  object cxgrdbclmnItensDBTableView1CE_UNIDADE: TcxGridDBColumn
                    Caption = 'Unid.'
                    DataBinding.FieldName = 'CE_UNIDADE'
                  end
                  object gridItensDBTableView1ORCI_QUANTIDADE: TcxGridDBColumn
                    DataBinding.FieldName = 'CE_QUANTIDADE'
                    Width = 116
                  end
                  object cxgrdbclmnItensDBTableView1CE_PRECO_PRODUTO: TcxGridDBColumn
                    DataBinding.FieldName = 'CE_PRECO_PRODUTO'
                    Width = 111
                  end
                  object gridItensDBTableView1ORCI_VALOR_UNITARIO: TcxGridDBColumn
                    Caption = 'Unit'#225'rio'
                    DataBinding.FieldName = 'CE_VALOR_UNITARIO'
                    Styles.Content = cxstylCor3
                    Width = 71
                  end
                  object gridItensDBTableView1ORCI_VALOR_TOTAL: TcxGridDBColumn
                    DataBinding.FieldName = 'CE_VALOR_TOTAL'
                    Width = 107
                  end
                  object gridItensDBTableView1CE_ORIGEM: TcxGridDBColumn
                    Caption = 'Origem'
                    DataBinding.FieldName = 'CE_ORIGEM'
                  end
                end
                object gridItensLevel1: TcxGridLevel
                  GridView = gridItensDBTableView1
                end
              end
            end
            object pnlFiltro: TPanel
              Left = 0
              Top = 0
              Width = 650
              Height = 58
              Align = alTop
              BevelOuter = bvNone
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Padding.Top = 3
              Padding.Right = 3
              Padding.Bottom = 3
              ParentFont = False
              TabOrder = 1
              DesignSize = (
                650
                58)
              object cbbFiltro: TcxComboBox
                Left = 10
                Top = 87
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                Enabled = False
                Properties.DropDownListStyle = lsEditFixedList
                Properties.Items.Strings = (
                  'CONTEM'
                  'COMECA'
                  'TERMINA')
                TabOrder = 0
                Text = 'CONTEM'
                Visible = False
                Height = 21
                Width = 73
              end
              object chkTodaParte: TcxCheckBox
                Left = 1032
                Top = 86
                Anchors = [akTop, akRight]
                Caption = 'Toda Parte'
                Enabled = False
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
              object edtPesquisaRapida: TcxTextEdit
                Left = 655
                Top = 62
                Anchors = [akLeft, akRight]
                AutoSize = False
                Enabled = False
                Properties.CharCase = ecUpperCase
                TabOrder = 1
                Visible = False
                Height = 21
                Width = 359
              end
              object btnConfigura: TcxButton
                Left = 607
                Top = 3
                Width = 40
                Height = 52
                Align = alRight
                Anchors = []
                LookAndFeel.NativeStyle = True
                LookAndFeel.SkinName = ''
                OptionsImage.Glyph.SourceDPI = 96
                OptionsImage.Glyph.Data = {
                  89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                  6100000036744558745469746C6500506167652053657475703B53657475703B
                  437573746F6D697A3B44657369676E3B53657474696E673B50726F70657274EE
                  3B616D000002D949444154785E5D926F68D55518C73FCFD9D5BBBBCAB1ED6612
                  B817DA16D606A2D48B819B8631ADC1DD2632962C31442C29885E0C5FCC17D11B
                  85486C6D8C18283A169984C3406A5B39596CB3EC8F7B61AE568381BAD9FEE96A
                  F7FECE394FDCDFEF0AD28B2FCF730E87CFF3FD3E1C014CFBB91F078D3135008A
                  820280AA003EAAEA51A2739009AEBE77B06AA7AA66628011A4E670F36688083C
                  D2FCEF18955367AE6D03F200628058F5A090CE38145005EF7D2800C420C6A028
                  F9AB0CCE7A0011110C202EF0003855BC579C73749CEEE3D889D3B47F7A81C1A1
                  1F58496742A02A58EB00A4E9401B06C087178A6A240F14AC56F2DCBF54569471
                  E7DE029DDD1748AF04E180C02A805867A30881F37855B2551010A1796F1D3DBD
                  17F96E68944307F7F175FF1097FB8769A8DB8E7591036F5D2E82F3A1ED0F3FEE
                  E1CAF075026B43C8ABAFBCC4C4C424730FD2943FB381D16B37B0D662BD05C0B9
                  1C20081C59C8CCEC3C77671618F87694E5E57F181EFD85977756E39C52589C64
                  6171299CEE5C2E420E40105922CF1892C922161797397EF20C4B4BCB54566EC2
                  3A65FAF62CB1BC58B8C092C244142102448D88E1B9674BB9317E931D3BAA686B
                  3DC4AE5DDB49AC29C27B47F2C922366E2CE5FB919FD8B4A118C0645D3FDC4138
                  7D776D35537F4DD1D1D5C357FD63FC393DC7AD5B9304D6B39276A4EA77F3F3F8
                  1F8C8FFF0A10FFA6EF130901D60322240A1EE368EB5B3CBDB6902F3F3FCFBB47
                  DEA6F3D449BEE8ED21C838A6EEDCA7A131C5C2D23C5BAB524D403C06908DA0C0
                  9A82D53C9E88F1C6FE3DBCBE2F85B5D1720706AFF0D9D96EEA9BF6F3FBF41CF5
                  7B52D9257FE455E604C83FDC7AFE722C9E5FE3158C107D260511E5A99227A828
                  2F616CE42A37277EA3B1E54DC0B3AE28CEFBC73EF85B0003C4815580E4C42395
                  876F926B4B5FDBFC62CD89869623220867BBDA674455011011D69755E3BD0D23
                  791F69EB0BDBB83E728999DB9302240A8BD7353FBFA5F6B87AE5FEFCDD77FE03
                  B7507F361277596D0000000049454E44AE426082}
                OptionsImage.ImageIndex = 91
                OptionsImage.Images = DMBase.ilControles
                OptionsImage.Layout = blGlyphTop
                TabOrder = 3
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                OnClick = btnConfiguraClick
              end
              object grpStatusSefaz: TGroupBox
                Left = 159
                Top = 3
                Width = 68
                Height = 52
                Margins.Top = 0
                Align = alLeft
                Caption = '| SEFAZ |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 4
                Visible = False
                object imgVerde: TImage
                  Left = 2
                  Top = 15
                  Width = 32
                  Height = 35
                  Center = True
                  Picture.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                    00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                    097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                    72650041646F62652046697265776F726B732043533571B5E336000003FC4944
                    4154384F6D920D50D3651CC79F99069C62D3111808C236C63B020201E345A001
                    CE898A57888B324A848DF79C146F0113227543921709042C22E5802EBBCACA82
                    65992198C22912D14905BAE55D3430DE846FCFC6DD0ECCFFDDE7FFFB3DBFE7F7
                    FBDC73CFFF4F003C96CF418C4E8144568148AB29B5346FA7B5C7F5EAF85FA176
                    7E154B31450A8FCF90BEAA39A2AD7FB80675F326A89E27DACA79D24763610318
                    AC47E7962DCA344F088B354453336E83AE291906E75A3130FB11AECE1CC7C5A9
                    24343FF042C58411941344A3D4AE102E9D3524F9BF1A097386093E508BA09EBD
                    898585054C3CBC8BD1991EDCFEF73C7A27DFC337E33968B9BF0D8A7B6628195B
                    81D2B1270D32FDEB8D1B6B2CD2AF31B42787423034D109F5F420B473F7F0F7EC
                    08EE4EF7637852857E6D07BAEE1F45DBD80154DFE1A3F0172672078DB405C3C6
                    160651A2CA589179D9125FFEA1C04F9AB3B83DDE8991C95E68A687A09E1AC4EF
                    0FAE61E09FAFF19DBA066D77327172200205D7EDF07A8F29B27A572BF422713B
                    8B29FE9839BCFF530B54F624E0C26F55F861F42CAEABBFC0E5D173F871B4157D
                    7F7D854B7FBE8FD6C11C54DD1043DE1D844397B8907499E160E7DA6189EA2926
                    D97DC63C667793F9F48E4626A29BD6A1F8E20B68FE598E77542FA3FCFBD770AE
                    BF0CE707AAD0715389535733F0D6B7221CF8C41EFBDACCF162BB39C41DAC694A
                    0C11BCBB212BAAD20AB10D6ED85EB31111954F23A68E83575BFC90F7D95E283A
                    5351DE958E72551A0A2F8891DA118A3D4D3610D59B616783057635EAC922FC23
                    1BA58125560B71B5C148688C8240C14540A9392295F688AF0F4672B308C91F6E
                    87A4458457CE844254C9439872039E2BB784E08425222A2C1704159652E2956D
                    1BEC916DA30D937B22FA58107CF3D8F0CEDD44B1817F011B5B8F3821B4C419E1
                    6FBB2048CE855F21AD175BC3BFC81A01726BF0E5D65A4A30591DEECC7090B2BB
                    DD321CE123DB0CC714369CD3387A9CD26CE19AC1864FB62BF8B99EE0E7792228
                    7F0BFC725CE121E360B3CC9646BB6E9B582E43FFF979C9DC040A1C253CE8E222
                    5424E5C1F7900FC2F242115514816D459188A431342F04BEB22D74DF9EF6B113
                    0CFF91ABC489E120E15EA160295E591E08CBDF8A9DA53BB04FB91762451CE214
                    B1741D8DC03703743D5788E35A8641A483162D28B71CA48B12277ABA6765DEF4
                    0402FD70524D22D2EB5220AD4D464CD92EB8A7BBDC328B5FA7FFAB97897470F6
                    DBADE71DE4B4E945295474D81B427914E2CBC548AB4F416643069E3FBA07EEA9
                    2E6D2482AC5F3A6B484C4C4C087D56518CAD84CF44B35FDA749A97C8E9F14877
                    1B093CEC3F12921DD8E391E47E9A196E1AADEBD1F532188B77BC4CA483C562E9
                    642B0D9B8430098BD812230ACD97D4579A9A9AEAEF661190FF004C33D7C87DD5
                    60A40000000049454E44AE426082}
                  Proportional = True
                end
                object imgVermelho: TImage
                  Left = 2
                  Top = 15
                  Width = 32
                  Height = 35
                  Center = True
                  Picture.Data = {
                    0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000012
                    00000012080600000056CE8E570000000467414D410000B18F0BFC6105000000
                    097048597300000B0C00000B0C013F4022C80000001C74455874536F66747761
                    72650041646F62652046697265776F726B732043533571B5E336000003984944
                    4154384F6D945B4C535914864F29855E24F5525BB1DC14A549A1201A8D26CE44
                    128D89B74463A22F2624C6E88BF14163225E62944C7C1EE303524A0D6DB133A4
                    838E9DC15405839DB68E514A48880A2935A288889072117A9C7FFE73024D893C
                    FC3967EDB5D677D65E7BED2300585C0E473E8A8AAE202FAF133A5D9CEF9D2829
                    B902A7337FB1F81F16A8CC69B3B9665A1062B3CB9621595A0A71E34688454510
                    B55A24B3B262C9E2E21A292E3D2F1D208867CF1ABE6834E13102666EDCC0F7DE
                    5E7C7FF30662672766BD5ECC5CBE8CA9CD9B91C8CCC4C4F2E5619C3E6D580CA4
                    1AD46AC3437979487675D104FE9B9C84D8D78764248219BF1FD30E07262E5DC2
                    D7EDDBF1392303232B56843139A992F253A05861E1F97E8D06132D2D10878721
                    7EFA04716808C98101CCF6F4E05B2884299F0FE3B5B5F87CE810DE9BCD78C7F4
                    8FEBD79F4F81BED6D599BA158A78FCC0014C85F9916010DFA25119928CC530CB
                    ED4D1334EE7663E4DA357C387204FD6BD6E035AB7AABD5C613F5F52619D45D51
                    71214CE68B952B3178FD3AC6DBDA9078FA14A3ECCBF0CD9B1875B93062B7E3FD
                    B973E8DFBF1FBD361BBAD9C7570A05BA087BCD7C19F4BCACEC593B418FA90EA5
                    12FD67CEE0EDC993E8AEAA42DFA95318A8A941FCE245F49D38819E1D3BF0AFD1
                    882063FFA1425494F9322860300C06962E4568CB163C649FFEA233C067A8B212
                    2FF7EC41D7C18388B22F2F77ED42C86AC593EC6C3C628CF4E127543037775006
                    FDBD766DB49533123E7C18CF18EC63C93E063CD0EB1158B70E8F2D16598FD897
                    076A35EED3F7A7E49F5387C5129541F7ADD65B2E26FBB9F77B1C3C179D9E3935
                    73DDCB3EC8A22DE9B739FD4EB5D0FFB0B4F4960CEAA8AE2E7764678F39753A34
                    B26C3B031AD2E464DF9AE873495AB2042E5675475AA7DC6AF55890F9324892CB
                    6CB6D7D1713B4D92DD407093C9846656DACCAD497273869C3939B8CD6ADCAB57
                    DBA5FC14A8FDD83173634ECE683ACCCEABD0C413F29694C0C7FBF607AF87A496
                    B232B87273E1D4EB4703478F9A178024DDDBB6EDA7469D2E310F73F0003C8585
                    F0F1F4FC3B77A26DEF5EB4EDDB8756C25849C2B761C3CFF3B90B4092BCBB7757
                    388CC6483DAB71B0179EFC7CB44A63C13168E744FB395B1E8B2572B7B2D2969E
                    B700A25028D4822068B2AAAA56D596971FFFD564BADB5050F0FC4E4141AF67D3
                    A64883CDE6F9C56AAD168A8B0D8C532995CAD4AF64014892E46450D6BC2D5CBD
                    AA576BB54661EB567D6A4D1032552A55C6BC0D40F81F9B66DA4F7A12A4D50000
                    000049454E44AE426082}
                  Proportional = True
                end
                object btnStatus: TBitBtn
                  Left = 39
                  Top = 21
                  Width = 25
                  Height = 23
                  Margins.Top = 0
                  Margins.Bottom = 0
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Glyph.Data = {
                    36040000424D3604000000000000360000002800000010000000100000000100
                    2000000000000004000000000000000000000000000000000000000000000000
                    000000000002000000070000000700000004000000070000000D0000000F0000
                    000F0000000C0000000800000002000000010000000000000000000000000000
                    000100000009072C1B95143829950000000E112F227D184732D21E5B40FF1E5C
                    41FF184A34D3102F22910204031C000000050000000100000000000000000000
                    0004020C0837146744FB2A7B5CFB06100C390C21185D37886AFF39CF9DFF24CA
                    92FF23B481FF23966DFF22674CE70A1C14570000000800000001000000010000
                    000C0C3E28BF1EB07DFF27B786FF1E523DBF000000161F533FBF5FC6A6FF6FE5
                    C2FF59E0B7FF3BDAA8FF28B586FF2E8867FF0D251C650000000600000005051B
                    125C1D805AFF28D59EFF28D59EFF2F9671FF0E241B5D07120D362F7D60FA3A8B
                    6EFF53AB8EFF65CEADFF42DDADFF2BBA8BFF308062F6040A08220001010F1454
                    38E026C592FF2AD7A0FF29D8A1FF2ACC98FF2B7357E101030216020504150409
                    072014362A7545987CF95ECFAEFF2DDAA5FF3CAC88FF194434900B2A1C77479D
                    7FFF88EDD0FF34DBA8FF2BDAA5FF83ECCFFF60B89CFF19413284000000060000
                    000100000007194133815CB699FF30DDA9FF38C79BFF2A7258D4317E61EF3488
                    6AFF358A6BFF38D7A7FF30DCA8FF419A7BFF378F70FF36896CF40205040F0000
                    000000000002040A081E3F9475FF61E8C2FF50DFB6FF358C6DF2000000070000
                    000F1D6749F24DDAB1FF43E2B3FF3F9675FF0205041900000007000000020000
                    000000000001040B0820398E6DFF8DF1D8FF98EDD8FF3B997AFA000000000000
                    00061E6047D46ECEB2FF8BF1D7FF59B092FF1237287600000005000000010000
                    0001000000061138268157A98BFF9AF4DEFF98E1CFFF34856AD3000000000000
                    00031642328C6FB8A0FFAAF6E5FF84DFC7FF3D8E6EF90E322275030C0823030C
                    08230E3523833A8767FB82D3BCFFB4F9EAFF81CFBAFF2359478A000000000000
                    0001030A0719419477F59ADAC9FFB5F8EAFF85D4BDFF54A386FF2D7B59FF2D7B
                    59FF56A386FF94E5D0FFBCFAEDFFA5E5D5FF55B295F5050D0A18000000000000
                    000000000002123026575CB096FFA6E5D5FFC7FCF2FFBEFBEEFFB8F9EBFFBAF9
                    ECFFC1FBEFFFCBFDF3FFAAE7D9FF69C6AAFF173A2F5600000002000000000000
                    000000000000000000020F29204450A78CE487D4BFFFB1EADCFFCEF9F1FFCEF9
                    F1FFB2EADDFF8AD7C2FF53AB90E3122E26440000000200000000000000000000
                    000000000000000000000000000103090710255B4A82399075C849B795FC49B8
                    96FC3A9076C8255D4C810409070F000000010000000000000000000000000000
                    0000000000000000000000000000000000000000000100000002000000020000
                    0002000000020000000100000000000000000000000000000000}
                  ParentFont = False
                  TabOrder = 0
                  OnClick = btnStatusClick
                end
              end
              object dbrdEMPN_GERAL_FORMA_EMISSAO_NFCE: TDBRadioGroup
                Left = 0
                Top = 3
                Width = 159
                Height = 52
                Align = alLeft
                Caption = '| Forma de Emiss'#227'o |'
                Columns = 2
                DataField = 'EMPN_GERAL_FORMA_EMISSAO_NFCE'
                DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                Items.Strings = (
                  'NORMAL'
                  'OFF-LINE')
                ParentFont = False
                TabOrder = 5
                Values.Strings = (
                  '1'
                  '9')
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 152
    Top = 632
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 80
    Top = 632
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 192
    Top = 624
    PixelsPerInch = 96
  end
  object tmrIniciar: TTimer
    Enabled = False
    Interval = 100
    OnTimer = tmrIniciarTimer
    Left = 840
    Top = 232
  end
end
