inherited FrmCadVendedor: TFrmCadVendedor
  Caption = 'Vendedores'
  ClientWidth = 827
  OnClose = FormClose
  ExplicitWidth = 843
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 827
    ExplicitWidth = 827
    inherited pnlControles: TPanel
      Width = 817
      ExplicitWidth = 817
      object bvl1: TBevel [0]
        Left = 101
        Top = 1
        Width = 2
        Height = 56
      end
      inherited btnFiltrar: TcxButton
        Left = 106
        LookAndFeel.SkinName = ''
        OnClick = btnFiltrarClick
        ExplicitLeft = 198
      end
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 299
      end
      inherited btnAlterar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 400
      end
      inherited btnVisualizar: TcxButton
        Left = 5
        LookAndFeel.SkinName = ''
        ExplicitLeft = 97
      end
      inherited btnExcluir: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 501
      end
      inherited btnCancelar: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 803
      end
      inherited btnImprimir: TcxButton
        Left = 510
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 602
      end
      inherited btnOpcoes: TcxButton
        Left = 611
        ExplicitLeft = 703
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
        TabOrder = 9
        ExplicitLeft = 904
      end
      inherited btn1: TBitBtn
        TabOrder = 8
      end
    end
    inherited pnlFiltro: TPanel
      Width = 817
      ExplicitWidth = 817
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
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 541
        Width = 541
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 729
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 729
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 817
      ExplicitWidth = 817
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMVendedor.dsLISTA_VENDEDOR
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'VDR_ID'
            Column = cxgrdCadastroDBTableView1VDR_STATUS
          end>
        object cxgrdCadastroDBTableView1VDR_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'VDR_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilImagens
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 30
              Value = 'A'
            end
            item
              Description = 'CANCELADO'
              ImageIndex = 31
              Value = 'I'
            end>
          Properties.ShowDescriptions = False
          Width = 47
        end
        object cxgrdCadastroDBTableView1VDR_ID: TcxGridDBColumn
          DataBinding.FieldName = 'VDR_ID'
          Width = 67
        end
        object cxgrdCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'VDR_RSOCIAL_NOME'
          Width = 283
        end
        object cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn
          DataBinding.FieldName = 'VDR_FANTASIA_APELIDO'
          Width = 263
        end
        object cxgrdCadastroDBTableView1VDR_CNPJ_CPF: TcxGridDBColumn
          DataBinding.FieldName = 'VDR_CNPJ_CPF'
          Width = 110
        end
      end
    end
    inherited pnlButoon: TPanel
      Width = 817
      ExplicitWidth = 817
      inherited acttb1: TActionToolBar
        Width = 815
        ActionManager = actmgrLegenda
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 827
    Caption = 'Cadastro de Vendedores'
    ExplicitWidth = 827
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419392361110000000
      AssignedFormatValues = []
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
