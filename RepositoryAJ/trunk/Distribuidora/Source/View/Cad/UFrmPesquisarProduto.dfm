object FrmPesquisarProdutos: TFrmPesquisarProdutos
  Left = 0
  Top = 0
  Caption = 'Pesquisa de Produtos'
  ClientHeight = 553
  ClientWidth = 1130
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
    Top = 493
    Width = 1130
    Height = 60
    Align = alBottom
    TabOrder = 0
    object btnConfirmar: TcxButton
      Left = 1028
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
    end
    object btnCancelar: TcxButton
      Left = 927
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
    end
  end
  object pnlResultado: TPanel
    Left = 0
    Top = 0
    Width = 1130
    Height = 493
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
    object grpResultado: TGroupBox
      Left = 5
      Top = 79
      Width = 1120
      Height = 409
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
        Width = 1110
        Height = 383
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView
          PopupMenu = pmOpcoes
          Navigator.Buttons.CustomButtons = <>
          FilterBox.Visible = fvNever
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataModeController.SmartRefresh = True
          DataController.DataSource = DMProduto.dsPESQUISA_PRODUTO
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Kind = skCount
              Column = cxgrdbtblvwGridDBPesquisaPRD_ID
            end>
          DataController.Summary.SummaryGroups = <>
          FilterRow.InfoText = 'Digite aqui para pesquisar'
          FilterRow.ApplyChanges = fracDelayed
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          Styles.Content = cxstylCor1
          Styles.ContentEven = cxstylCor2
          OnColumnHeaderClick = cxgrdbtblvwGridDBPesquisaColumnHeaderClick
          object cxgrdbtblvwGridDBPesquisaPRD_STATUS: TcxGridDBColumn
            Caption = 'Status'
            DataBinding.FieldName = 'PRD_STATUS'
            PropertiesClassName = 'TcxImageComboBoxProperties'
            Properties.Images = DMBase.ilImagens
            Properties.Items = <
              item
                Description = 'ATIVO'
                ImageIndex = 30
                Value = 'A'
              end
              item
                Description = 'PROMO'#199#195'O'
                ImageIndex = 37
                Value = 'P'
              end
              item
                Description = 'LIGA'#199#195'O'
                ImageIndex = 24
                Value = 'L'
              end
              item
                Description = 'INATIVO'
                ImageIndex = 31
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
            PropertiesClassName = 'TcxTextEditProperties'
            Width = 89
          end
          object cxgrdbtblvwGridDBPesquisaPRD_UN_VENDA: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_UN_VENDA'
            Width = 28
          end
          object cxgrdbtblvwGridDBPesquisaPRD_PRECO_VENDA: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_PRECO_VENDA'
            Styles.Content = cxstylCor3
            Width = 83
          end
          object cxgrdbtblvwGridDBPesquisaPRD_ESTOQUE_NF: TcxGridDBColumn
            Caption = 'Est. Loja'
            DataBinding.FieldName = 'ESTOQUE_PRODUTO'
            Width = 88
          end
          object cxgrdbtblvwGridDBPesquisaPRD_ESTOQUE: TcxGridDBColumn
            Caption = 'Est. Dep'#243'sito'
            DataBinding.FieldName = 'ESTOQUE_DEPOSITO'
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
            Caption = 'Est. M'#237'nimo'
            DataBinding.FieldName = 'PRD_ESTOQUE_MINIMO'
            DataBinding.IsNullValueType = True
            Width = 60
          end
          object cxgrdbtblvwGridDBPesquisaPRD_LUCRO: TcxGridDBColumn
            DataBinding.FieldName = 'PRD_LUCRO'
            Width = 60
          end
          object cxgrdbtblvwGridDBPesquisaPRD_PRECO_CUSTO: TcxGridDBColumn
            Caption = 'Pre'#231'o Custo'
            DataBinding.FieldName = 'PRD_PRECO_CUSTO'
            Width = 83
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
      Width = 1120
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
        1120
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
        TabOrder = 1
        OnExit = edtFiltroExit
        Width = 1057
      end
      object btnConfigura: TcxButton
        AlignWithMargins = True
        Left = 1075
        Top = 25
        Width = 40
        Height = 40
        Margins.Top = 10
        Margins.Bottom = 7
        Align = alRight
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
        TabOrder = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnConfiguraClick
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
