inherited frmCadDelivery: TfrmCadDelivery
  Caption = 'Plataforma'
  ClientHeight = 449
  ClientWidth = 731
  OnClose = FormClose
  ExplicitWidth = 747
  ExplicitHeight = 488
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 731
    Height = 408
    ExplicitWidth = 731
    ExplicitHeight = 408
    inherited pnlControles: TPanel
      Top = 322
      Width = 721
      ExplicitTop = 345
      ExplicitWidth = 729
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
        Left = 593
        Top = 1
        Align = alNone
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 593
        ExplicitTop = 1
      end
      inherited btnImprimir: TcxButton
        Align = alNone
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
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
      Width = 721
      ExplicitWidth = 721
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'CODIGO'
          'NOME')
        Text = 'NOME'
        ExplicitWidth = 212
        Width = 212
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 709
        Width = 709
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 361
        Width = 361
      end
      inherited btnFiltrar: TcxButton
        Left = 557
        LookAndFeel.SkinName = ''
        ExplicitLeft = 561
        ExplicitTop = 79
      end
      inherited btnConfigura: TcxButton
        Left = 639
        LookAndFeel.SkinName = ''
        ExplicitLeft = 643
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 721
      Height = 238
      ExplicitWidth = 729
      ExplicitHeight = 262
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMDelivery.dsLISTA_DELIVERY
        object cxgrdbclmnCadastroDBTableView1DEL_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'DEL_STATUS'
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
          Width = 41
        end
        object cxgrdbclmnCadastroDBTableView1DEL_ID: TcxGridDBColumn
          DataBinding.FieldName = 'DEL_ID'
        end
        object cxgrdbclmnCadastroDBTableView1DEL_NOME: TcxGridDBColumn
          Caption = 'Nome'
          DataBinding.FieldName = 'DEL_NOME'
          Width = 427
        end
        object cxgrdbclmnCadastroDBTableView1DEL_TIPO: TcxGridDBColumn
          DataBinding.FieldName = 'DEL_TIPO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'DESCONTO'
              ImageIndex = 0
              Value = 'D'
            end
            item
              Description = 'ACRESCIMO'
              Value = 'A'
            end>
          Width = 94
        end
        object cxgrdbclmnCadastroDBTableView1DEL_DESCONTO_ACRESCIMO: TcxGridDBColumn
          DataBinding.FieldName = 'DEL_DESCONTO_ACRESCIMO'
          Width = 69
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 295
      Width = 721
      ExplicitTop = 295
      ExplicitWidth = 721
      inherited acttb1: TActionToolBar
        Width = 719
        ActionManager = actmgrLegenda
        ExplicitWidth = 719
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 382
      ExplicitTop = 383
      ExplicitWidth = 725
      Width = 721
    end
  end
  inherited pnlTitulo: TPanel
    Width = 731
    Caption = 'Cadastro de Plataforma'
    ExplicitWidth = 739
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Left = 200
    Top = 352
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 44893.470471770830000000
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
        ActionBar = acttb1
      end>
    Images = DMBase.ilImagens
    Left = 543
    Top = 192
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
