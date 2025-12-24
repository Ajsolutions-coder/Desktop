inherited FrmCadImpressoes: TFrmCadImpressoes
  Caption = 'Impress'#245'es'
  ClientHeight = 551
  ClientWidth = 891
  ExplicitWidth = 907
  ExplicitHeight = 590
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 891
    Height = 510
    ExplicitWidth = 891
    ExplicitHeight = 510
    inherited pnlControles: TPanel
      Top = 445
      Width = 881
      ExplicitTop = 354
      ExplicitWidth = 885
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
        LookAndFeel.SkinName = ''
        LookAndFeel.SkinName = ''
        ExplicitLeft = 510
      end
      inherited btnSair: TcxButton
        Left = 610
        LookAndFeel.SkinName = ''
        ExplicitLeft = 610
      end
    end
    inherited pnlFiltro: TPanel
      Width = 881
      ExplicitWidth = 881
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 0
        Width = 0
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 782
        ExplicitLeft = 1040
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 109
        Width = 109
      end
      inherited btnConfigura: TcxButton
        Left = 838
        LookAndFeel.SkinName = ''
        ExplicitLeft = 842
      end
      inherited btnFiltrar: TcxButton
        Left = 798
        LookAndFeel.SkinName = ''
        ExplicitLeft = 802
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 881
      Height = 367
      ExplicitWidth = 885
      ExplicitHeight = 276
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMImpressoes.dsLISTA_IMPRESSAO
        object cxgrdCadastroDBTableView1IMP_ID: TcxGridDBColumn
          DataBinding.FieldName = 'IMP_ID'
        end
        object cxgrdCadastroDBTableView1IMP_DESCRICAO_TELA: TcxGridDBColumn
          DataBinding.FieldName = 'IMP_DESCRICAO_TELA'
          Width = 178
        end
        object cxgrdCadastroDBTableView1IMP_ARQUIVO: TcxGridDBColumn
          DataBinding.FieldName = 'IMP_ARQUIVO'
          Width = 71
        end
        object cxgrdCadastroDBTableView1REL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'REL_NOME'
          Width = 170
        end
        object cxgrdCadastroDBTableView1IMP_PRINCIPAL: TcxGridDBColumn
          DataBinding.FieldName = 'IMP_PRINCIPAL'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 55
        end
        object cxgrdCadastroDBTableView1IMP_TODOS: TcxGridDBColumn
          DataBinding.FieldName = 'IMP_TODOS'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          Width = 91
        end
        object cxgrdCadastroDBTableView1REL_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'REL_DESCRICAO'
          Visible = False
          Width = 181
        end
        object cxgrdCadastroDBTableView1NOME_PASTA: TcxGridDBColumn
          DataBinding.FieldName = 'NOME_PASTA'
          Visible = False
          Width = 112
        end
        object cxgrdCadastroDBTableView1IMP_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'IMP_USUARIO'
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 154
        end
        object cxgrdCadastroDBTableView1IMP_USUARIO_ADM: TcxGridDBColumn
          DataBinding.FieldName = 'IMP_USUARIO_ADM'
          Visible = False
          Width = 83
        end
        object cxgrdCadastroDBTableView1USU_NOME_ADM: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME_ADM'
          Visible = False
          Width = 100
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 418
      Width = 881
      ExplicitTop = 327
      ExplicitWidth = 885
      inherited acttb1: TActionToolBar
        Width = 883
        ExplicitWidth = 883
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 891
    ExplicitWidth = 895
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43376.963967962960000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
