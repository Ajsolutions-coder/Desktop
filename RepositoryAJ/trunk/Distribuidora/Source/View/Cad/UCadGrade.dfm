inherited FrmCadGrade: TFrmCadGrade
  Caption = 'Grade'
  ClientHeight = 598
  ClientWidth = 640
  ExplicitWidth = 656
  ExplicitHeight = 637
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 640
    Height = 557
    ExplicitWidth = 640
    ExplicitHeight = 557
    inherited pnlControles: TPanel
      Top = 492
      Width = 630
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
      Width = 630
      ExplicitWidth = 630
      inherited lb1: TLabel
        Left = 4
        ExplicitLeft = 5
      end
      inherited cbbFiltro: TcxComboBox
        Left = 5
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
        ExplicitLeft = 5
        ExplicitWidth = 127
        Width = 127
      end
      inherited edtFiltro: TcxTextEdit
        ExplicitWidth = 409
        Width = 409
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
        Left = 587
        LookAndFeel.SkinName = ''
        ExplicitLeft = 552
      end
      inherited btnFiltrar: TcxButton
        Left = 547
        LookAndFeel.SkinName = ''
        ExplicitLeft = 308
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 630
      Height = 414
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
      Top = 465
      Width = 630
      ExplicitTop = 466
      ExplicitWidth = 634
      inherited acttb1: TActionToolBar
        Width = 632
        ExplicitWidth = 632
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 640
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
