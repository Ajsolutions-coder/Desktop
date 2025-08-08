inherited FrmCadFornecedor: TFrmCadFornecedor
  Caption = 'Fornecedores'
  ClientWidth = 1144
  OnClose = FormClose
  ExplicitWidth = 1160
  ExplicitHeight = 639
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1144
    ExplicitWidth = 1144
    inherited pnlControles: TPanel
      Width = 1134
      ExplicitWidth = 1134
      object bvl1: TBevel [0]
        Left = 102
        Top = 1
        Width = 2
        Height = 56
      end
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 199
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 300
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 98
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 401
      end
      inherited btnCancelar: TcxButton
        Left = 509
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 602
      end
      inherited btnImprimir: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 703
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        ExplicitLeft = 502
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 804
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1134
      ExplicitWidth = 1134
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'RAZ'#195'O SOCIAL / NOME'
          'NOME FANTASIA / APELIDO'
          'C'#211'DIGO'
          'CNPJ / CPF')
        Text = 'RAZ'#195'O SOCIAL / NOME'
        ExplicitWidth = 164
        Width = 164
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1044
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 1044
        ExplicitWidth = 78
        ExplicitHeight = 21
        Width = 78
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar: TcxButton
        Left = 1051
        LookAndFeel.SkinName = ''
        TabOrder = 5
        OnClick = btnFiltrarClick
        ExplicitLeft = 1051
        ExplicitTop = 3
      end
      inherited btnConfigura: TcxButton
        Left = 1091
        LookAndFeel.SkinName = ''
        TabOrder = 4
        ExplicitLeft = 1091
        ExplicitTop = 3
        ExplicitHeight = 40
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1134
      ExplicitTop = 51
      ExplicitWidth = 1134
      ExplicitHeight = 416
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMFornecedor.dsLISTA_FORNECEDOR
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'FOR_ID'
            Column = cxgrdCadastroDBTableView1FOR_STATUS
          end>
        object cxgrdCadastroDBTableView1FOR_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_STATUS'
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
          Width = 50
        end
        object cxgrdCadastroDBTableView1FOR_ID: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_ID'
        end
        object cxgrdCadastroDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_RSOCIAL_NOME'
          Width = 346
        end
        object cxgrdCadastroDBTableView1FOR_FANTASIA_APELIDO: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_FANTASIA_APELIDO'
          Width = 322
        end
        object cxgrdCadastroDBTableView1FOR_CNPJ_CPF: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_CNPJ_CPF'
          Width = 108
        end
        object cxgrdbclmnCadastroDBTableView1FOR_IE_RG: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_IE_RG'
        end
        object cxgrdbclmnCadastroDBTableView1CID_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'CID_NOME'
          Width = 206
        end
        object cxgrdbclmnCadastroDBTableView1FOR_ENDERECO: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_ENDERECO'
        end
        object cxgrdbclmnCadastroDBTableView1FOR_COMPLEMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_COMPLEMENTO'
        end
        object cxgrdbclmnCadastroDBTableView1FOR_NUMERO: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_NUMERO'
        end
        object cxgrdbclmnCadastroDBTableView1FOR_BAIRRO: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_BAIRRO'
        end
        object cxgrdbclmnCadastroDBTableView1FOR_CEP: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_CEP'
        end
        object cxgrdbclmnCadastroDBTableView1FOR_TELEFONE: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_TELEFONE'
        end
        object cxgrdbclmnCadastroDBTableView1FOR_FAX: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_FAX'
        end
        object cxgrdbclmnCadastroDBTableView1FOR_CELULAR: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_CELULAR'
        end
        object cxgrdbclmnCadastroDBTableView1FOR_EMAIL: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_EMAIL'
        end
        object cxgrdbclmnCadastroDBTableView1FOR_CONTATO: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_CONTATO'
        end
        object cxgrdbclmnCadastroDBTableView1FOR_DT_CADASTRO: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_DT_CADASTRO'
        end
        object cxgrdbclmnCadastroDBTableView1FOR_DT_NASCIMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'FOR_DT_NASCIMENTO'
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 1134
      ExplicitWidth = 1134
      inherited acttb1: TActionToolBar
        Width = 1132
        ActionManager = actmgrLegenda
        ExplicitWidth = 1132
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1144
    Caption = 'Cadastro de Fornecedores'
    ExplicitWidth = 1144
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 120
    Top = 464
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42355.563334930560000000
      AssignedFormatValues = []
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
