inherited FrmMovAuditoriaTablet: TFrmMovAuditoriaTablet
  Caption = 'Sistema de Gest'#227'o - Auditoria'
  ExplicitWidth = 970
  ExplicitHeight = 545
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    inherited pnlControles: TPanel
      inherited btnFiltrar: TBitBtn
        Left = 318
        Top = 6
        ExplicitLeft = 318
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 733
        Top = 1
        Enabled = False
        Visible = False
        ExplicitLeft = 733
        ExplicitTop = 1
      end
      inherited btnIncluir: TBitBtn
        Left = 661
        Top = 56
        Enabled = False
        Visible = False
        ExplicitLeft = 661
        ExplicitTop = 56
      end
      inherited btnAlterar: TBitBtn
        Left = 733
        Top = -11
        Enabled = False
        Visible = False
        ExplicitLeft = 733
        ExplicitTop = -11
      end
      inherited btnExcluir: TBitBtn
        Top = 64
        Enabled = False
        Visible = False
        ExplicitTop = 64
      end
      inherited btnCancelar: TBitBtn
        Top = 76
        Enabled = False
        Visible = False
        ExplicitTop = 76
      end
      inherited btnImprimir: TBitBtn
        Top = 76
        Enabled = False
        Visible = False
        ExplicitTop = 76
      end
      inherited btnSair: TBitBtn
        Left = 422
        Top = 6
        ExplicitLeft = 422
        ExplicitTop = 6
      end
      inherited btnOpcoes: TcxButton
        Left = 525
        Top = 6
        ExplicitLeft = 525
        ExplicitTop = 6
      end
    end
    inherited cxgrdCadastro: TcxGrid
      ExplicitTop = 46
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMAuditoriaTablet.dsLISTA_AUDITORIA_TABLET
        object cxgrdCadastroDBTableView1AUT_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'AUT_STATUS'
        end
        object cxgrdCadastroDBTableView1AUT_ID: TcxGridDBColumn
          DataBinding.FieldName = 'AUT_ID'
        end
        object cxgrdCadastroDBTableView1AUT_DT_SINCRONIMO: TcxGridDBColumn
          DataBinding.FieldName = 'AUT_DT_SINCRONIMO'
          Width = 112
        end
        object cxgrdCadastroDBTableView1AUT_VENDEDOR: TcxGridDBColumn
          DataBinding.FieldName = 'AUT_VENDEDOR'
        end
        object cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn
          DataBinding.FieldName = 'VDR_FANTASIA_APELIDO'
          Width = 174
        end
        object cxgrdCadastroDBTableView1AUT_MENSAGEM: TcxGridDBColumn
          DataBinding.FieldName = 'AUT_MENSAGEM'
          Width = 349
        end
      end
    end
    inherited pnlTitulo: TPanel
      Caption = 'Auditoria Atualiza'#231#227'o Tablet'
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.622268472220000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
