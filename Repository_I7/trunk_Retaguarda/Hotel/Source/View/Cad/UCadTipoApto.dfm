inherited frmCadTipoApto: TfrmCadTipoApto
  Caption = ''
  ClientHeight = 461
  ClientWidth = 634
  OnClose = FormClose
  ExplicitWidth = 650
  ExplicitHeight = 500
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 634
    Height = 461
    ExplicitWidth = 637
    ExplicitHeight = 447
    inherited pnlControles: TPanel
      Top = 396
      Width = 624
      ExplicitTop = 382
      ExplicitWidth = 627
      inherited btnFiltrar: TBitBtn
        Top = 81
        Enabled = False
        Visible = False
        ExplicitTop = 81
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
        Top = 81
        Enabled = False
        Visible = False
        ExplicitTop = 81
      end
      inherited btnImprimir: TBitBtn
        Top = 81
        Enabled = False
        Visible = False
        ExplicitTop = 81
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
      Width = 624
      ExplicitWidth = 627
      inherited cbbFiltro: TcxComboBox
        Properties.Items.Strings = (
          'CODIGO'
          'DESCRICAO'
          'ABREVIATURA')
        Text = 'DESCRICAO'
      end
      inherited edtFiltro: TcxTextEdit
        Properties.OnChange = edtFiltroPropertiesChange
        ExplicitWidth = 383
        Width = 380
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 529
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 532
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 624
      Height = 299
      ExplicitWidth = 627
      ExplicitHeight = 285
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMTipoApto.dsLISTA_TIPO_APTO
        object gridItensDBTableViewCadastroDBTableView1TAP_ID: TcxGridDBColumn
          DataBinding.FieldName = 'TAP_ID'
        end
        object gridItensDBTableViewCadastroDBTableView1TAP_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'TAP_DESCRICAO'
          Width = 404
        end
        object gridItensDBTableViewCadastroDBTableView1TAP_ABREV: TcxGridDBColumn
          DataBinding.FieldName = 'TAP_ABREV'
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 624
      Caption = 'Cadastro Tipo de Apartamento'
      ExplicitWidth = 627
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 43344.405645879640000000
      AssignedFormatValues = [fvDate, fvTime, fvPageNumber]
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
