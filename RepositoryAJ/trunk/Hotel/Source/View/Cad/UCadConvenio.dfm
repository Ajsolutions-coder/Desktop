inherited frmCadConvenio: TfrmCadConvenio
  Caption = 'Cadastro de Conv'#234'nio'
  ClientHeight = 430
  ClientWidth = 630
  OnClose = FormClose
  ExplicitWidth = 646
  ExplicitHeight = 469
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 630
    Height = 430
    ExplicitWidth = 627
    ExplicitHeight = 429
    inherited pnlControles: TPanel
      Top = 365
      Width = 620
      ExplicitTop = 364
      ExplicitWidth = 617
      inherited btnFiltrar: TBitBtn
        Top = 87
        Enabled = False
        Visible = False
        ExplicitTop = 87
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
        Left = 310
        ExplicitLeft = 310
      end
      inherited btnCancelar: TBitBtn
        Left = 308
        Top = 79
        Enabled = False
        Visible = False
        ExplicitLeft = 308
        ExplicitTop = 79
      end
      inherited btnImprimir: TBitBtn
        Top = 87
        Enabled = False
        Visible = False
        ExplicitTop = 87
      end
      inherited btnSair: TBitBtn
        Left = 512
        ExplicitLeft = 512
      end
      inherited btnOpcoes: TcxButton
        Left = 411
        ExplicitLeft = 411
      end
    end
    inherited pnlFiltro: TPanel
      Width = 620
      ExplicitWidth = 617
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'CODIGO'
          'DESCRICAO')
        Text = 'DESCRICAO'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 373
        Width = 376
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 525
        Style.IsFontAssigned = True
        ExplicitLeft = 522
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 620
      Height = 268
      ExplicitWidth = 617
      ExplicitHeight = 267
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMConvenio.dsLISTA_CONVENIO
        object gridItensDBTableViewCadastroDBTableView1CON_ID: TcxGridDBColumn
          DataBinding.FieldName = 'CON_ID'
          Width = 52
        end
        object gridItensDBTableViewCadastroDBTableView1CON_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CON_DESCRICAO'
          Width = 529
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 620
      Caption = 'Cadastro de Conv'#234'nio'
      ExplicitWidth = 617
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    Left = 160
    Top = 248
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43399.698848414350000000
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
