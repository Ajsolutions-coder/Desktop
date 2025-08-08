inherited frmCadObras: TfrmCadObras
  Caption = 'Cadastro de Obras'
  ClientHeight = 420
  ClientWidth = 1034
  OnClose = FormClose
  ExplicitTop = 8
  ExplicitWidth = 1050
  ExplicitHeight = 459
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1034
    Height = 420
    inherited pnlControles: TPanel
      Top = 355
      Width = 1024
      inherited btnFiltrar: TBitBtn
        Top = 76
        Enabled = False
        Visible = False
        ExplicitTop = 76
      end
      inherited btnVisualizar: TBitBtn
        Left = 209
        ExplicitLeft = 209
      end
      inherited btnIncluir: TBitBtn
        Left = 310
        ExplicitLeft = 310
      end
      inherited btnAlterar: TBitBtn
        Left = 411
        ExplicitLeft = 411
      end
      inherited btnExcluir: TBitBtn
        Left = 512
        ExplicitLeft = 512
      end
      inherited btnCancelar: TBitBtn
        Top = 72
        Enabled = False
        Visible = False
        ExplicitTop = 72
      end
      inherited btnImprimir: TBitBtn
        Top = 70
        Enabled = False
        Visible = False
        ExplicitTop = 70
      end
      inherited btnSair: TBitBtn
        Left = 714
        ExplicitLeft = 714
      end
      inherited btnOpcoes: TcxButton
        Left = 613
        ExplicitLeft = 613
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1024
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'CODIGO'
          'DESCRICAO')
        Text = 'DESCRICAO'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        Width = 780
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 929
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 561
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1024
      Height = 258
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMObras.dsLISTA_OBRAS
        object gridItensDBTableViewCadastroDBTableView1OBR_ID: TcxGridDBColumn
          DataBinding.FieldName = 'OBR_ID'
        end
        object gridItensDBTableViewCadastroDBTableView1OBR_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'OBR_DESCRICAO'
          Width = 322
        end
        object gridItensDBTableViewCadastroDBTableView1Column1: TcxGridDBColumn
          DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 1024
      Caption = 'Cadastro de Obras'
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43460.416186562500000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
