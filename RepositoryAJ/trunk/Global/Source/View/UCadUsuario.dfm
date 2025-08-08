inherited FrmCadUsuario: TFrmCadUsuario
  Caption = 'Usu'#225'rios'
  ClientHeight = 470
  ClientWidth = 716
  OnDestroy = FormDestroy
  ExplicitWidth = 732
  ExplicitHeight = 509
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 716
    Height = 429
    ExplicitWidth = 716
    ExplicitHeight = 429
    inherited pnlControles: TPanel
      Top = 343
      Width = 706
      ExplicitTop = 366
      ExplicitWidth = 714
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 2
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 0
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnCancelar: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 6
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnImprimir: TcxButton
        Left = 509
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 7
        Visible = False
        ExplicitLeft = 509
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        TabOrder = 4
        ExplicitLeft = 409
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        TabOrder = 5
        ExplicitLeft = 610
      end
    end
    inherited pnlFiltro: TPanel
      Width = 706
      ExplicitWidth = 706
      inherited cbbFiltro: TcxComboBox
        ParentFont = False
        Properties.Items.Strings = (
          'NOME'
          'PERFIL'
          'C'#211'DIGO')
        Text = 'NOME'
        ExplicitWidth = 212
        Width = 212
      end
      inherited edtFiltro: TcxTextEdit
        OnKeyPress = edtFiltroKeyPress
        ExplicitWidth = 469
        Width = 469
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 361
        Width = 361
      end
      inherited btnFiltrar: TcxButton
        Left = 542
        LookAndFeel.SkinName = ''
        ExplicitLeft = 631
      end
      inherited btnConfigura: TcxButton
        Left = 624
        LookAndFeel.SkinName = ''
        ExplicitLeft = 671
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 706
      Height = 259
      ExplicitWidth = 714
      ExplicitHeight = 288
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMUsuario.dsLISTA_USUARIO
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'USU_ID'
            Column = cxgrdCadastroDBTableView1USU_ID
          end>
        object cxgrdCadastroDBTableView1USU_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'USU_STATUS'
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
          Width = 43
        end
        object cxgrdCadastroDBTableView1USU_ID: TcxGridDBColumn
          DataBinding.FieldName = 'USU_ID'
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 309
        end
        object cxgrdCadastroDBTableView1UPL_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'UPL_DESCRICAO'
          Width = 263
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 316
      Width = 706
      ExplicitTop = 316
      ExplicitWidth = 706
      inherited acttb1: TActionToolBar
        Width = 704
        ActionManager = actmgrLegenda
        ExplicitWidth = 704
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 403
      ExplicitTop = 404
      ExplicitWidth = 710
      Width = 706
    end
  end
  inherited pnlTitulo: TPanel
    Width = 716
    Caption = 'Cadastro de Usu'#225'rios'
    ExplicitWidth = 724
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 40
    Top = 352
    PixelsPerInch = 96
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 136
    Top = 352
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 232
    Top = 352
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419372546300000000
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
    Left = 600
    Top = 312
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
