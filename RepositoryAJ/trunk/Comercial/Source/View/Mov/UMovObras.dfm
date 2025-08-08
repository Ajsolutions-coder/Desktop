inherited frmMovObras: TfrmMovObras
  Caption = 'Movimeta'#231#227'o de Obras'
  ClientWidth = 908
  OnClose = FormClose
  ExplicitWidth = 924
  ExplicitHeight = 545
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 908
    ExplicitWidth = 908
    inherited pnlControles: TPanel
      Width = 898
      ExplicitWidth = 898
      inherited btnFiltrar: TBitBtn
        Left = 61
        ExplicitLeft = 61
      end
      inherited btnVisualizar: TBitBtn
        Left = 164
        ExplicitLeft = 164
      end
      inherited btnIncluir: TBitBtn
        Left = 267
        ExplicitLeft = 267
      end
      inherited btnAlterar: TBitBtn
        Left = 370
        ExplicitLeft = 370
      end
      inherited btnExcluir: TBitBtn
        Top = 73
        Enabled = False
        Visible = False
        ExplicitTop = 73
      end
      inherited btnCancelar: TBitBtn
        Left = 473
        ExplicitLeft = 473
      end
      inherited btnImprimir: TBitBtn
        Left = 576
        ExplicitLeft = 576
      end
      inherited btnSair: TBitBtn
        Left = 780
        ExplicitLeft = 780
      end
      inherited btnOpcoes: TcxButton
        Left = 679
        ExplicitLeft = 679
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 898
      ExplicitWidth = 898
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMObras.dsLISTA_OBRAS
        object cxgrdbclmnCadastroDBTableView1OBR_ID: TcxGridDBColumn
          DataBinding.FieldName = 'OBR_ID'
          Width = 80
        end
        object cxgrdCadastroDBTableView1OBR_CLIENTE: TcxGridDBColumn
          Caption = 'C'#243'digo'
          DataBinding.FieldName = 'OBR_CLIENTE'
          Width = 80
        end
        object cxgrdbclmnCadastroDBTableView1Column1: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
          Width = 280
        end
        object cxgrdCadastroDBTableView1OBR_ENDERECO: TcxGridDBColumn
          DataBinding.FieldName = 'OBR_ENDERECO'
          Width = 280
        end
        object cxgrdCadastroDBTableView1OBR_CONTATO01: TcxGridDBColumn
          DataBinding.FieldName = 'OBR_CONTATO01'
          Width = 100
        end
        object cxgrdCadastroDBTableView1OBR_CONTATO02: TcxGridDBColumn
          DataBinding.FieldName = 'OBR_CONTATO02'
          Width = 100
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 898
      Caption = 'Movimenta'#231#227'o de Obras'
      ExplicitWidth = 898
    end
    inherited pnlLegenda: TPanel
      Width = 898
      ExplicitWidth = 898
      inherited grpLegenda: TGroupBox
        Width = 888
        ExplicitWidth = 888
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43462.580488599540000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
