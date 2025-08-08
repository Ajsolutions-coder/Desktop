inherited frmCadTransportador: TfrmCadTransportador
  Caption = 'Transportadores'
  OnClose = FormClose
  ExplicitWidth = 1165
  ExplicitHeight = 626
  TextHeight = 13
  inherited pnlDados: TPanel
    ExplicitWidth = 1149
    ExplicitHeight = 546
    inherited pnlControles: TPanel
      ExplicitTop = 481
      ExplicitWidth = 1139
      object bvl1: TBevel [0]
        Left = 150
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
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 610
      end
      inherited btnImprimir: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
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
      ExplicitWidth = 1139
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'RAZ'#195'O SOCIAL'
          'NOME FANTASIA'
          'C'#211'DIGO'
          'CNPJ / CPF')
        Text = 'RAZ'#195'O SOCIAL'
        ExplicitWidth = 214
        Width = 216
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1038
        OnClick = chkTodaParteClick
        ExplicitLeft = 1036
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 363
        Width = 365
      end
      inherited btnConfigura: TcxButton
        LookAndFeel.SkinName = ''
        OnClick = btnConfiguraClick
        ExplicitLeft = 1096
      end
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1056
      end
    end
    inherited cxgrdCadastro: TcxGrid
      ExplicitWidth = 1139
      ExplicitHeight = 403
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMTransportador.dtsLISTA_TRANSPORTADOR
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'TRANSP_ID'
            Column = cxgrdbclmnCadastroDBTableView1TRANSP_STATUS
          end>
        object cxgrdbclmnCadastroDBTableView1TRANSP_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'TRANSP_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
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
          Properties.PopupAlignment = taCenter
          Properties.ShowDescriptions = False
          Width = 46
        end
        object cxgrdCadastroDBTableView1TRANSP_ID: TcxGridDBColumn
          DataBinding.FieldName = 'TRANSP_ID'
        end
        object cxgrdCadastroDBTableView1TRANSP_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'TRANSP_RSOCIAL_NOME'
          Width = 265
        end
        object cxgrdCadastroDBTableView1TRANSP_FANTASIA: TcxGridDBColumn
          DataBinding.FieldName = 'TRANSP_FANTASIA'
          Width = 241
        end
        object cxgrdCadastroDBTableView1TRANSP_CPF_CNPJ: TcxGridDBColumn
          DataBinding.FieldName = 'TRANSP_CPF_CNPJ'
          Width = 138
        end
        object cxgrdbclmnTRANSP_TELEFONE: TcxGridDBColumn
          Caption = 'Telefone'
          DataBinding.FieldName = 'TRANSP_TELEFONE'
        end
        object cxgrdbclmnTRANSP_CELULAR: TcxGridDBColumn
          Caption = 'Celular'
          DataBinding.FieldName = 'TRANSP_CELULAR'
        end
      end
    end
    inherited pnlButoon: TPanel
      ExplicitTop = 454
      ExplicitWidth = 1139
      inherited acttb1: TActionToolBar
        Width = 1139
        ActionManager = actmgrLegenda
        ExplicitWidth = 1137
      end
    end
  end
  inherited pnlTitulo: TPanel
    Caption = 'Cadastro de Transportadores'
    ExplicitWidth = 1149
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419365763890000000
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
