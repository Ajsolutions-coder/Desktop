inherited FrmCadProdGrupo: TFrmCadProdGrupo
  Caption = 'Cadastro de Grupo de Produtos'
  ClientWidth = 714
  OnClose = FormClose
  ExplicitWidth = 730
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
        Left = 655
        Top = 6
        Enabled = False
        TabOrder = 8
        Visible = False
        ExplicitLeft = 655
        ExplicitTop = 6
      end
      inherited btnVisualizar: TBitBtn
        Left = 50
        TabOrder = 0
        ExplicitLeft = 50
      end
      inherited btnIncluir: TBitBtn
        Left = 151
        TabOrder = 1
        ExplicitLeft = 151
      end
      inherited btnAlterar: TBitBtn
        Left = 252
        TabOrder = 2
        ExplicitLeft = 252
      end
      inherited btnExcluir: TBitBtn
        Left = 353
        TabOrder = 3
        ExplicitLeft = 353
      end
      inherited btnCancelar: TBitBtn
        Enabled = False
        Visible = False
      end
      inherited btnImprimir: TBitBtn
        Enabled = False
        TabOrder = 7
        Visible = False
      end
      inherited btnSair: TBitBtn
        Left = 555
        TabOrder = 6
        ExplicitLeft = 555
      end
      inherited btnOpcoes: TcxButton
        Left = 454
        TabOrder = 4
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
        ExplicitWidth = 462
        Width = 462
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 606
        Properties.OnChange = chkTodaPartePropertiesChange
        Style.IsFontAssigned = True
        ExplicitLeft = 606
        ExplicitHeight = 21
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 704
      ExplicitWidth = 704
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMProdGrupo.dsLISTA_GRUPO
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'PGRU_ID'
            Column = cxgrdCadastroDBTableView1PGRU_ID
          end>
        object cxgrdCadastroDBTableView1PGRU_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PGRU_ID'
        end
        object cxgrdCadastroDBTableView1PGRU_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'PGRU_DESCRICAO'
        end
      end
    end
    inherited pnlTitulo: TPanel
      Width = 704
      Caption = 'Cadastro de Grupo de Produtos'
      ExplicitWidth = 704
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42366.434354537040000000
      AssignedFormatValues = []
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
