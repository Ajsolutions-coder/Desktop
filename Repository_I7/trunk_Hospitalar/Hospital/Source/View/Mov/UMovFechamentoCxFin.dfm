inherited FrmMovFechamentoCxFin: TFrmMovFechamentoCxFin
  Caption = 'Fechamento de Conta Caixa'
  ClientHeight = 611
  ClientWidth = 1034
  OnClose = FormClose
  ExplicitWidth = 1050
  ExplicitHeight = 650
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1034
    Height = 570
    ExplicitWidth = 1034
    ExplicitHeight = 570
    inherited pnlControles: TPanel
      Top = 505
      Width = 1024
      ExplicitTop = 505
      ExplicitWidth = 1024
      inherited btnIncluir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnAlterar: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 610
      end
      inherited btnCancelar: TcxButton
        Left = 207
        LookAndFeel.SkinName = ''
        ExplicitLeft = 207
      end
      inherited btnImprimir: TcxButton
        Left = 308
        LookAndFeel.SkinName = ''
        ExplicitLeft = 308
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
      Width = 1024
      ExplicitWidth = 1024
      inherited lb1: TLabel
        Left = 9
        ExplicitLeft = 9
      end
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 101
        Width = 101
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 923
        Style.IsFontAssigned = True
        ExplicitLeft = 923
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 250
        Width = 250
      end
      inherited btnFiltrar: TcxButton
        Left = 941
        LookAndFeel.SkinName = ''
        OnClick = btnFiltrarClick
        ExplicitLeft = 941
      end
      inherited btnConfigura: TcxButton
        Left = 981
        LookAndFeel.SkinName = ''
        ExplicitLeft = 981
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1024
      Height = 427
      ExplicitWidth = 1024
      ExplicitHeight = 427
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMFechamentoCxFin.dsLISTA_FECHAMENTO_CX_FIN
        object cxgrdbclmnCadastroDBTableView1FCX_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_STATUS'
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
              Value = 'C'
            end>
          Properties.ShowDescriptions = False
          Width = 46
        end
        object cxgrdbclmnCadastroDBTableView1FCX_ID: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_ID'
        end
        object cxgrdbclmnCadastroDBTableView1FCX_DT_FECHAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_DT_FECHAMENTO'
          Width = 88
        end
        object cxgrdbclmnCadastroDBTableView1FCX_CAIXA: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_CAIXA'
        end
        object cxgrdbclmnCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CAX_DESCRICAO'
          Width = 196
        end
        object cxgrdbclmnCadastroDBTableView1FCX_VALOR_TOTAL: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_VALOR_TOTAL'
          Styles.Content = cxstylCor3
          Width = 98
        end
        object cxgrdbclmnCadastroDBTableView1FCX_VALOR_CAIXA: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_VALOR_CAIXA'
          Styles.Content = cxstylCor3
          Width = 89
        end
        object cxgrdbclmnCadastroDBTableView1FCX_VALOR_DIFERENCA: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_VALOR_DIFERENCA'
          Styles.Content = cxstylCor3
          Width = 95
        end
        object cxgrdbclmnCadastroDBTableView1FCX_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_DT_LANCAMENTO'
          Visible = False
        end
        object cxgrdbclmnCadastroDBTableView1FCX_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'FCX_USUARIO'
        end
        object cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 189
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 478
      Width = 1024
      ExplicitTop = 478
      ExplicitWidth = 1024
      inherited acttb1: TActionToolBar
        Width = 1022
        ActionManager = actmgrLegenda
        ColorMap.DisabledFontColor = 7171437
        ExplicitWidth = 1022
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1034
    Caption = 'Movimenta'#231#227'o de Fechamento de Caixa'
    ExplicitWidth = 1034
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.439865185190000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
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
                Caption = '&Fechado'
                ImageIndex = 1
              end
              item
                Action = act3
                Caption = '&Cancelado'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Fechado'
            ImageIndex = 1
          end
          item
            Action = act3
            Caption = '&Cancelado'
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
                Caption = '&Fechado'
                ImageIndex = 1
              end
              item
                Action = act3
                Caption = '&Cancelado'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Fechado'
            ImageIndex = 30
          end
          item
            Action = act3
            Caption = '&Cancelado'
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
      Caption = 'Fechado'
      ImageIndex = 30
      OnExecute = actExecute
    end
    object act3: TAction
      Category = 'Legenda'
      Caption = 'Cancelado'
      ImageIndex = 31
      OnExecute = act3Execute
    end
  end
end
