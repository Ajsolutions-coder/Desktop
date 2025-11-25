object FrmPesquisarProdutos: TFrmPesquisarProdutos
  Left = 0
  Top = 0
  Caption = 'Pesquisa de Produtos'
  ClientHeight = 505
  ClientWidth = 1114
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
    Top = 467
    Width = 1114
    Height = 38
    Align = alBottom
    TabOrder = 0
    ExplicitTop = 466
    ExplicitWidth = 1110
    DesignSize = (
      1114
      38)
    object btnConfirmar: TBitBtn
      Left = 974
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
      ExplicitLeft = 970
    end
    object btnCancelar: TBitBtn
      Left = 851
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
      ExplicitLeft = 847
    end
  end
  object pnlResultado: TPanel
    Left = 0
    Top = 0
    Width = 1114
    Height = 467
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
    ExplicitWidth = 1110
    ExplicitHeight = 466
    object grpResultado: TGroupBox
      Left = 5
      Top = 79
      Width = 1104
      Height = 383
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
      ExplicitWidth = 1100
      ExplicitHeight = 382
      object cxgrdPesquisa: TcxGrid
        Left = 5
        Top = 21
        Width = 1094
        Height = 357
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 1090
        ExplicitHeight = 356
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
          Styles.Selection = cxstylCorSel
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
            Width = 116
          end
          object cxgrdbtblvwGridDBPesquisaPRD_REFERENCIA: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_REFERENCIA'
            Width = 88
          end
          object cxgrdbtblvwGridDBPesquisaPRD_DESCRICAO: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_DESCRICAO'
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
                Description = 'VOLUME'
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
            Width = 103
          end
          object cxgrdbtblvwGridDBPesquisaPRD_UN_VENDA: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_UN_VENDA'
            Width = 36
          end
          object cxgrdbtblvwGridDBPesquisaPRD_LUCRO: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_LUCRO'
            OnCustomDrawCell = cxgrdbtblvwGridDBPesquisaPRD_LUCROCustomDrawCell
            Width = 66
          end
          object cxgrdbtblvwGridDBPesquisaPRD_PRECO_VENDA: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_PRECO_VENDA'
            Styles.Content = cxstylCor3
            Width = 88
          end
          object cxgrdbtblvwGridDBPesquisaPRD_ESTOQUE: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_ESTOQUE'
            Width = 102
          end
          object cxgrdbtblvwGridDBPesquisaPRD_ESTOQUE_NF: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_ESTOQUE_NF'
            Width = 100
          end
          object cxgrdbtblvwGridDBPesquisaPRD_UN_COMPRA: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_UN_COMPRA'
            Width = 80
          end
          object cxgrdbtblvwGridDBPesquisaPRD_PRECO_CUSTO: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_PRECO_CUSTO'
            Width = 88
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
            DataBinding.FieldName = 'PRD_ESTOQUE_MINIMO'
            Width = 95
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
      Width = 1104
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
      ExplicitWidth = 1100
      DesignSize = (
        1104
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
        ExplicitWidth = 999
        Width = 1003
      end
      object chkTodaParte: TcxCheckBox
        Left = 1021
        Top = 38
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
        Style.IsFontAssigned = True
        StyleFocused.BorderColor = clWindowFrame
        StyleFocused.Color = clBtnFace
        StyleFocused.TextStyle = []
        StyleHot.TextStyle = []
        TabOrder = 1
        ExplicitLeft = 1017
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
    object cxstylCorSel: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 11468799
      TextColor = clBlack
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
