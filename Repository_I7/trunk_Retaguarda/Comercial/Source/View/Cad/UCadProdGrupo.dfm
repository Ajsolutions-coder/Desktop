inherited FrmCadProdGrupo: TFrmCadProdGrupo
  Caption = 'Cadastro de Grupo de Produtos'
  ClientWidth = 714
  OnClose = FormClose
  ExplicitTop = -89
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
        Left = 655
        Top = 69
        Enabled = False
        Visible = False
        ExplicitLeft = 655
        ExplicitTop = 69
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
        Top = 71
        Enabled = False
        Visible = False
        ExplicitTop = 71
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
      ExplicitTop = 97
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
