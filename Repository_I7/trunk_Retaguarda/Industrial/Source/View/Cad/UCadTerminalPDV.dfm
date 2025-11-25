inherited FrmCadTerminalPDV: TFrmCadTerminalPDV
  Caption = 'Terminais de Ponto de Venda'
  OnClose = FormClose
  ExplicitTop = -100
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
        Left = 87
        ExplicitLeft = 87
      end
      inherited btnIncluir: TBitBtn
        Left = 188
        ExplicitLeft = 188
      end
      inherited btnAlterar: TBitBtn
        Left = 289
        ExplicitLeft = 289
      end
      inherited btnExcluir: TBitBtn
        Left = 390
        ExplicitLeft = 390
      end
      inherited btnCancelar: TBitBtn
        Left = 491
        ExplicitLeft = 491
      end
      inherited btnImprimir: TBitBtn
        Left = 829
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 829
        ExplicitTop = 6
      end
      inherited btnSair: TBitBtn
        Left = 693
        ExplicitLeft = 693
      end
      inherited btnOpcoes: TcxButton
        Left = 592
        ExplicitLeft = 592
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
        DataController.DataSource = DMTerminalPDV.dsLISTA_TERMINAL_PDV
        object cxgrdCadastroDBTableView1TPDV_ID: TcxGridDBColumn
          DataBinding.FieldName = 'TPDV_ID'
          Width = 67
        end
        object cxgrdCadastroDBTableView1TPDV_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'TPDV_NOME'
          Width = 222
        end
        object cxgrdCadastroDBTableView1TPDV_IP: TcxGridDBColumn
          DataBinding.FieldName = 'TPDV_IP'
          Width = 178
        end
        object cxgrdCadastroDBTableView1TPDV_CAMINHO: TcxGridDBColumn
          DataBinding.FieldName = 'TPDV_CAMINHO'
          Width = 254
        end
      end
    end
    inherited pnlTitulo: TPanel
      Caption = 'Cadastro de Terminais PDV'
      ExplicitWidth = 1048
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419362835650000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
