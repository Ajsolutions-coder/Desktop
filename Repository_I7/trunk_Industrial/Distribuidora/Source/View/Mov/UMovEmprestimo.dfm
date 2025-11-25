inherited FrmMovEmprestimo: TFrmMovEmprestimo
  Caption = 'Movimenta'#231#227'o de Empr'#233'stimos'
  ClientHeight = 570
  ClientWidth = 978
  OnClose = FormClose
  ExplicitTop = -61
  ExplicitWidth = 994
  ExplicitHeight = 609
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 978
    Height = 570
    ExplicitWidth = 978
    ExplicitHeight = 570
    inherited pnlControles: TPanel
      Top = 505
      Width = 968
      ExplicitTop = 506
      ExplicitWidth = 968
      inherited btnFiltrar: TBitBtn
        Left = 124
        OnClick = btnFiltrarClick
        ExplicitLeft = 124
      end
      inherited btnVisualizar: TBitBtn
        Left = 227
        ExplicitLeft = 227
      end
      inherited btnIncluir: TBitBtn
        Left = 330
        ExplicitLeft = 330
      end
      inherited btnAlterar: TBitBtn
        Left = 433
        ExplicitLeft = 433
      end
      inherited btnExcluir: TBitBtn
        Left = 850
        Top = 6
        Enabled = False
        Visible = False
        ExplicitLeft = 850
        ExplicitTop = 6
      end
      inherited btnCancelar: TBitBtn
        Left = 536
        ExplicitLeft = 536
      end
      inherited btnImprimir: TBitBtn
        Left = 639
        ExplicitLeft = 639
      end
      inherited btnSair: TBitBtn
        Left = 742
        ExplicitLeft = 742
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 968
      Height = 403
      ExplicitWidth = 968
      ExplicitHeight = 403
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        OnFocusedRecordChanged = cxgrdCadastroDBTableView1FocusedRecordChanged
      end
    end
    inherited pnlTitulo: TPanel
      Width = 968
      Caption = 'Movimenta'#231#227'o de Empr'#233'stimos'
      ExplicitWidth = 968
    end
    inherited pnlLegenda: TPanel
      Top = 449
      Width = 968
      ExplicitTop = 449
      ExplicitWidth = 968
      inherited grpLegenda: TGroupBox
        Width = 958
        ExplicitWidth = 958
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42999.364609259260000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
