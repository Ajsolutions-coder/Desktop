inherited FrmCadContaBancaria: TFrmCadContaBancaria
  Caption = 'Conta Banc'#225'ria'
  ClientHeight = 598
  ClientWidth = 1050
  OnClose = FormClose
  ExplicitWidth = 1066
  ExplicitHeight = 637
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1050
    Height = 557
    ExplicitWidth = 1050
    ExplicitHeight = 557
    inherited pnlControles: TPanel
      Top = 492
      Width = 1040
      ExplicitTop = 493
      ExplicitWidth = 1040
      object bvl1: TBevel [0]
        Left = 149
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
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnImprimir: TcxButton
        Left = 409
        LookAndFeel.SkinName = ''
        OnClick = btnImprimirClick
        ExplicitLeft = 409
      end
      inherited btnOpcoes: TcxButton
        Left = 510
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1040
      ExplicitWidth = 1040
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'N'#218'MERO CONTA'
          'N'#218'MEROAG'#202'NCIA'
          'NOME BANCO'
          'TITULAR')
        Text = 'N'#218'MERO CONTA'
        ExplicitWidth = 208
        Width = 208
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 522
        Width = 522
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1030
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 357
        Width = 357
      end
      inherited btnConfigura: TcxButton
        Left = 997
        LookAndFeel.SkinName = ''
        ExplicitLeft = 958
      end
      inherited btnFiltrar: TcxButton
        Left = 957
        LookAndFeel.SkinName = ''
        ExplicitLeft = 876
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1040
      Height = 414
      ExplicitWidth = 1040
      ExplicitHeight = 385
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMContaBancaria.dsLISTA_CONTA_BANCARIA
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'CBC_BANCO;CBC_BANCO_AGENCIA;CBC_NUMERO_CONTA'
            Column = cxgrdCadastroDBTableView1CBC_STATUS
          end>
        object cxgrdCadastroDBTableView1CBC_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'CBC_STATUS'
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
          Properties.PopupAlignment = taCenter
          Properties.ShowDescriptions = False
          Width = 48
        end
        object cxgrdCadastroDBTableView1CBC_DT_ABERTURA: TcxGridDBColumn
          DataBinding.FieldName = 'CBC_DT_ABERTURA'
          Width = 91
        end
        object cxgrdCadastroDBTableView1CBC_BANCO_AGENCIA: TcxGridDBColumn
          DataBinding.FieldName = 'CBC_BANCO_AGENCIA'
          Width = 91
        end
        object cxgrdCadastroDBTableView1CBC_NUMERO_CONTA: TcxGridDBColumn
          DataBinding.FieldName = 'CBC_NUMERO_CONTA'
          Width = 85
        end
        object cxgrdCadastroDBTableView1CBC_BANCO: TcxGridDBColumn
          DataBinding.FieldName = 'CBC_BANCO'
          Width = 80
        end
        object cxgrdCadastroDBTableView1BCO_NOME_BANCO: TcxGridDBColumn
          DataBinding.FieldName = 'BCO_NOME_BANCO'
          Width = 243
        end
        object cxgrdCadastroDBTableView1CBC_TITULAR: TcxGridDBColumn
          DataBinding.FieldName = 'CBC_TITULAR'
          Width = 253
        end
        object gridItensDBTableView1VALOR_SALDO: TcxGridDBColumn
          Caption = 'Saldo R$'
          DataBinding.FieldName = 'VALOR_SALDO'
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 465
      Width = 1040
      ExplicitTop = 465
      ExplicitWidth = 1040
      inherited acttb1: TActionToolBar
        Width = 1038
        ActionManager = actmgrLegenda
        ExplicitWidth = 1038
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1050
    Caption = 'Cadastro de Conta Banc'#225'ria'
    ExplicitWidth = 1050
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Top = 432
    PixelsPerInch = 96
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 216
    Top = 432
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42345.705635983800000000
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
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 432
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
