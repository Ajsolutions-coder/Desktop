inherited frmCadTaxaEntrega: TfrmCadTaxaEntrega
  Caption = 'Sistema de Gest'#227'o - Cadastros'
  ClientHeight = 395
  ClientWidth = 531
  OnClose = FormClose
  ExplicitWidth = 547
  ExplicitHeight = 434
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 531
    Height = 395
    ExplicitWidth = 531
    ExplicitHeight = 395
    inherited pnlControles: TPanel
      Top = 330
      Width = 521
      ExplicitTop = 330
      ExplicitWidth = 521
      inherited btnFiltrar: TBitBtn
        Top = 78
        ExplicitTop = 78
      end
      inherited btnVisualizar: TBitBtn
        Left = 7
        ExplicitLeft = 7
      end
      inherited btnIncluir: TBitBtn
        Left = 108
        ExplicitLeft = 108
      end
      inherited btnAlterar: TBitBtn
        Left = 209
        ExplicitLeft = 209
      end
      inherited btnExcluir: TBitBtn
        Top = 78
        Enabled = False
        Visible = False
        ExplicitTop = 78
      end
      inherited btnCancelar: TBitBtn
        Top = 78
        Enabled = False
        Visible = False
        ExplicitTop = 78
      end
      inherited btnImprimir: TBitBtn
        Top = 78
        Enabled = False
        Visible = False
        ExplicitTop = 78
      end
      inherited btnSair: TBitBtn
        Left = 411
        ExplicitLeft = 411
      end
      inherited btnOpcoes: TcxButton
        Left = 310
        ExplicitLeft = 310
      end
    end
    inherited pnlFiltro: TPanel
      Width = 521
      ExplicitWidth = 521
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 277
        Width = 277
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 426
        Style.IsFontAssigned = True
        ExplicitLeft = 426
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 521
      Height = 233
      ExplicitWidth = 521
      ExplicitHeight = 233
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMTaxaEntrega.dsLISTA_TAXA_ENTREGA
        object gridItensDBTableViewCadastroDBTableView1TXE_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'TXE_STATUS'
          Width = 42
        end
        object gridItensDBTableViewCadastroDBTableView1TXE_ID: TcxGridDBColumn
          DataBinding.FieldName = 'TXE_ID'
          Width = 56
        end
        object gridItensDBTableViewCadastroDBTableView1TXE_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'TXE_DESCRICAO'
          Width = 325
        end
        object gridItensDBTableViewCadastroDBTableView1TXE_VALOR: TcxGridDBColumn
          DataBinding.FieldName = 'TXE_VALOR'
          Width = 58
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 521
      Caption = 'Cadastro Taxa de Entrega'
      ExplicitWidth = 521
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Top = 405
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43495.609075196760000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
