inherited FrmMovAuditoriaTablet: TFrmMovAuditoriaTablet
  Caption = 'Auditoria Tablet'
  TextHeight = 13
  inherited pnlDados: TPanel
    ExplicitWidth = 950
    ExplicitHeight = 464
    inherited pnlControles: TPanel
      ExplicitTop = 399
      ExplicitWidth = 940
      inherited btnFiltrar: TBitBtn
        Left = 307
        Top = 6
        DoubleBuffered = True
        ExplicitLeft = 307
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 733
        Top = 1
        DoubleBuffered = True
        Enabled = False
        Visible = False
        ExplicitLeft = 733
        ExplicitTop = 1
      end
      inherited btnIncluir: TBitBtn
        Left = 661
        Top = -3
        DoubleBuffered = True
        Enabled = False
        Visible = False
        ExplicitLeft = 661
        ExplicitTop = -3
      end
      inherited btnAlterar: TBitBtn
        Left = 733
        Top = -11
        DoubleBuffered = True
        Enabled = False
        Visible = False
        ExplicitLeft = 733
        ExplicitTop = -11
      end
      inherited btnExcluir: TBitBtn
        Left = 614
        DoubleBuffered = True
        Enabled = False
        Visible = False
        ExplicitLeft = 614
      end
      inherited btnCancelar: TBitBtn
        DoubleBuffered = True
        Enabled = False
        Visible = False
      end
      inherited btnImprimir: TBitBtn
        DoubleBuffered = True
        Enabled = False
        Visible = False
      end
      inherited btnSair: TBitBtn
        Left = 511
        Top = 6
        DoubleBuffered = True
        ExplicitLeft = 511
        ExplicitTop = 6
      end
      inherited btnOpcoes: TcxButton
        Left = 410
        Top = 6
        ExplicitLeft = 410
        ExplicitTop = 6
      end
    end
    inherited cxgrdCadastro: TcxGrid
      ExplicitTop = 5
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
    inherited pnlLegenda: TPanel
      ExplicitTop = 343
      ExplicitWidth = 940
      inherited grpLegenda: TGroupBox
        ExplicitWidth = 930
      end
    end
  end
  inherited pnlTitulo: TPanel
    Caption = 'Auditoria Atualiza'#231#227'o Tablet'
    ExplicitWidth = 950
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.439660937500000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
