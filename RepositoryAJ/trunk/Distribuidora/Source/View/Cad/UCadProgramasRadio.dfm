inherited frmCadProgramasRadio: TfrmCadProgramasRadio
  Caption = 'Programa'#231#227'o da R'#225'dio'
  OnClose = FormClose
  ExplicitWidth = 1159
  ExplicitHeight = 628
  TextHeight = 13
  inherited pnlDados: TPanel
    ExplicitWidth = 1143
    ExplicitHeight = 548
    inherited pnlControles: TPanel
      ExplicitTop = 483
      ExplicitWidth = 1133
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
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnCancelar: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnOpcoes: TcxButton
        ExplicitLeft = 611
        ExplicitTop = 2
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      ExplicitWidth = 1133
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 204
        Width = 208
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
        ExplicitLeft = 1026
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 353
        Width = 357
      end
      inherited btnConfigura: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1090
      end
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
        ExplicitLeft = 1050
      end
    end
    inherited cxgrdCadastro: TcxGrid
      ExplicitWidth = 1133
      ExplicitHeight = 405
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMProgramasRadio.dsLISTA_PROGRAMAS_RADIO
        object cxgrdbclmnCadastroDBTableView1GRR_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'GRR_STATUS'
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
          Width = 42
        end
        object cxgrdbclmnCadastroDBTableView1GRR_ID: TcxGridDBColumn
          DataBinding.FieldName = 'GRR_ID'
        end
        object cxgrdbclmnCadastroDBTableView1GRR_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'GRR_DESCRICAO'
        end
        object cxgrdbclmnCadastroDBTableView1GRR_HOR_INI: TcxGridDBColumn
          DataBinding.FieldName = 'GRR_HOR_INI'
          Width = 105
        end
        object cxgrdbclmnCadastroDBTableView1GRR_HOR_FIN: TcxGridDBColumn
          DataBinding.FieldName = 'GRR_HOR_FIN'
          Width = 64
        end
        object cxgrdbclmnCadastroDBTableView1GRR_RESPONSAVEL: TcxGridDBColumn
          DataBinding.FieldName = 'COL_NOME'
          Width = 339
        end
        object cxgrdbclmnCadastroDBTableView1GRR_DOMINGO: TcxGridDBColumn
          DataBinding.FieldName = 'GRR_DOMINGO'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taRightJustify
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = '1'
          Properties.ValueUnchecked = '0'
          Width = 85
        end
        object cxgrdbclmnCadastroDBTableView1GRR_SEGUNDA_FEIRA: TcxGridDBColumn
          DataBinding.FieldName = 'GRR_SEGUNDA_FEIRA'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taRightJustify
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = '1'
          Properties.ValueUnchecked = '0'
          Width = 85
        end
        object cxgrdbclmnCadastroDBTableView1GRR_TERCA_FEIRA: TcxGridDBColumn
          DataBinding.FieldName = 'GRR_TERCA_FEIRA'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taRightJustify
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = '1'
          Properties.ValueUnchecked = '0'
          Width = 85
        end
        object cxgrdbclmnCadastroDBTableView1GRR_QUARTA_FEIRA: TcxGridDBColumn
          DataBinding.FieldName = 'GRR_QUARTA_FEIRA'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taRightJustify
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = '1'
          Properties.ValueUnchecked = '0'
          Width = 85
        end
        object cxgrdbclmnCadastroDBTableView1GRR_QUINTA_FEIRA: TcxGridDBColumn
          DataBinding.FieldName = 'GRR_QUINTA_FEIRA'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taRightJustify
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = '1'
          Properties.ValueUnchecked = '0'
          Width = 85
        end
        object cxgrdbclmnCadastroDBTableView1GRR_SEXTA_FEIRA: TcxGridDBColumn
          DataBinding.FieldName = 'GRR_SEXTA_FEIRA'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taRightJustify
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = '1'
          Properties.ValueUnchecked = '0'
          Width = 85
        end
        object cxgrdbclmnCadastroDBTableView1GRR_SABADO: TcxGridDBColumn
          DataBinding.FieldName = 'GRR_SABADO'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taRightJustify
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = '1'
          Properties.ValueUnchecked = '0'
          Width = 85
        end
      end
    end
    inherited pnlButoon: TPanel
      ExplicitTop = 456
      ExplicitWidth = 1133
      inherited acttb1: TActionToolBar
        Width = 1135
        ActionManager = actnmngrLegenda
        ExplicitWidth = 1131
      end
    end
  end
  inherited pnlTitulo: TPanel
    ExplicitWidth = 1143
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 45999.767793379630000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  object actnmngrLegenda: TActionManager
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
