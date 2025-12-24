inherited FrmCadGrade: TFrmCadGrade
  Caption = 'Grade'
  ClientHeight = 597
  ClientWidth = 636
  ExplicitWidth = 652
  ExplicitHeight = 636
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 636
    Height = 556
    ExplicitWidth = 636
    ExplicitHeight = 556
    inherited pnlControles: TPanel
      Top = 491
      Width = 626
      ExplicitTop = 493
      ExplicitWidth = 634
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
        ExplicitLeft = 510
      end
      inherited btnImprimir: TcxButton
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited pnlFiltro: TPanel
      Width = 626
      ExplicitWidth = 626
      inherited cbbFiltro: TcxComboBox
        Left = 5
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
        ExplicitLeft = 5
        ExplicitWidth = 123
        Width = 123
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 409
        Width = 409
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1026
        ExplicitLeft = 1030
      end
      inherited edtPesquisaRapida: TcxTextEdit
        Properties.OnChange = nil
        ExplicitWidth = 353
        Width = 353
      end
      inherited btnConfigura: TcxButton
        Left = 583
        LookAndFeel.SkinName = ''
        ExplicitLeft = 552
      end
      inherited btnFiltrar: TcxButton
        Left = 543
        LookAndFeel.SkinName = ''
        ExplicitLeft = 308
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 626
      Height = 413
      ExplicitWidth = 634
      ExplicitHeight = 388
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMGrade.dsLISTA_GRADE
        object cxgrdbclmnCadastroDBTableView1GRA_ID: TcxGridDBColumn
          DataBinding.FieldName = 'GRA_ID'
        end
        object cxgrdbclmnCadastroDBTableView1GRA_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'GRA_DESCRICAO'
          Width = 416
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 464
      Width = 626
      ExplicitTop = 466
      ExplicitWidth = 634
      inherited acttb1: TActionToolBar
        Width = 632
        ExplicitWidth = 632
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 636
    Caption = 'Cadastro de Grade'
    ExplicitWidth = 644
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 64
    Top = 312
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419265659720000000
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
end
