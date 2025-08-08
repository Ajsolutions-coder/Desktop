inherited FrmCadGrade: TFrmCadGrade
  Caption = 'Sistema de Gest'#227'o - Cadastros'
  ClientWidth = 644
  ExplicitWidth = 650
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 644
    ExplicitWidth = 526
    inherited pnlControles: TPanel
      Width = 634
      ExplicitWidth = 516
      inherited btnFiltrar: TBitBtn
        Left = 406
        Top = 76
        Enabled = False
        Visible = False
        ExplicitLeft = 406
        ExplicitTop = 76
      end
      inherited btnVisualizar: TBitBtn
        Left = 5
        Top = 6
        ExplicitLeft = 5
        ExplicitTop = 6
      end
      inherited btnIncluir: TBitBtn
        Left = 106
        Top = 6
        ExplicitLeft = 106
        ExplicitTop = 6
      end
      inherited btnAlterar: TBitBtn
        Left = 207
        Top = 6
        ExplicitLeft = 207
        ExplicitTop = 6
      end
      inherited btnExcluir: TBitBtn
        Left = 308
        Top = 6
        ExplicitLeft = 308
        ExplicitTop = 6
      end
      inherited btnCancelar: TBitBtn
        Left = 399
        Top = 64
        Enabled = False
        Visible = False
        ExplicitLeft = 399
        ExplicitTop = 64
      end
      inherited btnImprimir: TBitBtn
        Left = 371
        Top = 85
        Enabled = False
        Visible = False
        ExplicitLeft = 371
        ExplicitTop = 85
      end
      inherited btnSair: TBitBtn
        Left = 510
        Top = 6
        ExplicitLeft = 510
        ExplicitTop = 6
      end
      inherited btnOpcoes: TcxButton
        Left = 409
        Top = 6
        ExplicitLeft = 409
        ExplicitTop = 6
      end
    end
    inherited pnlFiltro: TPanel
      Width = 634
      ExplicitWidth = 516
      inherited lb1: TLabel
        Left = 5
        ExplicitLeft = 5
      end
      inherited lb2: TLabel
        Left = 138
        ExplicitLeft = 138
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
      inherited edtFiltro: TcxTextEdit
        Left = 138
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitLeft = 138
        ExplicitWidth = 291
        Width = 409
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 547
        State = cbsChecked
        Style.IsFontAssigned = True
        ExplicitLeft = 429
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 634
      ExplicitTop = 97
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
    inherited pnlTitulo: TPanel
      Width = 634
      Caption = 'Cadastro de Grade'
      ExplicitWidth = 516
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
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
