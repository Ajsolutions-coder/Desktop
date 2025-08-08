object FrmPesquisarProdutos: TFrmPesquisarProdutos
  Left = 0
  Top = 0
  Caption = 'Pesquisa de Produtos'
  ClientHeight = 554
  ClientWidth = 1134
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 13
  object pnlControles: TPanel
    Left = 0
    Top = 494
    Width = 1134
    Height = 60
    Align = alBottom
    TabOrder = 0
    ExplicitTop = 493
    ExplicitWidth = 1130
    object btnConfirmar: TcxButton
      Left = 931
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
      ExplicitLeft = 927
    end
    object btnCancelar: TcxButton
      Left = 1032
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
      ExplicitLeft = 1028
    end
  end
  object pnlResultado: TPanel
    Left = 0
    Top = 0
    Width = 1134
    Height = 494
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
    TabOrder = 1
    ExplicitWidth = 1130
    ExplicitHeight = 493
    object grpResultado: TGroupBox
      Left = 5
      Top = 79
      Width = 1124
      Height = 410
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
      ExplicitWidth = 1120
      ExplicitHeight = 409
      object cxgrdPesquisa: TcxGrid
        Left = 5
        Top = 21
        Width = 1114
        Height = 384
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 1110
        ExplicitHeight = 383
        object cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView
          PopupMenu = pmOpcoes
          Navigator.Buttons.CustomButtons = <>
          FilterBox.Visible = fvNever
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataModeController.SmartRefresh = True
          DataController.DataSource = DMProduto.dsPESQUISA_PRODUTO_ESTOQUE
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
          OnColumnHeaderClick = cxgrdbtblvwGridDBPesquisaColumnHeaderClick
          object cxgrdbtblvwGridDBPesquisaPRD_STATUS: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_STATUS'
            PropertiesClassName = 'TcxImageComboBoxProperties'
            Properties.Images = DMBase.ilCirculosStatus
            Properties.Items = <
              item
                Description = 'ATIVO'
                ImageIndex = 0
                Value = 'A'
              end
              item
                Description = 'PROMO'#199#195'O'
                ImageIndex = 1
                Value = 'P'
              end
              item
                Description = 'LIGA'#199#195'O'
                ImageIndex = 3
                Value = 'L'
              end
              item
                Description = 'INATIVO'
                ImageIndex = 2
                Value = 'I'
              end>
            Properties.ShowDescriptions = False
            Width = 39
          end
          object cxgrdbtblvwGridDBPesquisaPRD_ID: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_ID'
            Width = 71
          end
          object cxgrdbtblvwGridDBPesquisaPRD_COD_BARRAS: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_COD_BARRAS'
            Width = 100
          end
          object cxgrdbtblvwGridDBPesquisaPRD_REFERENCIA: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_REFERENCIA'
            Visible = False
            Width = 88
          end
          object cxgrdbtblvwGridDBPesquisaPRD_DESCRICAO: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_DESCRICAO'
            Width = 328
          end
          object cxgrdbtblvwGridDBPesquisaPRD_TIPO_PRODUTO: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_TIPO_PRODUTO'
            PropertiesClassName = 'TcxImageComboBoxProperties'
            Properties.Items = <
              item
                Description = 'NORMAL'
                ImageIndex = 0
                Value = 'N'
              end
              item
                Description = 'VE'#205'CULO'
                Value = 'V'
              end
              item
                Description = 'SERVI'#199'O'
                Value = 'S'
              end
              item
                Description = 'GRADE'
                Value = 'G'
              end
              item
                Description = 'BALAN'#199'A'
                Value = 'B'
              end
              item
                Description = 'MAT'#201'RIA PRIMA'
                Value = 'M'
              end
              item
                Description = 'USO E CONSUMO'
                Value = 'U'
              end
              item
                Description = 'PRODUTO ACABADO'
                Value = 'P'
              end>
            Width = 89
          end
          object gridItensDBTableView1PRD_NCM: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_NCM'
            Width = 55
          end
          object cxgrdbtblvwGridDBPesquisaPRD_UN_VENDA: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_UN_VENDA'
            Width = 28
          end
          object cxgrdbtblvwGridDBPesquisaPRD_LUCRO: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_LUCRO'
            OnCustomDrawCell = cxgrdbtblvwGridDBPesquisaPRD_LUCROCustomDrawCell
            Width = 66
          end
          object cxgrdbtblvwGridDBPesquisaPRD_PRECO_VENDA: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_PRECO_VENDA'
            Styles.Content = cxstylCor3
            Width = 83
          end
          object cxgrdbtblvwGridDBPesquisaPRD_ESTOQUE_NF: TcxGridDBColumn
            Caption = 'Est. Loja'
            DataBinding.FieldName = 'PRD_ESTOQUE_NF'
            Width = 88
          end
          object cxgrdbtblvwGridDBPesquisaPRD_ESTOQUE: TcxGridDBColumn
            Caption = 'Est. Dep'#243'sito'
            DataBinding.FieldName = 'PRD_ESTOQUE'
            Width = 88
          end
          object cxgrdbtblvwGridDBPesquisaPRD_UN_COMPRA: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_UN_COMPRA'
            Width = 75
          end
          object cxgrdbtblvwGridDBPesquisaPRD_PRECO_CUSTO: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_PRECO_CUSTO'
            Width = 83
          end
          object cxgrdbtblvwGridDBPesquisaPGRU_DESCRICAO: TcxGridDBColumn
            DataBinding.FieldName = 'PGRU_DESCRICAO'
            Width = 115
          end
          object cxgrdbtblvwGridDBPesquisaPMAR_DESCRICAO: TcxGridDBColumn
            DataBinding.FieldName = 'PMAR_DESCRICAO'
            Width = 137
          end
          object cxgrdbtblvwGridDBPesquisaPRD_ESTOQUE_MINIMO: TcxGridDBColumn
            Caption = 'Est. M'#237'nimo'
            DataBinding.FieldName = 'PRD_ESTOQUE_MINIMO'
            Width = 20
          end
        end
        object cxgrdlvlGridLevelPesquisa: TcxGridLevel
          GridView = cxgrdbtblvwGridDBPesquisa
        end
      end
    end
    object grpFiltro: TGroupBox
      Left = 5
      Top = 5
      Width = 1124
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
      ExplicitWidth = 1120
      DesignSize = (
        1124
        74)
      object lbllb2: TLabel
        Left = 12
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
      object edtFiltro: TcxTextEdit
        Left = 12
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
        ExplicitWidth = 1095
        Width = 1099
      end
    end
  end
  object ACBrEnterTab: TACBrEnterTab
    EnterAsTab = True
    Left = 80
    Top = 200
  end
  object cxstylrpstryCores: TcxStyleRepository
    Left = 80
    Top = 265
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
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = 12713860
    end
  end
  object tmrPesquisa: TTimer
    Enabled = False
    OnTimer = tmrPesquisaTimer
    Left = 528
    Top = 208
  end
  object pmOpcoes: TPopupMenu
    Images = DMBase.ilOpcoes
    Left = 688
    Top = 240
    object SalvarGrade1: TMenuItem
      Caption = 'Salvar Grade'
      ImageIndex = 9
      OnClick = SalvarGrade1Click
    end
    object RestaurarGradeDefault1: TMenuItem
      Caption = 'Resetar Grade'
      ImageIndex = 10
      OnClick = RestaurarGradeDefault1Click
    end
  end
end
