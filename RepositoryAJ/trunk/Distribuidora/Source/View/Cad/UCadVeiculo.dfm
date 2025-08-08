inherited frmCadVeiculo: TfrmCadVeiculo
  Caption = 'Ve'#237'culos'
  ClientWidth = 854
  OnClose = FormClose
  ExplicitWidth = 866
  ExplicitHeight = 636
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 854
    ExplicitWidth = 850
    ExplicitHeight = 556
    inherited pnlControles: TPanel
      Width = 844
      ExplicitTop = 491
      ExplicitWidth = 840
      object bvl1: TBevel [0]
        Left = 106
        Top = 1
        Width = 2
        Height = 56
      end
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
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnImprimir: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 610
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        ExplicitLeft = 409
      end
      inherited btnSair: TcxButton
        Left = 509
        LookAndFeel.SkinName = ''
        ExplicitLeft = 509
      end
    end
    inherited pnlFiltro: TPanel
      Width = 844
      ExplicitWidth = 840
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'PLACA'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
        ExplicitWidth = 216
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 600
        Width = 600
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 365
      end
      inherited btnFiltrar: TcxButton
        Left = 680
        LookAndFeel.SkinName = ''
        ExplicitLeft = 676
      end
      inherited btnConfigura: TcxButton
        Left = 762
        LookAndFeel.SkinName = ''
        ExplicitLeft = 758
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 844
      Height = 384
      ExplicitWidth = 840
      ExplicitHeight = 386
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMVeiculo.dtsLISTA_VEICULO
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'VEI_ID'
            Column = cxgrdCadastroDBTableView1VEI_STATUS
          end>
        object cxgrdCadastroDBTableView1VEI_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'VEI_STATUS'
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
            end>
          Properties.ShowDescriptions = False
          Width = 45
        end
        object cxgrdCadastroDBTableView1VEI_ID: TcxGridDBColumn
          DataBinding.FieldName = 'VEI_ID'
        end
        object cxgrdCadastroDBTableView1VEI_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'VEI_DESCRICAO'
          Width = 322
        end
        object cxgrdCadastroDBTableView1VEI_PLACA: TcxGridDBColumn
          DataBinding.FieldName = 'VEI_PLACA'
        end
        object cxgrdCadastroDBTableView1VEI_PLACA_UF: TcxGridDBColumn
          DataBinding.FieldName = 'VEI_PLACA_UF'
          Width = 33
        end
        object cxgrdCadastroDBTableView1VEI_TIPO: TcxGridDBColumn
          DataBinding.FieldName = 'VEI_TIPO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.ImmediatePost = True
          Properties.Items = <
            item
              Description = 'PR'#211'PRIO'
              ImageIndex = 0
              Value = 'P'
            end
            item
              Description = 'TERCEIRO'
              Value = 'T'
            end>
          Width = 78
        end
        object cxgrdCadastroDBTableView1VEI_PESO_BRUTO: TcxGridDBColumn
          DataBinding.FieldName = 'VEI_PESO_BRUTO'
          Width = 73
        end
        object cxgrdCadastroDBTableView1VEI_PESO_CARGA: TcxGridDBColumn
          DataBinding.FieldName = 'VEI_PESO_CARGA'
          Width = 72
        end
        object cxgrdCadastroDBTableView1VEI_METRAGEM_CUBICA: TcxGridDBColumn
          DataBinding.FieldName = 'VEI_METRAGEM_CUBICA'
          Width = 71
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 844
      ExplicitTop = 464
      ExplicitWidth = 840
      inherited acttb1: TActionToolBar
        Width = 842
        ActionManager = actmgrLegenda
        ExplicitWidth = 838
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 441
      ExplicitTop = 443
      ExplicitWidth = 840
      ExplicitHeight = 24
      Width = 844
    end
  end
  inherited pnlTitulo: TPanel
    Width = 854
    Caption = 'Cadastro de Ve'#237'culos'
    ExplicitWidth = 850
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419383958330000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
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
                Action = actAtivo
                Caption = '&Ativo'
                ImageIndex = 1
              end
              item
                Action = actTodos
                Caption = '&Todos'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = actTodos
            Caption = '&Todos'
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
                Action = actAtivo
                Caption = '&Ativo'
                ImageIndex = 1
              end
              item
                Action = actTodos
                Caption = '&Todos'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 31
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
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Inativo'
            ImageIndex = 31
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
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Inativo'
            ImageIndex = 31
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
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Inativo'
            ImageIndex = 31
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
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Inativo'
            ImageIndex = 31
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
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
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
    object actAtivo: TAction
      Category = 'Legenda'
      Caption = 'Ativo'
      ImageIndex = 30
      OnExecute = actAtivoExecute
    end
    object actInativo: TAction
      Category = 'Legenda'
      Caption = 'Inativo'
      ImageIndex = 31
      OnExecute = actInativoExecute
    end
  end
end
