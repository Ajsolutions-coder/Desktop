inherited FrmCadClassificacao: TFrmCadClassificacao
  Caption = 'Sistema de Gest'#227'o Comercial'
  ClientWidth = 718
  OnClose = FormClose
  ExplicitTop = -76
  ExplicitWidth = 734
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 718
    inherited pnlControles: TPanel
      Width = 708
      inherited btnFiltrar: TBitBtn
        Left = 787
        Top = -3
        Enabled = False
        Visible = False
        ExplicitLeft = 787
        ExplicitTop = -3
      end
      inherited btnVisualizar: TBitBtn
        Left = 10
        ExplicitLeft = 10
      end
      inherited btnIncluir: TBitBtn
        Left = 111
        ExplicitLeft = 111
      end
      inherited btnAlterar: TBitBtn
        Left = 212
        ExplicitLeft = 212
      end
      inherited btnExcluir: TBitBtn
        Left = 313
        ExplicitLeft = 313
      end
      inherited btnCancelar: TBitBtn
        Left = 414
        Enabled = False
        Visible = False
        ExplicitLeft = 414
      end
      inherited btnImprimir: TBitBtn
        Left = 515
        Enabled = False
        Visible = False
        ExplicitLeft = 515
      end
      inherited btnSair: TBitBtn
        Left = 515
        ExplicitLeft = 515
      end
      inherited btnOpcoes: TcxButton
        Left = 414
        ExplicitLeft = 414
      end
    end
    inherited pnlFiltro: TPanel
      Width = 708
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        Width = 464
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 613
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 708
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMClassificacao.dsLISTA_CLASSIFICACAO
        object cxgrdCadastroDBTableView1CLA_ID: TcxGridDBColumn
          DataBinding.FieldName = 'CLA_ID'
        end
        object cxgrdCadastroDBTableView1CLA_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CLA_DESCRICAO'
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 708
      Caption = 'Cadastro de Classifica'#231#227'o'
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43056.384286168980000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
