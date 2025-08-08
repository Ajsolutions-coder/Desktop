inherited FrmCadComissionado: TFrmCadComissionado
  Caption = 'Cadastro de Comissionados'
  OnClose = FormClose
  ExplicitWidth = 800
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    inherited pnlControles: TPanel
      inherited btnFiltrar: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnImprimir: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnSair: TBitBtn
        Left = 596
        ExplicitLeft = 596
      end
    end
    inherited pnlFiltro: TPanel
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
      end
      inherited chkTodaParte: TcxCheckBox
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
      end
    end
    inherited cxgrdCadastro: TcxGrid
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMComissionado.dsLISTA_COMISSIONADO
        object cxgrdCadastroDBTableView1COM_ID: TcxGridDBColumn
          DataBinding.FieldName = 'COM_ID'
          Width = 111
        end
        object cxgrdCadastroDBTableView1COM_NOME_DESC: TcxGridDBColumn
          DataBinding.FieldName = 'COM_NOME_DESC'
          Width = 612
        end
      end
    end
    inherited pnlTitulo: TPanel
      Caption = 'Cadastro de Comissionados'
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42366.360745381940000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
