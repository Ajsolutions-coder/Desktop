inherited FrmManPainelIMendes: TFrmManPainelIMendes
  BorderIcons = [biMaximize]
  Caption = 'Painel iMendes'
  ClientHeight = 711
  ClientWidth = 1395
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1411
  ExplicitHeight = 750
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 651
    Width = 1395
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 651
    ExplicitWidth = 1395
    inherited btnCancelar: TcxButton
      Left = 1090
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1090
    end
    inherited btnConfirmar: TcxButton
      Left = 1191
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1191
    end
    inherited btnFechar: TcxButton
      Left = 1292
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1292
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
    object btnSituacao: TcxButton
      Left = 2
      Top = 2
      Width = 174
      Height = 56
      Align = alLeft
      Caption = 'Consultar [F4]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 44
      OptionsImage.Images = DMBase.ilOpcoes
      OptionsImage.Layout = blGlyphTop
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnSituacaoClick
    end
    object btnVisualizar: TcxButton
      Left = 176
      Top = 2
      Width = 174
      Height = 56
      Align = alLeft
      Caption = 'Visualizar Produto [F4]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 44
      OptionsImage.Images = DMBase.ilOpcoes
      OptionsImage.Layout = blGlyphTop
      TabOrder = 5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnVisualizarClick
    end
    object btnAssociar: TcxButton
      Left = 350
      Top = 2
      Width = 174
      Height = 56
      Align = alLeft
      Caption = 'Lincar Produto [F6]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 27
      OptionsImage.Images = DMBase.ilOpcoes
      OptionsImage.Layout = blGlyphTop
      TabOrder = 6
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnAssociarClick
    end
    object btnSanear: TcxButton
      Left = 698
      Top = 2
      Width = 174
      Height = 56
      Align = alLeft
      Caption = 'Saneamento [F8]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 30
      OptionsImage.Images = DMBase.ilOpcoes
      OptionsImage.Layout = blGlyphTop
      TabOrder = 7
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnSanearClick
    end
    object btnConsultarIMendes: TcxButton
      Left = 524
      Top = 2
      Width = 174
      Height = 56
      Align = alLeft
      Caption = 'Consultar iMendes [F7]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 107
      OptionsImage.Images = DMBase.ilOpcoes
      OptionsImage.Layout = blGlyphTop
      TabOrder = 8
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnConsultarIMendesClick
    end
    object btnDevolvidos: TcxButton
      Left = 872
      Top = 2
      Width = 174
      Height = 56
      Align = alLeft
      Caption = 'Remover Devolvidos [F10]'
      LookAndFeel.NativeStyle = True
      LookAndFeel.SkinName = ''
      OptionsImage.ImageIndex = 13
      OptionsImage.Images = DMBase.ilOpcoes
      OptionsImage.Layout = blGlyphTop
      TabOrder = 9
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btnDevolvidosClick
    end
  end
  inherited pnlDados: TPanel
    Width = 1395
    Height = 651
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1395
    ExplicitHeight = 651
    inherited pgcManutencao: TPageControl
      Width = 1391
      Height = 647
      ExplicitWidth = 1391
      ExplicitHeight = 647
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1383
        ExplicitHeight = 619
        inherited pnlDadosPrincipais: TPanel
          Width = 1383
          Height = 619
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 1383
          ExplicitHeight = 619
          object pgcRetorno: TPageControl
            Left = 2
            Top = 2
            Width = 1379
            Height = 615
            ActivePage = tsConsultarDescricao
            Align = alClient
            TabOrder = 0
            OnChange = pgcRetornoChange
            object tsListaProduto: TTabSheet
              Caption = 'Produtos Consultados'
              ImageIndex = 2
              object cxgrdProdutosConsultados: TcxGrid
                Left = 0
                Top = 0
                Width = 1371
                Height = 587
                Margins.Top = 0
                Margins.Bottom = 0
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                LookAndFeel.NativeStyle = True
                LookAndFeel.ScrollbarMode = sbmHybrid
                LookAndFeel.SkinName = 'UserSkin'
                object cxgrdProdutosConsultadosDBTableView1: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  FindPanel.ApplyInputDelay = 2000
                  FindPanel.InfoText = 'Pesquisa R'#225'pida'
                  FindPanel.Position = fppBottom
                  FindPanel.ShowClearButton = False
                  FindPanel.ShowCloseButton = False
                  FindPanel.ShowFindButton = False
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataModeController.GridModeBufferCount = 50
                  DataController.DataSource = DMImendes.dsLISTA_CONSULTA_IMENDES
                  DataController.Filter.Options = [fcoCaseInsensitive]
                  DataController.Filter.AutoDataSetFilter = True
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'PRD_ID'
                      Column = cxgrdbclmnProdutosConsultadosDBTableView1PRD_STATUS
                      Sorted = True
                    end>
                  DataController.Summary.SummaryGroups = <>
                  FilterRow.InfoText = 'Digite para pesquisar'
                  FilterRow.Visible = True
                  FilterRow.ApplyChanges = fracDelayed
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
                  OptionsSelection.CheckBoxPosition = cbpIndicator
                  OptionsSelection.ShowCheckBoxesDynamically = True
                  OptionsView.NoDataToDisplayInfoText = 'N'#227'o existem dados a serem exibidos.'
                  OptionsView.Footer = True
                  OptionsView.GroupByBox = False
                  OptionsView.GroupFooters = gfAlwaysVisible
                  OptionsView.GroupRowStyle = grsOffice11
                  OptionsView.Indicator = True
                  Preview.Visible = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRD_STATUS_CONSULTA_IMENDES: TcxGridDBColumn
                    Caption = 'Status Consulta'
                    DataBinding.FieldName = 'PRD_STATUS_CONSULTA_IMENDES'
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Images = DMBase.ilImagens
                    Properties.Items = <
                      item
                        Description = 'ACHOU'
                        ImageIndex = 30
                        Value = 'S'
                      end
                      item
                        Description = 'NAO ACHOU'
                        ImageIndex = 31
                        Value = 'N'
                      end>
                    Width = 194
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRD_STATUS: TcxGridDBColumn
                    DataBinding.FieldName = 'PRD_STATUS'
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Images = DMBase.ilCirculosStatus
                    Properties.Items = <
                      item
                        Description = 'ATIVO'
                        ImageIndex = 1
                        Value = 'A'
                      end
                      item
                        Description = 'INATIVO'
                        ImageIndex = 2
                        Value = 'I'
                      end
                      item
                        Description = 'PROMO'#199#195'O'
                        ImageIndex = 4
                        Value = 'P'
                      end>
                    Properties.PopupAlignment = taCenter
                    Properties.ShowDescriptions = False
                    Options.Editing = False
                    Options.Focusing = False
                    Width = 49
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRD_ID: TcxGridDBColumn
                    Caption = 'C'#243'digo'
                    DataBinding.FieldName = 'PRD_ID'
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRD_CODIGO_IMENDES: TcxGridDBColumn
                    DataBinding.FieldName = 'PRD_CODIGO_IMENDES'
                    Width = 89
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRD_COD_BARRAS: TcxGridDBColumn
                    DataBinding.FieldName = 'PRD_COD_BARRAS'
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRD_DESCRICAO'
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRD_UN_VENDA: TcxGridDBColumn
                    DataBinding.FieldName = 'PRD_UN_VENDA'
                    Width = 45
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PGRU_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'PGRU_DESCRICAO'
                    Width = 150
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PSGR_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'PSGR_DESCRICAO'
                    Width = 150
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PMAR_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'PMAR_DESCRICAO'
                    Width = 150
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRD_NCM: TcxGridDBColumn
                    DataBinding.FieldName = 'PRD_NCM'
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRD_NCM_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRD_NCM_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRD_NCM_NOVOCustomDrawCell
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CEST: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_CEST'
                    Width = 64
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CEST_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_CEST_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CEST_NOVOCustomDrawCell
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_CST_ENT: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_PIS_CST_ENT'
                    Width = 144
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_CST_ENT_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_PIS_CST_ENT_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_CST_ENT_NOVOCustomDrawCell
                    Width = 144
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_CST_SAI: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_PIS_CST_SAI'
                    Width = 132
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_CST_SAI_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_PIS_CST_SAI_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_CST_SAI_NOVOCustomDrawCell
                    Width = 132
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_SAI: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_PIS_ALIQ_SAI'
                    Width = 95
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_SAI_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_PIS_ALIQ_SAI_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_SAI_NOVOCustomDrawCell
                    Width = 95
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_SAI: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_CONFINS_ALIQ_SAI'
                    Width = 117
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_SAI_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_CONFINS_ALIQ_SAI_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_SAI_NOVOCustomDrawCell
                    Width = 117
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_ENT: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_PIS_ALIQ_ENT'
                    Width = 101
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_ENT_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_PIS_ALIQ_ENT_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_ALIQ_ENT_NOVOCustomDrawCell
                    Width = 101
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_ENT: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_CONFINS_ALIQ_ENT'
                    Width = 123
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_ENT_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_CONFINS_ALIQ_ENT_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_CONFINS_ALIQ_ENT_NOVOCustomDrawCell
                    Width = 123
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_NAT: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_PIS_NAT'
                    Width = 117
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_NAT_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_PIS_NAT_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_PIS_NAT_NOVOCustomDrawCell
                    Width = 117
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_CST: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_IPI_CST'
                    Width = 71
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_CST_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_IPI_CST_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_CST_NOVOCustomDrawCell
                    Width = 71
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_CST_ENT: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_IPI_CST_ENT'
                    Width = 112
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_CST_ENT_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_IPI_CST_ENT_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_CST_ENT_NOVOCustomDrawCell
                    Width = 112
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_IPI_ALIQ'
                    Width = 73
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_ALIQ_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_IPI_ALIQ_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_ALIQ_NOVOCustomDrawCell
                    Width = 73
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_ENQ: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_IPI_ENQ'
                    Width = 64
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_ENQ_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_IPI_ENQ_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_IPI_ENQ_NOVOCustomDrawCell
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ORIGEM: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_ICMS_ORIGEM'
                    Width = 97
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ORIGEM_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_ICMS_ORIGEM_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ORIGEM_NOVOCustomDrawCell
                    Width = 97
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_CST: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_ICMS_CST'
                    Width = 64
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_CST_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_ICMS_CST_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_CST_NOVOCustomDrawCell
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_ICMS_ALIQ'
                    Width = 68
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ALIQ_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_ICMS_ALIQ_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ALIQ_NOVOCustomDrawCell
                    Width = 68
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_CSOSN: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_ICMS_CSOSN'
                    Width = 57
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_CSOSN_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_ICMS_CSOSN_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_CSOSN_NOVOCustomDrawCell
                    Width = 57
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_DIF_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_DIF_ALIQ'
                    Width = 64
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_DIF_ALIQ_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_DIF_ALIQ_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_DIF_ALIQ_NOVOCustomDrawCell
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_COD_BENEF: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_COD_BENEF'
                    Width = 114
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_COD_BENEF_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_COD_BENEF_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_COD_BENEF_NOVOCustomDrawCell
                    Width = 114
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_RED_BC: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_ICMS_RED_BC'
                    Width = 90
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_RED_BC_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_ICMS_RED_BC_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_RED_BC_NOVOCustomDrawCell
                    Width = 90
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_FCP_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_FCP_ALIQ'
                    Width = 64
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_FCP_ALIQ_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_FCP_ALIQ_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_FCP_ALIQ_NOVOCustomDrawCell
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ST_RED_BC: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_ICMS_ST_RED_BC'
                    Width = 89
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ST_RED_BC_NOVO: TcxGridDBColumn
                    Caption = '(*) Red. BC ST'
                    DataBinding.FieldName = 'PRDT_ICMS_ST_RED_BC_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ST_RED_BC_NOVOCustomDrawCell
                    Width = 89
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ST_ALIQ: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_ICMS_ST_ALIQ'
                    Width = 71
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ST_ALIQ_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_ICMS_ST_ALIQ_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_ICMS_ST_ALIQ_NOVOCustomDrawCell
                    Width = 71
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_AMPARO_LEGAL_IMENDES: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_AMPARO_LEGAL_IMENDES'
                    Width = 113
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1PRDT_AMPARO_LEGAL_IMENDES_NOVO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRDT_AMPARO_LEGAL_IMENDES_NOVO'
                    OnCustomDrawCell = cxgrdbclmnProdutosConsultadosDBTableView1PRDT_AMPARO_LEGAL_IMENDES_NOVOCustomDrawCell
                    Width = 130
                  end
                  object cxgrdbclmnProdutosConsultadosDBTableView1NCM_STATUS: TcxGridDBColumn
                    Caption = 'Status NCM'
                    DataBinding.FieldName = 'NCM_STATUS'
                    Width = 84
                  end
                end
                object cxgrdlvlProdutosConsultadosLevel1: TcxGridLevel
                  GridView = cxgrdProdutosConsultadosDBTableView1
                end
              end
            end
            object tsHistorico: TTabSheet
              Caption = 'Produtos Devolvidos pela iMendes'
              ImageIndex = 1
              object Memo2: TMemo
                Left = 0
                Top = 445
                Width = 1371
                Height = 142
                Cursor = crHandPoint
                Align = alBottom
                Lines.Strings = (
                  '')
                ScrollBars = ssVertical
                TabOrder = 0
              end
              object cxGrid4: TcxGrid
                Left = 0
                Top = 0
                Width = 1371
                Height = 445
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
                object cxGridDBTableView4: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  FindPanel.ApplyInputDelay = 2000
                  FindPanel.InfoText = 'Pesquisa R'#225'pida'
                  FindPanel.Position = fppBottom
                  FindPanel.ShowClearButton = False
                  FindPanel.ShowCloseButton = False
                  FindPanel.ShowFindButton = False
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataModeController.GridModeBufferCount = 50
                  DataController.DataSource = DMImendes.dsRETORNO_DEVOLVIDOS
                  DataController.Filter.Options = [fcoCaseInsensitive]
                  DataController.Filter.AutoDataSetFilter = True
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'PRD_ID'
                      Sorted = True
                    end
                    item
                      Kind = skCount
                    end>
                  DataController.Summary.SummaryGroups = <>
                  FilterRow.InfoText = 'Digite para pesquisar'
                  FilterRow.Visible = True
                  FilterRow.ApplyChanges = fracDelayed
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
                  OptionsSelection.CheckBoxPosition = cbpIndicator
                  OptionsSelection.ShowCheckBoxesDynamically = True
                  OptionsView.NoDataToDisplayInfoText = 'N'#227'o existem dados a serem exibidos.'
                  OptionsView.Footer = True
                  OptionsView.GroupByBox = False
                  OptionsView.GroupFooters = gfAlwaysVisible
                  OptionsView.GroupRowStyle = grsOffice11
                  OptionsView.Indicator = True
                  Preview.Visible = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  object cxGridDBTableView4IMENDES_ID: TcxGridDBColumn
                    Caption = 'Id Controle'
                    DataBinding.FieldName = 'IMENDES_ID'
                    Width = 92
                  end
                  object cxGridDBTableView4IMENDES_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'IMENDES_DESCRICAO'
                    Width = 359
                  end
                  object cxGridDBTableView4IMENDES_BARRAS: TcxGridDBColumn
                    DataBinding.FieldName = 'IMENDES_BARRAS'
                    Width = 135
                  end
                  object cxGridDBTableView4IMENDES_DTINCLUSAO: TcxGridDBColumn
                    DataBinding.FieldName = 'IMENDES_DTINCLUSAO'
                    Width = 84
                  end
                  object cxGridDBTableView4IMENDES_DTDEVOLUCAO: TcxGridDBColumn
                    DataBinding.FieldName = 'IMENDES_DTDEVOLUCAO'
                    Width = 94
                  end
                  object cxGridDBTableView4IMENDES_MOTIVODEVOLUCAO: TcxGridDBColumn
                    DataBinding.FieldName = 'IMENDES_MOTIVODEVOLUCAO'
                    PropertiesClassName = 'TcxImageComboBoxProperties'
                    Properties.Items = <
                      item
                        Description = 'DESCRI'#199#195'O INSUFICIENTE'
                        ImageIndex = 0
                        Value = 'DI'
                      end
                      item
                        Description = 'PRODUTO SEM C'#211'DIGO'
                        Value = 'SC'
                      end
                      item
                        Description = 'C'#211'DIGO DE BARRAS COM D'#205'GITO VERIFICADOR INV'#193'LIDO'
                        Value = 'CV'
                      end>
                    Width = 217
                  end
                end
                object cxGridLevel4: TcxGridLevel
                  GridView = cxGridDBTableView4
                end
              end
            end
            object tsAlterados: TTabSheet
              Caption = 'Tributa'#231#245'es Alteradas iMendes'
              ImageIndex = 3
              object cxGrid2: TcxGrid
                Left = 0
                Top = 0
                Width = 1371
                Height = 445
                Margins.Top = 0
                Margins.Bottom = 0
                Align = alClient
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                LookAndFeel.NativeStyle = True
                LookAndFeel.ScrollbarMode = sbmHybrid
                LookAndFeel.SkinName = 'UserSkin'
                object cxGridDBTableView2: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  FindPanel.ApplyInputDelay = 2000
                  FindPanel.InfoText = 'Pesquisa R'#225'pida'
                  FindPanel.Position = fppBottom
                  FindPanel.ShowClearButton = False
                  FindPanel.ShowCloseButton = False
                  FindPanel.ShowFindButton = False
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataModeController.GridModeBufferCount = 50
                  DataController.DataSource = DMImendes.dsRETORNO_ALTERADOS
                  DataController.Filter.Options = [fcoCaseInsensitive]
                  DataController.Filter.AutoDataSetFilter = True
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'PRD_ID'
                      Sorted = True
                    end
                    item
                      Kind = skCount
                    end>
                  DataController.Summary.SummaryGroups = <>
                  FilterRow.InfoText = 'Digite para pesquisar'
                  FilterRow.Visible = True
                  FilterRow.ApplyChanges = fracDelayed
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
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  object cxGridDBTableView2PRD_ID: TcxGridDBColumn
                    Caption = 'C'#243'digo'
                    DataBinding.FieldName = 'PRD_ID'
                    Width = 73
                  end
                  object cxGridDBTableView2IMENDES_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'PRD_DESCRICAO'
                    Width = 727
                  end
                  object cxGridDBTableView2PRD_COD_BARRAS: TcxGridDBColumn
                    DataBinding.FieldName = 'PRD_COD_BARRAS'
                    Visible = False
                    Width = 115
                  end
                  object cxGridDBTableView2IMENDES_DTULTCONS: TcxGridDBColumn
                    DataBinding.FieldName = 'IMENDES_DTULTCONS'
                    Width = 85
                  end
                  object cxGridDBTableView2IMENDES_DTREV: TcxGridDBColumn
                    DataBinding.FieldName = 'IMENDES_DTREV'
                    Width = 85
                  end
                end
                object cxGridLevel2: TcxGridLevel
                  GridView = cxGridDBTableView2
                end
              end
              object Memo3: TMemo
                Left = 0
                Top = 445
                Width = 1371
                Height = 142
                Cursor = crHandPoint
                Align = alBottom
                Lines.Strings = (
                  '')
                ScrollBars = ssVertical
                TabOrder = 1
              end
            end
            object tsConsultarDescricao: TTabSheet
              Caption = 'Consultar produtos iMendes'
              ImageIndex = 6
              object cxGrid1: TcxGrid
                Left = 0
                Top = 49
                Width = 1371
                Height = 538
                Margins.Top = 0
                Margins.Bottom = 0
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                LookAndFeel.NativeStyle = True
                LookAndFeel.ScrollbarMode = sbmHybrid
                LookAndFeel.SkinName = 'UserSkin'
                object cxGridDBTableView1: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  FindPanel.ApplyInputDelay = 2000
                  FindPanel.InfoText = 'Pesquisa R'#225'pida'
                  FindPanel.Position = fppBottom
                  FindPanel.ShowClearButton = False
                  FindPanel.ShowCloseButton = False
                  FindPanel.ShowFindButton = False
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataModeController.GridModeBufferCount = 50
                  DataController.DataSource = DMImendes.dsRETORNO_PRODUTO
                  DataController.Filter.Options = [fcoCaseInsensitive]
                  DataController.Filter.AutoDataSetFilter = True
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <
                    item
                      Format = ',0'
                      Kind = skCount
                      FieldName = 'PRD_ID'
                      Sorted = True
                    end
                    item
                      Kind = skCount
                      Column = cxGridDBTableView1IMENDES_ID
                    end>
                  DataController.Summary.SummaryGroups = <>
                  FilterRow.InfoText = 'Digite para pesquisar'
                  FilterRow.Visible = True
                  FilterRow.ApplyChanges = fracDelayed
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
                  OptionsSelection.CheckBoxPosition = cbpIndicator
                  OptionsSelection.ShowCheckBoxesDynamically = True
                  OptionsView.NoDataToDisplayInfoText = 'N'#227'o existem dados a serem exibidos.'
                  OptionsView.Footer = True
                  OptionsView.GroupByBox = False
                  OptionsView.GroupFooters = gfAlwaysVisible
                  OptionsView.GroupRowStyle = grsOffice11
                  OptionsView.Indicator = True
                  Preview.Visible = True
                  Styles.Content = cxstylCor1
                  Styles.ContentEven = cxstylCor2
                  object cxGridDBTableView1IMENDES_ID: TcxGridDBColumn
                    DataBinding.FieldName = 'IMENDES_ID'
                    Width = 108
                  end
                  object cxGridDBTableView1IMENDES_DESCRICAO: TcxGridDBColumn
                    DataBinding.FieldName = 'IMENDES_DESCRICAO'
                    Width = 748
                  end
                  object cxGridDBTableView1IMENDES_BARRAS: TcxGridDBColumn
                    Caption = 'C'#243'digo de Barras'
                    DataBinding.FieldName = 'IMENDES_BARRAS'
                    Width = 138
                  end
                end
                object cxGridLevel1: TcxGridLevel
                  GridView = cxGridDBTableView1
                end
              end
              object Panel1: TPanel
                Left = 0
                Top = 0
                Width = 1371
                Height = 49
                Align = alTop
                ParentBackground = False
                TabOrder = 1
                ExplicitTop = -3
                DesignSize = (
                  1371
                  49)
                object lbl1: TLabel
                  Left = 127
                  Top = 5
                  Width = 281
                  Height = 13
                  Caption = 'Digite a descri'#231#227'o do produto a ser pesquisada no iMendes'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label2: TLabel
                  Left = 10
                  Top = 5
                  Width = 20
                  Height = 13
                  Caption = 'Tipo'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object btnBuscarProduto: TcxButton
                  Left = 1245
                  Top = 1
                  Width = 125
                  Height = 47
                  Align = alRight
                  Caption = 'Consultar [F4]'
                  LookAndFeel.NativeStyle = True
                  LookAndFeel.SkinName = ''
                  OptionsImage.ImageIndex = 38
                  OptionsImage.Images = DMBase.ilOpcoes
                  OptionsImage.Layout = blGlyphTop
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 0
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  OnClick = btnBuscarProdutoClick
                end
                object edtPesquisa: TcxTextEdit
                  Left = 127
                  Top = 21
                  Anchors = [akLeft, akTop, akRight]
                  Properties.CharCase = ecUpperCase
                  Properties.LookupItemsSorted = True
                  TabOrder = 1
                  Width = 1064
                end
                object cbbTipo: TJvComboBox
                  Left = 10
                  Top = 21
                  Width = 111
                  Height = 21
                  Style = csOwnerDrawFixed
                  ItemHeight = 15
                  TabOrder = 2
                  Text = 'CONTEM'
                  Items.Strings = (
                    'CONTEM'
                    'INICIA COM'
                    'TERMINA COM'
                    'IGUAL A')
                  ItemIndex = 0
                end
              end
            end
            object tsLogEnivo: TTabSheet
              Caption = 'Log'
              ImageIndex = 4
              object GroupBox1: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 3
                Width = 1365
                Height = 257
                Align = alTop
                Caption = '| JSON de Envio |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentBackground = False
                ParentFont = False
                TabOrder = 0
                object Memo4: TMemo
                  AlignWithMargins = True
                  Left = 5
                  Top = 18
                  Width = 1355
                  Height = 234
                  Cursor = crHandPoint
                  Align = alClient
                  Lines.Strings = (
                    '')
                  ScrollBars = ssVertical
                  TabOrder = 0
                end
                object Memo1: TMemo
                  AlignWithMargins = True
                  Left = 5
                  Top = 18
                  Width = 1355
                  Height = 234
                  Cursor = crHandPoint
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Lines.Strings = (
                    '')
                  ParentFont = False
                  ScrollBars = ssVertical
                  TabOrder = 1
                end
              end
              object GroupBox2: TGroupBox
                AlignWithMargins = True
                Left = 3
                Top = 266
                Width = 1365
                Height = 318
                Align = alClient
                Caption = '| JSON de Retorno |'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
                object Memo5: TMemo
                  AlignWithMargins = True
                  Left = 5
                  Top = 18
                  Width = 1355
                  Height = 295
                  Cursor = crHandPoint
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Lines.Strings = (
                    '')
                  ParentFont = False
                  ScrollBars = ssVertical
                  TabOrder = 0
                end
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 312
    Top = 128
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 272
    Top = 224
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 256
    Top = 280
    PixelsPerInch = 96
  end
end
