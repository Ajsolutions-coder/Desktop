inherited FrmCadProduto: TFrmCadProduto
  Caption = 'Produtos'
  ClientHeight = 650
  ClientWidth = 1305
  ExplicitTop = 1
  ExplicitWidth = 1321
  ExplicitHeight = 689
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1305
    Height = 609
    ExplicitWidth = 1305
    ExplicitHeight = 609
    inherited pnlControles: TPanel
      Top = 544
      Width = 1295
      ExplicitTop = 544
      ExplicitWidth = 1295
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        Left = 510
        LookAndFeel.SkinName = ''
        ExplicitLeft = 580
        ExplicitTop = -6
      end
      inherited btnCancelar: TcxButton
        Left = 611
        LookAndFeel.SkinName = ''
        ExplicitLeft = 577
        ExplicitTop = 6
      end
      inherited btnImprimir: TcxButton
        Left = 409
        LookAndFeel.SkinName = ''
        ExplicitLeft = 452
        ExplicitTop = -18
      end
      inherited btnOpcoes: TcxButton
        Left = 712
        Width = 101
        ExplicitWidth = 101
      end
      inherited btnSair: TcxButton
        Left = 813
        LookAndFeel.SkinName = ''
        ExplicitLeft = 712
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
      object btnEstoque: TcxButton
        Left = 308
        Top = 2
        Width = 101
        Height = 53
        Align = alLeft
        Caption = 'Invent'#225'rio [F7]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 119
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 9
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnEstoqueClick
        ExplicitLeft = 510
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1295
      ExplicitWidth = 1295
      DesignSize = (
        1295
        46)
      inherited lb2: TLabel
        Left = 245
        Top = 3
        ExplicitLeft = 245
        ExplicitTop = 3
      end
      object Label4: TLabel [1]
        Left = 5
        Top = 3
        Width = 39
        Height = 13
        Caption = 'Inativos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel [2]
        Left = 63
        Top = 3
        Width = 81
        Height = 13
        Caption = 'Escolha o Campo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel [3]
        Left = 169
        Top = 3
        Width = 34
        Height = 13
        Caption = 'Padr'#227'o'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      inherited cbbFiltro: TcxComboBox
        TabOrder = 4
        ExplicitWidth = 304
        Width = 304
      end
      inherited edtFiltro: TcxTextEdit
        Left = 245
        TabOrder = 0
        ExplicitLeft = 245
        ExplicitWidth = 591
        Width = 591
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1263
        TabOrder = 5
        ExplicitLeft = 1263
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        TabOrder = 8
        ExplicitWidth = 590
        Width = 590
      end
      inherited btnConfigura: TcxButton
        Left = 1252
        LookAndFeel.SkinName = ''
        TabOrder = 6
        ExplicitLeft = 1252
      end
      object chkTabelaPreco: TcxCheckBox [9]
        Left = 715
        Top = 41
        TabStop = False
        Anchors = [akLeft, akRight]
        Caption = 'Tabela Pre'#231'o'
        ParentBackground = False
        ParentFont = False
        Properties.Alignment = taLeftJustify
        Properties.FullFocusRect = True
        Properties.OnChange = chkTabelaPrecoPropertiesChange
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
        TabOrder = 9
        Visible = False
      end
      inherited btnFiltrar: TcxButton
        Left = 1212
        LookAndFeel.SkinName = ''
        TabOrder = 7
        OnClick = btnFiltrarClick
        ExplicitLeft = 1212
      end
      object cbbInativo: TcxComboBox
        Left = 5
        Top = 17
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'NAO'
          'SIM')
        Properties.OnChange = cbbInativoPropertiesChange
        TabOrder = 1
        Text = 'NAO'
        Width = 52
      end
      object cbbCampos: TcxComboBox
        Left = 63
        Top = 17
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'TODOS'
          'CODIGO'
          'DESCRICAO'
          'BALANCA'
          'GRUPO'
          'MARCA')
        Properties.OnChange = cbbCamposPropertiesChange
        TabOrder = 2
        Text = 'TODOS'
        Width = 100
      end
      object cbbTipo: TcxComboBox
        Left = 169
        Top = 17
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'CONTEM'
          'COMECA')
        TabOrder = 3
        Text = 'CONTEM'
        Width = 70
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Top = 102
      Width = 1295
      Height = 391
      ExplicitTop = 102
      ExplicitWidth = 1295
      ExplicitHeight = 391
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        FindPanel.DisplayMode = fpdmManual
        FindPanel.ShowClearButton = False
        FindPanel.ShowCloseButton = False
        FindPanel.ShowFindButton = False
        FindPanel.UseExtendedSyntax = True
        DataController.DataModeController.GridModeBufferCount = 50
        DataController.DataModeController.SmartRefresh = True
        DataController.DataSource = DMProduto.dsLISTA_PRODUTO
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'PRD_ID'
            Column = cxgrdCadastroDBTableView1PRD_STATUS
            Sorted = True
          end>
        FilterRow.ApplyChanges = fracDelayed
        OptionsSelection.MultiSelect = True
        OptionsSelection.CheckBoxVisibility = [cbvDataRow, cbvGroupRow, cbvColumnHeader]
        object cxgrdCadastroDBTableView1PRD_STATUS: TcxGridDBColumn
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
              Description = 'INATIVO'
              ImageIndex = 31
              Value = 'I'
            end
            item
              Description = 'LIGA'#199#195'O'
              ImageIndex = 24
              Value = 'L'
            end
            item
              Description = 'PROMO'#199#195'O'
              ImageIndex = 37
              Value = 'P'
            end>
          Properties.PopupAlignment = taCenter
          Properties.ShowDescriptions = False
          Options.Editing = False
          Width = 49
        end
        object cxgrdbclmnCadastroDBTableView1PRD_TIPO_PRODUTO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_TIPO_PRODUTO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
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
              Description = 'MAT'#201'RIA PRIMA'
              Value = 'M'
            end
            item
              Description = 'USO E CONSUMO'
              Value = 'U'
            end
            item
              Description = 'BALAN'#199'A'
              Value = 'B'
            end
            item
              Description = 'PRODUTO ACABADO'
              Value = 'P'
            end
            item
              Description = 'RESTAURANTE'
              Value = 'R'
            end>
          Properties.PopupAlignment = taCenter
          Options.Editing = False
          Width = 98
        end
        object cxgrdCadastroDBTableView1PRD_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_ID'
          Options.Editing = False
          Width = 71
        end
        object cxgrdCadastroDBTableView1PRD_COD_BARRAS: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_COD_BARRAS'
          Options.Editing = False
          Width = 104
        end
        object cxgrdCadastroDBTableView1PRD_REFERENCIA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_REFERENCIA'
          Width = 92
        end
        object cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_DESCRICAO'
          Options.Editing = False
          Width = 376
        end
        object cxgrdCadastroDBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PRECO_CUSTO'
          Options.Editing = False
          Styles.Content = cxstylCor3
          Width = 76
        end
        object cxgrdCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PRECO_VENDA'
          Options.Editing = False
          Styles.Content = cxstylCor3
          Width = 76
        end
        object cxgrdbclmnPRD_PRECO_VENDA_SHOPPING1: TcxGridDBColumn
          Caption = 'Pre'#231'o a Prazo'
          DataBinding.FieldName = 'PRD_PRECO_VENDA_SHOPPING'
          Width = 76
        end
        object cxgrdCadastroDBTableView1PRD_LUCRO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_LUCRO'
          OnCustomDrawCell = cxgrdCadastroDBTableView1PRD_LUCROCustomDrawCell
          Options.Editing = False
          Width = 85
        end
        object cxgrdCadastroDBTableView1PRD_LIMITE_DESCONTO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_LIMITE_DESCONTO'
          Styles.Content = cxstylCor3
          Width = 97
        end
        object cxgrdCadastroDBTableView1PRD_NCM: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_NCM'
          Options.Editing = False
          Width = 64
        end
        object cxgrdCadastroDBTableView1PRDT_ICMS_CST: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_ICMS_CST'
          Options.Editing = False
          Width = 34
        end
        object cxgrdCadastroDBTableView1PRDT_ICMS_CSOSN: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_ICMS_CSOSN'
          Width = 40
        end
        object cxgrdbclmnCadastroDBTableView1PRDT_CEST: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_CEST'
          Options.Editing = False
          Width = 64
        end
        object cxgrdCadastroDBTableView1PRDT_ICMS_ALIQ: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_ICMS_ALIQ'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRDT_GRUPO_TRIB: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_GRUPO_TRIB'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PGRU_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PGRU_DESCRICAO'
          Options.Editing = False
          Width = 106
        end
        object cxgrdCadastroDBTableView1PMAR_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PMAR_DESCRICAO'
          Options.Editing = False
          Width = 117
        end
        object cxgrdCadastroDBTableView1PRD_GRUPO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_GRUPO'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRD_SUBGRUPO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_SUBGRUPO'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRD_MARCA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_MARCA'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRD_UN_COMPRA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_UN_COMPRA'
          Options.Editing = False
          Width = 60
        end
        object cxgrdCadastroDBTableView1PRD_UN_VENDA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_UN_VENDA'
          Options.Editing = False
          Width = 53
        end
        object cxgrdCadastroDBTableView1UN_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'UN_DESCRICAO'
          Width = 135
        end
        object cxgrdCadastroDBTableView1PRD_PESO_LIQUIDO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PESO_LIQUIDO'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRD_PESO_BRUTO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PESO_BRUTO'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRD_METRAGEM_CUBICA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_METRAGEM_CUBICA'
        end
        object cxgrdbclmnCadastroDBTableView1PRD_LIGACAO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_LIGACAO'
          Options.Editing = False
        end
        object cxgrdbclmnCadastroDBTableView1PLIG_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PLIG_DESCRICAO'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRDT_PIS_NAT: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_PIS_NAT'
          Width = 57
        end
        object cxgrdCadastroDBTableView1PRDT_PIS_CST_SAI: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_PIS_CST_SAI'
          Width = 85
        end
        object cxgrdCadastroDBTableView1PRDT_PIS_ALIQ_SAI: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_PIS_ALIQ_SAI'
          Width = 108
        end
        object cxgrdCadastroDBTableView1PRDT_PIS_CST_ENT: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_PIS_CST_ENT'
          Width = 90
        end
        object cxgrdCadastroDBTableView1PRDT_PIS_ALIQ_ENT: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_PIS_ALIQ_ENT'
          Width = 91
        end
        object cxgrdCadastroDBTableView1PRDT_CONFINS_NAT: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_CONFINS_NAT'
          Width = 67
        end
        object cxgrdCadastroDBTableView1PRDT_CONFINS_CST_SAI: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_CONFINS_CST_SAI'
          Width = 102
        end
        object cxgrdCadastroDBTableView1PRDT_CONFINS_ALIQ_SAI: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_CONFINS_ALIQ_SAI'
        end
        object cxgrdCadastroDBTableView1PRDT_CONFINS_CST_ENT: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_CONFINS_CST_ENT'
          Width = 102
        end
        object cxgrdCadastroDBTableView1PRDT_CONFINS_ALIQ_ENT: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_CONFINS_ALIQ_ENT'
        end
        object cxgrdCadastroDBTableView1PRDT_FCP_ST_ALIQ: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_FCP_ST_ALIQ'
          Width = 74
        end
        object cxgrdCadastroDBTableView1PRDT_FCP_ALIQ: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_FCP_ALIQ'
          Width = 73
        end
        object cxgrdCadastroDBTableView1PRD_BALANCA_CODIGO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_BALANCA_CODIGO'
          Width = 91
        end
        object cxgrdCadastroDBTableView1PRD_BALANCA_TECLA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_BALANCA_TECLA'
          Width = 80
        end
        object cxgrdCadastroDBTableView1PRD_BALANCA_TIPO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_BALANCA_TIPO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'PESO'
              ImageIndex = 0
              Value = '0'
            end
            item
              Description = 'UNIDADE'
              Value = '1'
            end
            item
              Description = 'EAN'
              Value = '2'
            end>
          Width = 81
        end
        object cxgrdCadastroDBTableView1PRDT_TIPO_PRODUTO: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_TIPO_PRODUTO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = '00 - MERCADORIA PARA REVENDA'
              ImageIndex = 0
              Value = '00'
            end
            item
              Description = '01 - MAT'#201'RIA-PRIMA'
              Value = '01'
            end
            item
              Description = '02 - EMBALAGEM'
              Value = '02'
            end
            item
              Description = '03 - PRODUTO EM PROCESSO'
              Value = '03'
            end
            item
              Description = '04 - PRODUTO ACABADO'
              Value = '04'
            end
            item
              Description = '05 - SUBPRODUTO'
              Value = '05'
            end
            item
              Description = '06 - PRODUTO INTERMEDI'#193'RIO'
              Value = '06'
            end
            item
              Description = '07 - MATERIAL DE USO E CONSUMO'
              Value = '07'
            end
            item
              Description = '08 - ATIVO IMOBILIZADO'
              Value = '08'
            end
            item
              Description = '09 - SERVI'#199'OS'
              Value = '09'
            end
            item
              Description = '10 - OUTROS INSUMOS'
              Value = '10'
            end
            item
              Description = '99 - OUTRAS'
              Value = '99'
            end>
          Width = 225
        end
        object cxgrdCadastroDBTableView1PRD_CONTROLA_ESTOQUE: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_CONTROLA_ESTOQUE'
          Width = 89
        end
        object gridItensDBTableView1PRD_PRECO_TABELA: TcxGridDBColumn
          Caption = 'Tabela R$'
          DataBinding.FieldName = 'PRD_PRECO_TABELA'
          Styles.Content = cxstylCor3
          Width = 70
        end
        object gridItensDBTableView1PRD_MARKUP_TABELA: TcxGridDBColumn
          Caption = 'Markup T(%)'
          DataBinding.FieldName = 'PRD_MARKUP_TABELA'
          OnCustomDrawCell = gridItensDBTableView1PRD_MARKUP_TABELACustomDrawCell
          Width = 70
        end
        object cxgrdCadastroDBTableView1PRD_ESTOQUE_MINIMO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_ESTOQUE_MINIMO'
          Options.Editing = False
          Width = 117
        end
        object cxgrdCadastroDBTableView1PRD_ESTOQUE: TcxGridDBColumn
          Caption = 'Estoque  Dep'#243'sito'
          DataBinding.FieldName = 'PRD_ESTOQUE'
          OnCustomDrawCell = cxgrdCadastroDBTableView1PRD_ESTOQUECustomDrawCell
          Width = 117
        end
        object cxgrdCadastroDBTableView1PRD_ESTOQUE_MINIMO_NF: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_ESTOQUE_MINIMO_NF'
          Width = 117
        end
        object cxgrdCadastroDBTableView1PRD_ESTOQUE_NF: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_ESTOQUE_NF'
          OnCustomDrawCell = cxgrdCadastroDBTableView1PRD_ESTOQUE_NFCustomDrawCell
          Width = 117
        end
        object cxgrdCadastroDBTableView1PRD_EXPORTAR: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_EXPORTAR'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 56
        end
        object cxgrdCadastroDBTableView1PRDT_ICMS_VALOR_RET: TcxGridDBColumn
          Caption = 'Vlr ICMS Substituto'
          DataBinding.FieldName = 'PRDT_ICMS_VALOR_RET'
          Width = 102
        end
        object cxgrdCadastroDBTableView1PRDT_ST_BC_RET: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_ST_BC_RET'
          Width = 102
        end
        object cxgrdCadastroDBTableView1PRDT_ST_VALOR_RET: TcxGridDBColumn
          Caption = 'Vlr ST Retido'
          DataBinding.FieldName = 'PRDT_ST_VALOR_RET'
          Width = 102
        end
        object cxgrdCadastroDBTableView1PRDT_FCP_ST_BC_RET: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_FCP_ST_BC_RET'
          Width = 102
        end
        object cxgrdCadastroDBTableView1PRDT_FCP_ST_ALIQ_RET: TcxGridDBColumn
          Caption = 'Al'#237'q. FCP ST Retido'
          DataBinding.FieldName = 'PRDT_FCP_ST_ALIQ_RET'
          Width = 102
        end
        object cxgrdCadastroDBTableView1PRDT_FCP_ST_VALOR_RET: TcxGridDBColumn
          Caption = 'Vlr FCP ST Retido'
          DataBinding.FieldName = 'PRDT_FCP_ST_VALOR_RET'
          Width = 102
        end
        object cxgrdCadastroDBTableView1NCM_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'NCM_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'INATIVO'
              ImageIndex = 2
              Value = 'I'
            end>
          Properties.ShowDescriptions = False
          Width = 62
        end
        object gridItensDBTableView1PRD_CAIXA_MASTER: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_CAIXA_MASTER'
          Width = 65
        end
        object cxgrdbclmnPRD_ESPECIAL: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_ESPECIAL'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'NAO'
              Value = 'N'
            end>
          Width = 56
        end
        object cxgrdbclmnPRD_PRECO_VENDA_ATACADO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PRECO_VENDA_ATACADO'
          Width = 76
        end
        object cxgrdbclmnPRD_PRECO_VENDA_VAREJO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PRECO_VENDA_VAREJO'
          Width = 70
        end
        object cxgrdbclmnPRD_PRECO_VENDA_SHOPPING: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PRECO_VENDA_SHOPPING'
          Width = 70
        end
        object cxgrdbclmnPRD_VALOR_PROM: TcxGridDBColumn
          Caption = 'Vlr Promo'#231#227'o'
          DataBinding.FieldName = 'PRD_VALOR_PROM'
          Width = 70
        end
        object cxgrdbclmnPRD_CUSTO1: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_CUSTO1'
          Width = 70
        end
        object cxgrdbclmnPRD_CUSTO2: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_CUSTO2'
          Width = 70
        end
        object cxgrdbclmnPRD_FORNECEDOR: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_FORNECEDOR'
        end
        object cxgrdbclmnFOR_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_RSOCIAL_NOME'
          Width = 329
        end
        object cxgrdbclmnCadastroDBTableView1PRD_CODIGO_IMENDES: TcxGridDBColumn
          Caption = 'C'#243'd. Zyon Sync'
          DataBinding.FieldName = 'PRD_CODIGO_IMENDES'
          Width = 90
        end
      end
    end
    object pnlTabela: TPanel [3]
      Left = 5
      Top = 51
      Width = 1295
      Height = 51
      Align = alTop
      BevelInner = bvRaised
      BevelOuter = bvLowered
      TabOrder = 3
      Visible = False
      object lblTabela: TLabel
        Left = 15
        Top = 6
        Width = 77
        Height = 13
        Caption = 'Tabela de Pre'#231'o'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label1: TLabel
        Left = 787
        Top = 6
        Width = 70
        Height = 13
        Caption = 'Tipo da Tabela'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 968
        Top = 6
        Width = 63
        Height = 13
        Caption = 'Porcentagem'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object edtCodigoTabela: TJvComboEdit
        Left = 15
        Top = 22
        Width = 59
        Height = 21
        Alignment = taCenter
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Glyph.Data = {
          36060000424D3606000000000000360000002800000020000000100000000100
          18000000000000060000120B0000120B00000000000000000000FF00FF314B62
          AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
          325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
          106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
          379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
          00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
          9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
          A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
          FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
          DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
          FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
          D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
          F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
          C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
          FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
          DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
          B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
          FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
          D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
          C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
          BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
          F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
          A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
          E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
          6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
          9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
        NumGlyphs = 2
        ParentFont = False
        TabOrder = 0
        Text = ''
        OnButtonClick = edtCodigoTabelaButtonClick
        OnExit = edtCodigoTabelaExit
      end
      object edtDescricaoTabelaPreco: TcxTextEdit
        Left = 82
        Top = 22
        Enabled = False
        ParentFont = False
        Properties.AutoSelect = False
        Properties.HideSelection = False
        StyleDisabled.Color = clWindow
        StyleDisabled.TextColor = clBackground
        TabOrder = 1
        Width = 699
      end
      object edtTipoTabela: TcxTextEdit
        Left = 787
        Top = 22
        Enabled = False
        ParentFont = False
        Properties.AutoSelect = False
        Properties.HideSelection = False
        Style.Color = clWindow
        StyleDisabled.Color = clWindow
        StyleDisabled.TextColor = clBackground
        TabOrder = 2
        Width = 175
      end
      object edtPorcentagem: TcxCalcEdit
        Left = 968
        Top = 22
        EditValue = '0'
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.UseLeftAlignmentOnEditing = False
        Style.BorderStyle = ebsOffice11
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.HotTrack = True
        Style.Shadow = False
        Style.ButtonTransparency = ebtNone
        StyleDisabled.TextColor = clBackground
        StyleHot.ButtonStyle = btsDefault
        TabOrder = 3
        Width = 96
      end
    end
    inherited pnlButoon: TPanel
      Top = 493
      Width = 1295
      TabOrder = 4
      ExplicitTop = 493
      ExplicitWidth = 1295
      inherited acttb1: TActionToolBar
        Width = 1293
        ActionManager = actmgrLegenda
        ExplicitWidth = 1293
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 520
      TabOrder = 5
      ExplicitTop = 520
      ExplicitWidth = 1295
      ExplicitHeight = 24
      Width = 1295
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1305
    Caption = 'Cadastro de Produtos'
    ExplicitWidth = 1305
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 384
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
    end
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 752
    Top = 280
  end
  inherited pmOpcoes: TPopupMenu
    object AlterarVarios: TMenuItem [0]
      Caption = 'Alterar V'#225'rios'
      ImageIndex = 53
      OnClick = AlterarVariosClick
    end
    object DuplicarProduto: TMenuItem [1]
      Caption = 'Duplicar Produto'
      ImageIndex = 7
      OnClick = DuplicarProdutoClick
    end
    object Gondola: TMenuItem [2]
      Caption = 'Enviar para G'#244'ndola'
      ImageIndex = 11
      OnClick = GondolaClick
    end
    object mniEnviartodososprodutosparaGndola1: TMenuItem [3]
      Caption = 'Enviar todos os produtos para G'#244'ndola'
      ImageIndex = 11
      OnClick = mniEnviartodososprodutosparaGndola1Click
    end
    object mntmRecalcularEstoque1: TMenuItem [4]
      Caption = 'Recalcular estoque'
      ImageIndex = 17
      OnClick = mntmRecalcularEstoque1Click
    end
    object AtualizarGrupoRepasseICMS1: TMenuItem [5]
      Caption = 'Atualizar Grupo Repasse ICMS'
      ImageIndex = 31
      OnClick = AtualizarGrupoRepasseICMS1Click
    end
    object N1: TMenuItem [6]
      Caption = '-'
    end
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42327.395063750000000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited fdqryTB_FILTROS: TFDQuery
    Left = 424
    Top = 256
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 896
    Top = 240
  end
  object actmgrLegenda: TActionManager
    ActionBars = <
      item
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = act
                Caption = '&Ativo'
                ImageIndex = 1
              end
              item
                Action = act3
                Caption = '&Inativo'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = act3
            Caption = '&Inativo'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = act
                Caption = '&Ativo'
                ImageIndex = 1
              end
              item
                Action = act3
                Caption = '&Inativo'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = act3
            Caption = '&Inativo'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = act3
            Caption = '&Inativo'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = actPromocao
            Caption = '&Promo'#231#227'o'
            ImageIndex = 4
          end
          item
            Action = act3
            Caption = '&Inativo'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = act3
            Caption = '&Inativo'
            ImageIndex = 31
          end
          item
            Action = actPromocao
            Caption = '&Promo'#231#227'o'
            ImageIndex = 37
          end
          item
            Action = actLigacao
            Caption = '&Liga'#231#227'o'
            ImageIndex = 24
          end>
      end
      item
        Items = <
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 32
          end
          item
            Action = act
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = act3
            Caption = '&Inativo'
            ImageIndex = 31
          end
          item
            Action = actPromocao
            Caption = '&Promo'#231#227'o'
            ImageIndex = 37
          end
          item
            Action = actLigacao
            Caption = '&Liga'#231#227'o'
            ImageIndex = 24
          end>
        ActionBar = acttb1
      end>
    Images = DMBase.ilImagens
    Left = 752
    Top = 352
    StyleName = 'Platform Default'
    object actTodos: TAction
      Category = 'Legenda'
      Caption = 'Todos'
      ImageIndex = 32
      OnExecute = actTodosExecute
    end
    object act: TAction
      Category = 'Legenda'
      Caption = 'Ativo'
      ImageIndex = 30
      OnExecute = actExecute
    end
    object act3: TAction
      Category = 'Legenda'
      Caption = 'Inativo'
      ImageIndex = 31
      OnExecute = act3Execute
    end
    object actPromocao: TAction
      Category = 'Legenda'
      Caption = 'Promo'#231#227'o'
      ImageIndex = 37
      OnExecute = actPromocaoExecute
    end
    object actLigacao: TAction
      Category = 'Legenda'
      Caption = 'Liga'#231#227'o'
      ImageIndex = 24
      OnExecute = actLigacaoExecute
    end
  end
end
