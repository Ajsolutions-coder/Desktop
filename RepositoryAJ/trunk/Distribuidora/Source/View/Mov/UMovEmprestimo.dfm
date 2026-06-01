inherited FrmMovEmprestimo: TFrmMovEmprestimo
  Caption = 'Empr'#233'stimos'
  ClientHeight = 570
  ClientWidth = 978
  OnClose = FormClose
  ExplicitWidth = 994
  ExplicitHeight = 609
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 978
    Height = 529
    ExplicitWidth = 978
    ExplicitHeight = 529
    inherited pnlControles: TPanel
      Top = 464
      Width = 968
      ExplicitTop = 464
      ExplicitWidth = 968
      inherited btnFiltrar: TBitBtn
        Left = 124
        DoubleBuffered = True
        OnClick = btnFiltrarClick
        ExplicitLeft = 124
      end
      inherited btnVisualizar: TBitBtn
        Left = 227
        DoubleBuffered = True
        ExplicitLeft = 227
      end
      inherited btnIncluir: TBitBtn
        Left = 330
        DoubleBuffered = True
        ExplicitLeft = 330
      end
      inherited btnAlterar: TBitBtn
        Left = 433
        DoubleBuffered = True
        ExplicitLeft = 433
      end
      inherited btnExcluir: TBitBtn
        Left = 850
        Top = 6
        DoubleBuffered = True
        Enabled = False
        Visible = False
        ExplicitLeft = 850
        ExplicitTop = 6
      end
      inherited btnCancelar: TBitBtn
        Left = 536
        DoubleBuffered = True
        ExplicitLeft = 536
      end
      inherited btnImprimir: TBitBtn
        Left = 639
        DoubleBuffered = True
        ExplicitLeft = 639
      end
      inherited btnSair: TBitBtn
        Left = 742
        DoubleBuffered = True
        ExplicitLeft = 742
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 968
      Height = 403
      ExplicitTop = 5
      ExplicitWidth = 968
      ExplicitHeight = 403
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        OnFocusedRecordChanged = cxgrdCadastroDBTableView1FocusedRecordChanged
      end
    end
    inherited pnlLegenda: TPanel
      Top = 408
      Width = 968
      ExplicitTop = 408
      ExplicitWidth = 968
      inherited grpLegenda: TGroupBox
        Width = 958
        ExplicitWidth = 958
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 978
    Caption = 'Movimenta'#231#227'o de Empr'#233'stimos'
    ExplicitWidth = 978
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42999.364609259260000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
