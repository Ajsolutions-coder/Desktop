inherited FrmCadTerminalPDV: TFrmCadTerminalPDV
  Caption = 'Terminais de Ponto de Venda'
  ClientWidth = 769
  OnClose = FormClose
  ExplicitTop = -89
  ExplicitWidth = 775
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 769
    ExplicitWidth = 769
    inherited pnlControles: TPanel
      Width = 759
      ExplicitWidth = 759
      inherited btnFiltrar: TBitBtn
        Top = 72
        Enabled = False
        Visible = False
        ExplicitTop = 72
      end
      inherited btnVisualizar: TBitBtn
        Left = 27
        ExplicitLeft = 27
      end
      inherited btnIncluir: TBitBtn
        Left = 128
        ExplicitLeft = 128
      end
      inherited btnAlterar: TBitBtn
        Left = 229
        ExplicitLeft = 229
      end
      inherited btnExcluir: TBitBtn
        Left = 330
        ExplicitLeft = 330
      end
      inherited btnCancelar: TBitBtn
        Left = 431
        ExplicitLeft = 431
      end
      inherited btnImprimir: TBitBtn
        Top = 77
        Enabled = False
        Visible = False
        ExplicitTop = 77
      end
      inherited btnSair: TBitBtn
        Left = 633
        ExplicitLeft = 633
      end
      inherited btnOpcoes: TcxButton
        Left = 532
        ExplicitLeft = 532
      end
    end
    inherited pnlFiltro: TPanel
      Width = 759
      ExplicitWidth = 759
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 515
        Width = 515
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 664
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 664
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 759
      ExplicitWidth = 759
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
      Width = 759
      Caption = 'Cadastro de Terminais PDV'
      ExplicitWidth = 759
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.590693217590000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
