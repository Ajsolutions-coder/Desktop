inherited frmCadRegiao: TfrmCadRegiao
  Caption = 'Sistema de Gest'#227'o - Comercial'
  ClientWidth = 714
  OnClose = FormClose
  ExplicitTop = -100
  ExplicitWidth = 720
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 714
    ExplicitWidth = 714
    inherited pnlControles: TPanel
      Width = 704
      ExplicitWidth = 704
      inherited btnFiltrar: TBitBtn
        Left = 45
        Top = 70
        Enabled = False
        Visible = False
        ExplicitLeft = 45
        ExplicitTop = 70
      end
      inherited btnVisualizar: TBitBtn
        Left = 50
        ExplicitLeft = 50
      end
      inherited btnIncluir: TBitBtn
        Left = 151
        ExplicitLeft = 151
      end
      inherited btnAlterar: TBitBtn
        Left = 252
        ExplicitLeft = 252
      end
      inherited btnExcluir: TBitBtn
        Left = 353
        ExplicitLeft = 353
      end
      inherited btnCancelar: TBitBtn
        Top = 72
        Enabled = False
        Visible = False
        ExplicitTop = 72
      end
      inherited btnImprimir: TBitBtn
        Top = 72
        Enabled = False
        Visible = False
        ExplicitTop = 72
      end
      inherited btnSair: TBitBtn
        Left = 555
        ExplicitLeft = 555
      end
      inherited btnOpcoes: TcxButton
        Left = 454
        ExplicitLeft = 454
      end
    end
    inherited pnlFiltro: TPanel
      Width = 704
      ExplicitWidth = 704
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'DESCRI'#199#195'O'
          'C'#211'DIGO')
        Text = 'DESCRI'#199#195'O'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 460
        Width = 460
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 609
        Properties.OnChange = chkTodaPartePropertiesChange
        State = cbsChecked
        Style.IsFontAssigned = True
        ExplicitLeft = 609
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 704
      ExplicitTop = 97
      ExplicitWidth = 704
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMRegiao.dsLISTA_REGIAO
        object cxgrdbclmnCadastroDBTableView1REG_ID: TcxGridDBColumn
          DataBinding.FieldName = 'REG_ID'
        end
        object cxgrdbclmnCadastroDBTableView1REG_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'REG_DESCRICAO'
          Width = 603
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 704
      Caption = 'Cadastro de Regi'#227'o'
      ExplicitWidth = 704
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.419336307870000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
