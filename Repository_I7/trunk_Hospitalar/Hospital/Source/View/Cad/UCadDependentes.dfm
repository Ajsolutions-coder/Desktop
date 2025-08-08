inherited frmCadDependentes: TfrmCadDependentes
  Caption = 'Dependentes'
  OnClose = FormClose
  ExplicitWidth = 1175
  ExplicitHeight = 639
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    inherited pnlControles: TPanel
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
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      inherited chkTodaParte: TcxCheckBox
        Style.IsFontAssigned = True
        ExplicitHeight = 21
      end
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnConfigura: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 386
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMDependente.dsLISTA_DEPENDENTE
        object cxgrdbclmnCadastroDBTableView1DEP_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_STATUS'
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
        object cxgrdbclmnCadastroDBTableView1DEP_ID: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_ID'
        end
        object cxgrdbclmnCadastroDBTableView1DEP_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_NOME'
          Width = 332
        end
        object cxgrdbclmnCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
          Width = 332
        end
        object cxgrdbclmnCadastroDBTableView1DEP_DT_NASCIMENTO: TcxGridDBColumn
          Caption = 'Data Nascimento'
          DataBinding.FieldName = 'DEP_DT_NASCIMENTO'
          Width = 93
        end
        object cxgrdbclmnCadastroDBTableView1DEP_CPF: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_CPF'
          Width = 100
        end
        object cxgrdbclmnCadastroDBTableView1DEP_RG: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_RG'
          Width = 100
        end
        object cxgrdbclmnCadastroDBTableView1DEP_ENDERECO: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_ENDERECO'
          Width = 293
        end
        object cxgrdbclmnCadastroDBTableView1DEP_BAIRRO: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_BAIRRO'
          Width = 160
        end
        object cxgrdbclmnCadastroDBTableView1DEP_NUMERO: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_NUMERO'
        end
        object cxgrdbclmnCadastroDBTableView1DEP_COMPLEMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_COMPLEMENTO'
          Width = 160
        end
        object cxgrdbclmnCadastroDBTableView1CID_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'CID_NOME'
          Width = 160
        end
        object cxgrdbclmnCadastroDBTableView1EST_SIGLA: TcxGridDBColumn
          DataBinding.FieldName = 'EST_SIGLA'
        end
        object cxgrdbclmnCadastroDBTableView1DEP_CEP: TcxGridDBColumn
          Caption = 'CEP'
          DataBinding.FieldName = 'DEP_CEP'
        end
        object cxgrdbclmnCadastroDBTableView1DEP_DT_CADASTRO: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_DT_CADASTRO'
          Width = 91
        end
        object cxgrdbclmnCadastroDBTableView1DEP_SEXO: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_SEXO'
          Width = 42
        end
        object cxgrdbclmnCadastroDBTableView1DEP_PARENTESCO: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_PARENTESCO'
          Width = 160
        end
        object cxgrdbclmnCadastroDBTableView1DEP_PROFISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_PROFISSAO'
          Width = 160
        end
        object cxgrdbclmnCadastroDBTableView1DEP_EST_CIVIL: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_EST_CIVIL'
          Width = 160
        end
        object cxgrdbclmnCadastroDBTableView1DEP_EMITIDA: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_EMITIDA'
          Width = 42
        end
        object cxgrdbclmnCadastroDBTableView1DEP_CARTEIRA: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_CARTEIRA'
        end
        object cxgrdbclmnCadastroDBTableView1DEP_NOME_MAE: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_NOME_MAE'
          Width = 160
        end
        object cxgrdbclmnCadastroDBTableView1DEP_CARTEIRA_TRABALHO: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_CARTEIRA_TRABALHO'
          Width = 91
        end
        object cxgrdbclmnCadastroDBTableView1DEP_SERIE: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_SERIE'
        end
        object cxgrdbclmnCadastroDBTableView1DEP_EMAIL: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_EMAIL'
          Width = 243
        end
        object cxgrdbclmnCadastroDBTableView1DEP_CELULAR: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_CELULAR'
          Width = 106
        end
        object cxgrdbclmnCadastroDBTableView1DEP_OBSERVACAO: TcxGridDBColumn
          DataBinding.FieldName = 'DEP_OBSERVACAO'
          Width = 300
        end
      end
    end
    inherited pnlButoon: TPanel
      inherited acttb1: TActionToolBar
        ActionManager = actmgrLegenda
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 443
      Style.IsFontAssigned = True
      ExplicitHeight = 24
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 45511.576950844910000000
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
    object act: TAction
      Category = 'Legenda'
      Caption = 'Ativo'
      ImageIndex = 30
    end
    object act3: TAction
      Category = 'Legenda'
      Caption = 'Inativo'
      ImageIndex = 31
    end
  end
end
