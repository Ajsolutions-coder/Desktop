inherited FrmMovAuditoriaTablet: TFrmMovAuditoriaTablet
  Caption = 'Sistema de Gest'#227'o - Auditoria'
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    ExplicitWidth = 954
    inherited pnlControles: TPanel
      ExplicitWidth = 944
      inherited btnFiltrar: TBitBtn
        Left = 307
        Top = 6
        ExplicitLeft = 307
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
        Top = -3
        Enabled = False
        Visible = False
        ExplicitLeft = 661
        ExplicitTop = -3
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
        Left = 614
        Enabled = False
        Visible = False
        ExplicitLeft = 614
      end
      inherited btnCancelar: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnImprimir: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnSair: TBitBtn
        Left = 511
        Top = 6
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
      ExplicitWidth = 944
    end
    inherited pnlLegenda: TPanel
      ExplicitWidth = 944
      inherited grpLegenda: TGroupBox
        ExplicitWidth = 934
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.439660937500000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
