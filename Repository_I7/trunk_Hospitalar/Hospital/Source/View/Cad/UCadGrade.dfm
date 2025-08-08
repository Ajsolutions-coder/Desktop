inherited FrmCadGrade: TFrmCadGrade
  Caption = 'Sistema de Gest'#227'o - Cadastros'
  ClientWidth = 644
  ExplicitWidth = 650
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 644
    ExplicitWidth = 644
    inherited pnlControles: TPanel
      Width = 634
      ExplicitWidth = 516
      inherited btnFiltrar: TBitBtn
        Left = 406
        Top = 76
        ExplicitLeft = 406
        ExplicitTop = 76
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        Top = 6
        ExplicitLeft = 409
        ExplicitTop = 6
      end
      inherited btnVisualizar: TcxButton
        Top = 6
        LookAndFeel.SkinName = ''
        ExplicitTop = 6
      end
      inherited btnIncluir: TcxButton
        Top = 6
        LookAndFeel.SkinName = ''
        ExplicitTop = 6
      end
      inherited btnAlterar: TcxButton
        Top = 6
        LookAndFeel.SkinName = ''
        ExplicitTop = 6
      end
      inherited btnExcluir: TcxButton
        Top = 6
        LookAndFeel.SkinName = ''
        ExplicitTop = 6
      end
      inherited btnCancelar: TcxButton
        Left = 399
        Top = 64
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 399
        ExplicitTop = 64
      end
      inherited btnImprimir: TcxButton
        Left = 371
        Top = 85
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 371
        ExplicitTop = 85
      end
      inherited btnSair: TcxButton
        Left = 510
        Top = 6
        LookAndFeel.SkinName = ''
        ExplicitLeft = 510
        ExplicitTop = 6
      end
    end
    inherited pnlFiltro: TPanel
      Width = 634
      ExplicitTop = 5
      ExplicitWidth = 634
      inherited lb1: TLabel
        Left = 5
        ExplicitLeft = 5
      end
      inherited cbbFiltro: TcxComboBox
        Left = 5
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
        ExplicitLeft = 5
        ExplicitWidth = 131
        Width = 131
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 547
        Style.IsFontAssigned = True
        ExplicitLeft = 429
      end
      inherited edtPesquisa: TcxTextEdit
        Properties.OnChange = nil
      end
      inherited btnFiltrar1: TcxButton
        Left = 592
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 634
      ExplicitWidth = 516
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
      Width = 634
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 64
    Top = 312
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419265659720000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
