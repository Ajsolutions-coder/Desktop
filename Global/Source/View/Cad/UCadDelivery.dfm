inherited frmCadDelivery: TfrmCadDelivery
  Caption = 'Plataforma'
  ClientHeight = 451
  ClientWidth = 739
  OnClose = FormClose
  ExplicitWidth = 755
  ExplicitHeight = 490
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 739
    Height = 410
    ExplicitWidth = 739
    ExplicitHeight = 410
    inherited pnlControles: TPanel
      Top = 345
      Width = 729
      ExplicitTop = 345
      ExplicitWidth = 729
      inherited btnFiltrar: TBitBtn
        Top = 79
        ExplicitTop = 79
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        ExplicitLeft = 409
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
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
      inherited btnSair: TcxButton
        Left = 509
        LookAndFeel.SkinName = ''
        ExplicitLeft = 509
      end
    end
    inherited pnlFiltro: TPanel
      Width = 729
      ExplicitWidth = 729
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'CODIGO'
          'NOME')
        Text = 'NOME'
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 709
        Width = 709
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 634
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 634
        ExplicitHeight = 0
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 729
      Height = 262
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
      Top = 318
      Width = 729
      ExplicitTop = 318
      ExplicitWidth = 729
      inherited acttb1: TActionToolBar
        Width = 727
        ActionManager = actmgrLegenda
        ColorMap.DisabledFontColor = 7171437
        ExplicitWidth = 727
        ExplicitHeight = 25
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 739
    Caption = 'Cadastro de Plataforma'
    ExplicitWidth = 739
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Left = 200
    Top = 352
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 44893.470471770830000000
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
