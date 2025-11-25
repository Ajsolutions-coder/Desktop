inherited FrmCadProdutoLocacao: TFrmCadProdutoLocacao
  Caption = 'Produtos'
  ClientHeight = 559
  ClientWidth = 1076
  OnDestroy = FormDestroy
  ExplicitWidth = 1088
  ExplicitHeight = 597
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1076
    Height = 518
    ExplicitWidth = 1072
    ExplicitHeight = 517
    inherited pnlControles: TPanel
      Top = 453
      Width = 1066
      ExplicitTop = 452
      ExplicitWidth = 1062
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
      inherited btnOpcoes: TcxButton
        Width = 101
        ExplicitWidth = 101
      end
      inherited btnSair: TcxButton
        Left = 712
        LookAndFeel.SkinName = ''
        ExplicitLeft = 712
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1066
      ExplicitWidth = 1062
      DesignSize = (
        1066
        46)
      inherited cbbFiltro: TcxComboBox
        Top = 69
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO'
          'C'#211'DIGO DE BARRAS'
          'REFER'#202'NCIA')
        TabOrder = 0
        Text = 'DESCRI'#199#195'O'
        ExplicitTop = 69
        ExplicitWidth = 119
        Width = 123
      end
      inherited edtFiltro: TcxTextEdit
        Top = 22
        TabOrder = 1
        ExplicitTop = 22
        ExplicitWidth = 591
        Width = 591
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1038
        TabOrder = 2
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        TabOrder = 5
        ExplicitWidth = 365
        Width = 369
      end
      inherited btnConfigura: TcxButton
        Left = 1023
        LookAndFeel.SkinName = ''
        TabOrder = 3
        ExplicitLeft = 1019
      end
      inherited btnFiltrar: TcxButton
        Left = 983
        LookAndFeel.SkinName = ''
        TabOrder = 4
        OnClick = btnFiltrarClick
        ExplicitLeft = 979
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1066
      Height = 375
      ExplicitWidth = 1062
      ExplicitHeight = 374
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
        object cxgrdCadastroDBTableView1PRD_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_ID'
          Options.Editing = False
          Width = 71
        end
        object cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_DESCRICAO'
          Options.Editing = False
          Width = 376
        end
        object cxgrdCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn
          Caption = 'Pre'#231'o da Loca'#231#227'o'
          DataBinding.FieldName = 'PRD_PRECO_VENDA'
          Options.Editing = False
          Styles.Content = cxstylCor3
          Width = 90
        end
        object cxgrdCadastroDBTableView1PRD_GRUPO: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_GRUPO'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PGRU_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PGRU_DESCRICAO'
          Options.Editing = False
          Width = 134
        end
        object cxgrdCadastroDBTableView1PRD_MARCA: TcxGridDBColumn
          DataBinding.FieldName = 'PRD_MARCA'
          Options.Editing = False
        end
        object cxgrdCadastroDBTableView1PMAR_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PMAR_DESCRICAO'
          Options.Editing = False
          Width = 153
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 426
      Width = 1066
      ExplicitTop = 425
      ExplicitWidth = 1062
      inherited acttb1: TActionToolBar
        Width = 1064
        ActionManager = actmgrLegenda
        ExplicitWidth = 1060
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1076
    Caption = 'Cadastro de Produtos'
    ExplicitWidth = 1072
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
  inherited fdqryTB_FILTROS: TFDQuery
    Left = 624
    Top = 240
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
