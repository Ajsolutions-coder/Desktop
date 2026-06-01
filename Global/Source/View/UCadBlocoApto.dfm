inherited frmCadBlocoApto: TfrmCadBlocoApto
  Caption = 'Blocos Apto '
  TextHeight = 13
  inherited pnlDados: TPanel
    inherited pnlControles: TPanel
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
        LookAndFeel.SkinName = ''
      end
      inherited btnImprimir: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnSair: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
      end
    end
    inherited pnlFiltro: TPanel
      inherited btnConfigura: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnFiltrar: TcxButton
        LookAndFeel.SkinName = ''
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Height = 383
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMBlocoApto.dsLISTA_BLOCO_APTO
        object cxgrdbclmnCadastroDBTableView1BAP_BLOCO: TcxGridDBColumn
          DataBinding.FieldName = 'BAP_BLOCO'
        end
        object cxgrdbclmnCadastroDBTableView1BAP_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'BAP_DESCRICAO'
          Width = 524
        end
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 434
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 46156.418049837960000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
