inherited FrmCadUsuario: TFrmCadUsuario
  Caption = 'Usu'#225'rios'
  ClientHeight = 471
  ClientWidth = 720
  ExplicitWidth = 736
  ExplicitHeight = 510
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 720
    Height = 430
    ExplicitWidth = 720
    ExplicitHeight = 430
    inherited pnlControles: TPanel
      Top = 344
      Width = 710
      ExplicitTop = 365
      ExplicitWidth = 710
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
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      Width = 710
      ExplicitWidth = 710
      inherited cbbFiltro: TcxComboBox
        ParentFont = False
        Properties.Items.Strings = (
          'NOME'
          'PERFIL'
          'C'#211'DIGO')
        Text = 'NOME'
        ExplicitWidth = 71
        Width = 71
      end
      inherited edtFiltro: TcxTextEdit
        OnKeyPress = edtFiltroKeyPress
        ExplicitWidth = 469
        Width = 469
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 613
        Properties.OnChange = chkTodaPartePropertiesChange
        ExplicitLeft = 613
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 357
        Width = 357
      end
      inherited btnConfigura: TcxButton
        Left = 667
        LookAndFeel.SkinName = ''
        ExplicitLeft = 667
      end
      inherited btnFiltrar: TcxButton
        Left = 627
        LookAndFeel.SkinName = ''
        ExplicitLeft = 627
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 710
      Height = 266
      ExplicitWidth = 710
      ExplicitHeight = 287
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
      Top = 317
      Width = 710
      ExplicitTop = 317
      ExplicitWidth = 710
      inherited acttb1: TActionToolBar
        Width = 708
        ActionManager = actmgrLegenda
        ExplicitWidth = 708
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 404
      Width = 710
    end
  end
  inherited pnlTitulo: TPanel
    Width = 720
    Caption = 'Cadastro de Usu'#225'rios'
    ExplicitWidth = 720
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 64
    Top = 296
    PixelsPerInch = 96
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 232
    Top = 304
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Left = 80
    Top = 280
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
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 152
    Top = 296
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
