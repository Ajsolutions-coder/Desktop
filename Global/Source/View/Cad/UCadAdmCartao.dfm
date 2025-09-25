inherited frmCadAdmCartao: TfrmCadAdmCartao
  Caption = 'Administradora'
  ClientHeight = 515
  ClientWidth = 958
  ExplicitWidth = 974
  ExplicitHeight = 554
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 958
    Height = 474
    ExplicitWidth = 958
    ExplicitHeight = 474
    inherited pnlControles: TPanel
      Top = 409
      Width = 948
      ExplicitTop = 409
      ExplicitWidth = 948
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
      Width = 948
      ExplicitWidth = 948
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'CNPJ'
          'RAZ'#195'O SOCIAL'
          'NOME FANTASIA')
        Text = 'CNPJ'
        ExplicitWidth = 214
        Width = 214
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 708
        Width = 708
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 853
        ExplicitLeft = 853
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 363
        Width = 363
      end
      inherited btnConfigura: TcxButton
        Left = 905
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 948
      Height = 331
      ExplicitWidth = 948
      ExplicitHeight = 331
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        object gridItensDBTableView1CadastroDBTableView1ADMC_STATUS: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'ADMC_STATUS'
          Width = 43
        end
        object gridItensDBTableView1CadastroDBTableView1ADMC_CNPJ: TcxGridDBColumn
          Caption = 'CNPJ'
          DataBinding.FieldName = 'ADMC_CNPJ'
        end
        object gridItensDBTableView1CadastroDBTableView1ADMC_RAZAO_SOCIAL: TcxGridDBColumn
          Caption = 'Raz'#227'o Social'
          DataBinding.FieldName = 'ADMC_RAZAO_SOCIAL'
          Width = 493
        end
        object gridItensDBTableView1CadastroDBTableView1ADMC_NOME_FANTASIA: TcxGridDBColumn
          Caption = 'Nome Fantasia'
          DataBinding.FieldName = 'ADMC_NOME_FANTASIA'
          Width = 266
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 382
      Width = 948
      ExplicitTop = 382
      ExplicitWidth = 948
      inherited acttb1: TActionToolBar
        Width = 946
        ActionManager = actmgrLegenda
        ExplicitWidth = 946
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 958
    Caption = 'Cadastro de Administradora de Cart'#227'o de Cr'#233'dito'
    ExplicitWidth = 958
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 520
    PixelsPerInch = 96
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 520
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 44076.662152349530000000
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
    Top = 280
    StyleName = 'Platform Default'
    object actTodos: TAction
      Category = 'Legenda'
      Caption = 'Todos'
      ImageIndex = 32
    end
    object actAtivo: TAction
      Category = 'Legenda'
      Caption = 'Ativo'
      ImageIndex = 30
    end
    object actInativo: TAction
      Category = 'Legenda'
      Caption = 'Inativo'
      ImageIndex = 31
    end
  end
end
