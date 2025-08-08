inherited FrmCadComissionado: TFrmCadComissionado
  Caption = 'Cadastro de Comissionados'
  OnClose = FormClose
  ExplicitWidth = 1064
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    inherited pnlControles: TPanel
      ExplicitWidth = 1048
      inherited btnFiltrar: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnVisualizar: TBitBtn
        Left = 171
        ExplicitLeft = 171
      end
      inherited btnIncluir: TBitBtn
        Left = 272
        ExplicitLeft = 272
      end
      inherited btnAlterar: TBitBtn
        Left = 373
        ExplicitLeft = 373
      end
      inherited btnExcluir: TBitBtn
        Left = 474
        ExplicitLeft = 474
      end
      inherited btnCancelar: TBitBtn
        Left = 575
        ExplicitLeft = 575
      end
      inherited btnImprimir: TBitBtn
        Left = 696
        Top = 66
        Enabled = False
        Visible = False
        ExplicitLeft = 696
        ExplicitTop = 66
      end
      inherited btnSair: TBitBtn
        Left = 777
        ExplicitLeft = 777
      end
      inherited btnOpcoes: TcxButton
        Left = 676
        ExplicitLeft = 676
      end
    end
    inherited pnlFiltro: TPanel
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
      end
      inherited chkTodaParte: TcxCheckBox
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 953
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      ExplicitTop = 97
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
      ExplicitWidth = 1048
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42366.360745381940000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
