inherited FrmMovHospedagemNovo: TFrmMovHospedagemNovo
  Caption = 'Hospedagem'
  ClientHeight = 803
  ClientWidth = 1425
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnResize = FormResize
  ExplicitTop = -213
  ExplicitWidth = 1441
  ExplicitHeight = 842
  TextHeight = 13
  inherited pnlDados: TPanel
    Left = 22
    Top = 0
    Width = 1403
    Height = 803
    ExplicitLeft = 22
    ExplicitTop = 0
    ExplicitWidth = 1403
    ExplicitHeight = 803
    inherited pnlControles: TPanel
      Top = 738
      Width = 1393
      ExplicitTop = 738
      ExplicitWidth = 1393
      inherited btnIncluir: TcxButton
        Left = 105
        Width = 100
        Caption = 'Reservar [F2]'
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 115
        TabOrder = 1
        ExplicitLeft = 105
        ExplicitWidth = 100
      end
      inherited btnAlterar: TcxButton
        Left = 205
        Width = 100
        LookAndFeel.SkinName = ''
        TabOrder = 2
        ExplicitLeft = 205
        ExplicitWidth = 100
      end
      inherited btnVisualizar: TcxButton
        Width = 100
        LookAndFeel.SkinName = ''
        TabOrder = 0
        ExplicitWidth = 100
      end
      inherited btnExcluir: TcxButton
        Left = 605
        Width = 100
        LookAndFeel.SkinName = ''
        ExplicitLeft = 605
        ExplicitWidth = 100
      end
      inherited btnCancelar: TcxButton
        Left = 1005
        Width = 100
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 1005
        ExplicitWidth = 100
      end
      inherited btnImprimir: TcxButton
        Left = 705
        Width = 100
        LookAndFeel.SkinName = ''
        TabOrder = 8
        OnClick = btnImprimirClick
        ExplicitLeft = 705
        ExplicitWidth = 100
      end
      inherited btnOpcoes: TcxButton
        Left = 805
        ExplicitLeft = 805
      end
      inherited btnSair: TcxButton
        Left = 905
        Width = 100
        LookAndFeel.SkinName = ''
        ExplicitLeft = 905
        ExplicitWidth = 100
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
        TabOrder = 5
      end
      object btnTrocarQuarto: TcxButton
        Left = 305
        Top = 2
        Width = 100
        Height = 53
        Align = alLeft
        Caption = 'Trocar Apto [F5]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 116
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 9
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnTrocarQuartoClick
      end
      object btnChegada: TcxButton
        Left = 405
        Top = 2
        Width = 100
        Height = 53
        Align = alLeft
        Caption = 'Chegada [F7]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 117
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 10
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnChegadaClick
      end
      object btnSaida: TcxButton
        Left = 505
        Top = 2
        Width = 100
        Height = 53
        Align = alLeft
        Caption = 'Sa'#237'da [F9]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 114
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 11
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnSaidaClick
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1393
      Visible = False
      ExplicitWidth = 1393
      inherited lb2: TLabel
        Left = 524
        Top = 65
        Enabled = False
        Visible = False
        ExplicitLeft = 524
        ExplicitTop = 65
      end
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 266
        Width = 266
      end
      inherited edtFiltro: TcxTextEdit
        Left = 524
        Top = 81
        Enabled = False
        Visible = False
        ExplicitLeft = 524
        ExplicitTop = 81
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1225
        ExplicitLeft = 1225
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 552
        Width = 552
      end
      inherited btnConfigura: TcxButton
        Left = 1350
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1350
      end
      inherited btnFiltrar: TcxButton
        Left = 1310
        LookAndFeel.SkinName = ''
        OnClick = btnFiltrarClick
        ExplicitLeft = 1310
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Left = 552
      Width = 300
      Height = 465
      Align = alNone
      Visible = False
      ExplicitLeft = 552
      ExplicitWidth = 300
      ExplicitHeight = 465
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        OnFocusedRecordChanged = cxgrdCadastroDBTableView1FocusedRecordChanged
        DataController.DataSource = DMHospedagem.dsLISTA_HOSPEDAGEM
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = cxgrdCadastroDBTableView1STATUS
          end>
        object cxgrdCadastroDBTableView1STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'LIVRE'
              ImageIndex = 0
              Value = 'L'
            end
            item
              Description = 'RESERVADO'
              ImageIndex = 6
              Value = 'R'
            end
            item
              Description = 'OCUPADO'
              ImageIndex = 1
              Value = 'O'
            end
            item
              Description = 'MANUTEN'#199#195'O'
              ImageIndex = 2
              Value = 'M'
            end
            item
              Description = 'FINALIZADO'
              ImageIndex = 4
              Value = 'F'
            end
            item
              Description = 'CANCELADA'
              ImageIndex = 8
              Value = 'C'
            end>
          Properties.ShowDescriptions = False
          Width = 46
        end
        object gridItensDBTableViewCadastroDBTableView1AP_SITUACAO: TcxGridDBColumn
          Caption = 'Situa'#231#227'o'
          DataBinding.FieldName = 'AP_SITUACAO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'LIVRE'
              ImageIndex = 0
              Value = 'L'
            end
            item
              Description = 'OCUPADO'
              ImageIndex = 1
              Value = 'O'
            end
            item
              Description = 'MANUTEN'#199#195'O'
              ImageIndex = 2
              Value = 'M'
            end>
          Properties.ShowDescriptions = False
          Width = 49
        end
        object cxgrdCadastroDBTableView1AP_ID: TcxGridDBColumn
          DataBinding.FieldName = 'AP_ID'
          HeaderGlyphAlignmentHorz = taCenter
        end
        object cxgrdCadastroDBTableView1AP_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'AP_DESCRICAO'
          Visible = False
          Width = 100
        end
        object cxgrdCadastroDBTableView1TAP_ABREV: TcxGridDBColumn
          DataBinding.FieldName = 'TAP_ABREV'
          Width = 65
        end
        object cxgrdCadastroDBTableView1TAP_DESCRICAO: TcxGridDBColumn
          Caption = 'Descri'#231#227'o Tipo'
          DataBinding.FieldName = 'TAP_DESCRICAO'
          Visible = False
          Width = 93
        end
        object cxgrdCadastroDBTableView1HOS_ID: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_ID'
          HeaderGlyphAlignmentHorz = taCenter
          Width = 89
        end
        object cxgrdCadastroDBTableView1HOS_CLIENTE: TcxGridDBColumn
          Caption = 'Conv'#234'nio'
          DataBinding.FieldName = 'HOS_CLIENTE'
        end
        object cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
          Caption = 'Nome Conv'#234'nio'
          DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
          Width = 232
        end
        object gridItensDBTableView1CadastroDBTableView1HOS_PLACA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_PLACA'
        end
        object cxgrdCadastroDBTableView1HOS_DT_CHEGADA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DT_CHEGADA'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 102
        end
        object cxgrdCadastroDBTableView1HOS_DT_SAIDA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DT_SAIDA'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 100
        end
        object cxgrdCadastroDBTableView1HOS_DT_INICIO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DT_INICIO'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 95
        end
        object cxgrdCadastroDBTableView1HOS_DT_TERMINO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DT_TERMINO'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Width = 94
        end
        object cxgrdCadastroDBTableView1HOS_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DT_LANCAMENTO'
          Width = 148
        end
        object cxgrdCadastroDBTableView1HOS_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_USUARIO'
          Visible = False
          Width = 91
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 178
        end
        object cxgrdCadastroDBTableView1HOS_PESSOA_RESERVOU: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_PESSOA_RESERVOU'
          Visible = False
          Width = 234
        end
        object cxgrdCadastroDBTableView1HOS_TELEFONE_RESERVOU: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_TELEFONE_RESERVOU'
          Visible = False
          Width = 112
        end
        object cxgrdCadastroDBTableView1HOS_QTDE_HOSPEDE: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_QTDE_HOSPEDE'
          Visible = False
          Width = 82
        end
        object cxgrdCadastroDBTableView1HOS_HR_INICIO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_HR_INICIO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1HOS_HR_TERMINO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_HR_TERMINO'
          Visible = False
        end
        object cxgrdCadastroDBTableView1HOS_HR_CHEGADA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_HR_CHEGADA'
          Visible = False
        end
        object cxgrdCadastroDBTableView1HOS_HR_SAIDA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_HR_SAIDA'
          Visible = False
        end
        object cxgrdCadastroDBTableView1HOS_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_STATUS'
          Visible = False
        end
        object cxgrdCadastroDBTableView1HOS_TOTAL_DIARIA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_TOTAL_DIARIA'
        end
        object cxgrdCadastroDBTableView1HOS_TOTAL_PRODUTOS: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_TOTAL_PRODUTOS'
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_TOTAL: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_TOTAL'
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_RECEBIDO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_RECEBIDO'
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_ACRESCIMO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_ACRESCIMO'
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_DESCONTO: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_DESCONTO'
        end
        object cxgrdCadastroDBTableView1HOS_VALOR_DIFERENCA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_VALOR_DIFERENCA'
        end
        object cxgrdCadastroDBTableView1HOS_DIAS: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_DIAS'
        end
        object cxgrdCadastroDBTableView1HOS_CAIXA: TcxGridDBColumn
          DataBinding.FieldName = 'HOS_CAIXA'
        end
        object cxgrdCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CAX_DESCRICAO'
          Width = 160
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 711
      Width = 1393
      Visible = False
      ExplicitTop = 711
      ExplicitWidth = 1393
      inherited acttb1: TActionToolBar
        Left = -135
        Top = 6
        Width = 1391
        Align = alNone
        Enabled = False
        Visible = False
        ExplicitLeft = -135
        ExplicitTop = 6
        ExplicitWidth = 1391
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 687
      ExplicitTop = 687
      ExplicitWidth = 1393
      ExplicitHeight = 24
      Width = 1393
    end
    object pnl1: TPanel
      Left = 228
      Top = 51
      Width = 964
      Height = 636
      Align = alClient
      TabOrder = 5
      object cxgrdPagamentos: TcxGrid
        AlignWithMargins = True
        Left = 4
        Top = 4
        Width = 956
        Height = 481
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
        LookAndFeel.SkinName = 'Caramel'
        object cxgrdblytvwPgtoEfetuados: TcxGridDBLayoutView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCellDblClick = cxgrdblytvwPgtoEfetuadosCellDblClick
          DataController.DataSource = DMHospedagem.dsLISTA_HOSPEDAGEM
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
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
          Styles.Selection = cxstylCor2
          object cxgrdblytvwtmPgtoEfetuadosIMAGEM: TcxGridDBLayoutViewItem
            Caption = 'Imagem'
            DataBinding.FieldName = 'IMAGEM'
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
          object cxgrdblytvwtmPgtoEfetuadosItemHOS_ID: TcxGridDBLayoutViewItem
            DataBinding.FieldName = 'HOS_ID'
            LayoutItem = cxgrdlytmPgtoEfetuadosLayoutItem1
          end
          object cxgrdblytvwtmPgtoEfetuadosItemAP_ID: TcxGridDBLayoutViewItem
            DataBinding.FieldName = 'AP_ID'
            LayoutItem = cxgrdlytmPgtoEfetuadosLayoutItem12
          end
          object cxgrdblytvwtmPgtoEfetuadosItemCLI_RSOCIAL_NOME: TcxGridDBLayoutViewItem
            Caption = 'Nome do Conv'#234'nio'
            DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
            LayoutItem = cxgrdlytmPgtoEfetuadosLayoutItem13
          end
          object cxgrdblytvwtmPgtoEfetuadosItemHOS_DT_INICIO: TcxGridDBLayoutViewItem
            DataBinding.FieldName = 'HOS_DT_INICIO'
            LayoutItem = cxgrdlytmPgtoEfetuadosLayoutItem14
          end
          object cxgrdblytvwtmPgtoEfetuadosItemHOS_DT_SAIDA: TcxGridDBLayoutViewItem
            Caption = 'Prev. Sa'#237'da'
            DataBinding.FieldName = 'HOS_DT_SAIDA'
            LayoutItem = cxgrdlytmPgtoEfetuadosLayoutItem15
          end
          object cxgrdblytvwtmPgtoEfetuadosItemHOS_PLACA: TcxGridDBLayoutViewItem
            DataBinding.FieldName = 'HOS_PLACA'
            LayoutItem = cxgrdlytmPgtoEfetuadosLayoutItem16
          end
          object cxgrdblytvwtmPgtoEfetuadosItemHOS_VALOR_TOTAL: TcxGridDBLayoutViewItem
            DataBinding.FieldName = 'HOS_VALOR_TOTAL'
            LayoutItem = cxgrdlytmPgtoEfetuadosLayoutItem17
          end
          object dxLayoutGroup1: TdxLayoutGroup
            AlignHorz = ahLeft
            AlignVert = avTop
            CaptionOptions.Text = 'Template Layout'
            Hidden = True
            ShowBorder = False
            Index = -1
          end
          object cxgrdlytmPgtoEfetuadosLayoutItem11: TcxGridLayoutItem
            Parent = dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup11
            AlignVert = avClient
            SizeOptions.Height = 52
            SizeOptions.Width = 82
            CaptionOptions.AlignHorz = taCenter
            CaptionOptions.Visible = False
            Index = 0
          end
          object cxgrdlytmPgtoEfetuadosLayoutItem1: TcxGridLayoutItem
            Parent = dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup5
            AlignVert = avClient
            SizeOptions.Width = 87
            CaptionOptions.Layout = clTop
            Index = 0
          end
          object cxgrdlytmPgtoEfetuadosLayoutItem12: TcxGridLayoutItem
            Parent = dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup5
            AlignVert = avBottom
            SizeOptions.Width = 37
            CaptionOptions.Layout = clTop
            Index = 1
          end
          object cxgrdlytmPgtoEfetuadosLayoutItem13: TcxGridLayoutItem
            Parent = dxLayoutGroup1
            AlignHorz = ahClient
            AlignVert = avTop
            SizeOptions.Width = 263
            CaptionOptions.Layout = clTop
            Index = 1
          end
          object cxgrdlytmPgtoEfetuadosLayoutItem14: TcxGridLayoutItem
            Parent = dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup4
            AlignHorz = ahLeft
            AlignVert = avBottom
            SizeOptions.Width = 69
            CaptionOptions.Layout = clTop
            Index = 0
          end
          object cxgrdlytmPgtoEfetuadosLayoutItem15: TcxGridLayoutItem
            Parent = dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup4
            AlignVert = avClient
            SizeOptions.Width = 67
            CaptionOptions.Layout = clTop
            Index = 1
          end
          object cxgrdlytmPgtoEfetuadosLayoutItem16: TcxGridLayoutItem
            Parent = dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup4
            AlignVert = avClient
            SizeOptions.Width = 68
            CaptionOptions.Layout = clTop
            Index = 2
          end
          object cxgrdlytmPgtoEfetuadosLayoutItem17: TcxGridLayoutItem
            Parent = dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup5
            AlignVert = avClient
            SizeOptions.Width = 81
            CaptionOptions.Layout = clTop
            Index = 2
          end
          object dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup11: TdxLayoutAutoCreatedGroup
            Parent = dxLayoutGroup1
            AlignHorz = ahLeft
            AlignVert = avTop
            LayoutDirection = ldHorizontal
            Index = 0
          end
          object dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup1: TdxLayoutAutoCreatedGroup
            Parent = dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup11
            AlignHorz = ahLeft
            Index = 1
          end
          object dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup4: TdxLayoutAutoCreatedGroup
            Parent = dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup1
            AlignVert = avBottom
            LayoutDirection = ldHorizontal
            Index = 1
          end
          object dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup5: TdxLayoutAutoCreatedGroup
            Parent = dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup1
            AlignVert = avBottom
            LayoutDirection = ldHorizontal
            Index = 0
          end
        end
        object cxGridLevel5: TcxGridLevel
          GridView = cxgrdblytvwPgtoEfetuados
        end
      end
      object pgcDetalhe: TPageControl
        Left = 1
        Top = 488
        Width = 962
        Height = 147
        ActivePage = tsHistorico
        Align = alBottom
        MultiLine = True
        TabOrder = 1
        TabPosition = tpBottom
        object tsReservas: TTabSheet
          Caption = 'Reservas'
          ImageIndex = 3
          object Panel1: TPanel
            Left = 0
            Top = 0
            Width = 954
            Height = 121
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlHospedes'
            ParentBackground = False
            ShowCaption = False
            TabOrder = 0
            object cxGrid4: TcxGrid
              Left = 2
              Top = 2
              Width = 950
              Height = 117
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxGridDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                FilterBox.Visible = fvNever
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = DMHospedagem.dsLISTA_RESERVADO
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'HHOS_SEQUENCIA'
                  end>
                DataController.Summary.SummaryGroups = <>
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
                object gridItensDBTableView1GridDBTableView1HOS_DT_CHEGADA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_DT_CHEGADA'
                  Width = 71
                end
                object gridItensDBTableView1GridDBTableView1HOS_HR_CHEGADA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_HR_CHEGADA'
                  Width = 70
                end
                object gridItensDBTableView1GridDBTableView1HOS_DT_SAIDA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_DT_SAIDA'
                  Width = 71
                end
                object gridItensDBTableView1GridDBTableView1HOS_HR_SAIDA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_HR_SAIDA'
                  Width = 70
                end
                object gridItensDBTableView1GridDBTableView1HOS_CLIENTE: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_CLIENTE'
                  Visible = False
                end
                object gridItensDBTableView1GridDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                  Width = 505
                end
                object gridItensDBTableView1GridDBTableView1HOS_PESSOA_RESERVOU: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_PESSOA_RESERVOU'
                  Width = 172
                end
                object gridItensDBTableView1GridDBTableView1HOS_TELEFONE_RESERVOU: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_TELEFONE_RESERVOU'
                end
                object gridItensDBTableView1GridDBTableView1HOS_QTDE_HOSPEDE: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_QTDE_HOSPEDE'
                  Width = 66
                end
              end
              object cxGridBandedTableView3: TcxGridBandedTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                Bands = <
                  item
                  end>
              end
              object cxGridLevel4: TcxGridLevel
                GridView = cxGridDBTableView1
              end
            end
          end
        end
        object tsHospedes: TTabSheet
          Caption = 'H'#243'spedes'
          object pnlHospedes: TPanel
            Left = 0
            Top = 0
            Width = 954
            Height = 121
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'pnlHospedes'
            ParentBackground = False
            ShowCaption = False
            TabOrder = 0
            object cxgrdHospedes: TcxGrid
              Left = 2
              Top = 2
              Width = 950
              Height = 117
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwHospedes: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = DMHospedagem.dsLISTA_HOSP_HOSPEDE
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'HHOS_SEQUENCIA'
                    Column = cxgrdbtblvwHospedesHHOS_CLIENTE
                  end>
                DataController.Summary.SummaryGroups = <>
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
                object cxgrdbtblvwHospedesHHOS_CLIENTE: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_CLIENTE'
                end
                object cxgrdbtblvwHospedesCLI_RSOCIAL_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
                  Width = 301
                end
                object gridItensDBTableViewHospedesHHOS_PLACA: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_PLACA'
                  Width = 73
                end
                object cxgrdbtblvwHospedesHHOS_DATA_CHEGADA: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_DATA_CHEGADA'
                  Width = 80
                end
                object cxgrdbtblvwHospedesHHOS_HORA_CHEGADA: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_HORA_CHEGADA'
                  Width = 77
                end
                object cxgrdbtblvwHospedesHHOS_DATA_SAIDA: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_DATA_SAIDA'
                  Width = 74
                end
                object cxgrdbtblvwHospedesHHOS_HORA_SAIDA: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_HORA_SAIDA'
                  Width = 72
                end
                object cxgrdbtblvwHospedesHHOS_USUARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_USUARIO'
                  Width = 46
                end
                object cxgrdbtblvwHospedesUSU_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'USU_NOME'
                  Width = 97
                end
                object cxgrdbtblvwHospedesHHOS_DT_LANCAMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'HHOS_DT_LANCAMENTO'
                  Width = 120
                end
              end
              object cxgrdbndtblvwItensPedidoBandedTableView1: TcxGridBandedTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                Bands = <
                  item
                  end>
              end
              object cxgrdlvl1: TcxGridLevel
                GridView = cxgrdbtblvwHospedes
              end
            end
          end
        end
        object tsProdutosConsumidos: TTabSheet
          Caption = 'Produtos Consumidos'
          ImageIndex = 2
          object Panel2: TPanel
            Left = 0
            Top = 0
            Width = 954
            Height = 121
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentBackground = False
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            object cxgrdProdutos: TcxGrid
              Left = 2
              Top = 2
              Width = 950
              Height = 117
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwProdutos: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = DMHospedagem.dsLISTA_HOSP_PRODUTO
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'HPRD_SEQUENCIA'
                    Column = cxgrdbtblvwProdutosHPRD_DATA
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'HPRD_QUANTIDADE'
                    Column = cxgrdbtblvwProdutosHPRD_QUANTIDADE
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    FieldName = 'HPRD_VALOR_TOTAL'
                    Column = cxgrdbtblvwProdutosHPRD_VALOR_TOTAL
                  end>
                DataController.Summary.SummaryGroups = <>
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
                object cxgrdbtblvwProdutosHPRD_SEQUENCIA: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_SEQUENCIA'
                  Width = 28
                end
                object cxgrdbtblvwProdutosHPRD_DATA: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_DATA'
                  Width = 76
                end
                object cxgrdbtblvwProdutosHPRD_HORA: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_HORA'
                end
                object cxgrdbtblvwProdutosHPRD_PRODUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_PRODUTO'
                  Width = 72
                end
                object cxgrdbtblvwProdutosPRD_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_DESCRICAO'
                  Width = 311
                end
                object cxgrdbtblvwProdutosHPRD_UNIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_UNIDADE'
                  Width = 53
                end
                object cxgrdbtblvwProdutosHPRD_QUANTIDADE: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_QUANTIDADE'
                  Width = 73
                end
                object cxgrdbtblvwProdutosHPRD_VALOR_UNITARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_VALOR_UNITARIO'
                  Width = 70
                end
                object cxgrdbtblvwProdutosHPRD_VALOR_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_VALOR_TOTAL'
                  Width = 70
                end
                object cxgrdbtblvwProdutosHPRD_USUARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_USUARIO'
                  Visible = False
                  Width = 56
                end
                object cxgrdbtblvwProdutosUSU_NOME: TcxGridDBColumn
                  DataBinding.FieldName = 'USU_NOME'
                  Visible = False
                  Width = 146
                end
                object cxgrdbtblvwProdutosHPRD_DT_LANCAMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'HPRD_DT_LANCAMENTO'
                  Visible = False
                  Width = 131
                end
              end
              object cxGridBandedTableView1: TcxGridBandedTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                Bands = <
                  item
                  end>
              end
              object cxGridLevel6: TcxGridLevel
                GridView = cxgrdbtblvwProdutos
              end
            end
          end
        end
        object tsHistorico: TTabSheet
          Caption = 'Hist'#243'rico'
          ImageIndex = 3
          object pnl2: TPanel
            Left = 0
            Top = 0
            Width = 954
            Height = 121
            Align = alClient
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentBackground = False
            ParentFont = False
            ShowCaption = False
            TabOrder = 0
            object cxgrdHistorico: TcxGrid
              Left = 2
              Top = 2
              Width = 950
              Height = 117
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = '3'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwHistorico: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = DMHospedagem.dsLISTA_HISTORICO
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    FieldName = 'HHOS_SEQUENCIA'
                  end
                  item
                    Kind = skCount
                    Column = cxgrdbclmnItensDBTableViewHistoricoHOS_APARTAMENTO
                  end
                  item
                    Format = ',0.00'
                    Kind = skSum
                    Column = cxgrdbclmnItensDBTableViewHistoricoHOS_VALOR_TOTAL
                  end>
                DataController.Summary.SummaryGroups = <>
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
                object cxgrdbclmnItensDBTableViewHistoricoHOS_APARTAMENTO: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_APARTAMENTO'
                end
                object cxgrdbclmnItensDBTableViewHistoricoHOS_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_ID'
                end
                object cxgrdbclmnItensDBTableViewHistoricoHOS_DT_CHEGADA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_DT_CHEGADA'
                  Width = 77
                end
                object cxgrdbclmnItensDBTableViewHistoricoHOS_HR_CHEGADA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_HR_CHEGADA'
                  Width = 77
                end
                object cxgrdbclmnItensDBTableViewHistoricoHOS_DT_SAIDA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_DT_SAIDA'
                  Width = 77
                end
                object cxgrdbclmnItensDBTableViewHistoricoHOS_HR_SAIDA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_HR_SAIDA'
                  Width = 77
                end
                object cxgrdbclmnHOS_VALOR_DIARIA: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_VALOR_DIARIA'
                  Width = 83
                end
                object cxgrdbclmnItensDBTableViewHistoricoHOS_VALOR_TOTAL: TcxGridDBColumn
                  DataBinding.FieldName = 'HOS_VALOR_TOTAL'
                  Width = 83
                end
              end
              object cxgrdbndtblvw1: TcxGridBandedTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                Bands = <
                  item
                  end>
              end
              object cxgrdlvlHistorico: TcxGridLevel
                GridView = cxgrdbtblvwHistorico
              end
            end
          end
        end
      end
    end
    object pnl3: TPanel
      Left = 1192
      Top = 51
      Width = 206
      Height = 636
      Align = alRight
      TabOrder = 6
      object GroupBox1: TGroupBox
        Left = 1
        Top = 1
        Width = 204
        Height = 158
        Align = alTop
        Caption = '| Apto atualmente |'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        Visible = False
        object cxGrid2: TcxGrid
          Left = 2
          Top = 15
          Width = 200
          Height = 141
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object cxGridDBTableView2: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            FilterBox.Visible = fvNever
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCellDblClick = cxgrdCadastroDBTableView1CellDblClick
            DataController.DataSource = DMHospedagem.dsLISTA_APTO
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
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
            Styles.Selection = cxstylCorSel
            object gridItensDBTableViewCadastroDBTableView1AP_STATUS: TcxGridDBColumn
              Caption = 'Status'
              DataBinding.FieldName = 'AP_STATUS'
              PropertiesClassName = 'TcxImageComboBoxProperties'
              Properties.Images = DMBase.ilCirculosStatus
              Properties.Items = <
                item
                  Description = 'LIVRE'
                  ImageIndex = 0
                  Value = 'L'
                end
                item
                  Description = 'OCUPADO'
                  ImageIndex = 1
                  Value = 'O'
                end
                item
                  Description = 'MANUTEN'#199#195'O'
                  ImageIndex = 2
                  Value = 'M'
                end>
              Properties.ShowDescriptions = False
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              HeaderGlyphAlignmentHorz = taCenter
              Width = 56
            end
            object gridItensDBTableViewCadastroDBTableView1AP_ID: TcxGridDBColumn
              Caption = 'N'#186' Apto'
              DataBinding.FieldName = 'AP_ID'
            end
            object gridItensDBTableViewCadastroDBTableView1AP_DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'AP_DESCRICAO'
              Visible = False
              Width = 233
            end
          end
          object cxGridLevel3: TcxGridLevel
            GridView = cxGridDBTableView2
          end
        end
      end
      object grp2: TGroupBox
        Left = 1
        Top = 159
        Width = 204
        Height = 476
        Align = alClient
        Caption = '| Di'#225'rias |'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        object cxgrdValoresCapa: TcxGrid
          Left = 2
          Top = 15
          Width = 200
          Height = 459
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = '3'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object cxgrdbtblvwValoresCapa: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = DMHospedagem.dsLISTA_HOSP_VALORES
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                FieldName = 'HPRD_SEQUENCIA'
              end
              item
                Format = ',0.00'
                Kind = skSum
                FieldName = 'HPRD_QUANTIDADE'
              end
              item
                Format = ',0.00'
                Kind = skSum
                FieldName = 'HPRD_VALOR_TOTAL'
              end>
            DataController.Summary.SummaryGroups = <>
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
            object gridItensDBTableViewValoresHOSV_DATA_VALOR: TcxGridDBColumn
              Caption = 'A partir dia'
              DataBinding.FieldName = 'HOSV_DATA_VALOR'
              Width = 66
            end
            object gridItensDBTableViewValoresHOSV_QTDE_HOSPEDE: TcxGridDBColumn
              Caption = 'Qtde'
              DataBinding.FieldName = 'HOSV_QTDE_HOSPEDE'
              Width = 37
            end
            object gridItensDBTableViewValoresHOSV_NOVO_VALOR: TcxGridDBColumn
              DataBinding.FieldName = 'HOSV_NOVO_VALOR'
              Width = 65
            end
          end
          object cxGridBandedTableView2: TcxGridBandedTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            Bands = <
              item
              end>
          end
          object cxgrdlvlValoresCapa: TcxGridLevel
            GridView = cxgrdbtblvwValoresCapa
          end
        end
      end
    end
    object pnl5: TPanel
      Left = 5
      Top = 51
      Width = 223
      Height = 636
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 7
      object GroupBox2: TGroupBox
        Left = 110
        Top = 46
        Width = 110
        Height = 590
        Align = alLeft
        Caption = '| Status |'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        object cxGrid3: TcxGrid
          AlignWithMargins = True
          Left = 5
          Top = 18
          Width = 100
          Height = 567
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
          object cxGridDBLayoutView2: TcxGridDBLayoutView
            OnDblClick = cxGridDBLayoutView2DblClick
            OnKeyDown = cxGridDBLayoutView2KeyDown
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCellClick = cxGridDBLayoutView2CellClick
            OnCellDblClick = cxGridDBLayoutView2CellDblClick
            DataController.DataSource = DMHospedagem.dsLISTA_STATUS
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
            object cxGridDBLayoutViewItem1: TcxGridDBLayoutViewItem
              DataBinding.FieldName = 'IMAGEM'
              PropertiesClassName = 'TcxImageProperties'
              Properties.FitMode = ifmStretch
              Properties.GraphicClassName = 'TdxPNGImage'
              Properties.ReadOnly = False
              LayoutItem = cxGridLayoutItem2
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
            object cxGridDBLayoutViewItem2: TcxGridDBLayoutViewItem
              Caption = 'Bloco'
              DataBinding.FieldName = 'STATUS_DESCRICAO'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              LayoutItem = cxGridLayoutItem3
            end
            object dxLayoutGroup3: TdxLayoutGroup
              AlignHorz = ahLeft
              AlignVert = avTop
              CaptionOptions.Text = 'Template Layout'
              Hidden = True
              ItemIndex = 1
              ShowBorder = False
              Index = -1
            end
            object cxGridLayoutItem2: TcxGridLayoutItem
              Parent = dxLayoutGroup3
              AlignHorz = ahLeft
              AlignVert = avTop
              SizeOptions.Height = 57
              SizeOptions.Width = 87
              CaptionOptions.AlignHorz = taCenter
              CaptionOptions.Visible = False
              Index = 0
            end
            object cxGridLayoutItem3: TcxGridLayoutItem
              Parent = dxLayoutGroup3
              SizeOptions.Width = 77
              CaptionOptions.Visible = False
              Index = 1
            end
          end
          object cxGridLevel2: TcxGridLevel
            GridView = cxGridDBLayoutView2
          end
        end
      end
      object grp1: TGroupBox
        Left = 0
        Top = 46
        Width = 110
        Height = 590
        Align = alLeft
        Caption = '| Bloco |'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        object cxGrid1: TcxGrid
          AlignWithMargins = True
          Left = 5
          Top = 18
          Width = 100
          Height = 567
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
          LookAndFeel.SkinName = ''
          object cxGridDBLayoutView1: TcxGridDBLayoutView
            OnDblClick = cxGridDBLayoutView1DblClick
            OnKeyDown = cxGridDBLayoutView1KeyDown
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCellClick = cxGridDBLayoutView1CellClick
            OnCellDblClick = cxGridDBLayoutView1CellDblClick
            DataController.DataSource = DMHospedagem.dsLISTA_BLOCO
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
            Styles.Selection = cxstylCorSel
            object cxgrdblytvwtmGridDBLayoutView1HSPC_IMAGEM_BLOCO: TcxGridDBLayoutViewItem
              DataBinding.FieldName = 'HSPC_IMAGEM_BLOCO'
              PropertiesClassName = 'TcxImageProperties'
              Properties.FitMode = ifmStretch
              Properties.GraphicClassName = 'TdxPNGImage'
              Properties.ReadOnly = False
              LayoutItem = cxGridLayoutItem1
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
            object cxgrdblytvwtmGridDBLayoutView1IBAP_DESCRICAO: TcxGridDBLayoutViewItem
              Caption = 'Bloco'
              DataBinding.FieldName = 'BAP_DESCRICAO'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              LayoutItem = cxgrdlytmGridDBLayoutView1LayoutItem1
            end
            object dxLayoutGroup2: TdxLayoutGroup
              AlignHorz = ahLeft
              AlignVert = avTop
              CaptionOptions.Text = 'Template Layout'
              Hidden = True
              ItemIndex = 1
              ShowBorder = False
              Index = -1
            end
            object cxGridLayoutItem1: TcxGridLayoutItem
              Parent = dxLayoutGroup2
              AlignHorz = ahLeft
              AlignVert = avTop
              SizeOptions.Height = 57
              SizeOptions.Width = 87
              CaptionOptions.AlignHorz = taCenter
              CaptionOptions.Visible = False
              Index = 0
            end
            object cxgrdlytmGridDBLayoutView1LayoutItem1: TcxGridLayoutItem
              Parent = dxLayoutGroup2
              SizeOptions.Width = 77
              CaptionOptions.Visible = False
              Index = 1
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = cxGridDBLayoutView1
          end
        end
      end
      object pnl4: TPanel
        Left = 0
        Top = 0
        Width = 223
        Height = 46
        Align = alTop
        TabOrder = 2
        object lbl1: TLabel
          Left = 10
          Top = 1
          Width = 76
          Height = 13
          Caption = 'Dt Hospedagem'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label2: TLabel
          Left = 109
          Top = 1
          Width = 63
          Height = 13
          Caption = 'Apartamento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object edtData: TJvDateEdit
          Left = 10
          Top = 17
          Width = 95
          Height = 21
          CheckOnExit = True
          DefaultToday = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ShowNullDate = False
          TabOrder = 0
          OnEnter = edtDataEnter
          OnExit = edtDataExit
        end
        object edtApto: TcxTextEdit
          Left = 111
          Top = 17
          ParentFont = False
          Properties.Alignment.Horz = taCenter
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -11
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 1
          OnEnter = edtAptoEnter
          OnExit = edtAptoExit
          Width = 65
        end
        object btnFiltrar1: TcxButton
          Left = 182
          Top = 1
          Width = 40
          Height = 44
          Align = alRight
          Anchors = [akTop, akBottom]
          LookAndFeel.NativeStyle = True
          LookAndFeel.SkinName = ''
          OptionsImage.Glyph.SourceDPI = 96
          OptionsImage.Glyph.Data = {
            89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
            610000000D744558745469746C650046696C7465723B851A65D1000002F74944
            4154785E8D8F5F6895751CC63FEFEFBC6767C7FD3936D9DA6C4D1C934A6D69AC
            6568175612EDA22E922E0C026B1289371526DE04090606322AB088A8CE8523D2
            B06E840645CDF2D071D669D63437B744F7A78EE7BC67676767EF9FDFFBFBD64E
            1C41BAE903CFCDC3F37D78BE161550037B3626BA3B134FD544ACED96D02DA149
            5862D61A6DD081990A8270C1F3F485C5B2FEF6BB4B852FDF1F9E758010400D1D
            DAF2DCF9637D85D9D4BB529A494950BA2E7A694E8C2E491838E217C7C4CDA6C5
            191B9489532FCBD0FE9EF90F7775F603B60D441AE3767253FFA74C8FA418F928
            C9FC1FBFB2307581786394BA448CF86D719A3774B3724D17AD9B1F62CDF69D8D
            A7F7EFFE0018B401A575985B1CFF7855DB3D3DB4F71E418C0FE2810455A1CB45
            16A72F136627F8EBFC7182C0E4016503522A055F3B572F3F13ADAF45D5AE4645
            5BD0CE59DC1B3FB094BF48E98ACF5CE61AD1DA286D773753704A145D3D0C1805
            84738EFB597662127FBE882E8E63821C461B24D4183FC42FBB28CB22561FC520
            CC4C15B996F34E0281052C6BC5E9D7367D7357EFFDBD4D6BBB5871E7C3883B8D
            9B3B43393B41FEB7224BD9322B5B1B28B93EE9D4CC4F2F9EBAFE0850548000DE
            998BCEDEC9918C333B9AC119FB8AA55C16AF50C05BF0F15D8F585D94BCB348E6
            DC4C61F8CAC23EA00C080043AF7603445FD8D67AEFE72FADCF7CFFC656193DF6
            A4FC9EEC935FDE7940CEBE7E9F7CB1A74B061E6F1EEDEBAADB0CC4008B2A2776
            AF63E4C83680E8ED0DD196379F687F6B7057A7E4D30764F293AD927CBA435EE9
            4D1C6D8AAB56A006B0DE7E6C155538F9FC3AD2871FE4DCE12D000AB863F0D94E
            298D0DC8D5E33B24B9B343800E40A50E6E2475603D038F36510D635916A27545
            E9433D06D0CB9EAA6F2752538BA52C8020757083C118440C556CA012A8146055
            3F532AA210BB0589C4AB05AA726C04446E2DA884750895350098654FC59A5191
            18CA5600464243955B17D88A3FE70D8854CBCBE337DCA327FA77EC1511A63CF5
            1EB0F8E3CF59FE2F11A001680356038D15EFBFF03753A478F1BA92061B000000
            0049454E44AE426082}
          OptionsImage.ImageIndex = 91
          OptionsImage.Images = DMBase.ilControles
          OptionsImage.Layout = blGlyphTop
          TabOrder = 2
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          OnClick = btnFiltrarClick
        end
      end
    end
  end
  inherited pnlTitulo: TPanel
    Top = 32538
    Width = 1425
    Height = 37
    Align = alNone
    Caption = ''
    Visible = True
    ExplicitTop = 32538
    ExplicitWidth = 1425
    ExplicitHeight = 37
  end
  object rolCalendario: TJvRollOut [2]
    Left = 0
    Top = 0
    Width = 22
    Height = 803
    Align = alLeft
    ButtonFont.Charset = DEFAULT_CHARSET
    ButtonFont.Color = clWindowText
    ButtonFont.Height = -13
    ButtonFont.Name = 'Tahoma'
    ButtonFont.Style = []
    Caption = 'Calend'#225'rio'
    Placement = plLeft
    Collapsed = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ImageOptions.IndexCollapsed = 12
    ImageOptions.IndexExpanded = 12
    ImageOptions.Images = ilOpcoes
    ParentFont = False
    TabOrder = 2
    ToggleAnywhere = False
    Visible = False
    FAWidth = 209
    FAHeight = 606
    FCWidth = 22
    FCHeight = 606
    object cxdtnvgtrCalendario: TcxDateNavigator
      Left = 21
      Top = 1
      Width = 0
      Height = 801
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      Styles.Background = cxstyltitulo
      Styles.Content = cxstylcalendar
      TabOrder = 0
      OnClick = cxdtnvgtrCalendarioClick
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 752
    Top = 432
    PixelsPerInch = 96
    object cxstylcalendar: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clInactiveBorder
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxstyltitulo: TcxStyle
      AssignedValues = [svColor]
      Color = clBtnFace
    end
    object cxstylGrid: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 8633591
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
    end
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 928
    Top = 336
  end
  inherited cxGridPopupMenu1: TcxGridPopupMenu
    Left = 120
    Top = 584
  end
  inherited pmOpcoes: TPopupMenu
    Left = 648
    Top = 592
    object mntmConfiguraes1: TMenuItem [0]
      Caption = 'Configura'#231#245'es'
      ImageIndex = 28
      OnClick = mntmConfiguraes1Click
    end
    object mntmN2: TMenuItem [1]
      Caption = '-'
    end
    object AlterarStatusApartamento1: TMenuItem [2]
      Caption = 'Alterar Apartamento'
      ImageIndex = 8
      OnClick = AlterarStatusApartamento1Click
    end
    object AbriroCaixa1: TMenuItem [3]
      Caption = 'Fechamento de Caixa'
      ImageIndex = 13
      Visible = False
      OnClick = AbriroCaixa1Click
    end
    object ImprimirFichaHspede1: TMenuItem [4]
      Caption = 'Ficha de Entrada do H'#243'spede'
      ImageIndex = 3
      OnClick = ImprimirFichaHspede1Click
    end
    object mniAlterarApartamentoManuteno1: TMenuItem [5]
      Caption = 'Liberar Apartamento Travado'
      ImageIndex = 14
      OnClick = mniAlterarApartamentoManuteno1Click
    end
    object ListagemManuteno1: TMenuItem [6]
      Caption = 'Listagem Manuten'#231#227'o'
      ImageIndex = 3
      OnClick = ListagemManuteno1Click
    end
    object ListagemdeReserva1: TMenuItem [7]
      Caption = 'Listagem Status Apartamento'
      ImageIndex = 3
      OnClick = ListagemdeReserva1Click
    end
    object mniN2: TMenuItem [8]
      Caption = '-'
    end
    object mniAlterarRecebimento1: TMenuItem [9]
      Caption = 'Alterar Recebimento'
      ImageIndex = 6
      OnClick = mniAlterarRecebimento1Click
    end
    object N1: TMenuItem [10]
      Caption = '-'
    end
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Left = 592
    Top = 592
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43375.547463171300000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
    DesignInfo = 23593808
    ImageInfo = <
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0002000000090000000E0000000F000000100000001000000011000000110000
          00110000001200000012000000110000000C0000000300000000000000000000
          00085C3C32C0AB6F5BFFAB6E59FFAB6F5BFFAA6E5AFFAA6D58FFA96E59FFAA6C
          58FFAA6B58FFAA6B58FFA96B57FF5C3A2FC30000000B00000000000000000000
          000CAD725EFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1
          EDFFF8F1ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000293B02AD5C81
          04FF5B8003FF5A7E03FF597D02FF597C02FF577B01FF567A01FF557801FF5578
          00FF547700FF527600FF537600FF527500FF527500FF253600AD5D8305FFFAF6
          F6FF5C8104FFF9F5F3FF5B7E03FFF8F2F1FFF7F2EFFFA7B677FFF7EFEDFFF6EE
          EBFFA6B475FF547700FFF4ECE7FF537600FFF3EAE5FF527500FF5E8405FFFBF7
          F6FF5C8204FFF9F5F4FF5B8003FFF8F4F2FF597D02FF587C02FF577B01FFA8B6
          77FFF6EEEBFF557800FFF5EDE8FF527600FFF4EBE6FF527500FF608506FFADBE
          7EFFFBF7F6FFACBD7CFF5A8103FFF9F5F2FF5A7E03FF597D02FFA9B878FFF6F1
          EEFF587A02FF547900FFA6B375FFF5EDE8FFA4B273FF537600FF5F8605FFFCF8
          F8FF5E8405FFFBF7F6FF5E8205FFFAF5F3FF5B8003FF5A7E03FFF8F3F0FF597C
          02FF577B01FF567901FFF6EEEAFF537700FFF4ECE8FF527600FF608606FFFBFA
          F9FF608506FFFAF8F7FF5C8305FFFAF7F5FF5C8104FF5C8004FFAAB97AFFF8F2
          F0FFF7F2EFFF587B01FFF6EFECFF547900FFF5EDE9FF547700FF2C3D03AD6086
          06FF5F8506FF5E8505FF5E8405FF5D8305FF5D8304FF5C8104FF5C8004FF5A7E
          03FF597D02FF567B02FF557A01FF567A01FF557900FF273700AD000000000000
          0006C18F7EFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5
          F0FFFAF4EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B00000000000000000000
          0006C49382FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4
          F2FFFBF5F1FFFBF5F0FFFDFBF9FFBF8C7AFF0000000B00000000000000000000
          0005C79985FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6
          F4FFFCF6F3FFFCF6F2FFFDFCFAFFC28F7EFF0000000A00000000000000000000
          0004C99A89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFE
          FDFFFEFEFDFFFEFDFDFFFEFDFDFFC49382FF0000000800000000000000000000
          000272574DC0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A
          88FFC99987FFC79887FFC89886FF6F554BC20000000500000000000000000000
          0001000000020000000300000004000000040000000500000005000000050000
          0006000000060000000600000006000000050000000100000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          00090000000E0000000F00000010000000100000001100000011000000110000
          001200000012000000110000000C000000030000000000000000000000085C3C
          32C0AB6F5BFFAB6E59FFAB6F5BFFAA6E5AFFAA6D58FFA96E59FFAA6C58FFAA6B
          58FFAA6B58FFA96B57FF5C3A2FC30000000B00000000000000000000000CAD72
          5EFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1EDFFF8F1
          ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000000000000000000CB076
          61FFFDFBFAFFD0A27CFFBD7C48FFBB7A46FFB87842FFB67640FFB4743EFFB273
          3CFFAF7138FFAE6F36FFAD6E34FFAB6D32FFA96B31FF4C3115AD0000000BB078
          65FFFDFBFBFFC07E4BFFFAF6F6FFBC7B46FFF9F5F3FFB77841FFB57640FFF7F2
          EFFFB1733BFFAF7138FFF6EEEBFFAC6E34FFF4EDE9FFA86B2FFF0000000AB37B
          68FFFEFCFBFFC0804CFFFBF7F6FFBE7C48FFF9F5F4FFB97A43FFB77841FFF8F2
          F0FFB2733CFFB0723BFFF6F0ECFFAD6F35FFF5EEEAFFA96C31FF00000009B67E
          6BFFFEFDFCFFC1814DFFFBF8F7FFFBF7F6FFFAF6F5FFBA7A46FFB87942FFF9F4
          F1FFB4743EFFB2723BFFF6F1EEFFAD6F36FFF6EEEAFFAB6D32FF00000009B983
          70FFFEFDFCFFC2814FFFFCF8F8FFC0804AFFFBF7F6FFBC7B47FFBA7A45FFF9F4
          F3FFB5753FFFB3743EFFF7F1EFFFF7F0EDFFF6F0ECFFAB6E34FF00000008BC88
          76FFFEFEFDFFC38250FFFBFAF9FFC1804BFFFAF8F7FFBD7D48FFFAF7F5FFFAF5
          F4FFF9F4F2FFB5753EFFF8F2F0FFC79C73FFF6F0EDFFAD6E34FF00000007BF8C
          79FFFEFEFDFFD5A885FFC2824FFFC1814DFFC0804BFFBF7D49FFBC7C48FFBA7A
          45FFB87942FFB67640FFB3743EFFB1733BFFAF7139FF4F3419AD00000006C18F
          7EFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
          EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B000000000000000000000006C493
          82FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
          F1FFFBF5F0FFFDFBF9FFBF8C7AFF0000000B000000000000000000000005C799
          85FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
          F3FFFCF6F2FFFDFCFAFFC28F7EFF0000000A000000000000000000000004C99A
          89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFEFDFFFEFE
          FDFFFEFDFDFFFEFDFDFFC49382FF000000080000000000000000000000027257
          4DC0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A88FFC999
          87FFC79887FFC89886FF6F554BC2000000050000000000000000000000010000
          0002000000030000000400000004000000050000000500000005000000060000
          0006000000060000000600000005000000010000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          00090000000E0000000F00000010000000100000001100000011000000110000
          001200000012000000110000000C000000030000000000000000000000085C3C
          32C0AB6F5BFFAB6E59FFAB6F5BFFAA6E5AFFAA6D58FFA96E59FFAA6C58FFAA6B
          58FFAA6B58FFA96B57FF5C3A2FC30000000B00000000000000000000000CAD72
          5EFFFDFBF9FFFBF5F2FFFAF5F1FFFAF4F0FFFAF4EFFFFAF2EEFFFAF1EDFFF8F1
          ECFFF8F0EBFFF8F0EAFFD5B6ADFF0000001100000000000000000000000CB076
          61FFFDFBFAFF726861FF655B54FF635850FF5F564EFF5D534BFF5B5048FF584D
          46FF554B43FF544A41FF52463EFF4F453CFF4E433AFF4C4139FF0000000BB078
          65FFFDFBFBFF746A63FF665C55FFFAF7F6FF625750FF5E544DFFF9F4F2FF5A4F
          47FFF7F1EFFF554B43FF534740FFF7EEECFF4F443CFF4E433AFF0000000AB37B
          68FFFEFCFBFF756D65FF685E56FFFAF7F6FF635850FF60564EFFF8F5F3FF5C50
          4AFFF7F3F0FF564C44FF544A41FFF6EFEDFF50453EFF4E443AFF00000009B67E
          6BFFFEFDFCFF787068FF695F57FFFAF8F7FF645B53FF62584FFF928984FFF8F4
          F2FF8E857EFF584E46FF554B43FFF7EFEEFF52463EFF4F443CFF00000009B983
          70FFFEFDFCFF7A726BFF6B605AFFFBF9F7FF655C54FF645A52FFF9F6F5FF5E54
          4CFFF9F3F2FF5A4F47FF574D45FFF7F0EEFF53473FFF50463EFF00000008BC88
          76FFFEFEFDFF7D736CFFFBF9F8FFFBF9F8FFFAF8F7FF655B54FFF9F7F5FF6055
          4EFFF9F5F3FF5B5048FFF8F2EFFFF7F1EFFFF7F0EDFF52473FFF00000007BF8C
          79FFFEFEFDFF7E746FFF7C736BFF796F69FF756D65FF736962FF6F665FFF6D62
          5AFF695F57FF655B53FF62574FFF5F544DFF5B514AFF594E46FF00000006C18F
          7EFFFEFEFEFFFAF6F3FFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
          EFFFFAF4EEFFFDF9F8FFDEC3BAFF0000000B000000000000000000000006C493
          82FFFFFEFEFFFBF7F4FFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
          F1FFFBF5F0FFFDFBF9FFBF8C7AFF0000000B000000000000000000000005C799
          85FFFFFEFEFFFCF8F7FFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
          F3FFFCF6F2FFFDFCFAFFC28F7EFF0000000A000000000000000000000004C99A
          89FFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFEFEFEFFFEFEFEFFFEFEFDFFFEFE
          FDFFFEFDFDFFFEFDFDFFC49382FF000000080000000000000000000000027257
          4DC0CA9C8BFFCA9C8BFFC99C8AFFC99B89FFC99B8AFFCA9A88FFC89A88FFC999
          87FFC79887FFC89886FF6F554BC2000000050000000000000000000000010000
          0002000000030000000400000004000000050000000500000005000000060000
          0006000000060000000600000005000000010000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          000000000000000000030000000C000000120000001400000014000000150000
          0015000000140000000D00000003000000000000000000000000000000000000
          00000000000000000009684A41C2BD8A77FFBE8A77FFBD8A77FFBD8977FFBD89
          77FFBE8977FF674B41C30000000B000000000000000000000000000000030000
          000E0000001500000021C08D7BFFF6EEE9FFF5EDE9FFF5EDE9FFF5ECE8FFF4EC
          E8FFF5ECE7FFBF8D7AFF00000026000000180000000F000000040000000C5E3D
          32C5A76D5AFF9F6654FFC2917EFFF7F0ECFFE2B47CFFE2B379FFE1B076FFE0AE
          71FFF6EEEAFFC2907EFF845444FF895746FF4B3026C70000000E00000011BB7D
          6AFFECD9CCFFE3CEBEFFC59483FFF9F2F0FFE4B984FFE3B781FFE3B47BFFE0B1
          75FFF7F0EDFFC59483FFE0CBBCFFEBD8CBFFB67662FF0000001400000010BE85
          70FFF1E5DAFFECDBD0FF794734FF794734FF794734FF794734FF794734FF7947
          34FF794734FF794734FFEBDBCFFFF1E2D8FFB97B68FF000000130000000EC28B
          77FFF5EEE7FFF2E7DDFFF2E7DEFFF3E7DEFFF2E5DEFFF3E5DEFFF2E7DDFFF2E7
          DDFFF2E7DEFFF2E7DDFFF2E5DEFFF5EDE6FFBC826DFF000000120000000CC793
          7EFFFAF4F1FFCDBEB8FF6E5347FF604236FF603F34FF5E3E33FF5D3E32FF5C3C
          31FF5C3C33FF694B43FFCABCB6FFF9F5F1FFC18874FF000000100000000ACC99
          86FFFDFAFAFF7C5F53FF734F42FF734E42FF734D42FF724D42FF724D41FF714C
          41FF714B40FF714B3FFF72574CFFFDFAFAFFC58F7BFF0000000E00000008CF9F
          8DFFFFFFFFFF79594BFF8E6859FFF9F4F1FFF0E6E0FFF0E5DFFFEFE5DEFFEFE5
          DEFFF6EFEBFF866152FF6F4E42FFFFFFFFFFCA9683FF0000000B00000005AD88
          79E9F5ECE8FF866555FF977161FFFAF6F4FFF2E8E3FFF1E8E1FFF1E7E2FFF1E7
          E1FFF8F2EEFF8E695AFF795A4BFFF5EAE6FFAA8272EA00000008000000020E0B
          094585695DCC947161FFA07A69FFFCF9F8FFF3EBE6FFF4EAE5FFF2EAE5FFF3EA
          E3FFF9F5F3FF977162FF876557FF86675BCE0E0B094800000003000000000000
          0001000000030000000AC89B89FFFDFBFAFFF5EDE8FFF4EDE8FFF5EDE7FFF5EC
          E7FFFBF7F6FFC59685FF00000011000000040000000200000000000000000000
          00000000000000000005CA9E8DFFFEFCFCFFF7F0ECFFF6EFEBFFF7EFEBFFF5EF
          EAFFFCFAF8FFC89A89FF00000009000000000000000000000000000000000000
          00000000000000000003CDA291FFFEFEFDFFFEFDFDFFFEFDFCFFFEFCFCFFFEFC
          FBFFFDFBFAFFCB9F8DFF00000007000000000000000000000000000000000000
          00000000000000000001735A51BFCFA493FFCEA493FFCEA493FFCEA492FFCDA3
          91FFCDA391FF735A50C100000004000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          000A0000000F0000001000000010000000100000001100000011000000110000
          001100000011000000100000000B000000030000000000000000000000093426
          21C15F443AFF634940FFB87C4DFFB97949FFB47343FFB06B3CFFA76335FFA763
          35FF573C35FF5A3D36FF2C1E19C20000000A00000000000000000000000D6E52
          46FF947768FF694E45FFD8B07AFFD7AE76FFD7AB73FFD6A96FFFD5A66CFFD4A5
          69FF5C4039FF674A40FF533830FF0000000E00000000000000000000000C7256
          49FF987C6DFF6F554AFFFFFFFFFFF6EFEAFFF6EFE9FFF6EEE9FFF5EEE9FFF6EE
          E8FF61463EFF705247FF563A32FF0000000F00000000000000000000000B775B
          4DFF9D8272FF755B4FFFFFFFFFFFF7F0EBFFF7F0EBFFF7EFEBFFF6EFEAFFF6EF
          EAFF674D43FF71544AFF583D34FF0000000E00000000000000000000000A7B5F
          4FFFA28776FF7A6053FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBFFF1F1
          F1FF89746DFF8A7168FF5E433AFF0000000C0000000000000000000000097E62
          53FFA78E7CFF977969FF967868FF957866FF84685BFF6F5447FF8F7A72FF0A66
          36FF285C3BFF81736AFF806B62FF0000000C0000000000000000000000088366
          56FFAB9382FF624940FF60463FFF5D453CFF5B433BFF5A423AFF766660FF0966
          36FF29AF7EFF0F6036FF5A6251FF000000160000000300000000000000078669
          58FFAF9788FF664D43FFF3EAE4FFE8D9CEFFE9DFD7FFE5DBD5FFD8CFC9FF0A69
          3AFF4DDCB2FF26C48DFF0B7645FF011C0E9C000000190000000500000006886C
          5BFFB39C8CFF6A5147FFF4ECE6FFEBE3DCFF46916AFF036A37FF036A37FF046A
          37FF39D7A5FF36D6A2FF31D3A0FF189965FF033D1FD50002013A000000058B6F
          5DFFB7A091FF6F554CFFF6EFEAFFEBE4DFFF157D4DFF84EDD1FF51E1B6FF4CDF
          B3FF47DDAFFF43DBACFF3ED9A9FF39D7A6FF31BE8EFF0E653CF6000000048E71
          5FFFBBA595FF74594FFFF7F1ECFFF1EEEBFF178251FFB8F7E7FFB4F5E6FFAFF4
          E4FF85EDD2FF51E1B7FF4CDFB3FF5CE2BBFF65D0AEFF157449F6000000024F40
          36BF8F7260FF785D53FF755C51FFAFA19CFF3A8962FF0C814CFF0C804CFF0C80
          4BFF95F1DAFF64E7C2FF83ECCFFF56B28FFF044929D200020132000000010000
          000200000003000000030000000300000005000000090000000C000000140C74
          46F2AEF6E5FF94E5CEFF329065FD012011910000000F00000003000000000000
          0000000000000000000000000000000000000000000000000000000000070E78
          49F287CBB3FF0E613BE60008044C000000060000000100000000000000000000
          0000000000000000000000000000000000000000000000000000000000050F7A
          4DF102321CAE0000001700000003000000010000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008424050084240500842405008424
          0500842405000000000000000000000000000000000000000000000000000000
          0000BD4C0000BD4C0000BD4C0000C24F000084240500FFC17900E58E4000D36E
          1A00842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008323040084240500842305008323
          0400842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008424050084240500842405008424
          0500842405000000000000000000000000000000000000000000000000000000
          0000BD4C0000BD4C0000BD4C0000BD4C000084240500FFC17900E58E4000D36E
          1A00842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008323040084240500842305008323
          0400842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008424050084240500842405008424
          0500842405000000000000000000000000000000000000000000000000000000
          0000BD4C0000BD4C0000BD4C0000BD4C000084240500FFC17900E58E4000D36E
          1A00842405000000000000000000000000000000000000000000000000000000
          0000BD4C00000000000000000000000000008323040084240500842305008323
          0400842405000000000018640C001C620C000000000000000000842405008424
          0500842405008424050084240500000000000000000000000000000000000000
          000000000000000000001C650D001C660E00000000000000000084240500FFC1
          7900E58E4000D36E1A0084240500000000000000000000000000000000000000
          00001B670F001874160018781800187617001A6D12001C650D00832304008424
          0500842305008323040084240500000000000000000000000000000000000000
          00001B670F0019731600187E1C00187B1B001A6C11001C650D00000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000018791900187919000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000001B6910001B6910000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00DC1F0000C01F0000DC1F0000DFFF0000DC1F0000C01F0000DC1F0000DFFF
          0000DC1F0000C01F0000DC13000007F3000007C0000007C00000FFF30000FFF3
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009C3B0D009C3B0D009C3B0D009C3B
          0D009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC670100CC670100CC670100D06A00009C3B0D00FFCF9200EBA45A00DD88
          2E009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009B390B009C3B0D009C3A0D009B3A
          0C009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009C3B0D009C3B0D009C3B0D009C3B
          0D009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC670100CC670100CC670100CC6701009C3B0D00FFCF9200EBA45A00DD88
          2E009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009B390B009C3B0D009C3A0D009B3A
          0C009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009C3B0D009C3B0D009C3B0D009C3B
          0D009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC670100CC670100CC670100CC6701009C3B0D00FFCF9200EBA45A00DD88
          2E009C3B0D000000000000000000000000000000000000000000000000000000
          0000CC6701000000000000000000000000009B390B009C3B0D009C3A0D009B3A
          0C009C3B0D0000000000000000000000000000000000000000009C3B0D009C3B
          0D009C3B0D009C3B0D009C3B0D00000000000000000000000000000000000000
          0000000000000017DD000017DD00000000000017DD000017DD009C3B0D00FFCF
          9200EBA45A00DD882E009C3B0D00000000000000000000000000000000000000
          0000000000000017DD000017DD000017DD000017DD000017DD009B390B009C3B
          0D009C3A0D009B3A0C009C3B0D00000000000000000000000000000000000000
          000000000000000000000017DD000017DD000017DD0000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000017DD000017DD000017DD000017DD000017DD00000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000017DD000017DD00000000000017DD000017DD00}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00DC1F0000C01F0000DC1F0000DFFF0000DC1F0000C01F0000DC1F0000DFFF
          0000DC1F0000C01F0000DC1F000007E4000007E0000007F10000FFE00000FFE4
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF8484
          84FF848484FF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF00000000000000000000000000000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF848484FF848484FF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF8484
          84FF848484FF848484FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FFFFFF
          FFFF9D9D9DFFE6E6E6FFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848484FF9D9D
          9DFFE6E6E6FFFFFFFFFFFFFFFFFFFFFFFFFF848484FF00000000000000008484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FFE6E6
          E6FFFFFFFFFF848484FF848484FF848484FF848484FF00000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FFF5F5F5FA6A6A6ADD0505053300000000000000000000
          00000000000000000000848484FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF848484FF6A6A6ADD050505330000000000000000000000000000
          00000000000000000000848484FF848484FF848484FF848484FF848484FF8484
          84FF828282FE848484FF05050533000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000B7818300B781
          8300B7818300B7818300B7818300B7818300B7818300B7818300B7818300B781
          8300B7818300B7818300B7818300000000000000000000000000B7818300FDEF
          D900F4E1C900E4CFB400D1BCA000CDB79800DAC09A00E4C59900E9C89600EDCB
          9600EECC9700F3D19900B7818300000000000000000000000000B4817600FEF3
          E300F8E7D30049464500373C3E0051606100AE9C8200BFA88900D0B48D00E4C3
          9300EDCB9600F3D19900B7818300000000000000000000000000B4817600FFF7
          EB00F9EBDA00B0A598001B617D00097CA80018556F0066625B00A7947900C5AC
          8600DCBD8D00EECD9500B7818300000000000000000000000000BA8E8500FFFC
          F400FAEFE400F2E5D6003872860029799A008D787F00956D6F00795953009D8B
          7300BAA38000D9BC8C00B47F8100000000000000000000000000BA8E8500FFFF
          FD00FBF4EC00FAEFE300A5B3B1007C707800E5A6A300C8929200A47272007657
          510095856C00AF997800A8777900000000000000000000000000CB9A8200FFFF
          FF00FEF9F500FBF3EC00F4EBDF0085787C00EEB7B500DAA6A600C38E8E009E6E
          6E0073564F0093836B00996E6F00000000000000000000000000CB9A8200FFFF
          FF00FFFEFD00FDF8F400FBF3EC00F0E4D900A3797800E9B5B500D9A5A500C48F
          8F009D6D6D00775952008F676900000000000000000000000000DCA88700FFFF
          FF00FFFFFF00FFFEFD00FEF9F400FBF3EB00E8D9CE009E747300E8B5B500D8A4
          A400C18D8D009D6C6C007D555600000000000000000000000000DCA88700FFFF
          FF00FFFFFF00FFFFFF00FFFEFD00FDF9F400FBF3EB00E0CFC500A1767600ECB9
          B900D6A2A200C68E8E00965F5D00585C60000000000000000000E3B18E00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFEFD00FDF8F300FDF6EC00DAC5BC00AC80
          8000F3BCBB00A3878C003392B30019ADCC0019ADCC0000000000E3B18E00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFEFC00FFFEF900E3CFC900AA7A
          7100B2787300469CBA000FCAF40000A4E600021EAA0000009900EDBD9200FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E4D4D200B885
          7A00DCA76A0010A5CF0004A8E6000936C900092CC3000318AE00EDBD9200FCF7
          F400FCF7F300FBF6F300FBF6F300FAF5F300F9F5F300F9F5F300E1D0CE00B885
          7A00CF9B860000000000077DCD004860F100204ADD000416AA00EDBD9200DCA8
          8700DCA88700DCA88700DCA88700DCA88700DCA88700DCA88700DCA88700B885
          7A000000000000000000000000003E4BDB00192DC40000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00FFFF00000007000000070000000700000007000000070000000700000007
          0000000700000007000000030000000100000000000000000000001000000039
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          200000000000000400000000000000000000000000000000000000000000C058
          5900A5787800CBBEBC00F1EDEB00E5E6E500A3575600A53F3F00000000000000
          0000000000000000000000000000000000000000000000000000C4716D00CD64
          6400A46868009D454400E5D9D800FEFEFE00A9585700A53F3F00B55C5D000000
          0000000000000000000000000000000000000000000000000000C4716D00CD64
          6400B57A7A009F555400B1A1A000F1EDEB0005720A0005720A00087F0F000572
          0A00000000000000000000000000000000000000000000000000C16F6B00C058
          5900C8717100CB807F00C3727200CA787800C16F6B00CD64640005720A000C99
          18000A91140005720A0000000000000000000000000000000000B7645E00D09C
          9A00EEDCDC00EEDCDC00EEDCDC00EED8D700EFE3E100D28E8D00AD4C4D000572
          0A000FA31B000A91140005720A00000000000000000000000000B7645E00E6CC
          CA00F3F8F700EAE9E900EAE9E900EAE9E900F2F6F500D28E8D00AD4C4D00B781
          830005720A0011A9200005720A00B7818300B7818300B7818300B7645E00E5C6
          C500E5E6E500DBD7D700DDD9D900DDD9D900EAE9E900D28E8D00AD4C4D00FAE7
          C60005720A001FB6350005720A00F3D29800F9DB9B00B7818300B7645E00E5C6
          C500EAE9E900E5E6E500E5E6E500E5E6E500EFE3E100D5918F0005720A000572
          0A0005720A0033C5520005720A0005720A0005720A00B781830000000000D2B6
          B500EAE9E900E5D9D800E5D9D800E5D9D800EAE9E900C285840005720A0034B3
          510053DB800046D16C002BBB45001EA5300005720A00B7818300000000000000
          00000000000000000000000000000000000000000000CAA39800FDF9F5000572
          0A0048CB700060ED940030B34B0005720A00F6DBAC00B7818300000000000000
          00000000000000000000000000000000000000000000D1A69300FEFEFE00FDF9
          F50005720A003CBB5D0005720A00F5DDC100FBE2BA00B7818300000000000000
          00000000000000000000000000000000000000000000E2B89800FEFEFE00FEFE
          FE00FDF9F50005720A00F9EAD900FDEDD500F4E6C700B7818300000000000000
          00000000000000000000000000000000000000000000E2B89800FEFEFE00FEFE
          FE00FEFEFE00FDF9F500FCF3E800B5837800B5837800B7818300000000000000
          00000000000000000000000000000000000000000000EBC39F00FEFEFE00FEFE
          FE00FEFEFE00FEFEFE00FAF7F400B5837800E8AA6100CD8C6200000000000000
          00000000000000000000000000000000000000000000F0C8A100FAF7F400FAF7
          F400FAF7F400FDF9F500F6F0EF00B5837800D59E7D0000000000000000000000
          00000000000000000000000000000000000000000000EBC39F00DDAE9400E0B3
          9600DCA88700DCA88700DCA88700B58378000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF0080FF0000007F0000003F0000000F00000007000000000000000000000000
          000080000000FE000000FE000000FE000000FE000000FE000000FE010000FE03
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000669A0000669A0000669A0000669A0000669A000066
          9A0000669A0000669A0000669A0000669A0000669A0000000000000000000000
          00000000000000669A002497BF0049E4FF0000BFFF0000BFFF0000BFFF0000BF
          FF0000BFFF0000BFFF0000BFFF0000BFFF00048CBF0000669A00A0502700954B
          2500B17C60001679A5006CDEEC002493BA00206D9500387B9D00387B9D00387B
          9D0000669A00166B9700206D95000388BB0008BCED000173A600AB4E2100FEF4
          E900FEF6EC001177A50094FBFC001E7BA600FEEBD600FEE9D200EEE1CD000066
          9A000BA3D3002679A200FEEBD4001378A60007CCFD000172A500AB4E2100FEF8
          F200FEF8F3001B7FAB0099FFFE002B91B6002F7DA3003E86A70000669A0045DD
          F80027BFE6001D749D002F7EA4000183B60005CEFF000175A900AB4E2100D682
          0000E6B36400477E8A003DA3C20099FFFE0081FFFE0081FFFE0085F8FE006CF0
          FE004FE0F8002EC2E6001BBCE60009CFFF00018FC20000669A00AB4E2100FEFE
          FE00FEFDFB00E6EEF0003F7B8C0000669A0000669A0000669A0098FFFE008DFB
          FE0066E1F20000669A0000669A0000669A00306B8A0000000000AB4E2100FEFE
          FE00FEFEFE00FEFEFD00E6B46600FEFAF600FEF8F100CEDBDD0000669A008FF5
          F80070D8E500267AA300FEEBD600FEE7CD00934F2C0000000000AB4E2100FEFE
          FE00FEFEFE00FEFEFE00D6820000FEFCF900FEF9F300FEF9F300EEEEE9000066
          9A0056BCD2002679A100FEE2C200FEDFBD008F48230000000000AB4E2100D682
          0000D6820000D6820000D6820000D6820000D6820000D7850600E6B46600E6B4
          660000669A00206A8300D6820000D68200008F48230000000000AB4E2100FEFE
          FE00FEFEFE00FEFEFE00D6820000FEFEFE00FEFEFE00FEFDFB00FEFAF500E6B4
          6600FEF7EF00FEEFDE00FEEBD600FEE7CD008E47220000000000AB4E2100E4E4
          E400E4E4E400E4E4E400D6820000E4E4E400E4E4E400E4E4E400E4E4E400D682
          0000E4E2E100E4E0DC00E4DED600E4DACF00944D290000000000AE5C2700AE61
          2200AD5F2000AD5F2000AD5F2000AD5F2000AD5F2000AD5F2000AD5F2100AF62
          2500AE612200AF622500AC602400AA6128008F48230000000000AE5C2700EE97
          3300EE973300EE973300EE973300EE973300EE973300EE973300EE973300EE97
          3300EE973300EE973300EE973300EE973300B95D19000000000000000000CB73
          1A00CC731A00CC731A00CC731A00CC731A00CC731A00CC731A00CC741A00CD75
          1B00CC731800CD751B00CA721A00C8721E000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00F0010000E000000000000000000000000000000000000000000100000001
          000000010000000100000001000000010000000100000001000080030000FFFF
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000070000
          000B0000000C0000000C0000000C0000000C0000000C0000000C0000000C0000
          000C0000000C0000000D0000000D0000000C0000000800000002614339BEB57D
          6BFFB47C6AFFB47B69FFB47B69FFB37A69FFB37A68FFB37A68FFB27967FFB279
          66FFB27866FFB17866FFB27765FFB17765FF5E3F36BF00000007B8816FFFFCF8
          F6FFFCF7F5FFFBF7F4FFFBF7F4FFFBF7F4FFFBF7F3FFFBF6F3FFFAF5F3FFFBF5
          F2FFFBF5F2FFFAF5F1FFFAF5F1FFFAF4F1FFB27867FF0000000BBA8572FFFCF9
          F7FFF8EFEAFFF8EFEAFFF8EFE9FFF8EFE9FFF7EFE9FFF8EFE9FFF7EEE8FFF7EE
          E7FFF7EEE7FFF7EDE7FFF7EDE6FFFBF6F2FFB47B69FF0000000BBC8876FFFDFB
          F9FFF9F1EDFF4E3C35FFF9F1EBFFF8F0EBFFF8F0EBFFF9F0EAFFF8F0EAFFF8EF
          EAFFF8EFEAFF4D3A33FFF7EFE9FFFBF7F5FFB67E6CFF0000000ABF8B79FFFDFB
          FAFFF9F3EFFF58453CFFC3B8B3FF503D36FFD9D0CBFF4F3D36FFC2B7B1FF4E3C
          35FFD9CEC9FF56433AFFF8F0EBFFFCF9F7FFB98270FF00000009C18F7DFFFEFC
          FCFFFAF4F1FF5A473DFFC7BCB6FF5A463DFFDCD3CDFF58453CFFC6BBB6FF5845
          3CFFDBD2CCFF58453BFFF9F1EDFFFDFAF8FFBB8674FF00000008C49482FFFEFD
          FDFFFBF6F3FF5C483EFFC8BEB9FF5B473DFFDDD4D0FF5B463DFFC8BCB7FF5A46
          3CFFDCD3CEFF59453CFFF9F3F0FFFDFBFAFFBD8A77FF00000008C69786FFFEFE
          FDFFFCF7F5FF5D493FFFC9BFBBFF5C493EFFDDD5D2FF5C483EFFC8BEB9FF5B48
          3EFFDDD5D0FF5B483DFFFAF4F1FFFEFCFBFFBF8D7BFF00000007C89B8AFFFFFE
          FEFFFCF8F7FF5E4B40FFCAC0BCFF5E4A40FFDED7D4FF5D4A3FFFCAC0BBFF5D49
          3FFFDDD6D2FF5D493FFFFBF7F4FFFEFDFCFFC39180FF00000006CB9E8DFFFFFF
          FEFFFCFAF9FFFDFAF9FFFCF9F8FFFDF9F7FFFCF9F8FFFCF9F7FFFCF9F7FFFDF8
          F7FFFCF8F6FFFCF8F6FFFCF8F6FFFEFEFDFFC59484FF00000006CDA191FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFEFFFFFEFEFFFFFEFEFFFFFE
          FEFFFFFEFEFFFFFEFEFFFFFEFEFFFFFEFEFFC89987FF00000005735A51BFCFA3
          93FFCEA393FFCEA292FFCDA292FFCDA191FFCDA090FFCDA08FFFCC9F8FFFCB9F
          8EFFCC9E8EFFCB9D8DFFCB9D8CFFCA9D8CFF71574DC000000003000000020000
          0003000000030000000300000003000000030000000300000003000000030000
          0003000000040000000400000004000000030000000200000001000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Mask.Data = {
          7E000000424D7E000000000000003E0000002800000010000000100000000100
          010000000000400000000000000000000000020000000000000000000000FFFF
          FF00000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000020000
          000A000000100000001100000011000000110000001200000012000000120000
          0012000000120000001300000013000000120000000C000000030000000A8159
          4CC2B47C69FFB37B69FFB37B68FFB37A68FFB37A68FFB27A68FFB37968FFB279
          68FFB27967FFB27867FFB17867FFB17866FF7F5649C30000000B0000000EB77F
          6EFFFBF7F4FFF9F0EBFFFBF5F1FFFBF7F4FFFBF7F4FFF9F3EEFFF7EDE7FFFAF4
          EFFFFBF6F3FFFBF6F3FFF9F3EFFFF6ECE5FFB47B69FF000000110000000EB984
          72FFFBF8F5FFDAD0C9FF776258FF563D32FF553D32FFA3948DFFF8F1ECFF806B
          62FF543B31FF543B30FF7E6961FFF7EDE7FFB77F6EFF000000110000000EBC89
          78FFFCF9F7FFAF9F97FF8F7B71FFF8F0EBFFD9CDC7FF573F33FFC3B5AFFFF8EF
          EAFF97867EFF816E64FFF7EEE8FFF8EEE9FFB98472FF000000100000000DC08E
          7DFFFCFAF8FFFAF3EFFFF9F2EEFFFCF9F7FFE7E0DBFF5A4034FFCEC3BBFFF9F1
          ECFF99887FFF837066FFF8EFEAFFF8F1EBFFBC8977FF000000100000000CC394
          82FFFCFBF9FFFBF5F2FFFBF4F1FF5D4336FF725A4FFFB2A39CFFFAF3EFFFFAF2
          EEFF9B8980FF847268FFF9F2EDFFF9F2EEFFC08E7CFF0000000F0000000BC798
          87FFFDFCFAFFFCF8F5FFFDFAF9FFFBF6F2FFBDB0A9FF7F685EFFFAF4F1FFFCF9
          F6FF9D8C84FF877268FFFAF3F0FFFAF4F0FFC49381FF0000000E0000000BC99D
          8CFFFDFCFBFFD3C9C4FF6D5346FFFEFBFAFFBFB3ADFF614639FFF1EAE7FF8974
          6AFF5F4538FF88746AFFFAF5F2FFFAF6F2FFC69886FF0000000D0000000ACDA1
          90FFFEFDFCFFFCF9F8FF8C786DFF65493AFF63483BFFA18E85FFFCF7F6FFFCF7
          F6FFBEB1AAFF8B756AFFFBF6F5FFFBF7F5FFC99D8BFF0000000D00000009CFA5
          94FFFEFDFDFFFDFAF9FFFDF9F9FFFDFAF8FFFDF9F8FFFDFAF8FFFCF9F7FFFCF9
          F7FFFCF9F7FFFDF8F7FFFCF9F7FFFCF9F7FFCCA290FF0000000C000000084B53
          C3FF8D9EECFF687CE3FF6678E2FF6476E1FF6172E0FF5F70DFFF5D6CDEFF5B69
          DCFF5966DBFF5664DAFF5462D9FF616DDCFF3337AAFF0000000B000000084C55
          C4FF93A4EEFF6C80E6FF6A7EE4FF687BE4FF6678E2FF6375E1FF6172E0FF5E6F
          DEFF5C6CDDFF5A69DCFF5766DAFF6472DDFF3538ABFF0000000A000000074D56
          C6FF96A7EFFF95A6EFFF93A4EDFF90A2EDFF8F9FEDFF8B9BEBFF8898EAFF8595
          EAFF8291E7FF7F8DE7FF7D89E5FF7987E5FF3539ACFF00000009000000043A40
          93C14D55C5FF4B53C3FF4A51C1FF484FBFFF464DBEFF444BBBFF4249B9FF4046
          B7FF3E44B4FF3C41B3FF3A3EB0FF393CAEFF282B80C200000006000000010000
          0004000000060000000600000006000000070000000700000007000000070000
          0007000000070000000800000008000000070000000500000001}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000020302043E4531697986
          5FCD92A272F78E9D6FEF6A7553B325291D3E0000000000000000000000000000
          0000000000000000000000000000000000000607050A707C57BD97A776FF97A7
          76FF78855ECB525A408A97A776FF96A676FE444B357200000000000000000000
          000000000000000000000000000000000000535C418D97A776FF92A172F61E21
          18330505040805060409434A347197A776FF96A676FE24271C3C000000000000
          00000000000000000000000000000809060D92A272F797A776FF92A272F76B77
          54B56C7855B7373D2B5D00000000839167DE97A776FF6A7553B3000000000000
          0000000000000000000000000000262B1E4197A776FF97A776FF97A776FF92A1
          72F64D553C820708060C1C1F163094A474FA97A776FF8D9C6EEE000000000000
          000000000000060A0C0D1D313C4030392E5597A776FF97A776FF91A071F51719
          12260C0D09142F34254F909F70F397A776FF97A776FF92A272F7000000000305
          07073F6C838C6FBFE7F872C4EEFF3550576C97A776FF97A776FF818F65DA0000
          000056604492454D36757D8A62D397A776FF97A776FF78855ECB01020303538E
          ADB972C4EEFF68B2D9E83154666D111D23266E7A56BA97A776FF97A776FF444B
          3572090A071001010102343A295897A776FF97A776FF3E4531692F51626972C4
          EEFF72C4EEFF182A323616262E314678929C2E42445B8B996CEA97A776FF97A7
          76FF7B8860CF5760449397A776FF97A776FF6E7956B9020201035B9DBECC72C4
          EEFF42718993000000002B4A5A603D697F8862A9CDDC30474A616F7A57BB97A7
          76FF97A776FF97A776FF93A273F8525B408B04050307000000006EBEE7F772C4
          EEFF375F737B0000000043738C9644768F996AB6DDED72C3EDFE5089A6B2344E
          556A323A2E57262A1E400809060D0000000000000000000000006AB7DEEE72C4
          EEFF1E333F4300000000070C0F10080D10115FA4C7D572C4EEFF72C4EEFF72C4
          EEFF1D323D410000000000000000000000000000000000000000508AA7B372C4
          EEFF6DBCE4F4060B0D0E3B657A8372C4EEFF6EBDE6F672C4EEFF72C4EEFF6EBE
          E7F7060A0C0D00000000000000000000000000000000000000001A2D373B72C3
          EDFE72C4EEFF497D98A303050707111C2325192B343872C4EEFF72C4EEFF3F6C
          848D000000000000000000000000000000000000000000000000000000003256
          697071C2ECFD72C4EEFF69B5DBEB5694B3C065AED3E272C4EEFF518CAAB60305
          0606000000000000000000000000000000000000000000000000000000000000
          00001B2F393D5089A6B26AB7DEEE6EBDE6F65B9CBDCB2F516269020304040000
          0000000000000000000000000000000000000000000000000000}
      end
      item
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000101030300000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000344BA4C24463D6FE2A1F173F000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000004463D6FE45322063B8824DFFB8824DFFB882
          4DFF2A1F163E0000000000000000000000000000000000000000848484FF8484
          84FF848484FF848484FF000000002A1F173EB8824DFFB8824DFFB8824DFF4633
          20644463D8FF1119364000000000000000000000000000000000848484FFFFFF
          FFFFFFFFFFFFFFFFFFFFBFBFBFBF00000000B8824DFFB8824DFF463320644463
          D8FF4463D8FF4463D8FF11193640000000000000000000000000848484FFFFFF
          FFFFCECECEFF848484FF848484FF00000000B8824DFF463320644463D8FF4463
          D8FF4463D8FF4463D8FF4463D8FF111936400000000000000000848484FFFFFF
          FFFF848484FFFFFFFFFF848484FF000000002A1F163E4463D8FF4463D8FF4463
          D8FF4463D8FF4463D8FF4463D8FF4463D8FF1119364000000000848484FFFFFF
          FFFFCECECEFF848484FF848484FFBFBFBFBF00000000111936404463D8FF4463
          D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF11193640848484FFFFFF
          FFFFFFFFFFFFFFFFFFFF848484FFFFFFFFFF636363BF00000000111936404463
          D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF848484FFFFFF
          FFFFCECECEFF848484FFCECECEFFFFFFFFFF848484FFBFBFBFBF000000001119
          36404463D8FF4463D8FF4463D8FF4463D8FF4463D8FF4463D8FF848484FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBFBF0000
          0000111936404463D8FF4463D8FF4463D8FF4463D8FF11193640848484FF8484
          84FF848484FF848484FF848484FF848484FF848484FF848484FF848484FF6363
          63BF00000000111936404463D8FF4463D8FF1119364000000000}
      end>
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 520
    Top = 600
  end
  object tmrAbertura: TTimer
    OnTimer = tmrAberturaTimer
    Left = 704
    Top = 408
  end
  object cxStyleRepository1: TcxStyleRepository
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 1164543
    end
  end
end
