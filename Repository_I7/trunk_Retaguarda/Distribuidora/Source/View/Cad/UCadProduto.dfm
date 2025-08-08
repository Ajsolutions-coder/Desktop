inherited FrmCadProduto: TFrmCadProduto
  Caption = 'Produtos'
  ClientHeight = 561
  ClientWidth = 1084
  OnDestroy = FormDestroy
  ExplicitWidth = 1096
  ExplicitHeight = 599
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1084
    Height = 520
    ExplicitWidth = 1080
    ExplicitHeight = 519
    inherited pnlControles: TPanel
      Top = 455
      Width = 1074
      ExplicitTop = 454
      ExplicitWidth = 1070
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
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1074
      ExplicitWidth = 1070
      DesignSize = (
        1074
        46)
      inherited cbbFiltro: TcxComboBox
        Top = 69
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO'
          'C'#211'DIGO DE BARRAS'
          'REFER'#202'NCIA')
        Text = 'DESCRI'#199#195'O'
        ExplicitTop = 69
        ExplicitWidth = 127
        Width = 131
      end
      inherited edtFiltro: TcxTextEdit
        Left = 14
        Top = 22
        ExplicitLeft = 14
        ExplicitTop = 22
        ExplicitWidth = 591
        Width = 591
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 785
        Top = 94
        Properties.OnChange = chkTodaPartePropertiesChange
        ExplicitLeft = 781
        ExplicitTop = 94
        ExplicitWidth = 75
      end
      object chkMostrarInativos: TcxCheckBox [6]
        Left = 611
        Top = 22
        Caption = 'Listar Inativos'
        ParentFont = False
        Properties.Alignment = taLeftJustify
        Properties.FullFocusRect = True
        Properties.OnChange = chkMostrarInativosPropertiesChange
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
        TabOrder = 0
      end
      object chkTabelaPreco: TcxCheckBox [7]
        Left = 707
        Top = 22
        Anchors = [akLeft, akRight]
        Caption = 'Tabela Pre'#231'o'
        ParentFont = False
        Properties.Alignment = taLeftJustify
        Properties.FullFocusRect = True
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
        TabOrder = 7
        Visible = False
        ExplicitWidth = 117
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        TabOrder = 6
        Width = 371
      end
      inherited btnConfigura: TcxButton
        Left = 1031
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1027
      end
      inherited btnFiltrar: TcxButton
        Left = 991
        LookAndFeel.SkinName = ''
        OnClick = btnFiltrarClick
        ExplicitLeft = 987
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Top = 102
      Width = 1074
      Height = 326
      ExplicitLeft = 37
      ExplicitTop = 108
      ExplicitWidth = 1074
      ExplicitHeight = 326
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
          Width = 40
        end
        object cxgrdCadastroDBTableView1PRD_ID: TcxGridDBColumn
          Caption = 'ID'
          DataBinding.FieldName = 'PRD_ID'
          Options.Editing = False
          Width = 71
        end
        object cxgrdbclmnCadastroDBTableView1PRD_CODIGO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_CODIGO'
          Width = 110
        end
        object cxgrdbclmnCadastroDBTableView1PRD_PRODUTO_REPRESENTADA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PRODUTO_REPRESENTADA'
          Width = 104
        end
        object cxgrdbclmnCadastroDBTableView1REP_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'REP_RSOCIAL_NOME'
          Width = 278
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
          Visible = False
          Options.Editing = False
          Width = 98
        end
        object cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_DESCRICAO'
          Options.Editing = False
          Width = 376
        end
        object cxgrdCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_PRECO_VENDA'
          Options.Editing = False
          Styles.Content = cxstylCor3
          Width = 70
        end
        object cxgrdCadastroDBTableView1PRD_UN_VENDA: TcxGridDBColumn
          Caption = 'Unid.'
          DataBinding.FieldName = 'PRD_UN_VENDA'
          Options.Editing = False
          Width = 31
        end
        object cxgrdCadastroDBTableView1PRD_GRUPO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_GRUPO'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PGRU_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PGRU_DESCRICAO'
          Options.Editing = False
          Width = 135
        end
        object cxgrdbclmnCadastroDBTableView1PRD_MARCA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_MARCA'
          Visible = False
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PMAR_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PMAR_DESCRICAO'
          Options.Editing = False
          Width = 135
        end
        object cxgrdCadastroDBTableView1PRD_SUBGRUPO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_SUBGRUPO'
          Visible = False
          Options.Editing = False
          Width = 64
        end
        object cxgrdCadastroDBTableView1UN_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PSGR_DESCRICAO'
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
        object cxgrdCadastroDBTableView1PRD_ESTOQUE_MINIMO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_ESTOQUE_MINIMO'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PRD_ESTOQUE: TcxGridDBColumn
          Caption = 'Est. Dep'#243'sito'
          DataBinding.FieldName = 'PRD_ESTOQUE'
          Visible = False
          Width = 85
        end
        object cxgrdCadastroDBTableView1PRD_ESTOQUE_NF: TcxGridDBColumn
          Caption = 'Est. Loja'
          DataBinding.FieldName = 'PRD_ESTOQUE_NF'
          Visible = False
          Width = 85
        end
        object gridItensDBTableView1PRD_CAIXA_MASTER: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_CAIXA_MASTER'
          Width = 65
        end
        object cxgrdbclmnCadastroDBTableView1PRD_COMISSAO_FATURAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_COMISSAO_FATURAMENTO'
          Width = 87
        end
        object cxgrdbclmnCadastroDBTableView1PRD_COMISSAO_RECBTO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_COMISSAO_RECBTO'
          Width = 87
        end
        object cxgrdbclmnCadastroDBTableView1PRDT_IPI_ALIQ: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_IPI_ALIQ'
        end
        object cxgrdbclmnCadastroDBTableView1PRDT_ICMS_ST_ALIQ: TcxGridDBColumn
          DataBinding.FieldName = 'PRDT_ICMS_ST_ALIQ'
          Width = 83
        end
      end
    end
    object pnlTabela: TPanel [3]
      Left = 5
      Top = 51
      Width = 1074
      Height = 51
      Align = alTop
      BevelInner = bvRaised
      BevelOuter = bvLowered
      TabOrder = 3
      Visible = False
      ExplicitWidth = 1070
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
      Top = 428
      Width = 1074
      TabOrder = 4
      ExplicitTop = 427
      ExplicitWidth = 1070
      inherited acttb1: TActionToolBar
        Width = 1072
        ActionManager = actmgrLegenda
        ExplicitWidth = 1068
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1084
    Caption = 'Cadastro de Produtos'
    ExplicitWidth = 1080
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
      ImageIndex = 8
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
    object AjustarEstoque1: TMenuItem [4]
      Caption = 'Ajustar Estoque'
      ImageIndex = 8
      OnClick = AjustarEstoque1Click
    end
    object AtualizarGrupoRepasseICMS1: TMenuItem [5]
      Caption = 'Atualizar Grupo Repasse ICMS'
      OnClick = AtualizarGrupoRepasseICMS1Click
    end
    object N1: TMenuItem [6]
      Caption = '-'
    end
    object ExportaProdutosSite1: TMenuItem
      Caption = 'Exporta Produtos Site'
      OnClick = ExportaProdutosSite1Click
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
  inherited tmrPesquisa: TTimer
    OnTimer = nil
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
